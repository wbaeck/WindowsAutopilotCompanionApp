// -----------------------------------------------------------------------------
// File:        lib/data/auth_service.dart
// Module:      Data / Authentication
// Description: Microsoft Entra sign-in for three methods: OAuth 2.0 authorization
//              code flow with PKCE (S256) in the system browser, user name and
//              password (ROPC), and client credentials for an enterprise app.
//              Tokens and secrets are kept in memory only. The browser round
//              trip is abstracted behind
//              [AuthorizationSession] so the protocol logic is unit testable:
//              * Own app registration on Android/iOS: in-app browser with a
//                custom-scheme callback.
//              * Built-in Microsoft client on Android/iOS: in-app browser
//                with a loopback listener (`http://localhost`, the redirect
//                URI of that client) that sends the browser back to the app.
//              * Windows: system browser with a 127.0.0.1 loopback listener.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English, docs,
// |         |            |                                   | injectable browser
// |         |            |                                   | session for tests.
// | 1.1.1   | 2026-10-22 | Wolfgang Bäck                     | Loopback timeout
// |         |            |                                   | raises AppFailure.
// | 1.2.0   | 2026-10-24 | Wolfgang Bäck                     | Failures carry a
// |         |            |                                   | [MessageCode] for
// |         |            |                                   | localization.
// | 1.3.0   | 2026-10-24 | Wolfgang Bäck                     | Methods: browser,
// |         |            |                                   | user name/password
// |         |            |                                   | and enterprise app
// |         |            |                                   | (client secret).
// | 1.4.0   | 2026-11-21 | Wolfgang Bäck                     | Device code flow
// |         |            |                                   | (MFA without IDs).
// | 1.5.0   | 2026-12-02 | Wolfgang Bäck                     | Code and password
// |         |            |                                   | sign-in request
// |         |            |                                   | explicit scopes.
// | 1.6.0   | 2026-12-02 | Wolfgang Bäck                     | Browser sign-in
// |         |            |                                   | with the built-in
// |         |            |                                   | client (no IDs),
// |         |            |                                   | login hint, loopback
// |         |            |                                   | on mobile.
// -----------------------------------------------------------------------------

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import '../domain/models.dart';

/// Supplies a valid Microsoft Graph access token.
abstract interface class TokenProvider {
  Future<String> accessToken();
}

/// One interactive browser round trip.
abstract interface class AuthorizationSession {
  /// Redirect URI that must be sent in the authorize and token requests.
  Uri get redirectUri;

  /// Opens [authorizeUrl] and completes with the callback URI.
  /// [expectedState] lets the session ignore unrelated callbacks.
  Future<Uri> authorize(Uri authorizeUrl, String expectedState);

  /// Releases listeners or other resources. Must be safe to call twice.
  Future<void> close();
}

/// Creates a new [AuthorizationSession] for each sign-in attempt. [config]
/// tells which client signs in; its registered redirect URI decides the kind
/// of session.
typedef AuthorizationSessionFactory =
    Future<AuthorizationSession> Function(TenantConfig config);

/// Opens a URL in the system browser. Returns false if nothing was opened.
typedef UrlLauncher = Future<bool> Function(Uri url);

/// Opens a URL in an in-app browser (Custom Tab, ASWebAuthenticationSession)
/// and completes with the custom-scheme URL that closed it.
typedef InAppBrowser = Future<String> Function(Uri url);

/// Custom URI scheme registered for Android/iOS callbacks.
const callbackScheme = 'com.carecon.autopilot.companionapp';

/// Mobile callback: `com.carecon.autopilot.companionapp://oauthredirect`.
class CustomSchemeAuthorizationSession implements AuthorizationSession {
  @override
  Uri get redirectUri => Uri.parse('$callbackScheme://oauthredirect');

