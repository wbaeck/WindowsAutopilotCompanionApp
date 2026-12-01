// -----------------------------------------------------------------------------
// File:        lib/data/enrollment_queue.dart
// Module:      Data / Enrollment
// Description: Queue of devices that are enrolled together. Devices are added
//              after the scan (nothing is sent to Microsoft yet); "start all"
//              then runs one [EnrollmentRun] per device, in parallel (at most
//              [EnrollmentQueue.maxParallel] at the same time, the others
//              wait for a free slot). The queue lives as long as the workspace,
//              so the runs go on while the user scans the next device or
//              switches the tab. Devices can be removed one by one or all at
//              once; a running enrollment is stopped by that.
//              The queue is only kept in memory: hardware hashes are never
//              written to disk.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Wolfgang Bäck                     | Initial version.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/foundation.dart';

import '../domain/models.dart';
import 'enrollment_service.dart';
import 'graph_repository.dart';

/// Overview state of one device in the queue.
enum QueueState {
  /// Added, not running (yet).
  queued,

  /// The enrollment runs.
  running,

  /// Registered, everything applied and the deployment profile is assigned.
  ready,

  /// Registered and applied, but the profile was not waited for.
  registered,

  /// Finished, but a step failed (the device may be registered anyway).
  attention,

  /// Stopped by a fatal failure (nothing imported or not registered).
  failed,

  /// Stopped by the user.
  stopped,
}

/// One device in the queue: its plan and, once started, its run.
class QueueItem {
  QueueItem(this.id, this.plan);

  /// Stable number of the item, unique within the queue.
  final int id;
  final EnrollmentPlan plan;

  /// `null` until the enrollment was started.
  EnrollmentRun? run;

  /// True after "start all" until the run exists; the item waits for a slot.
  bool requested = false;

  String get serial => plan.record.serial;

  QueueState get state {
    final run = this.run;
    if (run == null) return QueueState.queued;
    if (!run.finished) return QueueState.running;
    if (run.cancelled) return QueueState.stopped;
    if (run.fatal != null) return QueueState.failed;
    if (run.ready) return QueueState.ready;
    for (final step in EnrollStep.values) {
      if (run.status(step) == StepStatus.failed) return QueueState.attention;
    }
    return QueueState.registered;
  }

  /// True once nothing more happens with the item without user action.
  bool get done => state != QueueState.queued && state != QueueState.running;
}

/// The devices to enroll and their parallel processing.
class EnrollmentQueue extends ChangeNotifier {
  EnrollmentQueue(
    this.repository, {
    this.maxParallel = 10,
    this.pollInterval = const Duration(seconds: 5),
    this.delay,
  });

  final DeviceRepository repository;

  /// Most enrollments that run at the same time.
  final int maxParallel;
  final Duration pollInterval;

  /// Replaces the waiting time between two polls (tests).
  final Future<void> Function(Duration)? delay;

  final _items = <QueueItem>[];
  int _nextId = 1;
  bool _waitForProfile = true;
  bool _disposed = false;
  bool _pumping = false;

  /// The devices in the order they were added.
  List<QueueItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  /// Whether runs that start later wait for the deployment profile.
  bool get waitForProfile => _waitForProfile;

  set waitForProfile(bool value) {
    if (value == _waitForProfile) return;
    _waitForProfile = value;
    notifyListeners();
  }

  int count(QueueState state) => _items.where((i) => i.state == state).length;

  /// Devices that wait for "start all".
  int get queuedCount => count(QueueState.queued);

  /// Devices that are not finished (waiting for a slot or running).
  int get activeCount => _items
      .where(
        (i) => i.state == QueueState.running || i.requested && i.run == null,
      )
      .length;

  /// True when at least one running enrollment can skip its waiting.
  bool get canSkip => _items.any((i) => i.run?.canSkip ?? false);

  /// True when the queue has devices and all of them are finished.
  bool get allDone => _items.isNotEmpty && _items.every((i) => i.done);

  bool contains(String serial) =>
      _items.any((i) => i.serial.toLowerCase() == serial.toLowerCase());

  /// Adds a device. Throws [MessageCode.enrollQueueDuplicate] when a device
  /// with the same serial number is already in the queue.
  QueueItem add(EnrollmentPlan plan) {
    if (contains(plan.record.serial)) {
      throw AppFailure.of(MessageCode.enrollQueueDuplicate, [
        plan.record.serial,
      ]);
    }
    final item = QueueItem(_nextId++, plan);
    _items.add(item);
    notifyListeners();
    return item;
  }

  /// Removes [item]; a running enrollment is stopped after its current
  /// request.
  void remove(QueueItem item) {
    if (!_items.remove(item)) return;
    _release(item);
    _pump();
    notifyListeners();
  }

  /// Removes all devices (see [remove]).
  void clear() {
    for (final item in _items) {
      _release(item);
    }
    _items.clear();
    notifyListeners();
  }

  void _release(QueueItem item) {
    item.requested = false;
    item.run?.removeListener(_changed);
    item.run?.cancel();
  }

  /// Starts all devices that are waiting in the queue, in parallel.
  void startAll() {
    for (final item in _items) {
      if (item.run == null) item.requested = true;
    }
    _pump();
    notifyListeners();
  }

  /// Ends the waiting of all running enrollments that are waiting for the
  /// Entra object or the deployment profile.
  void skipWaitingAll() {
    for (final item in _items) {
      item.run?.skipWaiting();
    }
    notifyListeners();
  }

  void _changed() {
    if (_disposed) return;
    _pump();
    notifyListeners();
  }

  /// Starts requested items while there are free slots. A run reports its
  /// first state change while it is started; that nested call is ignored and
  /// the free slots are counted again for every item instead.
  void _pump() {
    if (_pumping) return;
    _pumping = true;
    try {
      for (final item in List.of(_items)) {
        final running = _items.where((i) => i.state == QueueState.running);
        if (running.length >= maxParallel) break;
        if (item.run != null || !item.requested) continue;
        _start(item);
      }
    } finally {
      _pumping = false;
    }
  }

  void _start(QueueItem item) {
    final run = EnrollmentRun(
      repository,
      item.plan,
      pollInterval: pollInterval,
      waitForProfile: _waitForProfile,
      delay: delay,
    );
    item.run = run;
    run.addListener(_changed);
    unawaited(run.run());
  }

  @override
  void dispose() {
    _disposed = true;
    for (final item in _items) {
      _release(item);
    }
    super.dispose();
  }
}
