// -----------------------------------------------------------------------------
// File:        lib/ui/settings_screen.dart
// Module:      UI / Settings
// Description: Settings page.
//              * Authentication method: user sign-in in the browser, user name
//                and password, or enterprise app with a client secret. The
//                choice is stored immediately and used by the sign-in page.
//              * Credentials: optional switch to save user name, password or
//                client secret in the operating system key store. It is off by
//                default; switching it off or tapping "Delete saved
//                credentials" removes every stored secret.
//              * Language selection.
//              * App protection: optional biometric / device credential
//                unlock of the whole app (only shown when the app provides
//                an app lock).
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-24 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-11-30 | Wolfgang Bäck                     | App protection
// |         |            |                                   | section and hint.
// | 1.2.0   | 2026-11-30 | Wolfgang Bäck                     | Group tag list
// |         |            |                                   | editor.
// | 1.3.0   | 2026-11-30 | Wolfgang Bäck                     | Removed the group
// |         |            |                                   | tag list editor:
// |         |            |                                   | tags now come from
// |         |            |                                   | Intune.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';

import '../data/app_lock_controller.dart';
import '../data/settings_repository.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'app_lock_gate.dart';
import 'language_menu.dart';
import 'theme.dart';

/// Settings page backed by a [SettingsRepository].
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.settings});

  final SettingsRepository settings;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  AuthMethod _method = AuthMethod.interactive;
  bool _remember = false;
  bool _groupAccess = false;
  bool _hasSaved = false;
  bool _loading = true;
  AppFailure? _error;
  // Kept as a function so the note follows a language change.
  String Function(AppLocalizations l10n)? _message;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final method = await widget.settings.loadMethod();
    final remember = await widget.settings.loadRemember();
    final groupAccess = await widget.settings.loadGroupAccess();
    final hasSaved = await widget.settings.hasSavedCredentials();
    if (!mounted) return;
    setState(() {
      _method = method;
      _remember = remember;
      _groupAccess = groupAccess;
      _hasSaved = hasSaved;
      _loading = false;
    });
  }

  Future<void> _setGroupAccess(bool enabled) async {
    setState(() => _groupAccess = enabled);
    await widget.settings.saveGroupAccess(enabled);
  }

  Future<void> _selectMethod(AuthMethod method) async {
    if (method == _method) return;
    setState(() {
      _method = method;
      _error = null;
      _message = null;
    });
    await widget.settings.saveMethod(method);
  }

  Future<void> _setRemember(bool remember) async {
    setState(() {
      _remember = remember;
      _error = null;
      _message = null;
    });
    try {
      await widget.settings.setRemember(remember);
      final hasSaved = await widget.settings.hasSavedCredentials();
      if (!mounted) return;
      setState(() {
        _hasSaved = hasSaved;
        if (!remember) _message = (l) => l.credentialsDeleted;
      });
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  Future<void> _deleteCredentials() async {
    setState(() {
      _error = null;
      _message = null;
    });
    try {
      await widget.settings.clearCredentials();
      if (!mounted) return;
      setState(() {
        _hasSaved = false;
        _message = (l) => l.credentialsDeleted;
      });
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  Future<void> _setAppLock(AppLockController lock, bool enable) async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _error = null;
      _message = null;
    });
    try {
      final changed = enable
          ? await lock.enable(l10n.appLockEnableReason)
          : await lock.disable(l10n.appLockDisableReason);
      if (!mounted || !changed) return;
      setState(
        () => _message = enable
            ? (l) => l.appLockEnabledNote
            : (l) => l.appLockDisabledNote,
      );
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    // Null in tests that show this page without the app (no lock available).
    final lock = AppLockScope.maybeOf(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                if (_loading) const LinearProgressIndicator(),
                Text(l10n.authSectionTitle, style: text.titleLarge),
                const SizedBox(height: 12),
                for (final method in AuthMethod.values) ...[
                  _MethodTile(
                    icon: switch (method) {
                      AuthMethod.interactive => Icons.open_in_browser_rounded,
                      AuthMethod.deviceCode => Icons.phonelink_lock_outlined,
                      AuthMethod.password => Icons.password_rounded,
                      AuthMethod.enterpriseApp =>
                        Icons.business_center_outlined,
                    },
                    title: switch (method) {
                      AuthMethod.interactive => l10n.authInteractiveTitle,
                      AuthMethod.deviceCode => l10n.authDeviceCodeTitle,
                      AuthMethod.password => l10n.authPasswordTitle,
                      AuthMethod.enterpriseApp => l10n.authEnterpriseTitle,
                    },
                    body: switch (method) {
                      AuthMethod.interactive => l10n.authInteractiveBody,
                      AuthMethod.deviceCode => l10n.authDeviceCodeBody,
                      AuthMethod.password => l10n.authPasswordBody,
                      AuthMethod.enterpriseApp => l10n.authEnterpriseBody,
                    },
                    selected: method == _method,
                    onTap: _loading ? null : () => _selectMethod(method),
                  ),
                  const SizedBox(height: 10),
                ],
                if (_method == AuthMethod.interactive) ...[
                  Card(
                    child: SwitchListTile(
                      secondary: const Icon(Icons.group_add_outlined),
                      title: Text(l10n.groupAccessTitle),
                      subtitle: Text(l10n.groupAccessBody),
                      value: _groupAccess,
                      onChanged: _loading ? null : _setGroupAccess,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                if (_method == AuthMethod.password)
                  Notice(l10n.authPasswordWarning),
                if (_method == AuthMethod.enterpriseApp)
                  Notice(l10n.authEnterpriseWarning),
                const SizedBox(height: 28),
                Text(l10n.credentialsSectionTitle, style: text.titleLarge),
                const SizedBox(height: 12),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: Text(l10n.saveCredentialsTitle),
                        subtitle: Text(l10n.saveCredentialsBody),
                        value: _remember,
                        onChanged: _loading ? null : _setRemember,
                      ),
                      ListTile(
                        leading: Icon(
                          _hasSaved
                              ? Icons.lock_outline
                              : Icons.no_encryption_outlined,
                        ),
                        title: Text(
                          _hasSaved
                              ? l10n.savedCredentialsPresent
                              : l10n.savedCredentialsNone,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: OutlinedButton.icon(
                            onPressed: _hasSaved ? _deleteCredentials : null,
                            icon: const Icon(Icons.delete_outline),
                            label: Text(l10n.deleteCredentials),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (_remember && lock != null && !lock.enabled) ...[
                  const SizedBox(height: 12),
                  Notice(l10n.saveCredentialsLockHint),
                ],
                const SizedBox(height: 28),
                if (lock != null) ...[
                  const SizedBox(height: 28),
                  Text(l10n.appProtectionSectionTitle, style: text.titleLarge),
                  const SizedBox(height: 12),
                  Card(
                    child: Column(
                      children: [
                        SwitchListTile(
                          secondary: const Icon(Icons.fingerprint_rounded),
                          title: Text(l10n.appLockTitle),
                          subtitle: Text(l10n.appLockBody),
                          value: lock.enabled,
                          onChanged: _loading || lock.authenticating
                              ? null
                              : (value) => _setAppLock(lock, value),
                        ),
                        ListTile(
                          leading: const Icon(Icons.timer_outlined),
                          title: Text(l10n.appLockTimeoutTitle),
                          // A full width dropdown under the title keeps long
                          // translations readable on narrow phones.
                          subtitle: DropdownButton<AppLockTimeout>(
                            isExpanded: true,
                            value: lock.timeout,
                            onChanged: lock.enabled
                                ? (value) {
                                    if (value != null) {
                                      unawaited(lock.setTimeout(value));
                                    }
                                  }
                                : null,
                            items: [
                              for (final timeout in AppLockTimeout.values)
                                DropdownMenuItem(
                                  value: timeout,
                                  child: Text(switch (timeout) {
                                    AppLockTimeout.immediately =>
                                      l10n.lockTimeoutImmediately,
                                    AppLockTimeout.oneMinute =>
                                      l10n.lockTimeoutOneMinute,
                                    AppLockTimeout.fiveMinutes =>
                                      l10n.lockTimeoutFiveMinutes,
                                    AppLockTimeout.fifteenMinutes =>
                                      l10n.lockTimeoutFifteenMinutes,
                                  }),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (_error != null) ...[
                  const SizedBox(height: 16),
                  Notice(l10n.failure(_error!), error: true),
                ],
                if (_message != null) ...[
                  const SizedBox(height: 16),
                  Notice(_message!(l10n)),
                ],
                const SizedBox(height: 28),
                Text(l10n.languageSectionTitle, style: text.titleLarge),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.translate_rounded),
                    title: Text(l10n.languageSectionTitle),
                    trailing: const LanguageMenu(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Selectable card for one authentication method (radio-button semantics).
class _MethodTile extends StatelessWidget {
  const _MethodTile({
    required this.icon,
    required this.title,
    required this.body,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: selected,
      child: Card(
        color: selected ? colors.primaryContainer.withValues(alpha: .35) : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(
            color: selected ? colors.primary : colors.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 8,
          ),
          leading: Icon(
            selected
                ? Icons.radio_button_checked_rounded
                : Icons.radio_button_unchecked_rounded,
            color: selected ? colors.primary : null,
          ),
          title: Row(
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          subtitle: Text(body),
        ),
      ),
    );
  }
}