  @override
  Future<Uri> authorize(Uri authorizeUrl, String expectedState) async {
    final result = Uri.parse(
      await FlutterWebAuth2.authenticate(
        url: authorizeUrl.toString(),
        callbackUrlScheme: callbackScheme,
        options: const FlutterWebAuth2Options(
          preferEphemeral: true,
          timeout: 300,
        ),
      ),
    );
    if (result.scheme != callbackScheme || result.host != 'oauthredirect') {
      throw AppFailure.of(MessageCode.invalidCallback);
    }
    return result;
  }

  @override
  Future<void> close() async {}
}

/// Loopback callback: `http://localhost:<random port><path>`.
///
/// Windows: the system browser is opened with [UrlLauncher] and the page
/// tells the user to return to the app.
///
/// Android/iOS with the built-in Microsoft client, whose only usable redirect
/// URI is `http://localhost`: the sign-in runs in the [InAppBrowser]. The
/// app stays in the foreground, so its listener receives the code; the answer
/// redirects the browser to `com.carecon.autopilot.companionapp://oauthredirect`
/// which closes it.
///
/// The listener binds to the loopback interfaces only and accepts a single
/// GET request to [path] that carries the expected `state`.
class LoopbackAuthorizationSession implements AuthorizationSession {
  LoopbackAuthorizationSession._(
    this._servers,
    this._launch,
    this._inAppBrowser,
    this._timeout,
    this._path,
  );

  /// Binds a loopback listener on a random free port.
  ///
  /// [path] is the redirect path: `/callback` for an own app registration,
  /// empty for the built-in client (registered as plain `http://localhost`).
  /// [inAppBrowser] switches to the mobile mode described above.
  static Future<LoopbackAuthorizationSession> bind({
    UrlLauncher? launch,
    InAppBrowser? inAppBrowser,
    Duration timeout = const Duration(minutes: 5),
    String path = '/callback',
  }) async {
    final ipv4 = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final servers = [ipv4];
    // Browsers may resolve "localhost" to ::1 first; listen there too.
    try {
      servers.add(
        await HttpServer.bind(InternetAddress.loopbackIPv6, ipv4.port),
      );
    } on SocketException {
      // No IPv6 loopback on this device: IPv4 alone is enough.
    }
    return LoopbackAuthorizationSession._(
      servers,
      launch ?? (url) => launchUrl(url, mode: LaunchMode.externalApplication),
      inAppBrowser,
      timeout,
      path,
    );
  }

  final List<HttpServer> _servers;
  final UrlLauncher _launch;
  final InAppBrowser? _inAppBrowser;
  final Duration _timeout;
  final String _path;
  bool _closed = false;

  @override
  Uri get redirectUri =>
      Uri.parse('http://localhost:${_servers.first.port}$_path');

  @override
  Future<Uri> authorize(Uri authorizeUrl, String expectedState) async {
    final callback = Completer<Uri>();
    final requestPath = _path.isEmpty ? '/' : _path;
    final inApp = _inAppBrowser != null;
    Future<void> handle(HttpRequest request) async {
      final valid =
          request.method == 'GET' &&
          request.uri.path == requestPath &&
          request.uri.queryParameters['state'] == expectedState;
      final response = request.response;
      if (valid && inApp) {
        // Back into the app: the in-app browser closes on this redirect.
        response
          ..statusCode = HttpStatus.found
          ..headers.set(
            HttpHeaders.locationHeader,
            '$callbackScheme://oauthredirect',
          );
      } else {
        response
          ..statusCode = valid ? HttpStatus.ok : HttpStatus.badRequest
          ..headers.contentType = ContentType.html
          ..write(
            valid
                ? '<!doctype html><html lang="en"><meta charset="utf-8">'
                      '<title>Autopilot Companion</title>'
                      '<p>Response received. Return to the app.</p></html>'
                : 'Invalid authentication callback.',
          );
      }
      // Complete before answering: the redirect closes the in-app browser,
      // which must find the code already received. Unrelated requests
      // (favicon, wrong state) are answered and ignored.
      if (valid && !callback.isCompleted) callback.complete(request.uri);
      await response.close();
    }

    final subscriptions = [
      for (final server in _servers)
        server.listen((request) => unawaited(handle(request))),
    ];
    try {
      final browser = _inAppBrowser;
      if (browser == null) {
        if (!await _launch(authorizeUrl)) {
          throw AppFailure.of(MessageCode.browserNotOpened);
        }
      } else {
        // Completes when the redirect above closed the browser; a browser
        // closed by the user throws (PlatformException) and ends the wait.
        final closed = browser(authorizeUrl);
        await closed.timeout(_timeout);
        if (!callback.isCompleted) {
          throw AppFailure.of(MessageCode.invalidCallback);
        }
      }
      return await callback.future.timeout(_timeout);
    } on TimeoutException {
      throw AppFailure.of(MessageCode.signInExpired);
    } finally {
      for (final subscription in subscriptions) {
        await subscription.cancel();
      }
    }
  }

