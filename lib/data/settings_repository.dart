// -----------------------------------------------------------------------------
// File:        lib/data/settings_repository.dart
// Module:      Data / Settings and credentials
// Description: Persists the authentication settings.
//              * Non-secret values (selected [AuthMethod], "save credentials"
//                switch) live in SharedPreferences.
//              * Secrets (user name, password, client secret) are written only
//                when the user switched on "Save credentials", and only to the
//                operating system store: Keychain (iOS), Keystore-backed
//                encryption (Android) or Credential Manager (Windows) via
//                [SecureSecretStore]. Turning the switch off or calling
//                [SettingsRepository.clearCredentials] deletes them.
//              The secret store is injectable so tests never touch a real one.
//              * The optional app lock (switch and timeout) is stored as
//                non-secret preferences; [SettingsRepository.resetAll] wipes
//                everything for the "Reset the app" recovery.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-24 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-11-30 | Wolfgang Bäck                     | App lock settings,
// |         |            |                                   | resetAll, shared
// |         |            |                                   | ID preference keys.
// | 1.2.0   | 2026-11-30 | Wolfgang Bäck                     | Group tag quick
// |         |            |                                   | choice list.
// | 1.3.0   | 2026-11-30 | Wolfgang Bäck                     | Removed the quick
// |         |            |                                   | choice list: group
// |         |            |                                   | tags now come from
// |         |            |                                   | Intune.
// -----------------------------------------------------------------------------

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/models.dart';

/// Preference keys of the saved tenant and app (client) ID.
const tenantIdKey = 'tenantId';
const clientIdKey = 'clientId';

/// Key/value store for secrets.
abstract interface class SecretStore {
  /// Returns the stored value, or `null` when missing or unreadable.
  Future<String?> read(String key);

  /// Stores [value]. Throws [AppFailure] when the store is unavailable.
  Future<void> write(String key, String value);

  /// Deletes [key]. Throws [AppFailure] when the store is unavailable.
  Future<void> delete(String key);
}

/// [SecretStore] backed by the platform keychain/keystore.
class SecureSecretStore implements SecretStore {
  SecureSecretStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } on Exception {
      // A value that cannot be decrypted (e.g. after a restore) is treated
      // as not saved; the user simply enters it again.
      return null;
    }
  }

  @override
  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } on Exception {
      throw AppFailure.of(MessageCode.credentialStoreFailed);
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } on Exception {
      throw AppFailure.of(MessageCode.credentialStoreFailed);
    }
  }
}

/// Volatile [SecretStore] for tests and previews. Nothing survives a restart.
class MemorySecretStore implements SecretStore {
  final _values = <String, String>{};

  /// Snapshot of the stored keys (never values) for assertions.
  Set<String> get keys => _values.keys.toSet();

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;

  @override
  Future<void> delete(String key) async => _values.remove(key);
}

/// Credentials the user may let the app remember.
class SavedCredentials {
  const SavedCredentials({
    this.username = '',
    this.password = '',
    this.clientSecret = '',
  });

  final String username;
  final String password;
  final String clientSecret;

  bool get isEmpty =>
      username.isEmpty && password.isEmpty && clientSecret.isEmpty;
}

/// Reads and writes authentication settings and optional credentials.
class SettingsRepository {
  SettingsRepository({SecretStore? secrets})
    : _secrets = secrets ?? SecureSecretStore();

  /// Preference keys (non-secret).
  static const methodKey = 'authMethod';
  static const rememberKey = 'rememberCredentials';
  static const appLockKey = 'appLockEnabled';
  static const groupAccessKey = 'groupAccess';
  static const lockTimeoutKey = 'appLockTimeout';

  /// Secret store keys.
  static const usernameKey = 'credential.username';
  static const passwordKey = 'credential.password';
  static const clientSecretKey = 'credential.clientSecret';

  final SecretStore _secrets;

  Future<SharedPreferences?> _prefs() async {
    try {
      return await SharedPreferences.getInstance();
    } on PlatformException {
      return null;
    }
  }

  /// Selected authentication method; defaults to [AuthMethod.interactive].
  Future<AuthMethod> loadMethod() async =>
      AuthMethod.fromName((await _prefs())?.getString(methodKey));

  Future<void> saveMethod(AuthMethod method) async {
    await (await _prefs())?.setString(methodKey, method.name);
  }

  /// Whether the user allowed saving credentials. Off by default.
  Future<bool> loadRemember() async =>
      (await _prefs())?.getBool(rememberKey) ?? false;

  /// Switches saving on or off. Switching off deletes all saved secrets.
  Future<void> setRemember(bool remember) async {
    await (await _prefs())?.setBool(rememberKey, remember);
    if (!remember) await clearCredentials();
  }

  /// Saved credentials; empty unless saving is switched on.
  Future<SavedCredentials> loadCredentials() async {
    if (!await loadRemember()) return const SavedCredentials();
    return SavedCredentials(
      username: await _secrets.read(usernameKey) ?? '',
      password: await _secrets.read(passwordKey) ?? '',
      clientSecret: await _secrets.read(clientSecretKey) ?? '',
    );
  }

  /// Stores the non-empty fields of [credentials]. Does nothing unless
  /// saving is switched on.
  Future<void> saveCredentials(SavedCredentials credentials) async {
    if (!await loadRemember()) return;
    final values = {
      usernameKey: credentials.username,
      passwordKey: credentials.password,
      clientSecretKey: credentials.clientSecret,
    };
    for (final entry in values.entries) {
      if (entry.value.isNotEmpty) await _secrets.write(entry.key, entry.value);
    }
  }

  /// True when at least one secret is stored.
  Future<bool> hasSavedCredentials() async {
    for (final key in [usernameKey, passwordKey, clientSecretKey]) {
      if ((await _secrets.read(key) ?? '').isNotEmpty) return true;
    }
    return false;
  }

  /// Whether opening the app requires biometric or device credential
  /// verification. Off by default.
  Future<bool> loadAppLock() async =>
      (await _prefs())?.getBool(appLockKey) ?? false;

  Future<void> saveAppLock(bool enabled) async {
    await (await _prefs())?.setBool(appLockKey, enabled);
  }

  /// Time in the background after which the app locks again.
  Future<AppLockTimeout> loadLockTimeout() async =>
      AppLockTimeout.fromName((await _prefs())?.getString(lockTimeoutKey));

  Future<void> saveLockTimeout(AppLockTimeout timeout) async {
    await (await _prefs())?.setString(lockTimeoutKey, timeout.name);
  }

  /// Whether the browser sign-in also asks for the group permissions that
  /// adding new devices to groups needs. Off by default, because the
  /// permissions need admin consent and a missing consent blocks the sign-in.
  Future<bool> loadGroupAccess() async =>
      (await _prefs())?.getBool(groupAccessKey) ?? false;

  Future<void> saveGroupAccess(bool enabled) async {
    await (await _prefs())?.setBool(groupAccessKey, enabled);
  }

  /// Deletes saved secrets, saved IDs and the app lock, and switches "save
  /// credentials" off. Used when the user can no longer unlock the app. The
  /// authentication method and language are kept.
  Future<void> resetAll() async {
    final prefs = await _prefs();
    await prefs?.setBool(appLockKey, false);
    await prefs?.setBool(rememberKey, false);
    await prefs?.remove(tenantIdKey);
    await prefs?.remove(clientIdKey);
    await clearCredentials();
  }

  /// Deletes all saved secrets (the "save credentials" switch is unchanged).
  Future<void> clearCredentials() async {
    for (final key in [usernameKey, passwordKey, clientSecretKey]) {
      await _secrets.delete(key);
    }
  }
}
