// -----------------------------------------------------------------------------
// File:        lib/data/enrollment_service.dart
// Module:      Data / Enrollment
// Description: Runs the enrollment of a new device from its hardware hash and
//              waits until everything is done, so the technician only has to
//              restart the device and continue with Autopilot:
//                1. check    the serial number is not registered yet,
//                2. import   the hardware hash (like Get-WindowsAutopilotInfo
//                            -Online) and wait for Microsoft to finish,
//                3. register wait until the Autopilot device record exists,
//                4. tag      verify or set the group tag,
//                5. user     assign the primary user,
//                6. groups   add the Entra device object to the groups,
//                7. profile  wait until a deployment profile is assigned.
//              Steps 1-3 are fatal when they fail; steps 4-7 report their
//              problem and the run continues. The waiting steps can be skipped.
//              Polling uses an injectable delay so tests run instantly.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-12-01 | Wolfgang Bäck                     | Optional wait for
// |         |            |                                   | the profile,
// |         |            |                                   | canSkip, cancelled.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/foundation.dart';

import '../domain/hardware_hash.dart';
import '../domain/models.dart';
import 'graph_repository.dart';

/// The steps of an enrollment in the order they run.
enum EnrollStep { check, import, register, groupTag, user, groups, profile }

/// State of one [EnrollStep].
enum StepStatus { waiting, running, done, failed, skipped }

/// What to do with the new device.
class EnrollmentPlan {
  const EnrollmentPlan({
    required this.record,
    this.groupTag = '',
    this.computerName = '',
    this.user,
    this.groups = const [],
  });

  final HardwareHashRecord record;

  /// Group tag, empty for none.
  final String groupTag;

  /// Planned device name, empty to let the deployment profile decide.
  final String computerName;

  /// Primary user of the device, or `null`.
  final DirectoryUser? user;

  /// Security groups the device is added to.
  final List<DirectoryGroup> groups;
}

/// One enrollment. Listen to it to follow the progress.
class EnrollmentRun extends ChangeNotifier {
  EnrollmentRun(
    this.repository,
    this.plan, {
    this.pollInterval = const Duration(seconds: 5),
    this.importTimeout = const Duration(minutes: 15),
    this.registerTimeout = const Duration(minutes: 10),
    this.profileTimeout = const Duration(minutes: 20),
    this.waitForProfile = true,
    Future<void> Function(Duration)? delay,
  }) : _delay = delay ?? Future<void>.delayed;

  final DeviceRepository repository;
  final EnrollmentPlan plan;
  final Duration pollInterval;
  final Duration importTimeout;
  final Duration registerTimeout;
  final Duration profileTimeout;

  /// When false the run does not wait for the deployment profile: it ends
  /// after the settings are applied and the profile step is skipped.
  final bool waitForProfile;
  final Future<void> Function(Duration) _delay;

  final _status = {for (final s in EnrollStep.values) s: StepStatus.waiting};
  final _failures = {for (final s in EnrollStep.values) s: <AppFailure>[]};
  AutopilotDevice? _device;
  bool _finished = false;
  bool _started = false;
  bool _skip = false;
  bool _cancelled = false;
  AppFailure? _fatal;

  StepStatus status(EnrollStep step) => _status[step]!;

  /// Problems of [step] (the groups step can have one per group).
  List<AppFailure> failures(EnrollStep step) =>
      List.unmodifiable(_failures[step]!);

  /// The registered Autopilot device once the register step is done.
  AutopilotDevice? get device => _device;

  /// True when the run ended (successfully or not).
  bool get finished => _finished;

  /// True when the run was stopped with [cancel].
  bool get cancelled => _cancelled;

  /// The failure that stopped the run in steps 1–3, if any.
  AppFailure? get fatal => _fatal;

  /// Number of steps that are no longer waiting or running.
  int get completedSteps => _status.values
      .where((s) => s != StepStatus.waiting && s != StepStatus.running)
      .length;

  /// Step that currently runs, or `null`.
  EnrollStep? get current {
    for (final step in EnrollStep.values) {
      if (_status[step] == StepStatus.running) return step;
    }
    return null;
  }

  /// True while the run waits in a step that [skipWaiting] can end.
  bool get canSkip =>
      !_finished &&
      (current == EnrollStep.groups || current == EnrollStep.profile);

