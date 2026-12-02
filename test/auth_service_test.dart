// -----------------------------------------------------------------------------
// File:        test/auth_service_test.dart
// Module:      Tests / Data / Authentication
// Description: Unit tests for lib/data/auth_service.dart. The browser round
//              trip is replaced by [FakeSession] and the token endpoint by
//              MockClient, so the full OAuth 2.0 authorization code + PKCE
//              flow, token caching, refresh and all error paths run offline.
//              The Windows loopback listener is exercised with real local
//              HTTP requests on 127.0.0.1.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-22 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-24 | Wolfgang Bäck                     | User name /
// |         |            |                                   | password and
// |         |            |                                   | enterprise app.
// -----------------------------------------------------------------------------

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:autopilot_companion/data/auth_service.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/test_support.dart';

const config = TenantConfig(tenantId: tenantA, clientId: clientId);

/// Successful token endpoint response.
http.Response tokenResponse(
  String access, {
  String? refresh = 'RT1',
  int expiresIn = 3600,
}) => http.Response(
  jsonEncode({
    'access_token': access,
    'refresh_token': ?refresh,
    'expires_in': expiresIn,
    'token_type': 'Bearer',
  }),
  200,
);

/// Test harness: AuthService with fake session, mock token endpoint and a
/// controllable clock.
class Harness {
  Harness(
    Future<http.Response> Function(http.Request request) handler, {
    FakeSession? session,
  }) : session = session ?? FakeSession() {
    auth = AuthService(
      MockClient((request) async {
        requests.add(request);
        return handler(request);
      }),
      sessionFactory: (config) async {
        sessionsCreated++;
        sessionConfigs.add(config);
        return this.session;
      },
      random: Random(1),
      clock: () => now,
      // Polling waits advance the fake clock instead of sleeping.
      delay: (duration) async {
        waits.add(duration);
        now = now.add(duration);
      },
    );
  }

  final FakeSession session;
  late final AuthService auth;
  final requests = <http.Request>[];
  final waits = <Duration>[];
  int sessionsCreated = 0;
  final sessionConfigs = <TenantConfig>[];
  DateTime now = DateTime.utc(2026, 10, 22, 8);
}

/// GET [uri] with a fresh HttpClient and return the status code.
Future<int> httpGet(Uri uri) async {
  final client = HttpClient();
  try {
    final response = await (await client.getUrl(uri)).close();
    await response.drain<void>();
    return response.statusCode;
  } finally {
    client.close(force: true);
  }
}

