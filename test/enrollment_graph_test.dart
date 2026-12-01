// -----------------------------------------------------------------------------
// File:        test/enrollment_graph_test.dart
// Module:      Tests / Data / Microsoft Graph
// Description: Unit tests for the enrollment methods of GraphRepository:
//              importing a hardware hash, reading and deleting the import,
//              the Autopilot sync, group search and adding a device to a
//              group. Uses MockClient; nothing reaches a network.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'dart:convert';

import 'package:autopilot_companion/data/graph_repository.dart';
import 'package:autopilot_companion/domain/hardware_hash.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/test_support.dart';

const _imports =
    '/v1.0/deviceManagement/importedWindowsAutopilotDeviceIdentities';
const _hash = 'T0EAAAABQUJDREVGR0hJSktM';

final _record = HardwareHashRecord.validated(
  serial: 'PF4X81',
  hardwareHash: _hash,
);

GraphRepository _repoWith(
  Future<http.Response> Function(http.Request) handler,
) => GraphRepository(MockClient(handler), FakeTokens());

GraphRepository _offline() => GraphRepository(
  MockClient((_) async => fail('Request must not reach Graph')),
  FakeTokens(),
);

AutopilotDevice _deviceWithEntra([String entra = tenantB]) =>
    AutopilotDevice(id: tenantA, serial: 'PF4X81', entraDeviceId: entra);

http.Response _json(Object body, [int status = 200]) =>
    http.Response(jsonEncode(body), status);