  /// True when the device is registered, everything chosen is applied and the
  /// deployment profile is assigned: it can be restarted for Autopilot.
  bool get ready =>
      _finished &&
      _fatal == null &&
      !_status.values.contains(StepStatus.failed) &&
      _status[EnrollStep.profile] == StepStatus.done;

  /// Gives up waiting in the current waiting step (groups or profile). Does
  /// nothing in the other steps, so no step is skipped by accident.
  void skipWaiting() {
    if (canSkip) _skip = true;
  }

  /// Stops the run after the current request.
  void cancel() {
    _cancelled = true;
  }

  void _set(EnrollStep step, StepStatus status, [AppFailure? failure]) {
    _status[step] = status;
    if (failure != null) _failures[step]!.add(failure);
    notifyListeners();
  }

  /// Runs all steps once. Calling it again does nothing.
  Future<void> run() async {
    if (_started) return;
    _started = true;
    try {
      await _check();
      await _import();
      await _register();
      await _applyTag();
      await _applyUser();
      await _applyGroups();
      await _waitProfile();
    } on _Stopped {
      // A fatal failure or cancel; the state is already recorded.
    } finally {
      _finished = true;
      notifyListeners();
    }
  }

  /// Waits again for the deployment profile after a time-out or a skip.
  Future<void> waitForProfileAgain() async {
    if (!_finished || _device == null) return;
    _finished = false;
    _skip = false;
    _failures[EnrollStep.profile]!.clear();
    try {
      await _waitProfile(force: true);
    } on _Stopped {
      // Cancelled.
    }
    _finished = true;
    notifyListeners();
  }

  Never _stop(EnrollStep step, AppFailure failure) {
    _fatal = failure;
    _set(step, StepStatus.failed, failure);
    throw const _Stopped();
  }

  void _checkCancelled() {
    if (_cancelled) throw const _Stopped();
  }

  /// Calls [probe] until it returns a value. Returns `null` when the wait was
  /// skipped (only if [skippable]); throws [AppFailure] on time-out.
  Future<T?> _poll<T>(
    Duration timeout,
    Future<T?> Function() probe, {
    bool skippable = false,
  }) async {
    var waited = Duration.zero;
    while (true) {
      _checkCancelled();
      final value = await probe();
      if (value != null) return value;
      if (skippable && _skip) {
        _skip = false;
        return null;
      }
      if (waited >= timeout) throw AppFailure.of(MessageCode.enrollTimeout);
      await _delay(pollInterval);
      waited += pollInterval;
    }
  }

  bool _notFound(AppFailure error) =>
      error.code == MessageCode.graphHttp && error.args.first == 404;

  Future<void> _check() async {
    _set(EnrollStep.check, StepStatus.running);
    try {
      final page = await repository.devices(serial: plan.record.serial);
      final exists = page.devices.any(
        (d) => d.serial.toLowerCase() == plan.record.serial.toLowerCase(),
      );
      if (exists) {
        throw AppFailure.of(MessageCode.enrollAlreadyRegistered, [
          plan.record.serial,
        ]);
      }
      _set(EnrollStep.check, StepStatus.done);
    } on AppFailure catch (error) {
      _stop(EnrollStep.check, error);
    }
  }

  Future<void> _import() async {
    _set(EnrollStep.import, StepStatus.running);
    try {
      final importId = await repository.importHardwareHash(
        plan.record,
        groupTag: plan.groupTag,
      );
      final state = (await _poll<ImportState>(importTimeout, () async {
        final state = await repository.importState(importId);
        return state.status.inProgress ? null : state;
      }))!;
      try {
        await repository.removeImport(importId);
      } on AppFailure {
        // The record is only bookkeeping; the device stays registered.
      }
      if (state.status == ImportStatus.error) {
        throw AppFailure.of(MessageCode.enrollImportFailed, [
          state.errorName.isEmpty ? 'unknown' : state.errorName,
          state.errorCode,
        ]);
      }
      _registrationId = state.registrationId;
      _set(EnrollStep.import, StepStatus.done);
    } on AppFailure catch (error) {
      _stop(EnrollStep.import, error);
    }
  }

  String _registrationId = '';