void main() {
  group('pkceChallenge', () {
    test('matches the RFC 7636 appendix B test vector', () {
      expect(
        pkceChallenge('dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk'),
        'E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM',
      );
    });
    test('is base64url without padding', () {
      final value = pkceChallenge('verifier');
      expect(value, isNot(contains('=')));
      expect(value, isNot(contains('+')));
      expect(value, isNot(contains('/')));
    });
    test('differs for different verifiers', () {
      expect(pkceChallenge('a'), isNot(pkceChallenge('b')));
    });
  });

  group('AuthService.scopes', () {
    test('requests offline_access and only delegated Graph scopes', () {
      expect(AuthService.scopes, contains('offline_access'));
      expect(
        AuthService.scopes,
        contains('DeviceManagementServiceConfig.ReadWrite.All'),
      );
      expect(AuthService.scopes.any((s) => s.endsWith('.default')), isFalse);
      expect(
        AuthService.scopes.any((s) => s.startsWith('Directory.')),
        isFalse,
      );
    });
  });

  group('AuthService.signIn', () {
    test('rejects an invalid configuration before opening a browser', () async {
      final h = Harness((_) async => fail('no request expected'));
      await expectLater(
        h.auth.signIn(const TenantConfig(tenantId: 'bad', clientId: clientId)),
        throwsA(isA<AppFailure>()),
      );
      expect(h.sessionsCreated, 0);
    });

    test('builds a PKCE S256 authorize request for the tenant', () async {
      final h = Harness((_) async => tokenResponse('AT1'));
      await h.auth.signIn(config);
      final url = h.session.lastAuthorizeUrl!;
      expect(url.scheme, 'https');
      expect(url.host, 'login.microsoftonline.com');
      expect(url.path, '/$tenantA/oauth2/v2.0/authorize');
      final q = url.queryParameters;
      expect(q['client_id'], clientId);
      expect(q['response_type'], 'code');
      expect(q['code_challenge_method'], 'S256');
      expect(q['redirect_uri'], h.session.redirectUri.toString());
      expect(q['state'], h.session.lastExpectedState);
      expect(q['prompt'], 'select_account');
      expect(q['scope']!.split(' '), containsAll(AuthService.scopes));
    });

    test('browser sign-in with the built-in client needs only the user name '
        'domain and passes the user name as login hint', () async {
      final h = Harness((_) async => tokenResponse('AT1'));
      const builtIn = TenantConfig(
        tenantId: 'contoso.com',
        clientId: defaultPublicClientId,
      );
      await h.auth.signIn(builtIn, username: ' alex@contoso.com ');
      expect(h.sessionConfigs.single.clientId, defaultPublicClientId);
      final url = h.session.lastAuthorizeUrl!;
      expect(url.path, '/contoso.com/oauth2/v2.0/authorize');
      expect(url.queryParameters['client_id'], defaultPublicClientId);
      expect(url.queryParameters['login_hint'], 'alex@contoso.com');
      expect(h.requests.single.url.path, '/contoso.com/oauth2/v2.0/token');
    });

    test('sends no login hint without a user name', () async {
      final h = Harness((_) async => tokenResponse('AT1'));
      await h.auth.signIn(config);
      expect(
        h.session.lastAuthorizeUrl!.queryParameters.containsKey('login_hint'),
        isFalse,
      );
    });

    test(
      'asks for the group permissions only when they are switched on',
      () async {
        final h = Harness((_) async => tokenResponse('AT1'));
        await h.auth.signIn(config);
        expect(
          h.session.lastAuthorizeUrl!.queryParameters['scope']!.split(' '),
          isNot(contains('GroupMember.ReadWrite.All')),
        );

        final withGroups = Harness((_) async => tokenResponse('AT2'));
        withGroups.auth.requestGroupAccess = true;
        await withGroups.auth.signIn(config);
        final scopes = withGroups
            .session
            .lastAuthorizeUrl!
            .queryParameters['scope']!
            .split(' ');
        expect(scopes, containsAll(AuthService.scopes));
        expect(scopes, containsAll(AuthService.groupScopes));
      },
    );

    test('redeems the code with the matching verifier and no secret', () async {
      final h = Harness((_) async => tokenResponse('AT1'));
      await h.auth.signIn(config);
      final token = h.requests.single;
      expect(token.method, 'POST');
      expect(token.url.path, '/$tenantA/oauth2/v2.0/token');
      final body = token.bodyFields;
      expect(body['grant_type'], 'authorization_code');
      expect(body['code'], 'abc');
      expect(body['client_id'], clientId);
      expect(body['redirect_uri'], h.session.redirectUri.toString());
      expect(body.containsKey('client_secret'), isFalse);
      expect(
        pkceChallenge(body['code_verifier']!),
        h.session.lastAuthorizeUrl!.queryParameters['code_challenge'],
      );
    });

    test('caches the access token and closes the session', () async {
      final h = Harness((_) async => tokenResponse('AT1'));
      await h.auth.signIn(config);
      expect(h.auth.isSignedIn, isTrue);
      expect(await h.auth.accessToken(), 'AT1');
      expect(await h.auth.accessToken(), 'AT1');
      expect(h.requests, hasLength(1), reason: 'no extra token request');
      expect(h.session.closeCalls, 1);
    });

    Future<void> expectSignInFailure(Harness h, Matcher message) async {
      await expectLater(
        h.auth.signIn(config),
        throwsA(isA<AppFailure>().having((e) => e.message, 'message', message)),
      );
      expect(h.auth.isSignedIn, isFalse);
      expect(h.session.closeCalls, 1, reason: 'session is always closed');
    }

    test('rejects a callback with a different state', () async {
      final h = Harness(
        (_) async => fail('no token request expected'),
        session: FakeSession(
          respond: (_) =>
              Uri.parse('http://localhost/callback?code=x&state=evil'),
        ),
      );
      await expectSignInFailure(h, contains('could not be matched'));
    });

    test('surfaces an error returned by Entra', () async {
      final h = Harness(
        (_) async => fail('no token request expected'),
        session: FakeSession(
          respond: (url) => Uri.parse(
            'http://localhost/callback?error=access_denied'
            '&state=${url.queryParameters['state']}',
          ),
        ),
      );
      await expectSignInFailure(h, contains('access_denied'));
    });

    test('rejects a callback without code', () async {
      final h = Harness(
        (_) async => fail('no token request expected'),
        session: FakeSession(
          respond: (url) => Uri.parse(
            'http://localhost/callback?state=${url.queryParameters['state']}',
          ),
        ),
      );
      await expectSignInFailure(h, contains('no authorization code'));
    });

    test('never shows the token endpoint error body', () async {
      final h = Harness((_) async => http.Response('secret-body', 400));
      await expectSignInFailure(
        h,
        allOf(contains('HTTP 400'), isNot(contains('secret-body'))),
      );
    });

    test('rejects incomplete token responses', () async {
      final h = Harness((_) async => http.Response('{"expires_in":3600}', 200));
      await expectSignInFailure(h, contains('Incomplete'));
    });

    test('rejects non-object token responses', () async {
      final h = Harness((_) async => http.Response('[]', 200));
      await expectSignInFailure(h, contains('Invalid token response'));
    });

    test('maps a cancelled browser to AppFailure', () async {
      final h = Harness(
        (_) async => fail('no token request expected'),
        session: FakeSession(
          respond: (_) => throw PlatformException(code: 'CANCELED'),
        ),
      );
      await expectSignInFailure(h, contains('CANCELED'));
    });

    test('maps transport failures to AppFailure', () async {
      final h = Harness((_) async => throw http.ClientException('offline'));
      await expectSignInFailure(h, contains('not reachable'));
    });

    test('discards a result that arrives after clear()', () async {
      late Harness h;
      h = Harness((_) async {
        h.auth.clear();
        return tokenResponse('AT1');
      });
      await expectSignInFailure(h, contains('discarded'));
    });
  });

  group('AuthService.accessToken', () {
    test('throws without a session', () async {
      final h = Harness((_) async => fail('no request expected'));
      await expectLater(h.auth.accessToken(), throwsA(isA<AppFailure>()));
    });

    test('renews 90 seconds before expiry', () async {
      var count = 0;
      final h = Harness((_) async => tokenResponse('AT${++count}'));
      await h.auth.signIn(config);
      h.now = h.now.add(const Duration(seconds: 3600 - 91));
      expect(await h.auth.accessToken(), 'AT1');
      h.now = h.now.add(const Duration(seconds: 2));
      expect(await h.auth.accessToken(), 'AT2');
      final refresh = h.requests.last.bodyFields;
      expect(refresh['grant_type'], 'refresh_token');
      expect(refresh['refresh_token'], 'RT1');
    });

    test('concurrent callers share one refresh request', () async {
      var count = 0;
      final h = Harness((_) async => tokenResponse('AT${++count}'));
      await h.auth.signIn(config);
      h.now = h.now.add(const Duration(hours: 2));
      final results = await Future.wait([
        h.auth.accessToken(),
        h.auth.accessToken(),
        h.auth.accessToken(),
      ]);
      expect(results, ['AT2', 'AT2', 'AT2']);
      expect(h.requests, hasLength(2));
    });

    test('keeps the previous refresh token if none is returned', () async {
      var count = 0;
      final h = Harness(
        (_) async =>
            tokenResponse('AT${++count}', refresh: count == 1 ? 'RT1' : null),
      );
      await h.auth.signIn(config);
      h.now = h.now.add(const Duration(hours: 2));
      await h.auth.accessToken();
      h.now = h.now.add(const Duration(hours: 2));
      await h.auth.accessToken();
      expect(h.requests.last.bodyFields['refresh_token'], 'RT1');
    });

    test('a failing refresh throws AppFailure', () async {
      var count = 0;
      final h = Harness(
        (_) async => ++count == 1
            ? tokenResponse('AT1')
            : http.Response('invalid_grant', 400),
      );
      await h.auth.signIn(config);
      h.now = h.now.add(const Duration(hours: 2));
      await expectLater(
        h.auth.accessToken(),
        throwsA(
          isA<AppFailure>().having((e) => e.message, 'm', contains('400')),
        ),
      );
    });
  });

  group('AuthService.clear', () {
    test('drops all tokens', () async {
      final h = Harness((_) async => tokenResponse('AT1'));
      await h.auth.signIn(config);
      h.auth.clear();
      expect(h.auth.isSignedIn, isFalse);
      await expectLater(h.auth.accessToken(), throwsA(isA<AppFailure>()));
    });
    test('is safe to call repeatedly', () {
      final h = Harness((_) async => fail('no request expected'));
      h.auth
        ..clear()
        ..clear();
      expect(h.auth.isSignedIn, isFalse);
    });
  });

  group('CustomSchemeAuthorizationSession', () {
    test('uses the registered mobile redirect URI', () {
      expect(callbackScheme, 'com.carecon.autopilot.companionapp');
      expect(
        CustomSchemeAuthorizationSession().redirectUri.toString(),
        'com.carecon.autopilot.companionapp://oauthredirect',
      );
    });
  });

  group('LoopbackAuthorizationSession', () {
    test('listens on a random localhost port with /callback', () async {
      final session = await LoopbackAuthorizationSession.bind(
        launch: (_) async => true,
      );
      addTearDown(session.close);
      final uri = session.redirectUri;
      expect(uri.scheme, 'http');
      expect(uri.host, 'localhost');
      expect(uri.port, greaterThan(0));
      expect(uri.path, '/callback');
    });

    test('fails when the browser cannot be opened', () async {
      final session = await LoopbackAuthorizationSession.bind(
        launch: (_) async => false,
      );
      addTearDown(session.close);
      await expectLater(
        session.authorize(Uri.parse('https://login.invalid'), 's'),
        throwsA(isA<AppFailure>()),
      );
    });

    test('ignores unrelated requests and returns the valid callback', () async {
      late LoopbackAuthorizationSession session;
      final statuses = <int>[];
      final done = Completer<void>();
      Uri? launched;
      session = await LoopbackAuthorizationSession.bind(
        launch: (url) async {
          launched = url;
          final base = 'http://127.0.0.1:${session.redirectUri.port}';
          unawaited(() async {
            statuses
              ..add(await httpGet(Uri.parse('$base/favicon.ico')))
              ..add(await httpGet(Uri.parse('$base/callback?state=wrong')))
              ..add(
                await httpGet(Uri.parse('$base/callback?code=c1&state=good')),
              );
            done.complete();
          }());
          return true;
        },
      );
      addTearDown(session.close);
      final authorizeUrl = Uri.parse('https://login.invalid/authorize');
      final result = await session.authorize(authorizeUrl, 'good');
      await done.future;
      expect(launched, authorizeUrl);
      expect(result.queryParameters['code'], 'c1');
      expect(statuses, [400, 400, 200]);
    });

    test('expires when no callback arrives', () async {
      final session = await LoopbackAuthorizationSession.bind(
        launch: (_) async => true,
        timeout: const Duration(milliseconds: 200),
      );
      addTearDown(session.close);
      await expectLater(
        session.authorize(Uri.parse('https://login.invalid'), 's'),
        throwsA(
          isA<AppFailure>().having((e) => e.message, 'm', contains('expired')),
        ),
      );
    });

    test('close() can be called twice and frees the port', () async {
      final session = await LoopbackAuthorizationSession.bind(
        launch: (_) async => true,
      );
      final port = session.redirectUri.port;
      await session.close();
      await session.close();
      await expectLater(
        httpGet(Uri.parse('http://127.0.0.1:$port/callback')),
        throwsA(isA<SocketException>()),
      );
    });

    test(
      'the built-in client redirect has no path, like Connect-MgGraph',
      () async {
        final session = await LoopbackAuthorizationSession.bind(
          launch: (_) async => true,
          path: '',
        );
        addTearDown(session.close);
        expect(
          session.redirectUri.toString(),
          'http://localhost:${session.redirectUri.port}',
        );
      },
    );
  });

  group('LoopbackAuthorizationSession in the in-app browser (mobile)', () {
    /// GET without following redirects; returns status and Location header.
    Future<(int, String?)> getRaw(Uri uri) async {
      final client = HttpClient();
      try {
        final request = await client.getUrl(uri)
          ..followRedirects = false;
        final response = await request.close();
        await response.drain<void>();
        return (
          response.statusCode,
          response.headers.value(HttpHeaders.locationHeader),
        );
      } finally {
        client.close(force: true);
      }
    }

    test('hands the code over and sends the browser back to the app', () async {
      late LoopbackAuthorizationSession session;
      final answers = <(int, String?)>[];
      Uri? opened;
      session = await LoopbackAuthorizationSession.bind(
        path: '',
        inAppBrowser: (url) async {
          opened = url;
          final base = 'http://127.0.0.1:${session.redirectUri.port}';
          answers
            ..add(await getRaw(Uri.parse('$base/favicon.ico')))
            ..add(await getRaw(Uri.parse('$base/?code=c1&state=good')));
          // The browser follows the redirect into the app and closes.
          return '$callbackScheme://oauthredirect';
        },
      );
      addTearDown(session.close);
      final authorizeUrl = Uri.parse('https://login.invalid/authorize');
      final result = await session.authorize(authorizeUrl, 'good');
      expect(opened, authorizeUrl);
      expect(result.queryParameters['code'], 'c1');
      expect(answers.first.$1, 400);
      expect(answers.last, (302, '$callbackScheme://oauthredirect'));
    });

    test('a closed browser cancels the sign-in', () async {
      final session = await LoopbackAuthorizationSession.bind(
        path: '',
        inAppBrowser: (_) async => throw PlatformException(code: 'CANCELED'),
      );
      addTearDown(session.close);
      await expectLater(
        session.authorize(Uri.parse('https://login.invalid'), 's'),
        throwsA(isA<PlatformException>()),
      );
    });

    test('a browser that returns without the code is rejected', () async {
      final session = await LoopbackAuthorizationSession.bind(
        path: '',
        inAppBrowser: (_) async => '$callbackScheme://oauthredirect',
      );
      addTearDown(session.close);
      await expectLater(
        session.authorize(Uri.parse('https://login.invalid'), 's'),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.invalidCallback,
          ),
        ),
      );
    });
  });

  group('AuthService.signIn with user name and password', () {
    String formField(http.Request request, String key) =>
        Uri.splitQueryString(request.body)[key] ?? '';

    test('uses the password grant without opening a browser', () async {
      final h = Harness((_) async => tokenResponse('AT-pw'));
      await h.auth.signIn(
        config,
        method: AuthMethod.password,
        username: ' alex@contoso.com ',
        password: 's3cret!',
      );
      expect(h.sessionsCreated, 0);
      expect(h.auth.isSignedIn, isTrue);
      expect(h.auth.method, AuthMethod.password);
      expect(await h.auth.accessToken(), 'AT-pw');
      final request = h.requests.single;
      expect(request.url.host, 'login.microsoftonline.com');
      expect(formField(request, 'grant_type'), 'password');
      expect(formField(request, 'username'), 'alex@contoso.com');
      expect(formField(request, 'password'), 's3cret!');
      expect(formField(request, 'client_secret'), isEmpty);
      expect(formField(request, 'scope'), contains('offline_access'));
    });

    test('requires user name and password before any request', () async {
      final h = Harness((_) async => fail('no request expected'));
      for (final input in [('', 'x'), ('alex@contoso.com', ''), (' ', ' ')]) {
        await expectLater(
          h.auth.signIn(
            config,
            method: AuthMethod.password,
            username: input.$1,
            password: input.$2,
          ),
          throwsA(
            isA<AppFailure>().having(
              (e) => e.code,
              'code',
              MessageCode.fieldRequired,
            ),
          ),
        );
      }
      expect(h.requests, isEmpty);
    });

    test('renews the token with the refresh token, not the password', () async {
      final h = Harness((request) async {
        final grant = formField(request, 'grant_type');
        return grant == 'refresh_token'
            ? tokenResponse('AT-2', refresh: 'RT2')
            : tokenResponse('AT-1', expiresIn: 600);
      });
      await h.auth.signIn(
        config,
        method: AuthMethod.password,
        username: 'alex@contoso.com',
        password: 'pw',
      );
      h.now = h.now.add(const Duration(hours: 1));
      expect(await h.auth.accessToken(), 'AT-2');
      final renewal = h.requests.last;
      expect(formField(renewal, 'grant_type'), 'refresh_token');
      expect(formField(renewal, 'password'), isEmpty);
    });

    final errorCases = {
      'AADSTS50126': MessageCode.invalidCredentials,
      'AADSTS50034': MessageCode.invalidCredentials,
      'AADSTS50076': MessageCode.mfaRequired,
      'AADSTS50079': MessageCode.mfaRequired,
      'AADSTS53003': MessageCode.conditionalAccessBlocked,
      'AADSTS65001': MessageCode.consentRequired,
      'AADSTS7000218': MessageCode.publicClientFlowDisabled,
      'AADSTS700016': MessageCode.appNotFound,
      'AADSTS90002': MessageCode.tenantNotFound,
      'AADSTS7000215': MessageCode.clientSecretInvalid,
      'AADSTS7000222': MessageCode.clientSecretExpired,
    };
    errorCases.forEach((aadsts, expected) {
      test(
        'maps $aadsts to ${expected.name} without leaking the body',
        () async {
          final h = Harness(
            (_) async => http.Response(
              jsonEncode({
                'error': 'invalid_grant',
                'error_description':
                    '$aadsts: details with LEAK-MARKER-9c1 and a trace ID.',
              }),
              400,
            ),
          );
          await expectLater(
            h.auth.signIn(
              config,
              method: AuthMethod.password,
              username: 'alex@contoso.com',
              password: 'pw',
            ),
            throwsA(
              isA<AppFailure>()
                  .having((e) => e.code, 'code', expected)
                  .having(
                    (e) => e.message,
                    'message',
                    isNot(contains('LEAK-MARKER')),
                  ),
            ),
          );
          expect(h.auth.isSignedIn, isFalse);
        },
      );
    });

    test('unknown token errors keep the generic HTTP failure', () async {
      final h = Harness((_) async => http.Response('LEAK-MARKER-1', 400));
      await expectLater(
        h.auth.signIn(
          config,
          method: AuthMethod.password,
          username: 'alex@contoso.com',
          password: 'pw',
        ),
        throwsA(
          isA<AppFailure>()
              .having((e) => e.code, 'code', MessageCode.tokenRequestFailed)
              .having((e) => e.message, 'message', contains('400'))
              .having((e) => e.message, 'message', isNot(contains('LEAK'))),
        ),
      );
    });
  });

  group('AuthService.signIn as enterprise app', () {
    String formField(http.Request request, String key) =>
        Uri.splitQueryString(request.body)[key] ?? '';

    test('uses client credentials with the .default scope', () async {
      final h = Harness((_) async => tokenResponse('AT-app', refresh: null));
      await h.auth.signIn(
        config,
        method: AuthMethod.enterpriseApp,
        clientSecret: 'secret-value',
      );
      expect(h.sessionsCreated, 0);
      expect(h.auth.method, AuthMethod.enterpriseApp);
      expect(await h.auth.accessToken(), 'AT-app');
      final request = h.requests.single;
      expect(formField(request, 'grant_type'), 'client_credentials');
      expect(formField(request, 'client_secret'), 'secret-value');
      expect(formField(request, 'client_id'), clientId);
      expect(formField(request, 'scope'), AuthService.applicationScope);
      expect(formField(request, 'username'), isEmpty);
    });

    test('requires a client secret before any request', () async {
      final h = Harness((_) async => fail('no request expected'));
      await expectLater(
        h.auth.signIn(
          config,
          method: AuthMethod.enterpriseApp,
          clientSecret: ' ',
        ),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.fieldRequired,
          ),
        ),
      );
      expect(h.requests, isEmpty);
    });

    test('renews an expired app-only token with the client secret', () async {
      var counter = 0;
      final h = Harness(
        (_) async =>
            tokenResponse('AT-${++counter}', refresh: null, expiresIn: 600),
      );
      await h.auth.signIn(
        config,
        method: AuthMethod.enterpriseApp,
        clientSecret: 'secret-value',
      );
      h.now = h.now.add(const Duration(hours: 1));
      expect(await h.auth.accessToken(), 'AT-2');
      expect(formField(h.requests.last, 'grant_type'), 'client_credentials');
      expect(formField(h.requests.last, 'client_secret'), 'secret-value');
    });

    test('clear() forgets the secret so no renewal is possible', () async {
      final h = Harness((_) async => tokenResponse('AT', refresh: null));
      await h.auth.signIn(
        config,
        method: AuthMethod.enterpriseApp,
        clientSecret: 'secret-value',
      );
      h.auth.clear();
      h.now = h.now.add(const Duration(hours: 2));
      await expectLater(
        h.auth.accessToken(),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.sessionExpired,
          ),
        ),
      );
      expect(h.auth.method, isNull);
      expect(h.requests, hasLength(1));
    });

    test('shares one renewal between concurrent callers', () async {
      var counter = 0;
      final h = Harness(
        (_) async =>
            tokenResponse('AT-${++counter}', refresh: null, expiresIn: 600),
      );
      await h.auth.signIn(
        config,
        method: AuthMethod.enterpriseApp,
        clientSecret: 'secret-value',
      );
      h.now = h.now.add(const Duration(hours: 1));
      final tokens = await Future.wait([
        h.auth.accessToken(),
        h.auth.accessToken(),
      ]);
      expect(tokens, ['AT-2', 'AT-2']);
      expect(h.requests, hasLength(2));
    });
  });

  group('AuthService.signIn with user name and password', () {
    String formField(http.Request request, String key) =>
        Uri.splitQueryString(request.body)[key] ?? '';

    test(
      'works with a tenant domain and the explicit delegated scopes',
      () async {
        final h = Harness((_) async => tokenResponse('AT-d'));
        await h.auth.signIn(
          const TenantConfig(
            tenantId: 'contoso.com',
            clientId: defaultPublicClientId,
          ),
          method: AuthMethod.password,
          username: 'alex@contoso.com',
          password: 'pw',
        );
        final request = h.requests.single;
        expect(request.url.path, '/contoso.com/oauth2/v2.0/token');
        expect(formField(request, 'client_id'), defaultPublicClientId);
        expect(formField(request, 'scope'), AuthService.scopes.join(' '));
        expect(h.auth.tenantId, 'contoso.com');
      },
    );

    test('the domain is rejected for the other methods', () async {
      final h = Harness((_) async => fail('no request expected'));
      await expectLater(
        h.auth.signIn(
          const TenantConfig(tenantId: 'contoso.com', clientId: clientId),
          method: AuthMethod.enterpriseApp,
          clientSecret: 'secret',
        ),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.guidsRequired,
          ),
        ),
      );
    });

    test('the refresh request keeps the sign-in scope', () async {
      final h = Harness((request) async {
        return formField(request, 'grant_type') == 'refresh_token'
            ? tokenResponse('AT-2', refresh: 'RT2')
            : tokenResponse('AT-1', expiresIn: 600);
      });
      await h.auth.signIn(
        const TenantConfig(
          tenantId: 'contoso.com',
          clientId: defaultPublicClientId,
        ),
        method: AuthMethod.password,
        username: 'alex@contoso.com',
        password: 'pw',
      );
      h.now = h.now.add(const Duration(hours: 1));
      await h.auth.accessToken();
      expect(formField(h.requests.last, 'scope'), AuthService.scopes.join(' '));
    });

    String jwt(Map<String, Object?> claims) =>
        'h.${base64Url.encode(utf8.encode(jsonEncode(claims))).replaceAll('=', '')}.s';

    test('reads the tenant GUID from the token claims', () async {
      final h = Harness(
        (_) async => http.Response(
          jsonEncode({
            'access_token': jwt({'tid': tenantB}),
            'refresh_token': 'RT',
            'expires_in': 3600,
          }),
          200,
        ),
      );
      await h.auth.signIn(
        const TenantConfig(
          tenantId: 'contoso.com',
          clientId: defaultPublicClientId,
        ),
        method: AuthMethod.password,
        username: 'alex@contoso.com',
        password: 'pw',
      );
      expect(h.auth.tenantId, tenantB);
      h.auth.clear();
      expect(h.auth.tenantId, isNull);
    });

    test('ignores a malformed tenant claim', () async {
      for (final access in [
        'not-a-jwt',
        jwt({'tid': 'not-a-guid'}),
        jwt({'other': 1}),
        'h.@@@.s',
      ]) {
        final h = Harness(
          (_) async => http.Response(
            jsonEncode({
              'access_token': access,
              'refresh_token': 'RT',
              'expires_in': 3600,
            }),
            200,
          ),
        );
        await h.auth.signIn(
          const TenantConfig(
            tenantId: 'contoso.com',
            clientId: defaultPublicClientId,
          ),
          method: AuthMethod.password,
          username: 'alex@contoso.com',
          password: 'pw',
        );
        expect(h.auth.tenantId, 'contoso.com', reason: access);
      }
    });
  });

  group('AuthService.signIn with a device code (MFA)', () {
    const domainConfig = TenantConfig(
      tenantId: 'contoso.com',
      clientId: defaultPublicClientId,
    );

    Map<String, String> form(http.Request request) =>
        Uri.splitQueryString(request.body);

    http.Response codeResponse({
      String page = 'https://microsoft.com/devicelogin',
      int interval = 5,
      int expiresIn = 900,
    }) => http.Response(
      jsonEncode({
        'device_code': 'DEVICE-123',
        'user_code': 'ABCD1234',
        'verification_uri': page,
        'expires_in': expiresIn,
        'interval': interval,
      }),
      200,
    );

    http.Response pending(String error) =>
        http.Response(jsonEncode({'error': error}), 400);

    test(
      'shows the code, polls and signs in after MFA was completed',
      () async {
        var polls = 0;
        final h = Harness((request) async {
          if (request.url.path.endsWith('/devicecode')) return codeResponse();
          // Two "pending" answers while the user completes MFA, then success.
          return ++polls < 3
              ? pending('authorization_pending')
              : tokenResponse('AT-mfa');
        });
        DeviceCodeChallenge? shown;
        await h.auth.signIn(
          domainConfig,
          method: AuthMethod.deviceCode,
          username: 'alex@contoso.com',
          onDeviceCode: (c) => shown = c,
        );
        expect(shown?.userCode, 'ABCD1234');
        expect(
          shown?.verificationUri,
          Uri.parse('https://microsoft.com/devicelogin'),
        );
        expect(h.auth.method, AuthMethod.deviceCode);
        expect(await h.auth.accessToken(), 'AT-mfa');
        expect(polls, 3);
        // No browser, no password, no secret.
        expect(h.sessionsCreated, 0);
        final start = h.requests.first;
        expect(start.url.path, '/contoso.com/oauth2/v2.0/devicecode');
        expect(form(start)['client_id'], defaultPublicClientId);
        expect(form(start)['scope'], AuthService.scopes.join(' '));
        final poll = h.requests.last;
        expect(
          form(poll)['grant_type'],
          'urn:ietf:params:oauth:grant-type:device_code',
        );
        expect(form(poll)['device_code'], 'DEVICE-123');
        expect(form(poll).containsKey('password'), isFalse);
      },
    );

    test('waits for the interval and slows down when asked to', () async {
      var polls = 0;
      final h = Harness((request) async {
        if (request.url.path.endsWith('/devicecode')) {
          return codeResponse(interval: 3);
        }
        polls++;
        if (polls == 1) return pending('slow_down');
        return polls == 2
            ? pending('authorization_pending')
            : tokenResponse('AT');
      });
      await h.auth.signIn(
        domainConfig,
        method: AuthMethod.deviceCode,
        username: 'alex@contoso.com',
      );
      expect(h.waits, [
        const Duration(seconds: 3),
        // "slow_down" adds 5 seconds to every following wait.
        const Duration(seconds: 8),
        const Duration(seconds: 8),
      ]);
    });

    test('fails when the code expires', () async {
      final h = Harness((request) async {
        if (request.url.path.endsWith('/devicecode')) {
          return codeResponse(expiresIn: 12);
        }
        return pending('authorization_pending');
      });
      await expectLater(
        h.auth.signIn(
          domainConfig,
          method: AuthMethod.deviceCode,
          username: 'alex@contoso.com',
        ),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.deviceCodeExpired,
          ),
        ),
      );
      expect(h.auth.isSignedIn, isFalse);
    });

    final endings = {
      'expired_token': MessageCode.deviceCodeExpired,
      'code_expired': MessageCode.deviceCodeExpired,
      'authorization_declined': MessageCode.deviceCodeDeclined,
    };
    endings.forEach((error, expected) {
      test('maps $error to ${expected.name}', () async {
        final h = Harness((request) async {
          return request.url.path.endsWith('/devicecode')
              ? codeResponse()
              : pending(error);
        });
        await expectLater(
          h.auth.signIn(
            domainConfig,
            method: AuthMethod.deviceCode,
            username: 'alex@contoso.com',
          ),
          throwsA(isA<AppFailure>().having((e) => e.code, 'code', expected)),
        );
      });
    });

    test('other token errors are mapped without leaking the body', () async {
      final h = Harness((request) async {
        if (request.url.path.endsWith('/devicecode')) return codeResponse();
        return http.Response(
          jsonEncode({
            'error': 'invalid_grant',
            'error_description': 'AADSTS53003: LEAK-MARKER-5 blocked.',
          }),
          400,
        );
      });
      await expectLater(
        h.auth.signIn(
          domainConfig,
          method: AuthMethod.deviceCode,
          username: 'alex@contoso.com',
        ),
        throwsA(
          isA<AppFailure>()
              .having(
                (e) => e.code,
                'code',
                MessageCode.conditionalAccessBlocked,
              )
              .having((e) => e.message, 'message', isNot(contains('LEAK'))),
        ),
      );
    });

    test('an app that is missing in the tenant is reported', () async {
      final h = Harness(
        (_) async => http.Response(
          jsonEncode({
            'error': 'unauthorized_client',
            'error_description': "AADSTS700016: Application 'x' was not found.",
          }),
          400,
        ),
      );
      await expectLater(
        h.auth.signIn(
          domainConfig,
          method: AuthMethod.deviceCode,
          username: 'alex@contoso.com',
        ),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.appNotFound,
          ),
        ),
      );
    });

    test('can be cancelled while waiting', () async {
      final cancel = SignInCancel();
      final h = Harness((request) async {
        if (request.url.path.endsWith('/devicecode')) return codeResponse();
        fail('no poll expected after cancelling');
      });
      await expectLater(
        h.auth.signIn(
          domainConfig,
          method: AuthMethod.deviceCode,
          username: 'alex@contoso.com',
          cancel: cancel,
          onDeviceCode: (_) => cancel.cancel(),
        ),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.signInDiscarded,
          ),
        ),
      );
      expect(h.auth.isSignedIn, isFalse);
    });

    test('rejects a sign-in page that is not a Microsoft HTTPS page', () async {
      for (final page in [
        'http://microsoft.com/devicelogin',
        'https://evil.example/devicelogin',
        'https://microsoft.com.evil.example/devicelogin',
        'https://user@microsoft.com/devicelogin',
        'javascript:alert(1)',
      ]) {
        final h = Harness((_) async => codeResponse(page: page));
        var shown = false;
        await expectLater(
          h.auth.signIn(
            domainConfig,
            method: AuthMethod.deviceCode,
            username: 'alex@contoso.com',
            onDeviceCode: (_) => shown = true,
          ),
          throwsA(
            isA<AppFailure>().having(
              (e) => e.code,
              'code',
              MessageCode.tokenInvalid,
            ),
          ),
          reason: page,
        );
        expect(shown, isFalse, reason: page);
      }
    });

    test('isTrustedSignInPage accepts only Microsoft HTTPS hosts', () {
      expect(
        isTrustedSignInPage(Uri.parse('https://microsoft.com/devicelogin')),
        isTrue,
      );
      // The page Microsoft really returns for the device code flow.
      expect(
        isTrustedSignInPage(Uri.parse('https://login.microsoft.com/device')),
        isTrue,
      );
      expect(
        isTrustedSignInPage(Uri.parse('https://login.microsoftonline.com/x')),
        isTrue,
      );
      expect(
        isTrustedSignInPage(Uri.parse('https://www.microsoft.com/link')),
        isTrue,
      );
      expect(
        isTrustedSignInPage(Uri.parse('https://notmicrosoft.com/x')),
        isFalse,
      );
      expect(isTrustedSignInPage(Uri.parse('http://microsoft.com/x')), isFalse);
    });

    test('needs a user name and a valid config', () async {
      final h = Harness((_) async => fail('no request expected'));
      await expectLater(
        h.auth.signIn(
          domainConfig,
          method: AuthMethod.deviceCode,
          username: ' ',
        ),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.fieldRequired,
          ),
        ),
      );
      await expectLater(
        h.auth.signIn(
          const TenantConfig(tenantId: '', clientId: defaultPublicClientId),
          method: AuthMethod.deviceCode,
          username: 'alex@contoso.com',
        ),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.guidsRequired,
          ),
        ),
      );
    });

    test(
      'renews the token with the refresh token and the same scope',
      () async {
        final h = Harness((request) async {
          final f = form(request);
          if (request.url.path.endsWith('/devicecode')) return codeResponse();
          if (f['grant_type'] == 'refresh_token') {
            return tokenResponse('AT-2', refresh: 'RT2');
          }
          return tokenResponse('AT-1', expiresIn: 600);
        });
        await h.auth.signIn(
          domainConfig,
          method: AuthMethod.deviceCode,
          username: 'alex@contoso.com',
        );
        h.now = h.now.add(const Duration(hours: 1));
        expect(await h.auth.accessToken(), 'AT-2');
        expect(form(h.requests.last)['scope'], AuthService.scopes.join(' '));
      },
    );
  });

  group('AuthMethod', () {
    test('fromName parses stored names and falls back to interactive', () {
      expect(AuthMethod.fromName('password'), AuthMethod.password);
      expect(AuthMethod.fromName('enterpriseApp'), AuthMethod.enterpriseApp);
      expect(AuthMethod.fromName('interactive'), AuthMethod.interactive);
      expect(AuthMethod.fromName(null), AuthMethod.interactive);
      expect(AuthMethod.fromName('nonsense'), AuthMethod.interactive);
    });
  });
}
