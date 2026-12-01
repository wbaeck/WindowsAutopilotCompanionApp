// -----------------------------------------------------------------------------
// File:        lib/ui/theme.dart
// Module:      UI / Design system
// Description: Material 3 theme (light and dark), brand colours, the brand
//              mark, the shared [Notice] banner and the privacy dialog with a
//              link to the open source license page.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English, docs.
// | 1.2.0   | 2026-10-24 | Wolfgang Bäck                     | Texts moved to
// |         |            |                                   | ARB (localized).
// | 1.3.0   | 2026-11-30 | Wolfgang Bäck                     | Font fallback
// |         |            |                                   | for the scripts
// |         |            |                                   | of 30 languages.
// | 1.4.0   | 2026-12-01 | Wolfgang Bäck                     | BrandMark shows
// |         |            |                                   | the QR-flight logo
// |         |            |                                   | (assets/brand).
// -----------------------------------------------------------------------------

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

/// Primary brand colour.
const brandBlue = Color(0xFF3455DB);

/// Secondary brand colour, used for "connected" indicators.
const brandTeal = Color(0xFF007D79);

/// Font families that supply the glyphs Inter does not have (Arabic, Indic,
/// Thai, Chinese, Japanese, Korean). They are Windows system families; the
/// screenshot test loads them from the Windows font folder.
const scriptFontFallback = <String>[
  'Segoe UI',
  'Nirmala UI',
  'Microsoft YaHei',
  'Yu Gothic',
  'Malgun Gothic',
  'Leelawadee UI',
];

/// Builds the app theme for [brightness].
ThemeData companionTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: brandBlue,
    brightness: brightness,
    secondary: brandTeal,
  );
  final rounded14 = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(14),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: dark
        ? const Color(0xFF10131D)
        : const Color(0xFFF5F6FB),
    fontFamily: 'Inter',
    // Inter covers Latin and Cyrillic. Other scripts use these Windows
    // families when present; Android and iOS fall back to system fonts.
    fontFamilyFallback: scriptFontFallback,
    appBarTheme: const AppBarTheme(
      centerTitle: false,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: scheme.surface,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .5)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerLowest,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        // 48 dp minimum touch target (Material and Apple HIG guidance).
        minimumSize: const Size(48, 52),
        shape: rounded14,
        textStyle: const TextStyle(
          fontFamily: 'Inter',
          fontFamilyFallback: scriptFontFallback,
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 50),
        shape: rounded14,
      ),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: scheme.surface,
      indicatorColor: scheme.primaryContainer,
    ),
    dividerTheme: DividerThemeData(
      color: scheme.outlineVariant.withValues(alpha: .6),
      space: 32,
    ),
  );
}

/// Rounded gradient tile with the navigation arrow used as app logo.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 48});

  final double size;

  /// The logo (QR code with a navigation arrow); source: assets/brand/logo.svg.
  static const asset = 'assets/brand/logo.png';

  @override
  Widget build(BuildContext context) => Semantics(
    label: AppLocalizations.of(context).brandLogoLabel,
    image: true,
    child: ExcludeSemantics(
      child: Image.asset(
        asset,
        width: size,
        height: size,
        filterQuality: FilterQuality.high,
      ),
    ),
  );
}

/// Informational or error banner. [onClose] adds a dismiss button.
class Notice extends StatelessWidget {
  const Notice(this.text, {super.key, this.error = false, this.onClose});

  final String text;
  final bool error;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = error
        ? colors.onErrorContainer
        : colors.onSecondaryContainer;
    return Semantics(
      liveRegion: error,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: error ? colors.errorContainer : colors.secondaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              error ? Icons.error_outline : Icons.info_outline,
              color: foreground,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(text, style: TextStyle(color: foreground)),
            ),
            if (onClose != null)
              IconButton(
                tooltip: AppLocalizations.of(context).noticeDismiss,
                onPressed: onClose,
                icon: const Icon(Icons.close),
              ),
          ],
        ),
      ),
    );
  }
}

/// Shows the privacy dialog (text from the ARB files) with a link to open
/// source licenses. The privacy statement is required by both app stores.
void showPrivacy(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.privacyTitle),
      content: SingleChildScrollView(child: Text(l10n.privacyBody)),
      actions: [
        TextButton(
          onPressed: () => showLicensePage(
            context: context,
            applicationName: 'Autopilot Companion App',
            applicationVersion: '1.1.0',
          ),
          child: Text(l10n.privacyLicenses),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.privacyClose),
        ),
      ],
    ),
  );
}