  Future<void> _register() async {
    _set(EnrollStep.register, StepStatus.running);
    try {
      try {
        await repository.syncAutopilot();
      } on AppFailure {
        // Sync is allowed only now and then; the device usually exists anyway.
      }
      var polls = 0;
      _device = await _poll<AutopilotDevice>(registerTimeout, () async {
        if (++polls % 12 == 0) {
          try {
            await repository.syncAutopilot();
          } on AppFailure {
            // Best effort.
          }
        }
        try {
          if (guidPattern.hasMatch(_registrationId)) {
            return await repository.device(_registrationId);
          }
          final page = await repository.devices(serial: plan.record.serial);
          for (final d in page.devices) {
            if (d.serial.toLowerCase() == plan.record.serial.toLowerCase()) {
              return d;
            }
          }
          return null;
        } on AppFailure catch (error) {
          if (_notFound(error)) return null;
          rethrow;
        }
      });
      _set(EnrollStep.register, StepStatus.done);
    } on AppFailure catch (error) {
      _stop(EnrollStep.register, error);
    }
  }

  Future<void> _applyTag() async {
    final wantedTag = plan.groupTag.trim();
    final wantedName = plan.computerName.trim();
    if (wantedTag.isEmpty && wantedName.isEmpty) {
      _set(EnrollStep.groupTag, StepStatus.skipped);
      return;
    }
    _set(EnrollStep.groupTag, StepStatus.running);
    final device = _device!;
    try {
      final tag = wantedTag.isEmpty ? device.groupTag : wantedTag;
      final name = wantedName.isEmpty ? device.name : wantedName;
      // The import already carries the group tag; the name needs this update.
      if (device.groupTag != tag || device.name != name) {
        await repository.update(device, name, tag);
        _device = device.copyWith(groupTag: tag, name: name);
      }
      _set(EnrollStep.groupTag, StepStatus.done);
    } on AppFailure catch (error) {
      _set(EnrollStep.groupTag, StepStatus.failed, error);
    }
  }

  Future<void> _applyUser() async {
    final user = plan.user;
    if (user == null) {
      _set(EnrollStep.user, StepStatus.skipped);
      return;
    }
    _set(EnrollStep.user, StepStatus.running);
    try {
      await repository.assign(_device!, user);
      _device = _device!.copyWith(
        userPrincipalName: user.upn,
        userDisplayName: user.name,
      );
      _set(EnrollStep.user, StepStatus.done);
    } on AppFailure catch (error) {
      _set(EnrollStep.user, StepStatus.failed, error);
    }
  }

  Future<void> _applyGroups() async {
    if (plan.groups.isEmpty) {
      _set(EnrollStep.groups, StepStatus.skipped);
      return;
    }
    _set(EnrollStep.groups, StepStatus.running);
    _skip = false;
    try {
      // The Entra device object appears a little after the registration.
      AutopilotDevice? device;
      var timedOut = false;
      try {
        device = await _poll<AutopilotDevice>(registerTimeout, () async {
          final fresh = await repository.device(_device!.id);
          return fresh.hasEntraDevice ? fresh : null;
        }, skippable: true);
      } on AppFailure catch (error) {
        if (error.code != MessageCode.enrollTimeout) rethrow;
        timedOut = true;
      }
      if (device == null) {
        _set(
          EnrollStep.groups,
          timedOut ? StepStatus.failed : StepStatus.skipped,
          AppFailure.of(MessageCode.enrollEntraObjectMissing),
        );
        return;
      }
      _device = device;
      var failed = false;
      for (final group in plan.groups) {
        _checkCancelled();
        try {
          await repository.addToGroup(device, group);
        } on AppFailure {
          failed = true;
          _failures[EnrollStep.groups]!.add(
            AppFailure.of(MessageCode.enrollGroupAddFailed, [group.name]),
          );
        }
      }
      _set(EnrollStep.groups, failed ? StepStatus.failed : StepStatus.done);
    } on AppFailure catch (error) {
      _set(EnrollStep.groups, StepStatus.failed, error);
    }
  }

  Future<void> _waitProfile({bool force = false}) async {
    _skip = false;
    if (!waitForProfile && !force) {
      _set(EnrollStep.profile, StepStatus.skipped);
      return;
    }
    _set(EnrollStep.profile, StepStatus.running);
    try {
      final device = await _poll<AutopilotDevice>(profileTimeout, () async {
        final fresh = await repository.device(_device!.id);
        return fresh.profileAssigned ? fresh : null;
      }, skippable: true);
      if (device == null) {
        _set(EnrollStep.profile, StepStatus.skipped);
      } else {
        _device = device;
        _set(EnrollStep.profile, StepStatus.done);
      }
    } on AppFailure catch (error) {
      _set(EnrollStep.profile, StepStatus.failed, error);
    }
  }
}

class _Stopped implements Exception {
  const _Stopped();
}
