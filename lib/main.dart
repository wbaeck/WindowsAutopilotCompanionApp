// -----------------------------------------------------------------------------
// File:        lib/main.dart
// Module:      App entry point
// Description: Composition root. Registers bundled font licenses, creates the
//              single HTTP client and [AuthService], applies the Material 3
//              theme and starts on the sign-in screen.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English UI, docs,
// |         |            |                                   | injectable services.
// | 1.2.0   | 2026-10-24 | Wolfgang Bäck                     | Localization:
// |         |            |                                   | en, de, fr, es, it
// |         |            |                                   | with language menu.
// | 1.3.0   | 2026-10-24 | Wolfgang Bäck                     | Injectable
// | 1.3.0   | 2026-10-24 | Wolfgang Bäck                     | Injectable
// |         |            |                                   | settings repository.
// | 1.4.0   | 2026-11-30 | Wolfgang Bäck                     | Optional app lock
// |         |            |                                   | (biometric gate).
// -----------------------------------------------------------------------------

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import 'data/app_lock_controller.dart';
import 'data/auth_service.dart';
import 'data/settings_repository.dart';
import 'l10n/app_localizations.dart';
import 'l10n/locale_controller.dart';
import 'ui/app_lock_gate.dart';
import 'ui/device_code_dialog.dart';
import 'ui/login_screen.dart';
import 'ui/theme.dart';

/// Product name shown in window titles, dialogs and the license page.
const appName = 'Autopilot Companion App';

/// Semantic version shown in the license page.
const appVersion = '1.1.0';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  registerLicenses();
  runApp(const CompanionApp());
}

/// Adds the SIL Open Font License of the bundled Inter font to the
/// Flutter license registry (shown under "Open source licenses").
void registerLicenses() {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'Inter',
    ], await rootBundle.loadString('assets/fonts/OFL.txt'));
  });
}

/// Root widget. [client], [auth], [localeController], [settings] and
/// [appLock] can be injected for tests.
class CompanionApp extends StatefulWidget {
  const CompanionApp({
    super.key,
    this.client,
    this.auth,
    this.localeController,
    this.settings,
    this.appLock,
    this.pageLauncher,
  });

  final http.Client? client;
  final AuthService? auth;
  final LocaleController? localeController;
  final SettingsRepository? settings;

  /// Optional biometric app lock; defaults to the platform implementation.
  final AppLockController? appLock;

  /// Opens the device code page; defaults to the system browser (tests).
  final PageLauncher? pageLauncher;

  @override
  State<CompanionApp> createState() => _CompanionAppState();
}

class _CompanionAppState extends State<CompanionApp> {
  late final http.Client _client = widget.client ?? http.Client();
  late final AuthService _auth = widget.auth ?? AuthService(_client);
  late final LocaleController _locale =
      widget.localeController ?? LocaleController();
  late final SettingsRepository _settings =
      widget.settings ?? SettingsRepository();
  late final AppLockController _lock =
      widget.appLock ?? AppLockController(settings: _settings);

  @override
  void initState() {
    super.initState();
    // Restores the saved language; the device language applies until then.
    _locale.load();
    // Reads the app lock setting; the app stays covered until it is known.
    _lock.load();
  }

  @override
  void dispose() {
    _auth.clear();
    // Only close what this widget created itself.
    if (widget.client == null) _client.close();
    if (widget.localeController == null) _locale.dispose();
    if (widget.appLock == null) _lock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _locale,
    builder: (context, _) => LocaleScope(
      controller: _locale,
      child: AppLockScope(
        controller: _lock,
        child: MaterialApp(
          title: appName,
          debugShowCheckedModeBanner: false,
          theme: companionTheme(Brightness.light),
          darkTheme: companionTheme(Brightness.dark),
          themeMode: ThemeMode.system,
          locale: _locale.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: [for (final l in supportedLanguages) l.locale],
          builder: (context, child) =>
              AppLockGate(controller: _lock, child: child!),
          home: LoginScreen(
            auth: _auth,
            client: _client,
            settings: _settings,
            pageLauncher: widget.pageLauncher,
          ),
        ),
      ),
    ),
  );
}
