// -----------------------------------------------------------------------------
// File:        test/enroll_ui_test.dart
// Module:      Tests / UI / Enrollment
// Description: Widget tests for the Enroll tab, the scanner in hardware hash
//              mode, the settings page of a new device and the enrollment
//              queue page: the seven-step guide with copyable commands,
//              reading a CSV and a QR series, pre-filled values and the
//              confirmation of a new group tag, adding devices to the queue,
//              starting them in parallel on the demo data, the status of every
//              device, removing one or all devices (with confirmation) and the
//              stop at an already registered device.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-12-01 | Wolfgang Bäck                     | Queue instead of
// |         |            |                                   | the single run.
// | 1.2.0   | 2026-12-01 | Wolfgang Bäck                     | Part overview
// |         |            |                                   | of 20+ codes.
// -----------------------------------------------------------------------------

import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/data/enrollment_queue.dart';
import 'package:autopilot_companion/data/enrollment_service.dart';
import 'package:autopilot_companion/domain/hardware_hash.dart';
import 'package:autopilot_companion/l10n/app_localizations.dart';
import 'package:autopilot_companion/ui/enroll_queue_screen.dart';
import 'package:autopilot_companion/ui/enroll_screen.dart';
import 'package:autopilot_companion/ui/enroll_view.dart';
import 'package:autopilot_companion/ui/scanner_screen.dart';
import 'package:autopilot_companion/ui/workspace_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/test_support.dart';

const _hash = 'T0EAAAABQUJDREVGR0hJSktMQUJDREVGR0hJSktMQUJDREVGR0hJSktM';

final l10n = lookupAppLocalizations(const Locale('en'));

/// A queue whose polling advances with the test clock.
EnrollmentQueue testQueue(DemoRepository repo) => EnrollmentQueue(
  repo,
  pollInterval: const Duration(milliseconds: 300),
  delay: (_) => Future<void>.delayed(const Duration(milliseconds: 300)),
);

