// -----------------------------------------------------------------------------
// File:        test/demo_repository_test.dart
// Module:      Tests / Data / Demo
// Description: Unit tests for lib/data/demo_repository.dart: fictitious data,
//              case-insensitive search, lookups, validation parity with the
//              Graph repository, user search and in-memory assignment.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-22 | Wolfgang Bäck                     | Initial version.
// -----------------------------------------------------------------------------

import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';

const first = '11111111-1111-4111-8111-111111111111';
const second = '22222222-2222-4222-8222-222222222222';

void main() {
  late DemoRepository repo;
  setUp(() => repo = DemoRepository());

  group('DemoRepository.profile', () {
    test('identifies itself as demo with a reserved domain', () async {
      final profile = await repo.profile();
      expect(profile['displayName'], 'Demo Workspace');
      expect(profile['userPrincipalName'], endsWith('.invalid'));
    });
  });

  group('DemoRepository.devices', () {
    test('returns two fictitious devices without paging', () async {
      final page = await repo.devices();
      expect(page.devices.map((d) => d.name), ['CC-ZRH-042', 'CC-BRN-018']);
      expect(page.nextLink, isNull);
    });
    test('filters by serial number case-insensitively', () async {
      final page = await repo.devices(serial: 'demo-8cg');
      expect(page.devices.single.name, 'CC-BRN-018');
    });
    test('returns an empty page for unknown serials', () async {
      expect((await repo.devices(serial: 'nope')).devices, isEmpty);
    });
    test(
      'demo data only uses reserved domains (.invalid, contoso.com)',
      () async {
        for (final d in (await repo.devices()).devices) {
          expect(
            d.userPrincipalName.isEmpty ||
                d.userPrincipalName.endsWith('.invalid') ||
                d.userPrincipalName.endsWith('@contoso.com'),
            isTrue,
          );
        }
      },
    );
  });

  group('DemoRepository.device / contextFor', () {
    test('finds a device by ID', () async {
      expect((await repo.device(second)).serial, 'DEMO-8CG527');
    });
    test('throws AppFailure for unknown IDs', () async {
      await expectLater(
        repo.device('99999999-9999-4999-8999-999999999999'),
        throwsA(isA<AppFailure>()),
      );
    });
    test('has no Intune or Entra context', () async {
      final context = await repo.contextFor(await repo.device(first));
      expect(context.intune, isNull);
      expect(context.entra, isNull);
    });
  });

  group('DemoRepository.users', () {
    test('requires two characters', () async {
      await expectLater(repo.users('a'), throwsA(isA<AppFailure>()));
    });
    test('matches by name or UPN', () async {
      expect(
        (await repo.users('peter')).single.upn,
        DemoRepository.demoUser.upn,
      );
      expect((await repo.users('PETER@contoso')).single.name, 'Peter Parker');
    });
    test('returns an empty list when nothing matches', () async {
      expect(await repo.users('zz'), isEmpty);
    });
  });

  group('DemoRepository.update', () {
    test('stores trimmed name and group tag', () async {
      await repo.update(await repo.device(first), ' CC-NEW-1 ', ' Lab ');
      final updated = await repo.device(first);
      expect(updated.name, 'CC-NEW-1');
      expect(updated.groupTag, 'Lab');
      expect(updated.serial, 'DEMO-PF4X81', reason: 'serial is read-only');
    });
    test('validates exactly like Graph', () async {
      final device = await repo.device(first);
      await expectLater(
        repo.update(device, '1234', ''),
        throwsA(isA<AppFailure>()),
      );
      await expectLater(
        repo.update(device, 'OK', 'x' * 129),
        throwsA(isA<AppFailure>()),
      );
      expect((await repo.device(first)).name, 'CC-ZRH-042');
    });
    test('throws for an unknown device', () async {
      await expectLater(
        repo.update(const AutopilotDevice(id: 'x', serial: 'x'), 'OK', ''),
        throwsA(isA<AppFailure>()),
      );
    });
    test('instances do not share state', () async {
      await repo.update(await repo.device(first), 'CHANGED', '');
      expect((await DemoRepository().device(first)).name, 'CC-ZRH-042');
    });
  });

  group('DemoRepository.assign', () {
    test('assigns the demo user', () async {
      await repo.assign(await repo.device(first), DemoRepository.demoUser);
      final device = await repo.device(first);
      expect(device.userPrincipalName, DemoRepository.demoUser.upn);
      expect(device.userDisplayName, DemoRepository.demoUser.name);
    });
    test('removes an assignment with null', () async {
      await repo.assign(await repo.device(second), null);
      final device = await repo.device(second);
      expect(device.userPrincipalName, isEmpty);
      expect(device.userDisplayName, isEmpty);
    });
  });
}
