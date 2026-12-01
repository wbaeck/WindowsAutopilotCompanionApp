// -----------------------------------------------------------------------------
// File:        test/enrollment_queue_test.dart
// Module:      Tests / Data / Enrollment
// Description: Unit tests for EnrollmentQueue: duplicates, starting all devices
//              in parallel with the limit of free slots, the overview state of
//              every item (ready, registered, needs attention, failed,
//              stopped), removing single devices or all of them (also while
//              they run), skipping the waiting and the optional wait for the
//              deployment profile. The delay between polls is replaced so the
//              tests run instantly.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/data/enrollment_queue.dart';
import 'package:autopilot_companion/data/enrollment_service.dart';
import 'package:autopilot_companion/domain/hardware_hash.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';

const _hash = 'T0EAAAABQUJDREVGR0hJSktM';

EnrollmentPlan _plan(
  String serial, {
  List<DirectoryGroup> groups = const [],
  String groupTag = '',
}) => EnrollmentPlan(
  record: HardwareHashRecord.validated(serial: serial, hardwareHash: _hash),
  groups: groups,
  groupTag: groupTag,
);

/// Demo repository that counts how many device checks run at the same time
/// and can break single steps.
class _Repo extends DemoRepository {
  int inFlight = 0;
  int maxInFlight = 0;
  bool neverAssignProfile = false;
  bool failGroups = false;

  @override
  Future<DevicePage> devices({String serial = '', Uri? nextLink}) async {
    inFlight++;
    if (inFlight > maxInFlight) maxInFlight = inFlight;
    // Gives the other runs the chance to start before this one goes on.
    await Future<void>.delayed(Duration.zero);
    inFlight--;
    return super.devices(serial: serial, nextLink: nextLink);
  }

  @override
  Future<AutopilotDevice> device(String id) async {
    final found = await super.device(id);
    return neverAssignProfile
        ? found.copyWith(profileStatus: 'pending')
        : found;
  }

  @override
  Future<void> addToGroup(AutopilotDevice device, DirectoryGroup group) {
    if (failGroups) throw AppFailure.of(MessageCode.graphUnreachable);
    return super.addToGroup(device, group);
  }
}

EnrollmentQueue _queue(
  _Repo repo, {
  int maxParallel = 10,
  Future<void> Function(Duration)? delay,
}) => EnrollmentQueue(
  repo,
  maxParallel: maxParallel,
  pollInterval: const Duration(seconds: 1),
  delay: delay ?? (_) async {},
);

/// Waits until the queue has nothing left to do.
Future<void> _settle(EnrollmentQueue queue) async {
  for (var i = 0; i < 200 && !queue.allDone; i++) {
    await Future<void>.delayed(Duration.zero);
  }
  expect(queue.allDone, isTrue);
}