  @override
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    for (final server in _servers) {
      await server.close(force: true);
    }
  }
}

/// Opens [url] in the in-app browser used for sign-ins on Android and iOS.
Future<String> _inAppSignInBrowser(Uri url) => FlutterWebAuth2.authenticate(
  url: url.toString(),
  callbackUrlScheme: callbackScheme,
  options: const FlutterWebAuth2Options(preferEphemeral: true, timeout: 300),
);

/// Default platform selection used by the app. The built-in Microsoft client
/// only knows the redirect URI `http://localhost` (any port), an own app
/// registration uses the URIs documented in docs/ENTRA_SETUP.md.
Future<AuthorizationSession> platformAuthorizationSession(
  TenantConfig config,
) async {
  final builtIn = config.clientId == defaultPublicClientId;
  if (Platform.isWindows) {
    return LoopbackAuthorizationSession.bind(path: builtIn ? '' : '/callback');
  }
  return builtIn
      ? LoopbackAuthorizationSession.bind(
          path: '',
          inAppBrowser: _inAppSignInBrowser,
        )
      : CustomSchemeAuthorizationSession();
}

/// Creates a PKCE S256 challenge for [verifier] (RFC 7636).
String pkceChallenge(String verifier) => base64UrlEncode(
  sha256.convert(ascii.encode(verifier)).bytes,
).replaceAll('=', '');

/// Code the user enters on the Microsoft sign-in page (device code flow).
class DeviceCodeChallenge {
  const DeviceCodeChallenge({
    required this.userCode,
    required this.verificationUri,
    required this.expiresIn,
  });

  /// Short code to type on [verificationUri], e.g. `ABCD1234`.
  final String userCode;

  /// Microsoft page where the code is entered (always a Microsoft HTTPS URL).
  final Uri verificationUri;

  /// Lifetime of the code.
  final Duration expiresIn;
}

/// Lets the UI cancel a running sign-in, e.g. the wait for a device code.
class SignInCancel {
  bool _cancelled = false;

  bool get isCancelled => _cancelled;

  void cancel() => _cancelled = true;
}

/// Hosts that may serve the device code page. Other URLs are never shown or
/// opened, even if the token service returned them.
bool isTrustedSignInPage(Uri uri) =>
    uri.scheme == 'https' &&
    uri.userInfo.isEmpty &&
    (uri.host == 'microsoft.com' ||
        uri.host.endsWith('.microsoft.com') ||
        uri.host.endsWith('.microsoftonline.com'));

/// Sign-in (browser, device code, user name and password, or enterprise app)
/// and in-memory token cache. No credential is ever written to disk here.
class AuthService implements TokenProvider {
  AuthService(
    this.client, {
    AuthorizationSessionFactory? sessionFactory,
    Random? random,
    DateTime Function()? clock,
    Future<void> Function(Duration)? delay,
  }) : _sessionFactory = sessionFactory ?? platformAuthorizationSession,
       _random = random ?? Random.secure(),
       _clock = clock ?? DateTime.now,
       _delay = delay ?? Future<void>.delayed;

