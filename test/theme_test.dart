// -----------------------------------------------------------------------------
// File:        test/theme_test.dart
// Module:      Tests / UI / Theme
// Description: Widget tests for lib/ui/theme.dart: light/dark Material 3
//              themes, the BrandMark logo, the Notice banner (info, error,
//              dismiss) and the in-app privacy dialog.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-22 | Wolfgang Bäck                     | Initial version.
// -----------------------------------------------------------------------------

import 'package:autopilot_companion/l10n/app_localizations.dart';
import 'package:autopilot_companion/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/test_support.dart';

void main() {
  setUpAll(loadAppFonts);

  group('companionTheme', () {
    test('creates Material 3 light and dark themes', () {
      final light = companionTheme(Brightness.light);
      final dark = companionTheme(Brightness.dark);
      expect(light.useMaterial3, isTrue);
      expect(light.brightness, Brightness.light);
      expect(dark.brightness, Brightness.dark);
    });
    test('uses the bundled Inter font', () {
      expect(
        companionTheme(Brightness.light).textTheme.bodyMedium?.fontFamily,
        'Inter',
      );
    });
    test('brand colours are opaque', () {
      expect(brandBlue.a, 1.0);
      expect(brandTeal.a, 1.0);
    });
  });

  group('BrandMark', () {
    testWidgets('renders at the requested size with a semantic label', (
      tester,
    ) async {
      await tester.pumpWidget(
        hostFor(const Center(child: BrandMark(size: 64))),
      );
      expect(tester.getSize(find.byType(BrandMark)), const Size(64, 64));
      expect(find.bySemanticsLabel('Autopilot Companion logo'), findsOneWidget);
    });
    testWidgets('defaults to 48 px', (tester) async {
      await tester.pumpWidget(hostFor(const Center(child: BrandMark())));
      expect(tester.getSize(find.byType(BrandMark)), const Size(48, 48));
    });
  });

  group('Notice', () {
    testWidgets('info notice shows text and info icon', (tester) async {
      await tester.pumpWidget(hostFor(const Scaffold(body: Notice('Hello'))));
      expect(find.text('Hello'), findsOneWidget);
      expect(find.byIcon(Icons.info_outline), findsOneWidget);
      expect(find.byTooltip('Dismiss'), findsNothing);
    });
    testWidgets('error notice uses the error icon', (tester) async {
      await tester.pumpWidget(
        hostFor(const Scaffold(body: Notice('Broken', error: true))),
      );
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });
    testWidgets('onClose adds a working dismiss button', (tester) async {
      var closed = 0;
      await tester.pumpWidget(
        hostFor(Scaffold(body: Notice('Close me', onClose: () => closed++))),
      );
      await tester.tap(find.byTooltip('Dismiss'));
      expect(closed, 1);
    });
  });

  group('showPrivacy', () {
    test('privacy text covers camera, Graph, storage and telemetry', () {
      final privacyText = lookupAppLocalizations(
        const Locale('en'),
      ).privacyBody;
      expect(privacyText, contains('camera'));
      expect(privacyText, contains('Microsoft Graph'));
      expect(privacyText, contains('stored locally'));
      expect(privacyText, contains('no analytics'));
    });
    testWidgets('opens and closes the privacy dialog', (tester) async {
      setSurface(tester, const Size(800, 1000));
      await tester.pumpWidget(
        hostFor(
          Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showPrivacy(context),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Privacy & app data'), findsOneWidget);
      expect(find.text('Open source licenses'), findsOneWidget);
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();
      expect(find.text('Privacy & app data'), findsNothing);
    });
  });
}