void main() {
  group('importHardwareHash', () {
    test('posts the hash, serial number and group tag', () async {
      final repo = _repoWith((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, _imports);
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        expect(body['serialNumber'], 'PF4X81');
        expect(body['hardwareIdentifier'], _hash);
        expect(body['groupTag'], 'Kiosk');
        expect(body.containsKey('productKey'), isFalse);
        expect(body['state']['deviceImportStatus'], 'pending');
        return _json({'id': tenantA}, 201);
      });
      expect(
        await repo.importHardwareHash(_record, groupTag: ' Kiosk '),
        tenantA,
      );
    });

    test('an invalid group tag never reaches Graph', () async {
      await expectLater(
        _offline().importHardwareHash(_record, groupTag: 'x' * 129),
        throwsA(isA<AppFailure>()),
      );
    });

    test('a response without an ID is rejected', () async {
      final repo = _repoWith((_) async => http.Response('{}', 201));
      await expectLater(
        repo.importHardwareHash(_record),
        throwsA(isA<AppFailure>()),
      );
    });

    test('is sent once and never retried', () async {
      var requests = 0;
      final repo = _repoWith((_) async {
        requests++;
        return http.Response('', 500);
      });
      await expectLater(
        repo.importHardwareHash(_record),
        throwsA(isA<AppFailure>()),
      );
      expect(requests, 1);
    });
  });

  group('importState', () {
    test('maps status and registration ID', () async {
      final repo = _repoWith((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '$_imports/$tenantA');
        return _json({
          'id': tenantA,
          'state': {
            'deviceImportStatus': 'complete',
            'deviceRegistrationId': tenantB,
            'deviceErrorCode': 0,
            'deviceErrorName': '',
          },
        });
      });
      final state = await repo.importState(tenantA);
      expect(state.status, ImportStatus.complete);
      expect(state.status.inProgress, isFalse);
      expect(state.registrationId, tenantB);
    });

    test('errors carry the code and name', () async {
      final repo = _repoWith(
        (_) async => _json({
          'state': {
            'deviceImportStatus': 'error',
            'deviceErrorCode': 806,
            'deviceErrorName': 'ZtdDeviceAlreadyAssigned',
          },
        }),
      );
      final state = await repo.importState(tenantA);
      expect(state.status, ImportStatus.error);
      expect(state.errorCode, 806);
      expect(state.errorName, 'ZtdDeviceAlreadyAssigned');
    });

    test('unknown and pending statuses are in progress', () {
      expect(ImportStatus.fromName('pending').inProgress, isTrue);
      expect(ImportStatus.fromName('partial').inProgress, isTrue);
      expect(ImportStatus.fromName('nonsense'), ImportStatus.unknown);
      expect(ImportStatus.unknown.inProgress, isTrue);
    });

    test('an invalid import ID never reaches Graph', () async {
      await expectLater(
        _offline().importState('../x'),
        throwsA(isA<AppFailure>()),
      );
    });
  });

  group('removeImport and syncAutopilot', () {
    test('deletes the import record and tolerates 404', () async {
      final repo = _repoWith((request) async {
        expect(request.method, 'DELETE');
        expect(request.url.path, '$_imports/$tenantA');
        return http.Response('', 404);
      });
      await repo.removeImport(tenantA);
    });

    test('asks Intune to sync with the Autopilot service', () async {
      final repo = _repoWith((request) async {
        expect(request.method, 'POST');
        expect(
          request.url.path,
          '/v1.0/deviceManagement/windowsAutopilotSettings/sync',
        );
        return http.Response('', 204);
      });
      await repo.syncAutopilot();
    });
  });

  group('groups', () {
    test('requires two characters', () async {
      await expectLater(_offline().groups(' a '), throwsA(isA<AppFailure>()));
    });

    test('uses an escaped prefix filter and hides dynamic groups', () async {
      final repo = _repoWith((request) async {
        expect(request.url.path, '/v1.0/groups');
        expect(request.url.queryParameters[r'$top'], '25');
        expect(
          request.url.queryParameters[r'$filter'],
          "startswith(displayName,'Kiosk''s')",
        );
        return _json({
          'value': [
            {
              'id': tenantA,
              'displayName': 'Kiosk static',
              'securityEnabled': true,
              'groupTypes': <String>[],
            },
            {
              'id': tenantB,
              'displayName': 'Kiosk dynamic',
              'securityEnabled': true,
              'groupTypes': ['DynamicMembership'],
            },
            {
              'id': clientId,
              'displayName': 'Kiosk team',
              'securityEnabled': false,
              'groupTypes': ['Unified'],
            },
          ],
        });
      });
      final groups = await repo.groups("Kiosk's");
      expect(groups.map((g) => g.name), ['Kiosk static']);
    });
  });

  group('addToGroup', () {
    const group = DirectoryGroup(id: tenantA, name: 'Kiosk');
    final lookup = _json({
      'value': [
        {'id': clientId},
      ],
    });

    test('looks up the directory object and adds it as member', () async {
      final calls = <String>[];
      final repo = _repoWith((request) async {
        calls.add('${request.method} ${request.url.path}');
        if (request.url.path == '/v1.0/devices') {
          expect(
            request.url.queryParameters[r'$filter'],
            "deviceId eq '$tenantB'",
          );
          return lookup;
        }
        expect(jsonDecode(request.body), {
          '@odata.id':
              'https://graph.microsoft.com/v1.0/directoryObjects/$clientId',
        });
        return http.Response('', 204);
      });
      await repo.addToGroup(_deviceWithEntra(), group);
      expect(calls, [
        'GET /v1.0/devices',
        'POST /v1.0/groups/$tenantA/members/\$ref',
      ]);
    });

    test('a device that already is a member is not an error', () async {
      final repo = _repoWith((request) async {
        if (request.url.path == '/v1.0/devices') return lookup;
        if (request.method == 'POST') return http.Response('', 400);
        return lookup;
      });
      await repo.addToGroup(_deviceWithEntra(), group);
    });

    test('a rejected request that is not a duplicate is reported', () async {
      final repo = _repoWith((request) async {
        if (request.url.path == '/v1.0/devices') return lookup;
        if (request.method == 'POST') return http.Response('', 400);
        return _json({'value': <Object>[]});
      });
      await expectLater(
        repo.addToGroup(_deviceWithEntra(), group),
        throwsA(isA<AppFailure>()),
      );
    });

    test('a device without Entra object cannot be added', () async {
      await expectLater(
        _offline().addToGroup(_deviceWithEntra(''), group),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.enrollEntraObjectMissing,
          ),
        ),
      );
    });

    test('an unknown Entra object is reported', () async {
      final repo = _repoWith((_) async => _json({'value': <Object>[]}));
      await expectLater(
        repo.addToGroup(_deviceWithEntra(), group),
        throwsA(isA<AppFailure>()),
      );
    });
  });
}