  final http.Client client;
  final AuthorizationSessionFactory _sessionFactory;
  final Random _random;
  final DateTime Function() _clock;
  final Future<void> Function(Duration) _delay;

  TenantConfig? _config;
  AuthMethod? _method;
  String? _tenantId;
  // Scope used at sign-in; the refresh request must ask for the same one.
  String? _scope;
  String? _accessToken;
  String? _refreshToken;
  // Kept in memory only: client credentials have no refresh token, so the
  // secret is needed to renew the app-only token.
  String? _clientSecret;
  DateTime? _expires;
  Future<String>? _refreshing;

  /// Incremented by [clear]; late results of older sessions are discarded.
  int _generation = 0;

  /// Delegated scopes. See docs/ENTRA_SETUP.md for the rationale.
  static const scopes = [
    'openid',
    'profile',
    'offline_access',
    'User.Read',
    'User.ReadBasic.All',
    'DeviceManagementServiceConfig.ReadWrite.All',
    'DeviceManagementManagedDevices.Read.All',
    'Device.Read.All',
  ];

  /// Extra delegated scopes of the browser sign-in for adding new devices to
  /// groups (search groups, add members). They need admin consent.
  static const groupScopes = ['Group.Read.All', 'GroupMember.ReadWrite.All'];

  /// Whether the user sign-ins also ask for [groupScopes]. Set from the
  /// settings before every sign-in.
  bool requestGroupAccess = false;

  String get _scopeString =>
      [...scopes, if (requestGroupAccess) ...groupScopes].join(' ');

  /// Scope of the app-only (client credentials) token: all application
  /// permissions that were granted to the enterprise app.
  static const applicationScope = 'https://graph.microsoft.com/.default';

  /// True while a token (or refresh token) for a signed-in user is held.
  bool get isSignedIn => _config != null && _accessToken != null;

  /// Method of the current session, or `null` when signed out.
  AuthMethod? get method => _method;

  /// Tenant ID (GUID) of the current session when the token carries it,
  /// otherwise the tenant the user signed in to (possibly a domain name).
  String? get tenantId => _tenantId ?? _config?.tenantId;

  String _randomString() => base64UrlEncode(
    List.generate(32, (_) => _random.nextInt(256)),
  ).replaceAll('=', '');

