// -----------------------------------------------------------------------------
// File:        lib/l10n/locale_controller.dart
// Module:      Localization / Language selection
// Description: Holds the language chosen by the user. `null` means "follow the
//              device language". The choice is persisted in SharedPreferences
//              (only the language code, no personal data) and exposed to the
//              widget tree through [LocaleScope].
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A language offered in the app, named in its own language.
class SupportedLanguage {
  const SupportedLanguage(this.locale, this.nativeName);

  final Locale locale;
  final String nativeName;
}

/// Languages of the app. English comes first and is the fallback for device
/// languages that are not translated. Keep in sync with the ARB files,
/// `ios/Runner/Info.plist` and `android/app/src/main/res/xml/locales_config.xml`.
const supportedLanguages = [
  SupportedLanguage(Locale('en'), 'English'),
  SupportedLanguage(Locale('de'), 'Deutsch'),
  SupportedLanguage(Locale('fr'), 'Français'),
  SupportedLanguage(Locale('es'), 'Español'),
  SupportedLanguage(Locale('it'), 'Italiano'),
];

/// Preference key of the stored language code.
const localePreferenceKey = 'locale';

/// Selected app language; `null` follows the device language.
class LocaleController extends ChangeNotifier {
  LocaleController({Locale? initial}) : _locale = initial;

  Locale? _locale;

  Locale? get locale => _locale;

  /// Restores the saved language. Unknown codes and storage errors are
  /// ignored so the app always starts with the device language.
  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(localePreferenceKey);
      final match = supportedLanguages.where(
        (language) => language.locale.languageCode == code,
      );
      if (match.isNotEmpty && _locale != match.first.locale) {
        _locale = match.first.locale;
        notifyListeners();
      }
    } on Exception {
      // Keep the device language when preferences are unavailable.
    }
  }

  /// Switches the language (or back to the device language with `null`) and
  /// stores the choice.
  Future<void> select(Locale? locale) async {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      if (locale == null) {
        await prefs.remove(localePreferenceKey);
      } else {
        await prefs.setString(localePreferenceKey, locale.languageCode);
      }
    } on Exception {
      // The language still applies for this session.
    }
  }
}

/// Makes the [LocaleController] available below the MaterialApp's parent.
class LocaleScope extends InheritedNotifier<LocaleController> {
  const LocaleScope({
    super.key,
    required LocaleController controller,
    required super.child,
  }) : super(notifier: controller);

  /// Returns the controller or `null` when the widget tree has no scope
  /// (e.g. screens pumped on their own in tests).
  static LocaleController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LocaleScope>()?.notifier;
}
