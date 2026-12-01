// -----------------------------------------------------------------------------
// File:        test/enrollment_service_test.dart
// Module:      Tests / Data / Enrollment
// Description: Unit tests for EnrollmentRun: the happy path on the demo
//              repository, the fatal failures (already registered, import
//              error, time-out), problems in the optional steps, skipping the
//              wait, cancelling and waiting for the profile again. The delay
//              between polls is replaced so the tests run instantly.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/data/enrollment_service.dart';
import 'package:autopilot_companion/domain/hardware_hash.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';

const _hash = 'T0EAAAABQUJDREVGR0hJSktM';

HardwareHashRecord _record({String serial = 'NEW-0001'}) =>
    HardwareHashRecord.validated(serial: serial, hardwareHash: _hash);

/// Demo repository with hooks to break single calls.
class _Repo extends DemoRepository {
  ImportState? forcedImport;
  bool neverAssignProfile = false;
  bool failUpdate = false;
  bool failAssign = false;
  bool failGroups = false;
  bool noEntraObject = false;
  int syncCalls = 0;
  final calls = <String>[];

  @override
  Future<String> importHardwareHash(
    HardwareHashRecord record, {
    String groupTag = '',
  }) {
    calls.add('import');
    return super.importHardwareHash(record, groupTag: groupTag);
  }

  @override
  Future<ImportState> importState(String importId) {
    final forced = forcedImport;
    if (forced != null) return Future.value(forced);
    return super.importState(importId);
  }

  @override
  Future<void> syncAutopilot() async => syncCalls++;

  @override
  Future<AutopilotDevice> device(String id) async {
    final found = await super.device(id);
    if (neverAssignProfile) return found.copyWith(profileStatus: 'pending');
    if (noEntraObject) {
      return AutopilotDevice(
        id: found.id,
        serial: found.serial,
        profileStatus: found.profileStatus,
      );
    }
    return found;
  }

  @override
  Future<void> update(AutopilotDevice device, String name, String groupTag) {
    if (failUpdate) throw AppFailure.of(MessageCode.graphUnreachable);
    calls.add('update:$name:$groupTag');
    return super.update(device, name, groupTag);
  }

  @override
  Future<void> assign(AutopilotDevice device, DirectoryUser? user) {
    if (failAssign) throw AppFailure.of(MessageCode.graphUnreachable);
    return super.assign(device, user);
  }

  @override
  Future<void> addToGroup(AutopilotDevice device, DirectoryGroup group) {
    if (failGroups) throw AppFailure.of(MessageCode.graphUnreachable);
    return super.addToGroup(device, group);
  }
}

EnrollmentRun _run(
  _Repo repo,
  EnrollmentPlan plan, {
  Future<void> Function(Duration)? delay,
}) => EnrollmentRun(
  repo,
  plan,
  pollInterval: const Duration(seconds: 1),
  importTimeout: const Duration(seconds: 4),
  registerTimeout: const Duration(seconds: 4),
  profileTimeout: const Duration(seconds: 4),
  delay: delay ?? (_) async {},
);

