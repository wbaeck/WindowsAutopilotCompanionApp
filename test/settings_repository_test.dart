// -----------------------------------------------------------------------------
// File:        test/settings_repository_test.dart
// Module:      Tests / Data / Settings and credentials
// Description: Unit tests for lib/data/settings_repository.dart: stored
//              method, the "save credentials" switch (off by default), that
//              secrets are only written when the switch is on, deletion, and
//              the failure behaviour of the secure store wrapper.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'package:autopilot_companion/data/settings_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Secret store that fails like an unavailable keychain.
class _BrokenStore implements SecretStore {
  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async =>
      throw AppFailure.of(MessageCode.credentialStoreFailed);

  @override
  Future<void> delete(String key) async =>
      throw AppFailure.of(MessageCode.credentialStoreFailed);
}

void main() {
  // The secure-storage plugin call needs a binding (and finds no handler).
  TestWidgetsFlutterBinding.ensureInitialized();
  late MemorySecretStore secrets;
  late SettingsRepository settings;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    secrets = MemorySecretStore();
    settings = SettingsRepository(secrets: secrets);
  });

  group('authentication method', () {
    test('defaults to the interactive browser sign-in', () async {
      expect(await settings.loadMethod(), AuthMethod.interactive);
    });

    test('is stored and restored for every method', () async {
      for (final method in AuthMethod.values) {
        await settings.saveMethod(method);
        expect(await settings.loadMethod(), method);
      }
    });

    test('an unknown stored value falls back to interactive', () async {
      SharedPreferences.setMockInitialValues({
        SettingsRepository.methodKey: 'ntlm',
      });
      expect(await settings.loadMethod(), AuthMethod.interactive);
    });
  });

  group('group permission switch', () {
    test('is off by default and stored', () async {
      expect(await settings.loadGroupAccess(), isFalse);
      await settings.saveGroupAccess(true);
      expect(await settings.loadGroupAccess(), isTrue);
      await settings.saveGroupAccess(false);
      expect(await settings.loadGroupAccess(), isFalse);
    });

    test('survives resetting the app lock data', () async {
      await settings.saveGroupAccess(true);
      await settings.resetAll();
      expect(await settings.loadGroupAccess(), isTrue);
    });
  });

  group('save credentials switch', () {
    test('is off by default', () async {
      expect(await settings.loadRemember(), isFalse);
    });

    test('writes nothing while it is off', () async {
      await settings.saveCredentials(
        const SavedCredentials(username: 'a@b.c', password: 'pw'),
      );
      expect(secrets.keys, isEmpty);
      expect((await settings.loadCredentials()).isEmpty, isTrue);
      expect(await settings.hasSavedCredentials(), isFalse);
    });

    test('stores and restores credentials once it is on', () async {
      await settings.setRemember(true);
      await settings.saveCredentials(
        const SavedCredentials(username: 'alex@contoso.com', password: 'pw'),
      );
      final loaded = await settings.loadCredentials();
      expect(loaded.username, 'alex@contoso.com');
      expect(loaded.password, 'pw');
      expect(loaded.clientSecret, isEmpty);
      expect(await settings.hasSavedCredentials(), isTrue);
    });

    test('only non-empty fields are written and others are kept', () async {
      await settings.setRemember(true);
      await settings.saveCredentials(
        const SavedCredentials(clientSecret: 'cs'),
      );
      await settings.saveCredentials(
        const SavedCredentials(username: 'u', password: 'p'),
      );
      final loaded = await settings.loadCredentials();
      expect(loaded.clientSecret, 'cs');
      expect(loaded.username, 'u');
      expect(secrets.keys, hasLength(3));
    });

    test('switching it off deletes every secret', () async {
      await settings.setRemember(true);
      await settings.saveCredentials(
        const SavedCredentials(username: 'u', password: 'p', clientSecret: 'c'),
      );
      await settings.setRemember(false);
      expect(secrets.keys, isEmpty);
      expect(await settings.loadRemember(), isFalse);
      expect((await settings.loadCredentials()).isEmpty, isTrue);
    });

    test('clearCredentials keeps the switch but removes the secrets', () async {
      await settings.setRemember(true);
      await settings.saveCredentials(const SavedCredentials(password: 'p'));
      await settings.clearCredentials();
      expect(secrets.keys, isEmpty);
      expect(await settings.loadRemember(), isTrue);
    });

    test('secrets never reach SharedPreferences', () async {
      await settings.setRemember(true);
      await settings.saveCredentials(
        const SavedCredentials(
          username: 'alex@contoso.com',
          password: 'TOP-SECRET-PW',
          clientSecret: 'TOP-SECRET-CS',
        ),
      );
      final prefs = await SharedPreferences.getInstance();
      final everything = prefs
          .getKeys()
          .map((key) => '$key=${prefs.get(key)}')
          .join(';');
      expect(everything, isNot(contains('TOP-SECRET')));
      expect(everything, isNot(contains('alex@contoso.com')));
    });
  });

  group('secure store failures', () {
    test('saving surfaces a credential store failure', () async {
      final broken = SettingsRepository(secrets: _BrokenStore());
      SharedPreferences.setMockInitialValues({
        SettingsRepository.rememberKey: true,
      });
      await expectLater(
        broken.saveCredentials(const SavedCredentials(password: 'p')),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.credentialStoreFailed,
          ),
        ),
      );
    });

    test('SecureSecretStore turns plugin errors into AppFailure', () async {
      // The platform channel has no handler in unit tests, like a missing
      // keystore on the device.
      final store = SecureSecretStore(const FlutterSecureStorage());
      expect(await store.read('x'), isNull);
      await expectLater(
        store.write('x', 'y'),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.credentialStoreFailed,
          ),
        ),
      );
      await expectLater(store.delete('x'), throwsA(isA<AppFailure>()));
    });
  });

  group('MemorySecretStore', () {
    test('reads, overwrites and deletes values', () async {
      final store = MemorySecretStore();
      expect(await store.read('k'), isNull);
      await store.write('k', 'v1');
      await store.write('k', 'v2');
      expect(await store.read('k'), 'v2');
      await store.delete('k');
      expect(await store.read('k'), isNull);
    });
  });
}