void main() {
  group('adding', () {
    test('keeps the order and starts nothing', () async {
      final repo = _Repo();
      final queue = _queue(repo);
      queue.add(_plan('B-1'));
      queue.add(_plan('A-2'));
      expect(queue.items.map((i) => i.serial), ['B-1', 'A-2']);
      expect(queue.queuedCount, 2);
      expect(queue.items.every((i) => i.run == null), isTrue);
      expect(queue.canSkip, isFalse);
      expect(queue.allDone, isFalse);
      expect(repo.maxInFlight, 0);
    });

    test('rejects the same serial number, ignoring case', () {
      final queue = _queue(_Repo());
      queue.add(_plan('PF4X81'));
      expect(
        () => queue.add(_plan('pf4x81')),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.enrollQueueDuplicate,
          ),
        ),
      );
      expect(queue.items, hasLength(1));
      expect(queue.contains('Pf4X81'), isTrue);
    });
  });

  group('starting', () {
    test('runs all devices in parallel', () async {
      final repo = _Repo();
      final queue = _queue(repo);
      for (final serial in ['N-1', 'N-2', 'N-3']) {
        queue.add(_plan(serial));
      }
      queue.startAll();
      // All runs exist at once, before any of them finished.
      expect(queue.count(QueueState.running), 3);
      await _settle(queue);
      expect(repo.maxInFlight, 3);
      expect(queue.count(QueueState.ready), 3);
      expect((await repo.devices()).devices, hasLength(5));
    });

    test('never runs more devices than there are free slots', () async {
      final repo = _Repo();
      final queue = _queue(repo, maxParallel: 2);
      for (var i = 1; i <= 5; i++) {
        queue.add(_plan('N-$i'));
      }
      queue.startAll();
      expect(queue.count(QueueState.running), 2);
      expect(queue.queuedCount, 3);
      expect(queue.activeCount, 5);
      await _settle(queue);
      expect(repo.maxInFlight, 2);
      expect(queue.count(QueueState.ready), 5);
    });

    test('a device added after "start all" waits for the next start', () async {
      final queue = _queue(_Repo());
      queue.add(_plan('N-1'));
      queue.startAll();
      queue.add(_plan('N-2'));
      expect(queue.items.last.state, QueueState.queued);
      for (var i = 0; i < 200 && !queue.items.first.done; i++) {
        await Future<void>.delayed(Duration.zero);
      }
      expect(queue.items.first.state, QueueState.ready);
      expect(queue.items.last.state, QueueState.queued);
      queue.startAll();
      await _settle(queue);
      expect(queue.items.last.state, QueueState.ready);
    });

    test('tells its listeners about the progress', () async {
      final queue = _queue(_Repo());
      var changes = 0;
      queue.addListener(() => changes++);
      queue.add(_plan('N-1'));
      queue.startAll();
      await _settle(queue);
      expect(changes, greaterThan(EnrollStep.values.length));
    });
  });

  group('overview state', () {
    test('a failing device does not stop the others', () async {
      final queue = _queue(_Repo());
      queue.add(_plan('DEMO-PF4X81'));
      queue.add(_plan('N-2'));
      queue.startAll();
      await _settle(queue);
      expect(queue.items.first.state, QueueState.failed);
      expect(
        queue.items.first.run!.fatal!.code,
        MessageCode.enrollAlreadyRegistered,
      );
      expect(queue.items.last.state, QueueState.ready);
    });

    test('a failed optional step needs attention', () async {
      final repo = _Repo()..failGroups = true;
      final queue = _queue(repo);
      queue.add(_plan('N-1', groups: [DemoRepository.demoGroups.first]));
      queue.startAll();
      await _settle(queue);
      expect(queue.items.single.state, QueueState.attention);
    });

    test('without the wait for the profile a device is registered', () async {
      final repo = _Repo()..neverAssignProfile = true;
      final queue = _queue(repo)..waitForProfile = false;
      queue.add(_plan('N-1'));
      queue.startAll();
      await _settle(queue);
      final item = queue.items.single;
      expect(item.state, QueueState.registered);
      expect(item.run!.status(EnrollStep.profile), StepStatus.skipped);
    });

    test('the profile setting is kept for runs that started before', () async {
      final repo = _Repo();
      final queue = _queue(repo);
      queue.add(_plan('N-1'));
      queue.startAll();
      queue.waitForProfile = false;
      await _settle(queue);
      expect(queue.items.single.state, QueueState.ready);
    });
  });

  group('skipping the waiting', () {
    test('ends the wait of all devices that wait for the profile', () async {
      final repo = _Repo()..neverAssignProfile = true;
      late final EnrollmentQueue queue;
      var skipped = 0;
      queue = _queue(
        repo,
        delay: (_) async {
          if (queue.canSkip) {
            skipped++;
            queue.skipWaitingAll();
          }
        },
      );
      queue.add(_plan('N-1'));
      queue.add(_plan('N-2'));
      queue.startAll();
      await _settle(queue);
      expect(skipped, greaterThan(0));
      for (final item in queue.items) {
        expect(item.state, QueueState.registered, reason: item.serial);
        expect(item.run!.status(EnrollStep.profile), StepStatus.skipped);
      }
    });

    test('does nothing while a device is in another step', () async {
      final queue = _queue(_Repo());
      queue.add(_plan('N-1'));
      queue.startAll();
      final run = queue.items.single.run!;
      expect(run.canSkip, isFalse);
      queue.skipWaitingAll();
      await _settle(queue);
      // The profile was still awaited: the skip did not leak into it.
      expect(queue.items.single.state, QueueState.ready);
    });
  });

  group('removing', () {
    test('a waiting device disappears', () {
      final queue = _queue(_Repo());
      final first = queue.add(_plan('N-1'));
      queue.add(_plan('N-2'));
      queue.remove(first);
      expect(queue.items.single.serial, 'N-2');
      expect(queue.contains('N-1'), isFalse);
    });

    test(
      'a running device is stopped and the next one takes its slot',
      () async {
        final repo = _Repo();
        final queue = _queue(repo, maxParallel: 1);
        final first = queue.add(_plan('N-1'));
        final second = queue.add(_plan('N-2'));
        queue.startAll();
        expect(first.state, QueueState.running);
        expect(second.state, QueueState.queued);
        queue.remove(first);
        expect(first.run!.cancelled, isTrue);
        expect(second.state, QueueState.running);
        await _settle(queue);
        expect(queue.items.single.state, QueueState.ready);
      },
    );

    test('a removed device can be added again', () {
      final queue = _queue(_Repo());
      final item = queue.add(_plan('N-1'));
      queue.remove(item);
      expect(() => queue.add(_plan('N-1')), returnsNormally);
    });

    test('clear stops everything and empties the queue', () async {
      final queue = _queue(_Repo());
      queue.add(_plan('N-1'));
      queue.add(_plan('N-2'));
      queue.startAll();
      final runs = queue.items.map((i) => i.run!).toList();
      queue.clear();
      expect(queue.isEmpty, isTrue);
      expect(runs.every((r) => r.cancelled), isTrue);
      expect(queue.allDone, isFalse);
      // The stopped runs end without a crash.
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);
    });

    test('a stopped run shows as stopped', () async {
      final repo = _Repo();
      late final EnrollmentQueue queue;
      queue = _queue(repo, delay: (_) async => queue.items.first.run!.cancel());
      final item = queue.add(_plan('N-1'));
      queue.startAll();
      await _settle(queue);
      expect(item.state, QueueState.stopped);
    });
  });
}