Future<void> pumpWorkspace(
  WidgetTester tester, {
  EnrollmentQueue? queue,
  DemoRepository? repository,
}) async {
  setSurface(tester, const Size(1440, 1400));
  final repo = repository ?? DemoRepository();
  await tester.pumpWidget(
    hostFor(
      WorkspaceScreen(
        repository: repo,
        tenant: tenantA,
        user: 'peter@contoso.com',
        demo: true,
        queue: queue ?? testQueue(repo),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text(l10n.navEnroll));
  await tester.pumpAndSettle();
}

Future<void> pumpEnroll(
  WidgetTester tester,
  HardwareHashRecord record, {
  DemoRepository? repository,
  EnrollmentQueue? queue,
}) async {
  setSurface(tester, const Size(900, 2600));
  final repo = repository ?? DemoRepository();
  await tester.pumpWidget(
    hostFor(
      EnrollScreen(
        repository: repo,
        queue: queue ?? testQueue(repo),
        record: record,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> pumpQueue(
  WidgetTester tester,
  EnrollmentQueue queue,
  DemoRepository repo,
) async {
  setSurface(tester, const Size(900, 2600));
  await tester.pumpWidget(
    hostFor(EnrollQueueScreen(queue: queue, repository: repo, demo: true)),
  );
  await tester.pumpAndSettle();
}

HardwareHashRecord record({
  String serial = 'NEW-0001',
  String groupTag = '',
  String user = '',
  List<String> groups = const [],
}) => HardwareHashRecord.validated(
  serial: serial,
  hardwareHash: _hash,
  groupTag: groupTag,
  assignedUser: user,
  groupNames: groups,
);

/// Pumps until [done] is true (runs have timers, so no pumpAndSettle).
Future<void> pumpUntil(WidgetTester tester, bool Function() done) async {
  for (var i = 0; i < 120 && !done(); i++) {
    await tester.pump(const Duration(milliseconds: 300));
  }
  expect(done(), isTrue);
}

Future<void> enterAndUse(WidgetTester tester, String text) async {
  await tester.enterText(
    find.widgetWithText(TextField, l10n.hashManualLabel),
    text,
  );
  await tester.ensureVisible(find.text(l10n.useText));
  await tester.tap(find.text(l10n.useText));
  await tester.pumpAndSettle();
}

EnrollmentQueue queueOf(DemoRepository repo, List<HardwareHashRecord> records) {
  final queue = testQueue(repo);
  for (final r in records) {
    queue.add(
      EnrollmentPlan(
        record: r,
        groupTag: r.groupTag,
        user: DemoRepository.demoUser,
      ),
    );
  }
  return queue;
}

void main() {
  setUpAll(loadAppFonts);

  group('Enroll tab', () {
    testWidgets('explains the seven steps with the commands', (tester) async {
      await pumpWorkspace(tester);
      expect(find.text(l10n.enrollTitle), findsOneWidget);
      for (final title in [
        l10n.enrollStep1Title,
        l10n.enrollStep2Title,
        l10n.enrollStep3Title,
        l10n.enrollStep4Title,
        l10n.enrollStep5Title,
        l10n.enrollStep6Title,
        l10n.enrollStep7Title,
      ]) {
        expect(find.text(title), findsOneWidget, reason: title);
      }
      for (final command in [
        enrollCommandPowerShell,
        enrollCommandPolicy,
        enrollCommandInstall,
        enrollCommandRun,
        enrollCommandRestartPowerShell,
        enrollCommandRestart,
      ]) {
        expect(find.text(command), findsOneWidget, reason: command);
      }
      // No queue card while the queue is empty.
      expect(find.text(l10n.enrollQueueTitle), findsNothing);
    });

    testWidgets('a command can be copied', (tester) async {
      await pumpWorkspace(tester);
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.tap(find.byTooltip(l10n.enrollCopy).at(2));
      await tester.pump();
      expect(copied, enrollCommandInstall);
      expect(find.text(l10n.enrollCopied), findsOneWidget);
    });

    testWidgets('the demo offers a sample hardware hash', (tester) async {
      await pumpWorkspace(tester);
      await tester.tap(find.text(l10n.enrollDemoSample));
      await tester.pumpAndSettle();
      expect(find.text('DEMO-NEW-0001'), findsOneWidget);
    });

    testWidgets('samples are queued one after the other and summarized', (
      tester,
    ) async {
      final repo = DemoRepository();
      final queue = testQueue(repo);
      await pumpWorkspace(tester, queue: queue, repository: repo);
      for (final serial in ['DEMO-NEW-0001', 'DEMO-NEW-0002']) {
        await tester.tap(find.text(l10n.enrollDemoSample));
        await tester.pumpAndSettle();
        expect(find.text(serial), findsOneWidget);
        await tester.tap(find.text(l10n.enrollStart));
        await tester.pumpAndSettle();
        expect(find.text(l10n.enrollQueueAdded(serial)), findsOneWidget);
      }
      expect(queue.items, hasLength(2));
      expect(find.text(l10n.enrollQueueTitle), findsOneWidget);
      expect(find.text('${l10n.enrollStateQueued}: 2'), findsOneWidget);
      // Nothing was sent to the tenant.
      expect((await repo.devices()).devices, hasLength(2));

      // "Start all" asks first; declining starts nothing.
      await tester.tap(find.text('${l10n.enrollQueueStartAll} (2)'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.enrollConfirmTitle), findsOneWidget);
      expect(find.textContaining('Devices to start: 2.'), findsOneWidget);
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      expect(queue.count(QueueState.queued), 2);

      await tester.tap(find.text(l10n.enrollQueueOpen));
      await tester.pumpAndSettle();
      expect(find.textContaining('DEMO-NEW-0001 ·'), findsOneWidget);
      expect(find.textContaining('DEMO-NEW-0002 ·'), findsOneWidget);
    });
  });

  group('scanner in hardware hash mode', () {
    testWidgets('a pasted CSV opens the settings page', (tester) async {
      await pumpWorkspace(tester);
      await tester.tap(find.text(l10n.enrollScanButton));
      await tester.pumpAndSettle();
      expect(find.text(l10n.hashWaitingFirst), findsOneWidget);
      await enterAndUse(
        tester,
        'Device Serial Number,Windows Product ID,Hardware Hash\n'
        'PF4X81,,$_hash',
      );
      expect(find.text(l10n.enrollNewDeviceTitle), findsOneWidget);
      expect(find.text('PF4X81'), findsOneWidget);
    });

    testWidgets('the parts of a series show the progress', (tester) async {
      final parts = hardwareHashParts(
        record(groupTag: 'Bern_DE'),
        partSize: 40,
      );
      await pumpWorkspace(tester);
      await tester.tap(find.text(l10n.enrollScanButton));
      await tester.pumpAndSettle();
      await enterAndUse(tester, parts[1]);
      expect(find.text(l10n.hashProgress(1, parts.length)), findsOneWidget);
      await enterAndUse(tester, parts[1]);
      expect(find.text(l10n.hashProgress(1, parts.length)), findsOneWidget);
      for (var i = 0; i < parts.length; i++) {
        if (i == 1) continue;
        await enterAndUse(tester, parts[i]);
      }
      expect(find.text(l10n.enrollNewDeviceTitle), findsOneWidget);
    });

    testWidgets('a rotating series shows the parts, the missing ones and the '
        'time of a round', (tester) async {
      final parts = hardwareHashParts(
        record(groupTag: 'Bern_DE'),
        partSize: 40,
      );
      final count = parts.length;
      expect(count, greaterThan(3));
      await pumpWorkspace(tester);
      await tester.tap(find.text(l10n.enrollScanButton));
      await tester.pumpAndSettle();
      expect(find.text(l10n.hashStartOver), findsNothing);
      // The camera joins in the middle of a round: part 3 comes first.
      await enterAndUse(tester, parts[2]);
      expect(find.text(l10n.hashProgress(1, count)), findsOneWidget);
      expect(find.text(l10n.hashCycleHint(count, count)), findsOneWidget);
      final missing = [
        for (var i = 1; i <= count; i++)
          if (i != 3) i,
      ];
      expect(
        find.text(l10n.hashMissingParts(missing.join(', '))),
        findsOneWidget,
      );
      await enterAndUse(tester, parts[0]);
      expect(find.text(l10n.hashProgress(2, count)), findsOneWidget);
      expect(
        find.text(
          l10n.hashMissingParts(
            [
              for (var i = 2; i <= count; i++)
                if (i != 3) i,
            ].join(', '),
          ),
        ),
        findsOneWidget,
      );
      await tester.tap(find.text(l10n.hashStartOver));
      await tester.pumpAndSettle();
      expect(find.text(l10n.hashWaitingFirst), findsOneWidget);
      expect(find.text(l10n.hashStartOver), findsNothing);
    });
    testWidgets(
      '20 and more codes show green scanned and red missing numbers',
      (tester) async {
        // 9000 characters of hardware hash in parts of 400 give 23 codes.
        final parts = hardwareHashParts(
          HardwareHashRecord.validated(
            serial: 'NEW-0001',
            hardwareHash: 'QUJD' * 2250,
            groupTag: 'Bern_DE',
          ),
          partSize: 400,
        );
        final count = parts.length;
        expect(count, greaterThanOrEqualTo(20));
        await pumpWorkspace(tester);
        await tester.tap(find.text(l10n.enrollScanButton));
        await tester.pumpAndSettle();
        Color? colorOf(int i, String state) {
          final box = tester.widget<Container>(
            find.byKey(ValueKey('part-$i-$state')),
          );
          return (box.decoration as BoxDecoration).color;
        }

        await enterAndUse(tester, parts[6]);
        expect(find.byKey(const ValueKey('part-7-ok')), findsOneWidget);
        expect(colorOf(7, 'ok'), partScannedColor);
        for (final i in [1, 8, count]) {
          expect(colorOf(i, 'missing'), partMissingColor);
        }
        await enterAndUse(tester, parts[7]);
        expect(find.byKey(const ValueKey('part-8-ok')), findsOneWidget);
        expect(find.byKey(const ValueKey('part-8-missing')), findsNothing);
        expect(find.byKey(const ValueKey('part-1-missing')), findsOneWidget);
        expect(find.text(l10n.hashProgress(2, count)), findsOneWidget);
      },
    );

    testWidgets('text that is no hardware hash shows the reason', (
      tester,
    ) async {
      await pumpWorkspace(tester);
      await tester.tap(find.text(l10n.enrollScanButton));
      await tester.pumpAndSettle();
      await enterAndUse(tester, 'PF4X81');
      expect(find.text(l10n.msgHashFormatInvalid), findsOneWidget);
      expect(find.text(l10n.enrollNewDeviceTitle), findsNothing);
    });
  });

  group('settings page', () {
    testWidgets('fills in tag, user and groups from the QR codes', (
      tester,
    ) async {
      await pumpEnroll(
        tester,
        record(
          groupTag: 'Bern_DE',
          user: 'PETER@contoso.com',
          groups: ['autopilot – bern_de'],
        ),
      );
      expect(find.text('Bern_DE'), findsWidgets);
      expect(find.text('Peter Parker'), findsOneWidget);
      expect(
        find.widgetWithText(InputChip, 'Autopilot – Bern_DE'),
        findsOneWidget,
      );
      expect(find.textContaining('Not found in this tenant'), findsNothing);
    });

    testWidgets('names that do not exist in the tenant are reported', (
      tester,
    ) async {
      await pumpEnroll(
        tester,
        record(user: 'nobody@example.invalid', groups: ['Does not exist']),
      );
      expect(
        find.text(
          l10n.enrollPrefillMissing('nobody@example.invalid, Does not exist'),
        ),
        findsOneWidget,
      );
      expect(find.text(l10n.enrollUserNone), findsWidgets);
      expect(find.byType(InputChip), findsNothing);
    });

    testWidgets('a new group tag from the QR codes needs a confirmation', (
      tester,
    ) async {
      await pumpEnroll(tester, record(groupTag: 'Brand New'));
      expect(find.text(l10n.enrollTagFromCode('Brand New')), findsOneWidget);
      // Not selected before the confirmation.
      expect(find.text(l10n.groupTagNewItem('Brand New')), findsNothing);
      await tester.tap(find.text(l10n.enrollTagFromCodeAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.groupTagConfirmTitle), findsOneWidget);
      await tester.tap(find.text(l10n.groupTagConfirmAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.groupTagNewItem('Brand New')), findsOneWidget);
      expect(find.text(l10n.enrollTagFromCode('Brand New')), findsNothing);
    });

    testWidgets('declining the new group tag keeps it unselected', (
      tester,
    ) async {
      await pumpEnroll(tester, record(groupTag: 'Brand New'));
      await tester.tap(find.text(l10n.enrollTagFromCodeAction));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      expect(find.text(l10n.groupTagNewItem('Brand New')), findsNothing);
      expect(find.text(l10n.enrollTagFromCode('Brand New')), findsOneWidget);
    });

    testWidgets('a group can be searched, added and removed', (tester) async {
      await pumpEnroll(tester, record());
      expect(find.text(l10n.enrollNoGroups), findsOneWidget);
      await tester.tap(find.text(l10n.enrollAddGroup));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, l10n.groupPickerLabel),
        'Autopilot',
      );
      await tester.tap(find.text(l10n.pickerSearch));
      await tester.pumpAndSettle();
      expect(find.text('Autopilot – Kiosk devices'), findsOneWidget);
      await tester.tap(find.text('Autopilot – Kiosk devices'));
      await tester.pumpAndSettle();
      expect(find.byType(InputChip), findsOneWidget);
      await tester.tap(find.byTooltip(l10n.enrollRemoveGroup));
      await tester.pumpAndSettle();
      expect(find.byType(InputChip), findsNothing);
    });

    testWidgets('the user can be removed and chosen again', (tester) async {
      await pumpEnroll(tester, record(user: 'peter@contoso.com'));
      expect(find.text('Peter Parker'), findsOneWidget);
      await tester.tap(find.text(l10n.removeAssignment));
      await tester.pumpAndSettle();
      expect(find.text(l10n.enrollUserNone), findsOneWidget);
      await tester.tap(find.text(l10n.selectUser));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, l10n.pickerLabel),
        'peter',
      );
      await tester.tap(find.text(l10n.pickerSearch));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Peter Parker').last);
      await tester.pumpAndSettle();
      expect(find.text('Peter Parker'), findsOneWidget);
    });

    testWidgets('adds the device to the queue and sends nothing', (
      tester,
    ) async {
      final repo = ScriptedRepository();
      final queue = testQueue(repo);
      await pumpEnroll(
        tester,
        demoHardwareHash(),
        repository: repo,
        queue: queue,
      );
      await tester.tap(find.text(l10n.enrollStart));
      await tester.pumpAndSettle();
      expect(find.byType(EnrollScreen), findsNothing);
      final item = queue.items.single;
      expect(item.state, QueueState.queued);
      expect(item.plan.groupTag, 'Bern_DE');
      expect(item.plan.user!.upn, 'peter@contoso.com');
      expect(item.plan.groups.single.name, 'Autopilot – Bern_DE');
      expect((await repo.devices()).devices, hasLength(2));
    });

    testWidgets('the same serial number cannot be queued twice', (
      tester,
    ) async {
      final repo = DemoRepository();
      final queue = queueOf(repo, [record()]);
      await pumpEnroll(tester, record(), repository: repo, queue: queue);
      await tester.tap(find.text(l10n.enrollStart));
      await tester.pumpAndSettle();
      expect(find.byType(EnrollScreen), findsOneWidget);
      expect(
        find.text(l10n.msgEnrollQueueDuplicate('NEW-0001')),
        findsOneWidget,
      );
      expect(queue.items, hasLength(1));
    });
  });

  group('queue page', () {
    testWidgets('an empty queue says what to do', (tester) async {
      final repo = DemoRepository();
      await pumpQueue(tester, testQueue(repo), repo);
      expect(find.text(l10n.enrollQueueEmpty), findsOneWidget);
    });

    testWidgets('starting declines and confirms, then all run in parallel', (
      tester,
    ) async {
      final repo = DemoRepository();
      final queue = queueOf(repo, [
        demoHardwareHash(1),
        demoHardwareHash(2),
        demoHardwareHash(3),
      ]);
      await pumpQueue(tester, queue, repo);
      expect(find.text('${l10n.enrollStateQueued}: 3'), findsOneWidget);

      await tester.tap(find.text('${l10n.enrollQueueStartAll} (3)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      expect(queue.count(QueueState.queued), 3);
      expect((await repo.devices()).devices, hasLength(2));

      await tester.tap(find.text('${l10n.enrollQueueStartAll} (3)'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.confirmDemo));
      await tester.pump();
      // All three run at the same time and show their current step.
      expect(queue.count(QueueState.running), 3);
      expect(find.textContaining(l10n.enrollStateRunning), findsWidgets);
      expect(find.text(l10n.enrollBackgroundNote), findsOneWidget);
      expect(
        find.textContaining(l10n.enrollStepOf(2, 7, l10n.enrollStepImport)),
        findsWidgets,
      );

      await pumpUntil(tester, () => queue.allDone);
      await tester.pump();
      expect(find.text('${l10n.enrollStateReady}: 3'), findsOneWidget);
      expect(find.text(l10n.enrollQueueReadyTitle), findsOneWidget);
      expect(find.text(l10n.enrollQueueReadyBody), findsOneWidget);
      final devices = (await repo.devices()).devices;
      expect(devices.map((d) => d.serial), contains('DEMO-NEW-0003'));
      expect(devices, hasLength(5));
    });

    testWidgets('a device can be opened to see every step', (tester) async {
      final repo = DemoRepository();
      final queue = queueOf(repo, [demoHardwareHash()]);
      await pumpQueue(tester, queue, repo);
      expect(find.text(l10n.enrollStepImport), findsNothing);
      await tester.tap(find.textContaining('DEMO-NEW-0001'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.groupTagLabel), findsOneWidget);
      expect(find.text('Bern_DE'), findsOneWidget);
      queue.startAll();
      await pumpUntil(tester, () => queue.allDone);
      await tester.pump();
      for (final step in [
        l10n.enrollStepCheck,
        l10n.enrollStepImport,
        l10n.enrollStepRegister,
        l10n.enrollStepGroupTag,
        l10n.enrollStepUser,
        l10n.enrollStepGroups,
        l10n.enrollStepProfile,
      ]) {
        // The profile step has the same name as the switch above the list.
        expect(find.text(step), findsWidgets, reason: step);
      }
      // The sample has no groups, so that step is skipped.
      expect(find.text(l10n.enrollStatusDone), findsNWidgets(6));
      expect(find.text(l10n.enrollStatusSkipped), findsOneWidget);
      expect(find.text(l10n.enrollOpenDevice), findsOneWidget);
    });

    testWidgets('without waiting for the profile a device is registered', (
      tester,
    ) async {
      final repo = DemoRepository();
      final queue = queueOf(repo, [demoHardwareHash()]);
      await pumpQueue(tester, queue, repo);
      await tester.tap(find.text(l10n.enrollWaitProfileTitle));
      await tester.pumpAndSettle();
      expect(queue.waitForProfile, isFalse);
      queue.startAll();
      await pumpUntil(tester, () => queue.allDone);
      await tester.pump();
      expect(find.text('${l10n.enrollStateRegistered}: 1'), findsOneWidget);
      expect(find.textContaining(l10n.enrollHintRegistered), findsOneWidget);
    });

    testWidgets('a device that is already registered fails alone', (
      tester,
    ) async {
      final repo = DemoRepository();
      final queue = queueOf(repo, [
        record(serial: 'DEMO-PF4X81'),
        demoHardwareHash(),
      ]);
      await pumpQueue(tester, queue, repo);
      queue.startAll();
      await pumpUntil(tester, () => queue.allDone);
      await tester.pump();
      expect(find.text('${l10n.enrollStateFailed}: 1'), findsOneWidget);
      expect(find.text('${l10n.enrollStateReady}: 1'), findsOneWidget);
      expect(
        find.textContaining('already registered in Autopilot'),
        findsOneWidget,
      );
      expect(find.text(l10n.enrollIncompleteTitle), findsOneWidget);
    });

    testWidgets('one device is removed only after the confirmation', (
      tester,
    ) async {
      final repo = DemoRepository();
      final queue = queueOf(repo, [demoHardwareHash(1), demoHardwareHash(2)]);
      await pumpQueue(tester, queue, repo);
      await tester.tap(find.byTooltip(l10n.enrollQueueRemove).first);
      await tester.pumpAndSettle();
      expect(find.text(l10n.enrollQueueRemoveTitle), findsOneWidget);
      expect(
        find.text(l10n.enrollQueueRemoveBody('DEMO-NEW-0001')),
        findsOneWidget,
      );
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      expect(queue.items, hasLength(2));

      await tester.tap(find.byTooltip(l10n.enrollQueueRemove).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.enrollQueueRemoveAction));
      await tester.pumpAndSettle();
      expect(queue.items.single.serial, 'DEMO-NEW-0002');
      expect(find.textContaining('DEMO-NEW-0001'), findsNothing);
    });

    testWidgets('the whole queue is cleared only after the confirmation', (
      tester,
    ) async {
      final repo = DemoRepository();
      final queue = queueOf(repo, [demoHardwareHash(1), demoHardwareHash(2)]);
      await pumpQueue(tester, queue, repo);
      await tester.tap(find.text(l10n.enrollQueueClear));
      await tester.pumpAndSettle();
      expect(find.text(l10n.enrollQueueClearTitle), findsOneWidget);
      expect(find.text(l10n.enrollQueueClearBody(2)), findsOneWidget);
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      expect(queue.items, hasLength(2));

      await tester.tap(find.text(l10n.enrollQueueClear));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.enrollQueueRemoveAction));
      await tester.pumpAndSettle();
      expect(queue.isEmpty, isTrue);
      expect(find.text(l10n.enrollQueueEmpty), findsOneWidget);
    });

    testWidgets('removing a running device stops it', (tester) async {
      final repo = DemoRepository();
      final queue = queueOf(repo, [demoHardwareHash(1), demoHardwareHash(2)]);
      await pumpQueue(tester, queue, repo);
      queue.startAll();
      await tester.pump();
      final first = queue.items.first;
      await tester.tap(find.byTooltip(l10n.enrollQueueRemove).first);
      // The running progress indicators never settle.
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(find.text(l10n.enrollQueueRemoveAction));
      await tester.pump();
      expect(first.run!.cancelled, isTrue);
      await pumpUntil(tester, () => queue.allDone);
      expect(queue.items.single.state, QueueState.ready);
    });
  });
}
