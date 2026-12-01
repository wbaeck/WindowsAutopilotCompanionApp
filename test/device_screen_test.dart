// -----------------------------------------------------------------------------
// File:        test/device_screen_test.dart
// Module:      Tests / UI / Device
// Description: Widget tests for lib/ui/device_screen.dart: editing planned
//              name and group tag with confirmation, validation, optimistic
//              concurrency check, user assignment and removal, scanning a
//              device name into the draft, Intune/Entra context display and
//              the discard-draft guard on back navigation.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Group tag dropdown:
// |         |            |                                   | existing tags,
// |         |            |                                   | clear, confirmed
// |         |            |                                   | new tags, errors.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/ui/device_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/test_support.dart';

const unassignedId = '11111111-1111-4111-8111-111111111111';
const assignedId = '22222222-2222-4222-8222-222222222222';

Finder get nameField =>
    find.widgetWithText(TextFormField, 'Planned Windows device name');
Finder get tagField => find.byType(DropdownButtonFormField<String>);

/// Opens the group tag dropdown and taps the entry with [label].
Future<void> selectTag(WidgetTester tester, String label) async {
  await tester.ensureVisible(tagField);
  await tester.tap(tagField);
  await tester.pumpAndSettle();
  // The selected entry also shows in the field itself; the menu comes last.
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

/// Adds a new group tag through the dialog and the confirmation.
Future<void> addTag(WidgetTester tester, String name) async {
  await selectTag(tester, 'Add new group tag …');
  await tester.enterText(
    find.widgetWithText(TextFormField, 'Name of the new group tag'),
    name,
  );
  await tester.tap(find.text('Continue'));
  await tester.pumpAndSettle();
}

/// The tag currently shown in the dropdown field.
String selectedTag(WidgetTester tester) {
  final field = tester.widget<DropdownButtonFormField<String>>(tagField);
  return field.initialValue ?? '';
}

/// Pushes the device page on top of a simple home page.
Future<ScriptedRepository> pumpDevice(
  WidgetTester tester, {
  String id = unassignedId,
  ScriptedRepository? repository,
}) async {
  setSurface(tester, const Size(1440, 2600));
  final repo = repository ?? ScriptedRepository();
  final device = await repo.device(id);
  await tester.pumpWidget(
    hostFor(
      Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: FilledButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => DeviceScreen(
                    repository: repo,
                    initial: device,
                    demo: true,
                  ),
                ),
              ),
              child: const Text('home'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('home'));
  await tester.pumpAndSettle();
  return repo;
}

Future<void> tapText(WidgetTester tester, String text) async {
  // enterText does not rebuild; settle so buttons reflect the new draft.
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.text(text).last);
  await tester.tap(find.text(text).last);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('shows device values and the demo notice', (tester) async {
    await pumpDevice(tester);
    expect(find.text('Configure device'), findsOneWidget);
    expect(find.text('DEMO • No real devices are changed.'), findsOneWidget);
    expect(find.text('S/N DEMO-PF4X81'), findsOneWidget);
    expect(find.text('CC-ZRH-042'), findsWidgets);
    expect(find.text('No user assigned'), findsOneWidget);
    expect(find.textContaining('No Intune record yet'), findsOneWidget);
    expect(find.text('No Entra device identity found yet.'), findsOneWidget);
  });

  group('save configuration', () {
    testWidgets('confirmed change is written to the repository', (
      tester,
    ) async {
      final repo = await pumpDevice(tester);
      await tester.enterText(nameField, 'CC-ZRH-099');
      await selectTag(tester, 'Bern_DE');
      await tapText(tester, 'Review & save changes');
      expect(find.text('Change Autopilot configuration?'), findsOneWidget);
      expect(find.textContaining('CC-ZRH-042 → CC-ZRH-099'), findsOneWidget);
      await tapText(tester, 'Apply in demo');
      expect(
        find.text('Demo change applied. Reload to see the current state.'),
        findsOneWidget,
      );
      final stored = await repo.device(unassignedId);
      expect(stored.name, 'CC-ZRH-099');
      expect(stored.groupTag, 'Bern_DE');
    });

    testWidgets('cancel keeps the cloud state unchanged', (tester) async {
      final repo = await pumpDevice(tester);
      await tester.enterText(nameField, 'CC-ZRH-099');
      await tapText(tester, 'Review & save changes');
      await tapText(tester, 'Cancel');
      expect((await repo.device(unassignedId)).name, 'CC-ZRH-042');
    });

    testWidgets('invalid name blocks saving without a dialog', (tester) async {
      await pumpDevice(tester);
      await tester.enterText(nameField, 'BAD_NAME!');
      await tapText(tester, 'Review & save changes');
      expect(find.text('Change Autopilot configuration?'), findsNothing);
      expect(
        find.text('1–15 characters: letters, digits, hyphen; not digits only.'),
        findsOneWidget,
      );
    });

    testWidgets('concurrent cloud change is detected and nothing is written', (
      tester,
    ) async {
      final repo = await pumpDevice(tester);
      final original = await repo.device(unassignedId);
      await repo.update(original, 'CC-OTHER-1', original.groupTag);
      await tester.enterText(nameField, 'CC-ZRH-099');
      await tapText(tester, 'Review & save changes');
      await tapText(tester, 'Apply in demo');
      expect(find.textContaining('changed in the meantime'), findsOneWidget);
      expect((await repo.device(unassignedId)).name, 'CC-OTHER-1');
    });

    testWidgets('reload shows the new cloud state', (tester) async {
      await pumpDevice(tester);
      await tester.enterText(nameField, 'CC-ZRH-099');
      await tapText(tester, 'Review & save changes');
      await tapText(tester, 'Apply in demo');
      await tapText(tester, 'Reload cloud state');
      expect(find.textContaining('Data re-read from the demo'), findsOneWidget);
      expect(
        tester.widget<TextFormField>(nameField).controller!.text,
        'CC-ZRH-099',
      );
    });
  });

  group('group tag dropdown', () {
    bool saveEnabled(WidgetTester tester) =>
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Review & save changes'),
            )
            .onPressed !=
        null;

    testWidgets('lists the tags used in the tenant, no free typing', (
      tester,
    ) async {
      await pumpDevice(tester);
      expect(selectedTag(tester), 'Zurich • Engineering');
      expect(find.widgetWithText(TextFormField, 'Group Tag'), findsNothing);
      await tester.tap(tagField);
      await tester.pumpAndSettle();
      expect(find.text('Bern_DE'), findsOneWidget);
      // The current value shows in the field and in the menu.
      expect(find.text('Zurich • Engineering'), findsNWidgets(2));
      expect(find.text('No group tag'), findsOneWidget);
      expect(find.text('Add new group tag …'), findsOneWidget);
      expect(
        find.textContaining('Only group tags that are already used in Intune'),
        findsOneWidget,
      );
    });

    testWidgets('selecting an existing tag makes the draft saveable', (
      tester,
    ) async {
      await pumpDevice(tester);
      expect(saveEnabled(tester), isFalse);
      await selectTag(tester, 'Bern_DE');
      expect(selectedTag(tester), 'Bern_DE');
      expect(saveEnabled(tester), isTrue);
      await selectTag(tester, 'Zurich • Engineering');
      expect(saveEnabled(tester), isFalse);
    });

    testWidgets('the group tag can be cleared and saved', (tester) async {
      final repo = await pumpDevice(tester, id: assignedId);
      expect(selectedTag(tester), 'Bern_DE');
      await selectTag(tester, 'No group tag');
      expect(selectedTag(tester), '');
      await tapText(tester, 'Review & save changes');
      await tapText(tester, 'Apply in demo');
      expect((await repo.device(assignedId)).groupTag, isEmpty);
    });

    testWidgets('a new tag needs a confirmation before it is selected', (
      tester,
    ) async {
      final repo = await pumpDevice(tester);
      await addTag(tester, ' Lab ');
      expect(find.text('Create new group tag?'), findsOneWidget);
      expect(find.textContaining('“Lab” is not used by any'), findsOneWidget);
      // Nothing is selected before the confirmation.
      expect(selectedTag(tester), 'Zurich • Engineering');
      await tapText(tester, 'Create tag');
      expect(selectedTag(tester), 'Lab');
      expect(find.text('Lab (new)'), findsOneWidget);
      // The tag is only written with the normal save confirmation.
      expect(
        (await repo.device(unassignedId)).groupTag,
        'Zurich • Engineering',
      );
      await tapText(tester, 'Review & save changes');
      await tapText(tester, 'Apply in demo');
      expect((await repo.device(unassignedId)).groupTag, 'Lab');
    });

    testWidgets('declining the confirmation creates no tag', (tester) async {
      await pumpDevice(tester);
      await addTag(tester, 'Lab');
      await tapText(tester, 'Cancel');
      expect(selectedTag(tester), 'Zurich • Engineering');
      expect(saveEnabled(tester), isFalse);
      await tester.tap(tagField);
      await tester.pumpAndSettle();
      expect(find.text('Lab'), findsNothing);
      expect(find.text('Lab (new)'), findsNothing);
    });

    testWidgets('a tag that exists (any letter case) is selected as is', (
      tester,
    ) async {
      await pumpDevice(tester);
      await addTag(tester, 'bern_de');
      expect(find.text('Create new group tag?'), findsNothing);
      expect(selectedTag(tester), 'Bern_DE');
      expect(find.text('Bern_DE (new)'), findsNothing);
    });

    testWidgets('the dialog rejects a blank tag and control characters', (
      tester,
    ) async {
      await pumpDevice(tester);
      await addTag(tester, '');
      expect(find.text('New group tag'), findsOneWidget);
      expect(find.text('This field is required.'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Name of the new group tag'),
        'a\u0001b',
      );
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('No control characters allowed.'), findsOneWidget);
      expect(find.text('Create new group tag?'), findsNothing);
    });

    testWidgets('cancelling the dialog keeps the selection', (tester) async {
      await pumpDevice(tester);
      await selectTag(tester, 'Add new group tag …');
      // The field behind the dialog still shows the current tag.
      expect(find.text('New group tag'), findsOneWidget);
      expect(find.text('Add new group tag …'), findsNothing);
      expect(find.text('Zurich • Engineering'), findsOneWidget);
      await tapText(tester, 'Cancel');
      expect(selectedTag(tester), 'Zurich • Engineering');
      expect(find.text('Add new group tag …'), findsNothing);
      expect(find.text('Zurich • Engineering'), findsOneWidget);
    });

    testWidgets('the field waits for the tags from Intune', (tester) async {
      final gate = Completer<void>();
      await pumpDevice(tester, repository: ScriptedRepository(tagsGate: gate));
      expect(find.text('Loading group tags from Intune …'), findsOneWidget);
      expect(
        tester.widget<DropdownButtonFormField<String>>(tagField).onChanged,
        isNull,
      );
      gate.complete();
      await tester.pumpAndSettle();
      expect(find.text('Loading group tags from Intune …'), findsNothing);
      expect(
        tester.widget<DropdownButtonFormField<String>>(tagField).onChanged,
        isNotNull,
      );
    });

    testWidgets('the device keeps its own tag if the tenant list lacks it', (
      tester,
    ) async {
      await pumpDevice(tester, repository: ScriptedRepository(tags: const []));
      await tester.tap(tagField);
      await tester.pumpAndSettle();
      expect(find.text('Zurich • Engineering'), findsNWidgets(2));
      expect(find.text('Bern_DE'), findsNothing);
    });

    testWidgets(
      'a failed load shows the error, still allows clearing, retries',
      (tester) async {
        final repo = await pumpDevice(
          tester,
          repository: ScriptedRepository(failTags: true),
        );
        expect(find.text('HTTP 500: Graph error.'), findsOneWidget);
        expect(find.text('Reload group tags'), findsOneWidget);
        await selectTag(tester, 'No group tag');
        expect(selectedTag(tester), '');
        repo.failTags = false;
        await tapText(tester, 'Reload group tags');
        expect(find.text('HTTP 500: Graph error.'), findsNothing);
        await tester.tap(tagField);
        await tester.pumpAndSettle();
        expect(find.text('Bern_DE'), findsOneWidget);
      },
    );

    testWidgets('reloading the device reads the tags again', (tester) async {
      final repo = await pumpDevice(tester);
      expect(repo.calls.where((c) => c == 'groupTags').length, 1);
      await tester.tap(find.byTooltip('Reload state'));
      await tester.pumpAndSettle();
      expect(repo.calls.where((c) => c == 'groupTags').length, 2);
    });
  });

  group('user assignment', () {
    testWidgets('short search shows a hint, then a user is assigned', (
      tester,
    ) async {
      final repo = await pumpDevice(tester);
      await tapText(tester, 'Select user');
      expect(find.text('Search users in tenant'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextField, 'Name or UPN (prefix)'),
        'a',
      );
      await tapText(tester, 'Search');
      expect(
        find.text('Please enter at least two characters.'),
        findsOneWidget,
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Name or UPN (prefix)'),
        'peter',
      );
      await tapText(tester, 'Search');
      await tapText(tester, 'Peter Parker');
      expect(find.text('Assign Autopilot user?'), findsOneWidget);
      await tapText(tester, 'Apply in demo');
      expect(
        find.textContaining('Assignment request stored in the demo'),
        findsOneWidget,
      );
      expect(
        (await repo.device(unassignedId)).userPrincipalName,
        'peter@contoso.com',
      );
    });

    testWidgets('unknown user search shows no results', (tester) async {
      await pumpDevice(tester);
      await tapText(tester, 'Select user');
      await tester.enterText(
        find.widgetWithText(TextField, 'Name or UPN (prefix)'),
        'zz',
      );
      await tapText(tester, 'Search');
      expect(find.text('No users found.'), findsOneWidget);
    });

    testWidgets('assignment can be removed', (tester) async {
      final repo = await pumpDevice(tester, id: assignedId);
      expect(find.text('peter@contoso.com'), findsWidgets);
      await tapText(tester, 'Remove assignment');
      expect(find.text('Remove Autopilot assignment?'), findsOneWidget);
      await tapText(tester, 'Apply in demo');
      expect((await repo.device(assignedId)).userPrincipalName, isEmpty);
    });
  });

  group('scan device name', () {
    Future<void> scanName(WidgetTester tester, String code) async {
      await tester.tap(
        find.byTooltip('Read device name from QR code / barcode'),
      );
      await tester.pumpAndSettle();
      expect(find.text('Scan device name'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextField, 'Code content'),
        code,
      );
      await tester.tap(find.text('Use text'));
      await tester.pumpAndSettle();
    }

    testWidgets('accepted name only changes the draft', (tester) async {
      final repo = await pumpDevice(tester);
      await scanName(tester, 'CC-NEW-007');
      expect(find.text('Use scanned name?'), findsOneWidget);
      await tapText(tester, 'Apply in demo');
      expect(
        tester.widget<TextFormField>(nameField).controller!.text,
        'CC-NEW-007',
      );
      expect((await repo.device(unassignedId)).name, 'CC-ZRH-042');
    });

    testWidgets('invalid scanned name shows an error', (tester) async {
      await pumpDevice(tester);
      await scanName(tester, 'name with spaces');
      expect(find.text('Use scanned name?'), findsNothing);
      expect(
        find.text('1–15 characters: letters, digits, hyphen; not digits only.'),
        findsOneWidget,
      );
    });
  });

  group('Intune / Entra context', () {
    testWidgets('shows loaded values and an em dash for missing ones', (
      tester,
    ) async {
      await pumpDevice(
        tester,
        repository: ScriptedRepository(
          context: const DeviceContext(
            intune: {
              'deviceName': 'DESKTOP-ABC',
              'complianceState': 'compliant',
            },
            entra: {
              'displayName': 'DESKTOP-ABC',
              'trustType': 'AzureAd',
              'accountEnabled': true,
            },
          ),
        ),
      );
      expect(find.text('compliant'), findsOneWidget);
      expect(find.text('AzureAd'), findsOneWidget);
      expect(find.text('true'), findsOneWidget);
      expect(find.text('—'), findsWidgets);
    });

    testWidgets('load error offers a retry that recovers', (tester) async {
      final repo = await pumpDevice(
        tester,
        repository: ScriptedRepository(failContext: true),
      );
      expect(
        find.text('Intune/Entra data not fully loaded: HTTP 500: Graph error.'),
        findsOneWidget,
      );
      repo.failContext = false;
      await tapText(tester, 'Try again');
      expect(find.textContaining('No Intune record yet'), findsOneWidget);
    });
  });

  group('navigation guard', () {
    testWidgets('leaving with a draft asks first; cancel stays', (
      tester,
    ) async {
      await pumpDevice(tester);
      await tester.enterText(nameField, 'CC-DRAFT-1');
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Discard draft?'), findsOneWidget);
      await tapText(tester, 'Cancel');
      expect(find.text('Configure device'), findsOneWidget);
    });

    testWidgets('confirming discard returns to the previous page', (
      tester,
    ) async {
      await pumpDevice(tester);
      await tester.enterText(nameField, 'CC-DRAFT-1');
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tapText(tester, 'Apply in demo');
      expect(find.text('Configure device'), findsNothing);
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('without a draft back navigation is immediate', (tester) async {
      await pumpDevice(tester);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Discard draft?'), findsNothing);
      expect(find.text('home'), findsOneWidget);
    });
  });
}
