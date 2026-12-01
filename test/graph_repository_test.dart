// -----------------------------------------------------------------------------
// File:        test/graph_repository_test.dart
// Module:      Tests / Data / Microsoft Graph
// Description: Unit tests for lib/data/graph_repository.dart using MockClient.
//              Covers URI building, OData escaping, the bearer-token allow
//              list, status mapping, every repository method, pagination,
//              pre-provisioning gaps (missing Intune/Entra records) and the
//              rule that invalid input never reaches Graph.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English, groups per
// |         |            |                                   | function, more cases.
// -----------------------------------------------------------------------------

import 'dart:convert';
import 'dart:io';

import 'package:autopilot_companion/data/graph_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/test_support.dart';

const id = tenantA;
const device = AutopilotDevice(id: id, serial: 'PF123');
const autopilotPath = '/v1.0/deviceManagement/windowsAutopilotDeviceIdentities';

/// Repository whose MockClient must never be called.
GraphRepository offlineRepo([FakeTokens? tokens]) => GraphRepository(
  MockClient((_) async => fail('Request must not reach Graph')),
  tokens ?? FakeTokens(),
);

/// Repository answering every request with [handler].
GraphRepository repoWith(
  Future<http.Response> Function(http.Request) handler,
) => GraphRepository(MockClient(handler), FakeTokens());

