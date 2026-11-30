// -----------------------------------------------------------------------------
// File:        test/workspace_screen_test.dart
// Module:      Tests / UI / Workspace
// Description: Widget tests for lib/ui/workspace_screen.dart: device list,
//              serial search, error state, connection tab, opening a device
//              and the complete scan flow (serial, Autopilot ID, URL and
//              foreign-tenant codes). Uses the demo data set.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'dart:convert';

import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/ui/workspace_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/test_support.dart';

const firstId = '11111111-1111-4111-8111-111111111111';

Future<ScriptedRepository> pumpWorkspace(
  WidgetTester tester, {
  ScriptedRepository? repository,
  Size size = const Size(1440, 1000),
  bool demo = true,
}) async {
  setSurface(tester, size);
  final repo = repository ?? ScriptedRepository();
  await tester.pumpWidget(
    hostFor(
      WorkspaceScreen(
        repository: repo,
        tenant: tenantA,
        user: 'alex@example.invalid',
        demo: demo,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return repo;
}

/// Runs the scan flow with [code] typed into the scanner's manual field.
Future<void> scan(WidgetTester tester, String code) async {
  await tester.ensureVisible(find.text('Scan device code'));
  await tester.tap(find.text('Scan device code'));
  await tester.pumpAndSettle();
  await tester.enterText(find.widgetWithText(TextField, 'Code content'), code);
  await tester.tap(find.text('Use text'));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('shows demo banner and both demo devices', (tester) async {
    final repo = await pumpWorkspace(tester);
    expect(find.textContaining('DEMO • Fictional data only'), findsOneWidget);
    expect(find.text('Autopilot devices'), findsOneWidget);
    expect(find.text('CC-ZRH-042'), findsOneWidget);
    expect(find.text('CC-BRN-018'), findsOneWidget);
    expect(repo.calls, ['devices:']);
  });

  testWidgets('no demo banner for a real tenant session', (tester) async {
    await pumpWorkspace(tester, demo: false);
    expect(find.textContaining('DEMO •'), findsNothing);
  });

  testWidgets('serial search filters the list', (tester) async {
    final repo = await pumpWorkspace(tester);
    await tester.enterText(
      find.widgetWithText(TextField, 'Search serial number'),
      '8CG',
    );
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(repo.calls.last, 'devices:8CG');
    expect(find.text('CC-BRN-018'), findsOneWidget);
    expect(find.text('CC-ZRH-042'), findsNothing);
  });

  testWidgets('search without hits shows the empty state', (tester) async {
    await pumpWorkspace(tester);
    await tester.enterText(
      find.widgetWithText(TextField, 'Search serial number'),
      'NOPE',
    );
    await tester.tap(find.byIcon(Icons.arrow_forward_rounded));
    await tester.pumpAndSettle();
    expect(find.text('No devices found'), findsOneWidget);
  });

  testWidgets('load failure shows the error state', (tester) async {
    await pumpWorkspace(
      tester,
      repository: ScriptedRepository(failDevices: true),
    );
    expect(find.text('Devices could not be loaded'), findsOneWidget);
    expect(find.textContaining('HTTP 403'), findsOneWidget);
  });

  testWidgets('connection tab shows tenant and account', (tester) async {
    await pumpWorkspace(tester);
    await tester.tap(find.text('Connection'));
    await tester.pumpAndSettle();
    expect(find.text('Connection & transparency'), findsOneWidget);
    expect(find.textContaining(tenantA), findsOneWidget);
    expect(
      find.textContaining('Account: alex@example.invalid'),
      findsOneWidget,
    );
  });

  testWidgets('tapping a device opens the device page', (tester) async {
    final repo = await pumpWorkspace(tester);
    await tester.tap(find.text('CC-ZRH-042'));
    await tester.pumpAndSettle();
    expect(find.text('Configure device'), findsOneWidget);
    expect(repo.calls, contains('context:$firstId'));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Autopilot devices'), findsOneWidget);
  });

  testWidgets('phone layout renders without overflow', (tester) async {
    await pumpWorkspace(tester, size: const Size(390, 844));
    expect(find.text('Scan device code'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('scan flow', () {
    testWidgets('serial barcode opens the exactly matching device', (
      tester,
    ) async {
      final repo = await pumpWorkspace(tester);
      await scan(tester, 'DEMO-8CG527');
      expect(find.text('Find device from code'), findsOneWidget);
      expect(find.text('Serial number: DEMO-8CG527'), findsOneWidget);
      await tester.tap(find.text('Find device'));
      await tester.pumpAndSettle();
      expect(find.text('Configure device'), findsOneWidget);
      expect(repo.calls, contains('devices:DEMO-8CG527'));
    });

    testWidgets('cancel in the confirmation sends no request', (tester) async {
      final repo = await pumpWorkspace(tester);
      await scan(tester, 'DEMO-8CG527');
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(repo.calls, ['devices:']);
      expect(find.text('Configure device'), findsNothing);
    });

    testWidgets('pre-provisioning QR with ZtdId opens the device directly', (
      tester,
    ) async {
      await pumpWorkspace(tester);
      await scan(tester, jsonEncode({'ZtdId': firstId, 'TenantId': tenantA}));
      expect(find.text('Autopilot ID: $firstId'), findsOneWidget);
      await tester.tap(find.text('Find device'));
      await tester.pumpAndSettle();
      expect(find.text('Configure device'), findsOneWidget);
      expect(find.text('S/N DEMO-PF4X81'), findsOneWidget);
    });

    testWidgets('QR code of another tenant is rejected before any request', (
      tester,
    ) async {
      final repo = await pumpWorkspace(tester);
      await scan(tester, jsonEncode({'ZtdId': firstId, 'TenantId': tenantB}));
      expect(find.text('Find device from code'), findsNothing);
      expect(find.textContaining('different tenant'), findsOneWidget);
      expect(repo.calls, ['devices:']);
    });

    testWidgets('web addresses are never opened', (tester) async {
      await pumpWorkspace(tester);
      await scan(tester, 'https://example.invalid/login');
      expect(
        find.textContaining('Web addresses are not device codes'),
        findsOneWidget,
      );
      expect(find.text('Find device from code'), findsNothing);
    });

    testWidgets('code with only a device name asks for a serial', (
      tester,
    ) async {
      await pumpWorkspace(tester);
      await scan(tester, jsonEncode({'DeviceName': 'CC-NEW-001'}));
      expect(find.text('Serial number: Not included'), findsOneWidget);
      await tester.tap(find.text('Find device'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('only contains a device name'),
        findsOneWidget,
      );
    });
  });

  test('demo repository exposes the IDs used here', () async {
    final page = await DemoRepository().devices();
    expect(page.devices.first.id, firstId);
  });
}