void main() {
  test('enrolls a device with tag, name, user and groups', () async {
    final repo = _Repo();
    final plan = EnrollmentPlan(
      record: _record(),
      groupTag: 'Bern',
      computerName: 'CC-NEW-001',
      user: DemoRepository.demoUser,
      groups: [DemoRepository.demoGroups.first],
    );
    final run = _run(repo, plan);
    var changes = 0;
    run.addListener(() => changes++);
    await run.run();
    expect(run.finished, isTrue);
    expect(run.ready, isTrue);
    for (final step in EnrollStep.values) {
      expect(run.status(step), StepStatus.done, reason: '$step');
    }
    final device = run.device!;
    expect(device.serial, 'NEW-0001');
    expect(device.name, 'CC-NEW-001');
    expect(device.groupTag, 'Bern');
    expect(device.userPrincipalName, DemoRepository.demoUser.upn);
    expect(repo.memberships[device.id], {DemoRepository.demoGroups.first.id});
    expect(repo.syncCalls, greaterThan(0));
    expect(changes, greaterThan(EnrollStep.values.length));
    final stored = await repo.device(device.id);
    expect(stored.name, 'CC-NEW-001');
    expect(stored.profileAssigned, isTrue);
  });

  test('optional steps are skipped when nothing is chosen', () async {
    final run = _run(_Repo(), EnrollmentPlan(record: _record()));
    await run.run();
    expect(run.status(EnrollStep.groupTag), StepStatus.skipped);
    expect(run.status(EnrollStep.user), StepStatus.skipped);
    expect(run.status(EnrollStep.groups), StepStatus.skipped);
    expect(run.ready, isTrue);
  });

  test('the import carries the tag, so only a name needs an update', () async {
    final repo = _Repo();
    await _run(repo, EnrollmentPlan(record: _record(), groupTag: 'Bern')).run();
    expect(repo.calls.where((c) => c.startsWith('update')), isEmpty);
  });

  test('a device that is already registered stops the run', () async {
    final repo = _Repo();
    final run = _run(
      repo,
      EnrollmentPlan(record: _record(serial: 'demo-pf4x81')),
    );
    await run.run();
    expect(run.fatal?.code, MessageCode.enrollAlreadyRegistered);
    expect(run.status(EnrollStep.check), StepStatus.failed);
    expect(run.status(EnrollStep.import), StepStatus.waiting);
    expect(run.ready, isFalse);
    expect(repo.calls, isNot(contains('import')));
  });

  test('an import error from Microsoft stops the run', () async {
    final repo = _Repo()
      ..forcedImport = const ImportState(
        status: ImportStatus.error,
        errorCode: 806,
        errorName: 'ZtdDeviceAlreadyAssigned',
      );
    final run = _run(repo, EnrollmentPlan(record: _record()));
    await run.run();
    expect(run.fatal?.code, MessageCode.enrollImportFailed);
    expect(run.fatal?.message, contains('ZtdDeviceAlreadyAssigned'));
    expect(run.fatal?.message, contains('806'));
    expect(run.status(EnrollStep.import), StepStatus.failed);
    expect(run.status(EnrollStep.register), StepStatus.waiting);
  });

  test('an import that never finishes times out', () async {
    final repo = _Repo()
      ..forcedImport = const ImportState(status: ImportStatus.pending);
    final delays = <Duration>[];
    final run = _run(
      repo,
      EnrollmentPlan(record: _record()),
      delay: (d) async => delays.add(d),
    );
    await run.run();
    expect(run.fatal?.code, MessageCode.enrollTimeout);
    expect(delays, hasLength(4));
  });

  test('a failing name update does not stop the other steps', () async {
    final repo = _Repo()..failUpdate = true;
    final run = _run(
      repo,
      EnrollmentPlan(
        record: _record(),
        computerName: 'CC-1',
        user: DemoRepository.demoUser,
      ),
    );
    await run.run();
    expect(run.status(EnrollStep.groupTag), StepStatus.failed);
    expect(run.status(EnrollStep.user), StepStatus.done);
    expect(run.fatal, isNull);
    expect(run.ready, isFalse);
    expect(run.failures(EnrollStep.groupTag), hasLength(1));
  });

  test('a failing user assignment is reported', () async {
    final repo = _Repo()..failAssign = true;
    final run = _run(
      repo,
      EnrollmentPlan(record: _record(), user: DemoRepository.demoUser),
    );
    await run.run();
    expect(run.status(EnrollStep.user), StepStatus.failed);
    expect(run.ready, isFalse);
  });

  test('every group that cannot be joined is named', () async {
    final repo = _Repo()..failGroups = true;
    final run = _run(
      repo,
      EnrollmentPlan(record: _record(), groups: DemoRepository.demoGroups),
    );
    await run.run();
    expect(run.status(EnrollStep.groups), StepStatus.failed);
    final failures = run.failures(EnrollStep.groups);
    expect(failures, hasLength(DemoRepository.demoGroups.length));
    expect(failures.first.code, MessageCode.enrollGroupAddFailed);
    expect(
      failures.first.message,
      contains(DemoRepository.demoGroups.first.name),
    );
  });

  test('waiting for the Entra object times out as a failure', () async {
    final repo = _Repo()..noEntraObject = true;
    final run = _run(
      repo,
      EnrollmentPlan(
        record: _record(),
        groups: [DemoRepository.demoGroups.first],
      ),
    );
    await run.run();
    expect(run.status(EnrollStep.groups), StepStatus.failed);
    expect(
      run.failures(EnrollStep.groups).single.code,
      MessageCode.enrollEntraObjectMissing,
    );
  });

  test('the wait for the profile can be skipped and repeated', () async {
    final repo = _Repo()..neverAssignProfile = true;
    late EnrollmentRun run;
    run = _run(
      repo,
      EnrollmentPlan(record: _record()),
      delay: (_) async => run.skipWaiting(),
    );
    await run.run();
    expect(run.status(EnrollStep.profile), StepStatus.skipped);
    expect(run.ready, isFalse);
    expect(run.device, isNotNull);

    repo.neverAssignProfile = false;
    await run.waitForProfileAgain();
    expect(run.status(EnrollStep.profile), StepStatus.done);
    expect(run.ready, isTrue);
  });

  test('a profile that never arrives times out as a failure', () async {
    final repo = _Repo()..neverAssignProfile = true;
    final run = _run(repo, EnrollmentPlan(record: _record()));
    await run.run();
    expect(run.status(EnrollStep.profile), StepStatus.failed);
    expect(
      run.failures(EnrollStep.profile).single.code,
      MessageCode.enrollTimeout,
    );
    expect(run.fatal, isNull);
  });

  test('cancel stops the run', () async {
    final repo = _Repo()
      ..forcedImport = const ImportState(status: ImportStatus.pending);
    late EnrollmentRun run;
    run = _run(
      repo,
      EnrollmentPlan(record: _record()),
      delay: (_) async => run.cancel(),
    );
    await run.run();
    expect(run.finished, isTrue);
    expect(run.status(EnrollStep.register), StepStatus.waiting);
    expect(run.ready, isFalse);
  });

  test('run can only be started once', () async {
    final repo = _Repo();
    final run = _run(repo, EnrollmentPlan(record: _record()));
    await run.run();
    await run.run();
    expect(repo.calls.where((c) => c == 'import'), hasLength(1));
  });
}
