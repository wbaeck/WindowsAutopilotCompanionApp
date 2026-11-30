// -----------------------------------------------------------------------------
// File:        test/scanner_screen_test.dart
// Module:      Tests / UI / Scanner
// Description: Widget tests for lib/ui/scanner_screen.dart. Camera and file
//              picker plugins are not available in the test host, so these
//              tests cover the manual text path, validation and the result
//              returned to the calling page.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/ui/scanner_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/test_support.dart';

/// Opens [ScannerScreen] from a button and records the returned value.
class _Opener extends StatefulWidget {
  const _Opener({this.title});
  final String? title;

  @override
  State<_Opener> createState() => _OpenerState();
}

class _OpenerState extends State<_Opener> {
  String result = 'none';

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        Text('result:$result'),
        FilledButton(
          onPressed: () async {
            final value = await Navigator.push<String>(
              context,
              MaterialPageRoute(
                builder: (_) => widget.title == null
                    ? const ScannerScreen()
                    : ScannerScreen(title: widget.title!),
              ),
            );
            setState(() => result = value ?? 'null');
          },
          child: const Text('open'),
        ),
      ],
    ),
  );
}

Future<void> open(WidgetTester tester, {String? title}) async {
  setSurface(tester, const Size(1280, 1000));
  await tester.pumpWidget(hostFor(_Opener(title: title)));
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

Finder get field => find.widgetWithText(TextField, 'Code content');

void main() {
  setUpAll(loadAppFonts);

  group('validateScanText', () {
    test('rejects empty and whitespace-only input', () {
      expect(validateScanText(''), 'Please enter or scan a code.');
      expect(validateScanText('  \n '), 'Please enter or scan a code.');
    });
    test('accepts normal text and the exact maximum length', () {
      expect(validateScanText('PF4X81'), isNull);
      expect(validateScanText('a' * ScanPayload.maxLength), isNull);
    });
    test('rejects text longer than the maximum', () {
      expect(
        validateScanText('a' * (ScanPayload.maxLength + 1)),
        'The code is too large (max. 16 KB).',
      );
    });
  });

  group('ScannerScreen', () {
    testWidgets('uses the default title and offers manual entry', (
      tester,
    ) async {
      await open(tester);
      expect(find.text('Scan code'), findsOneWidget);
      expect(field, findsOneWidget);
      expect(find.text('Use text'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('shows a custom title', (tester) async {
      await open(tester, title: 'Scan device name');
      expect(find.text('Scan device name'), findsOneWidget);
    });

    testWidgets('empty input shows an error and stays open', (tester) async {
      await open(tester);
      await tester.tap(find.text('Use text'));
      await tester.pumpAndSettle();
      expect(find.text('Please enter or scan a code.'), findsOneWidget);
      expect(find.text('Use text'), findsOneWidget);
    });

    testWidgets('valid text is trimmed and returned to the caller', (
      tester,
    ) async {
      await open(tester);
      await tester.enterText(field, '  PF4X81  ');
      await tester.tap(find.text('Use text'));
      await tester.pumpAndSettle();
      expect(find.text('result:PF4X81'), findsOneWidget);
    });

    testWidgets('pressing enter in the field also returns the text', (
      tester,
    ) async {
      await open(tester);
      await tester.enterText(field, 'CC-ZRH-042');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(find.text('result:CC-ZRH-042'), findsOneWidget);
    });

    testWidgets('too long text is rejected', (tester) async {
      await open(tester);
      await tester.enterText(field, 'x' * (ScanPayload.maxLength + 1));
      await tester.tap(find.text('Use text'));
      await tester.pumpAndSettle();
      expect(find.text('The code is too large (max. 16 KB).'), findsOneWidget);
    });

    testWidgets('back navigation returns null', (tester) async {
      await open(tester);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('result:null'), findsOneWidget);
    });
  });
}
