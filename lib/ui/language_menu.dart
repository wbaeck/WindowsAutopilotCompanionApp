// -----------------------------------------------------------------------------
// File:        lib/ui/language_menu.dart
// Module:      UI / Language selection
// Description: App bar style menu button that lets the user switch the app
//              language or return to the device language. Language names are
//              shown in their own language so they stay recognisable. The
//              button is hidden when no [LocaleScope] is present.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../l10n/locale_controller.dart';

/// Value of the menu entry that follows the device language.
const systemLanguageValue = 'system';

/// Popup menu with all [supportedLanguages].
class LanguageMenu extends StatelessWidget {
  const LanguageMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = LocaleScope.maybeOf(context);
    if (controller == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final selected = controller.locale?.languageCode ?? systemLanguageValue;
    return PopupMenuButton<String>(
      tooltip: l10n.languageTooltip,
      icon: const Icon(Icons.translate_rounded),
      initialValue: selected,
      onSelected: (value) => controller.select(
        value == systemLanguageValue ? null : Locale(value),
      ),
      itemBuilder: (context) => [
        PopupMenuItem(
          value: systemLanguageValue,
          child: Text(l10n.languageSystem),
        ),
        for (final language in supportedLanguages)
          PopupMenuItem(
            value: language.locale.languageCode,
            child: Text(language.nativeName),
          ),
      ],
    );
  }
}