  /// Signs in to [config] with the given [method].
  ///
  /// [username] and [password] are required for [AuthMethod.password],
  /// [username] for [AuthMethod.deviceCode] (it selects the tenant, the user
  /// signs in on the Microsoft page); for [AuthMethod.interactive] it is
  /// optional and prefills the Microsoft page. [clientSecret] for
  /// [AuthMethod.enterpriseApp]. For [AuthMethod.deviceCode], [onDeviceCode]
  /// receives the code to show and [cancel] aborts the wait.
  Future<void> signIn(
    TenantConfig config, {
    AuthMethod method = AuthMethod.interactive,
    String? username,
    String? password,
    String? clientSecret,
    void Function(DeviceCodeChallenge challenge)? onDeviceCode,
    SignInCancel? cancel,
  }) async {
    if (!config.isValidFor(method)) {
      throw AppFailure.of(MessageCode.guidsRequired);
    }
    final user = username?.trim() ?? '';
    final secret = clientSecret ?? '';
    final passphrase = password ?? '';
    if (method == AuthMethod.password && (user.isEmpty || passphrase.isEmpty)) {
      throw AppFailure.of(MessageCode.fieldRequired);
    }
    if (method == AuthMethod.deviceCode && user.isEmpty) {
      throw AppFailure.of(MessageCode.fieldRequired);
    }
    if (method == AuthMethod.enterpriseApp && secret.trim().isEmpty) {
      throw AppFailure.of(MessageCode.fieldRequired);
    }
    clear();
    final generation = _generation;
    // Explicit scopes rather than `.default`: the built-in public client has
    // no Intune permissions consented in a fresh tenant, and naming them lets
    // Microsoft ask for consent on the sign-in page.
    final scope = method == AuthMethod.enterpriseApp
        ? applicationScope
        : _scopeString;
    try {
      final token = switch (method) {
        AuthMethod.interactive => await _interactiveToken(config, user),
        AuthMethod.deviceCode => await _deviceCodeToken(
          config,
          scope,
          onDeviceCode,
          cancel,
        ),
        AuthMethod.password => await _tokenRequest(config, {
          'grant_type': 'password',
          'username': user,
          'password': passphrase,
        }, scope: scope),
        AuthMethod.enterpriseApp => await _clientCredentialsToken(
          config,
          secret,
        ),
      };
      if (generation != _generation) {
        throw AppFailure.of(MessageCode.signInDiscarded);
      }
      _config = config;
      _method = method;
      _scope = scope;
      _clientSecret = method == AuthMethod.enterpriseApp ? secret : null;
      _accept(token);
    } on PlatformException catch (error) {
      throw AppFailure.of(MessageCode.signInCancelled, [error.code]);
    } on SocketException {
      throw AppFailure.of(MessageCode.signInNoNetwork);
    } on http.ClientException {
      throw AppFailure.of(MessageCode.signInUnreachable);
    } on TimeoutException {
      throw AppFailure.of(MessageCode.signInTimeout);
    }
  }

  /// Device code flow (RFC 8628): requests a code, hands it to the UI and
  /// polls the token endpoint until the user finished the sign-in, including
  /// MFA, on the Microsoft page.
  Future<Map<String, dynamic>> _deviceCodeToken(
    TenantConfig config,
    String scope,
    void Function(DeviceCodeChallenge challenge)? onDeviceCode,
    SignInCancel? cancel,
  ) async {
    final base = '/${config.tenantId}/oauth2/v2.0';
    final start = await client
        .post(
          Uri.https('login.microsoftonline.com', '$base/devicecode'),
          body: {'client_id': config.clientId, 'scope': scope},
        )
        .timeout(const Duration(seconds: 40));
    if (start.statusCode != 200) throw _tokenFailure(start);
    final data = jsonDecode(start.body);
    if (data is! Map<String, dynamic>) {
      throw AppFailure.of(MessageCode.tokenInvalid);
    }
    final deviceCode = data['device_code'];
    final userCode = data['user_code'];
    final page = Uri.tryParse('${data['verification_uri']}');
    final lifetime = data['expires_in'];
    if (deviceCode is! String ||
        userCode is! String ||
        page == null ||
        !isTrustedSignInPage(page) ||
        lifetime is! num) {
      throw AppFailure.of(MessageCode.tokenInvalid);
    }
    var interval = data['interval'] is num
        ? (data['interval'] as num).toInt().clamp(1, 30)
        : 5;
    final deadline = _clock().add(Duration(seconds: lifetime.toInt()));
    onDeviceCode?.call(
      DeviceCodeChallenge(
        userCode: userCode,
        verificationUri: page,
        expiresIn: Duration(seconds: lifetime.toInt()),
      ),
    );
    while (true) {
      await _delay(Duration(seconds: interval));
      if (cancel?.isCancelled ?? false) {
        throw AppFailure.of(MessageCode.signInDiscarded);
      }
      if (!_clock().isBefore(deadline)) {
        throw AppFailure.of(MessageCode.deviceCodeExpired);
      }
      final poll = await client
          .post(
            Uri.https('login.microsoftonline.com', '$base/token'),
            body: {
              'grant_type': 'urn:ietf:params:oauth:grant-type:device_code',
              'client_id': config.clientId,
              'device_code': deviceCode,
            },
          )
          .timeout(const Duration(seconds: 40));
      if (poll.statusCode == 200) {
        final decoded = jsonDecode(poll.body);
        if (decoded is! Map<String, dynamic>) {
          throw AppFailure.of(MessageCode.tokenInvalid);
        }
        return decoded;
      }
      switch (_errorField(poll)) {
        case 'authorization_pending':
          continue;
        case 'slow_down':
          interval += 5;
        case 'authorization_declined':
          throw AppFailure.of(MessageCode.deviceCodeDeclined);
        case 'expired_token' || 'code_expired':
          throw AppFailure.of(MessageCode.deviceCodeExpired);
        default:
          throw _tokenFailure(poll);
      }
    }
  }