void main() {
  group('GraphRepository.uri', () {
    test('builds Graph v1.0 HTTPS URIs with encoded query', () {
      final uri = GraphRepository.uri('users', {r'$filter': "a eq 'b c'"});
      expect(uri.scheme, 'https');
      expect(uri.host, 'graph.microsoft.com');
      expect(uri.path, '/v1.0/users');
      expect(uri.queryParameters[r'$filter'], "a eq 'b c'");
    });
    test('works without query parameters', () {
      expect(
        GraphRepository.uri('me').toString(),
        'https://graph.microsoft.com/v1.0/me',
      );
    });
  });

  group('GraphRepository.escape', () {
    test('doubles single quotes', () {
      expect(GraphRepository.escape("O'Brien"), "O''Brien");
      expect(GraphRepository.escape("''"), "''''");
    });
    test('leaves other characters untouched', () {
      expect(GraphRepository.escape('a&b=c'), 'a&b=c');
    });
  });

  group('GraphRepository.isTrustedEndpoint', () {
    test('accepts Graph v1.0 over HTTPS', () {
      expect(
        GraphRepository.isTrustedEndpoint(
          Uri.parse('https://graph.microsoft.com/v1.0/devices?\$skiptoken=1'),
        ),
        isTrue,
      );
    });
    for (final uri in [
      'https://untrusted.invalid/v1.0/devices',
      'http://graph.microsoft.com/v1.0/devices',
      'https://graph.microsoft.com:444/v1.0/devices',
      'https://other@graph.microsoft.com/v1.0/devices',
      'https://graph.microsoft.com/beta/devices',
      'https://graph.microsoft.com.evil.invalid/v1.0/devices',
    ]) {
      test('rejects $uri', () {
        expect(GraphRepository.isTrustedEndpoint(Uri.parse(uri)), isFalse);
      });
    }
  });

  group('GraphRepository.describeStatus', () {
    test('maps well-known statuses to actionable text', () {
      expect(GraphRepository.describeStatus(401), contains('sign in'));
      expect(GraphRepository.describeStatus(403), contains('Permission'));
      expect(GraphRepository.describeStatus(404), contains('not found'));
      expect(GraphRepository.describeStatus(409), contains('Conflict'));
    });
    test('includes Retry-After for 429', () {
      expect(
        GraphRepository.describeStatus(429, retryAfter: '30'),
        contains('30'),
      );
      expect(GraphRepository.describeStatus(429), contains('a few'));
    });
    test('has a generic fallback', () {
      expect(GraphRepository.describeStatus(500), contains('rejected'));
    });
  });

  group('GraphRepository.profile', () {
    test('selects only display name and UPN with a bearer token', () async {
      final repo = repoWith((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/v1.0/me');
        expect(
          request.url.queryParameters[r'$select'],
          'displayName,userPrincipalName',
        );
        expect(request.headers['Authorization'], startsWith('Bearer '));
        expect(request.headers['Authorization'], endsWith('test-token'));
        return http.Response('{"displayName":"Alex"}', 200);
      });
      expect((await repo.profile())['displayName'], 'Alex');
    });
  });

  group('GraphRepository.devices', () {
    test('escapes OData, encodes the URI and returns the next link', () async {
      final repo = repoWith((request) async {
        expect(request.url.path, autopilotPath);
        expect(request.url.queryParameters[r'$top'], '25');
        expect(
          request.url.queryParameters[r'$filter'],
          "contains(serialNumber,'a''b&c')",
        );
        return http.Response(
          jsonEncode({
            'value': [
              {'id': id, 'serialNumber': 'PF123'},
            ],
            '@odata.nextLink':
                'https://graph.microsoft.com$autopilotPath?skiptoken=2',
          }),
          200,
        );
      });
      final result = await repo.devices(serial: "  a'b&c ");
      expect(result.devices.single.serial, 'PF123');
      expect(result.nextLink!.queryParameters['skiptoken'], '2');
    });
    test('omits the filter for an empty search', () async {
      final repo = repoWith((request) async {
        expect(request.url.queryParameters.containsKey(r'$filter'), isFalse);
        return http.Response('{"value":[]}', 200);
      });
      final result = await repo.devices();
      expect(result.devices, isEmpty);
      expect(result.nextLink, isNull);
    });
    test('follows a trusted next link unchanged', () async {
      final next = Uri.parse(
        'https://graph.microsoft.com$autopilotPath?skiptoken=2',
      );
      final repo = repoWith((request) async {
        expect(request.url, next);
        return http.Response('{"value":[]}', 200);
      });
      await repo.devices(nextLink: next);
    });
    test('never sends the token to an untrusted next link', () async {
      final tokens = FakeTokens();
      await expectLater(
        offlineRepo(tokens).devices(
          nextLink: Uri.parse('https://untrusted.invalid/v1.0/devices'),
        ),
        throwsA(isA<AppFailure>()),
      );
      expect(tokens.calls, 0);
    });
  });

  group('GraphRepository.device', () {
    test('loads one device by ID', () async {
      final repo = repoWith((request) async {
        expect(request.url.path, '$autopilotPath/$id');
        return http.Response('{"id":"$id","serialNumber":"PF9"}', 200);
      });
      expect((await repo.device(id)).serial, 'PF9');
    });
    test('rejects path traversal before any request', () async {
      await expectLater(
        offlineRepo().device('../users'),
        throwsA(isA<AppFailure>()),
      );
    });
  });

  group('GraphRepository.contextFor', () {
    test('skips missing pre-provisioning relationships', () async {
      for (final missing in ['', '00000000-0000-0000-0000-000000000000']) {
        final result = await offlineRepo().contextFor(
          AutopilotDevice(
            id: id,
            serial: 'PF',
            managedDeviceId: missing,
            entraDeviceId: missing,
          ),
        );
        expect(result.intune, isNull);
        expect(result.entra, isNull);
      }
    });
    test('distinguishes Intune ID and Entra deviceId', () async {
      final paths = <String>[];
      final repo = repoWith((request) async {
        paths.add(request.url.path);
        if (request.url.path.contains('managedDevices/')) {
          return http.Response('{"deviceName":"CC-LIVE"}', 200);
        }
        expect(request.url.queryParameters[r'$filter'], "deviceId eq '$id'");
        return http.Response(
          '{"value":[{"id":"different-object-id","deviceId":"$id"}]}',
          200,
        );
      });
      final result = await repo.contextFor(
        const AutopilotDevice(
          id: id,
          serial: 'PF',
          managedDeviceId: id,
          entraDeviceId: id,
        ),
      );
      expect(result.intune!['deviceName'], 'CC-LIVE');
      expect(result.entra!['id'], 'different-object-id');
      expect(paths, [
        '/v1.0/deviceManagement/managedDevices/$id',
        '/v1.0/devices',
      ]);
    });
    test(
      'treats a deleted Intune record (404) and empty Entra list as null',
      () async {
        final repo = repoWith(
          (request) async => request.url.path.contains('managedDevices/')
              ? http.Response('', 404)
              : http.Response('{"value":[]}', 200),
        );
        final result = await repo.contextFor(
          const AutopilotDevice(
            id: id,
            serial: 'PF',
            managedDeviceId: id,
            entraDeviceId: id,
          ),
        );
        expect(result.intune, isNull);
        expect(result.entra, isNull);
      },
    );
  });

  group('GraphRepository.users', () {
    test('requires at least two characters', () async {
      await expectLater(offlineRepo().users(' a '), throwsA(isA<AppFailure>()));
    });
    test('uses an escaped prefix filter and maps users', () async {
      final repo = repoWith((request) async {
        expect(request.url.path, '/v1.0/users');
        expect(request.url.queryParameters[r'$top'], '25');
        expect(
          request.url.queryParameters[r'$filter'],
          "startswith(displayName,'o''b') or startswith(userPrincipalName,'o''b')",
        );
        return http.Response(
          '{"value":[{"id":"$id","displayName":"O B","userPrincipalName":"ob@x.invalid"}]}',
          200,
        );
      });
      final users = await repo.users("o'b");
      expect(users.single.upn, 'ob@x.invalid');
    });
  });

  group('GraphRepository.update', () {
    test('sends only supported properties; serial is never sent', () async {
      final repo = repoWith((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, '$autopilotPath/$id/updateDeviceProperties');
        expect(jsonDecode(request.body), {
          'displayName': 'CC-042',
          'groupTag': 'ZRH',
        });
        expect(request.body, isNot(contains('PF123')));
        return http.Response('', 204);
      });
      await repo.update(device, ' CC-042 ', ' ZRH ');
    });
    test('invalid name or tag never reaches Graph', () async {
      await expectLater(
        offlineRepo().update(device, '1234', ''),
        throwsA(isA<AppFailure>()),
      );
      await expectLater(
        offlineRepo().update(device, 'CC-1', 'x' * 129),
        throwsA(isA<AppFailure>()),
      );
    });
    for (final status in [401, 403, 404, 409, 429, 500]) {
      test('HTTP $status is surfaced once without the raw body', () async {
        var requests = 0;
        final repo = repoWith((_) async {
          requests++;
          return http.Response(
            'sensitive server body',
            status,
            headers: {'request-id': 'req-1', 'retry-after': '30'},
          );
        });
        await expectLater(
          repo.update(device, 'CC-1', ''),
          throwsA(
            isA<AppFailure>()
                .having((e) => e.message, 'status', contains('$status'))
                .having((e) => e.message, 'request id', contains('req-1'))
                .having((e) => e.message, 'body', isNot(contains('sensitive'))),
          ),
        );
        expect(requests, 1, reason: 'mutations are never retried');
      });
    }
  });

  group('GraphRepository.assign', () {
    test('assign and unassign use the dedicated actions', () async {
      final paths = <String>[];
      final repo = repoWith((request) async {
        paths.add(request.url.path);
        if (paths.length == 1) {
          expect(jsonDecode(request.body), {
            'userPrincipalName': 'alex@example.invalid',
            'addressableUserName': 'Alex',
          });
        } else {
          expect(jsonDecode(request.body), isEmpty);
        }
        return http.Response('', 204);
      });
      await repo.assign(
        device,
        const DirectoryUser(id: id, name: 'Alex', upn: 'alex@example.invalid'),
      );
      await repo.assign(device, null);
      expect(paths, [
        '$autopilotPath/$id/assignUserToDevice',
        '$autopilotPath/$id/unassignUserFromDevice',
      ]);
    });
  });

  group('GraphRepository transport errors', () {
    test('ClientException becomes AppFailure', () async {
      final repo = repoWith((_) async => throw http.ClientException('offline'));
      await expectLater(repo.devices(), throwsA(isA<AppFailure>()));
    });
    test('SocketException becomes AppFailure', () async {
      final repo = repoWith(
        (_) async => throw const SocketException('offline'),
      );
      await expectLater(
        repo.devices(),
        throwsA(
          isA<AppFailure>().having((e) => e.message, 'm', contains('network')),
        ),
      );
    });
    test('invalid JSON becomes AppFailure', () async {
      final repo = repoWith((_) async => http.Response('{not json', 200));
      await expectLater(repo.profile(), throwsA(isA<AppFailure>()));
    });
    test('a JSON array instead of an object becomes AppFailure', () async {
      final repo = repoWith((_) async => http.Response('[]', 200));
      await expectLater(repo.profile(), throwsA(isA<AppFailure>()));
    });
  });
}