  /// The OAuth `error` value of a failed token response, or an empty string.
  static String _errorField(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);
      return decoded is Map ? '${decoded['error']}' : '';
    } on FormatException {
      return '';
    }
  }

  /// Authorization code flow with PKCE in the browser. [loginHint] (the user
  /// name, may be empty) prefills the Microsoft sign-in page.
  Future<Map<String, dynamic>> _interactiveToken(
    TenantConfig config,
    String loginHint,
  ) async {
    final state = _randomString();
    final verifier = _randomString();
    AuthorizationSession? session;
    try {
      session = await _sessionFactory(config);
      final redirect = session.redirectUri.toString();
      final authorize = Uri.https(
        'login.microsoftonline.com',
        '/${config.tenantId}/oauth2/v2.0/authorize',
        {
          'client_id': config.clientId,
          'response_type': 'code',
          'redirect_uri': redirect,
          'response_mode': 'query',
          'scope': _scopeString,
          'state': state,
          'code_challenge': pkceChallenge(verifier),
          'code_challenge_method': 'S256',
          'prompt': 'select_account',
          if (loginHint.isNotEmpty) 'login_hint': loginHint,
        },
      );
      final callback = await session.authorize(authorize, state);
      final query = callback.queryParameters;
      if (query['state'] != state) {
        throw AppFailure.of(MessageCode.signInUnmatched);
      }
      if (query.containsKey('error')) {
        throw AppFailure.of(MessageCode.signInRejected, [query['error']]);
      }
      final code = query['code'];
      if (code == null || code.isEmpty) {
        throw AppFailure.of(MessageCode.noAuthCode);
      }
      return await _tokenRequest(config, {
        'grant_type': 'authorization_code',
        'code': code,
        'redirect_uri': redirect,
        'code_verifier': verifier,
      });
    } finally {
      await session?.close();
    }
  }

  /// App-only token of an enterprise app registration (client credentials).
  Future<Map<String, dynamic>> _clientCredentialsToken(
    TenantConfig config,
    String secret,
  ) => _tokenRequest(config, {
    'grant_type': 'client_credentials',
    'client_secret': secret,
  }, scope: applicationScope);

  /// Maps a failed token response to a [MessageCode]. Only the numeric
  /// `AADSTS` error code is read; the response body is never shown or kept.
  static AppFailure _tokenFailure(http.Response response) {
    var aadsts = '';
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map) {
        aadsts =
            RegExp(
              r'AADSTS(\d+)',
            ).firstMatch('${decoded['error_description']}')?.group(1) ??
            '';
      }
    } on FormatException {
      // Not JSON: fall through to the generic message.
    }
    final code = switch (aadsts) {
      '50126' || '50034' => MessageCode.invalidCredentials,
      '50076' || '50079' || '50074' || '50158' => MessageCode.mfaRequired,
      '53000' ||
      '53001' ||
      '53003' ||
      '530032' => MessageCode.conditionalAccessBlocked,
      '65001' => MessageCode.consentRequired,
      '7000215' => MessageCode.clientSecretInvalid,
      '7000222' => MessageCode.clientSecretExpired,
      '700016' => MessageCode.appNotFound,
      '90002' || '900023' => MessageCode.tenantNotFound,
      '7000218' => MessageCode.publicClientFlowDisabled,
      _ => null,
    };
    return code == null
        ? AppFailure.of(MessageCode.tokenRequestFailed, [response.statusCode])
        : AppFailure.of(code);
  }

  Future<Map<String, dynamic>> _tokenRequest(
    TenantConfig config,
    Map<String, String> values, {
    String? scope,
  }) async {
    final response = await client
        .post(
          Uri.https(
            'login.microsoftonline.com',
            '/${config.tenantId}/oauth2/v2.0/token',
          ),
          body: {
            'client_id': config.clientId,
            'scope': scope ?? _scopeString,
            ...values,
          },
        )
        .timeout(const Duration(seconds: 40));
    if (response.statusCode != 200) {
      // Token endpoint bodies may contain sensitive data; never surface them.
      throw _tokenFailure(response);
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw AppFailure.of(MessageCode.tokenInvalid);
    }
    return decoded;
  }

  /// Reads the `tid` (tenant ID) claim of a JWT. The token is not validated:
  /// the value is only used to compare scanned codes with the active tenant.
  static String? _tenantFromJwt(Object? jwt) {
    if (jwt is! String) return null;
    final parts = jwt.split('.');
    if (parts.length != 3) return null;
    try {
      final claims = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );
      final tid = claims is Map ? claims['tid'] : null;
      return tid is String && guidPattern.hasMatch(tid) ? tid : null;
    } on FormatException {
      return null;
    }
  }

  void _accept(Map<String, dynamic> token) {
    final access = token['access_token'];
    final seconds = token['expires_in'];
    if (access is! String || access.isEmpty || seconds is! num) {
      throw AppFailure.of(MessageCode.tokenIncomplete);
    }
    _accessToken = access;
    _refreshToken = token['refresh_token'] as String? ?? _refreshToken;
    _tenantId =
        _tenantFromJwt(token['id_token']) ??
        _tenantFromJwt(access) ??
        _tenantId;
    // Renew 90 seconds early to avoid using a token that expires in flight.
    _expires = _clock().add(Duration(seconds: seconds.toInt() - 90));
  }

  /// Returns the cached token or refreshes it. Concurrent callers share one
  /// refresh request.
  @override
  Future<String> accessToken() async {
    if (_accessToken != null && _clock().isBefore(_expires!)) {
      return _accessToken!;
    }
    if (_refreshing != null) return _refreshing!;
    final config = _config;
    final refresh = _refreshToken;
    final secret = _clientSecret;
    final appOnly = _method == AuthMethod.enterpriseApp;
    if (config == null || (appOnly ? secret == null : refresh == null)) {
      throw AppFailure.of(MessageCode.sessionExpired);
    }
    final generation = _generation;
    Future<String> refreshToken() async {
      try {
        final token = appOnly
            ? await _clientCredentialsToken(config, secret!)
            : await _tokenRequest(config, {
                'grant_type': 'refresh_token',
                'refresh_token': refresh!,
              }, scope: _scope);
        if (generation != _generation) {
          throw AppFailure.of(MessageCode.sessionEnded);
        }
        _accept(token);
        return _accessToken!;
      } on SocketException {
        throw AppFailure.of(MessageCode.renewNoNetwork);
      } on http.ClientException {
        throw AppFailure.of(MessageCode.renewUnreachable);
      } on TimeoutException {
        throw AppFailure.of(MessageCode.renewTimeout);
      }
    }

    _refreshing = refreshToken();
    try {
      return await _refreshing!;
    } finally {
      _refreshing = null;
    }
  }

  /// Discards all tokens and the in-memory secret. Does not sign out of
  /// Windows or the browser.
  void clear() {
    _generation++;
    _config = null;
    _method = null;
    _tenantId = null;
    _scope = null;
    _accessToken = null;
    _refreshToken = null;
    _clientSecret = null;
    _expires = null;
  }
}
