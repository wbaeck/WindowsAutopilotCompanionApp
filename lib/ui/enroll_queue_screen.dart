// -----------------------------------------------------------------------------
// File:        lib/ui/enroll_queue_screen.dart
// Module:      UI / Enrollment
// Description: The enrollment queue: all scanned devices on one page. "Start
//              all" imports them into Windows Autopilot in parallel; every
//              device shows its current step and result at a glance and can
//              be expanded to see all seven steps. Single devices or the whole
//              queue can be removed (with confirmation), and the waiting for
//              the deployment profile can be skipped for all or one device.
//              The runs are owned by the [EnrollmentQueue], so this page can be
//              closed while the enrollments go on.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Wolfgang Bäck                     | Initial version.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';

import '../data/enrollment_queue.dart';
import '../data/enrollment_service.dart';
import '../data/graph_repository.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'device_screen.dart';
import 'enroll_steps.dart';
import 'theme.dart';

/// Asks for confirmation (a dialog with [title] and [body]); true when the
/// user chose the action.
Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
  bool destructive = false,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(body)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          FilledButton(
            style: destructive
                ? FilledButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.error,
                    foregroundColor: Theme.of(context).colorScheme.onError,
                  )
                : null,
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;

/// Asks to start all waiting devices of [queue] and starts them when
/// confirmed. Only then is anything sent to Microsoft.
Future<void> confirmStartQueue(
  BuildContext context,
  EnrollmentQueue queue, {
  required bool demo,
}) async {
  final l10n = AppLocalizations.of(context);
  final ok = await confirmDialog(
    context,
    title: l10n.enrollConfirmTitle,
    body: l10n.enrollQueueStartBody(queue.queuedCount, queue.maxParallel),
    action: demo ? l10n.confirmDemo : l10n.enrollConfirmAction,
  );
  if (ok) queue.startAll();
}

/// Overview of all devices in [queue] with the actions to run and clean it.
class EnrollQueueScreen extends StatefulWidget {
  const EnrollQueueScreen({
    super.key,
    required this.queue,
    required this.repository,
    required this.demo,
  });

  final EnrollmentQueue queue;
  final DeviceRepository repository;
  final bool demo;

  @override
  State<EnrollQueueScreen> createState() => _EnrollQueueScreenState();
}

class _EnrollQueueScreenState extends State<EnrollQueueScreen> {
  // Items whose step list is open.
  final _expanded = <int>{};

  EnrollmentQueue get _queue => widget.queue;

  Future<void> _startAll() =>
      confirmStartQueue(context, _queue, demo: widget.demo);
  Future<void> _remove(QueueItem item) async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(
      context,
      title: l10n.enrollQueueRemoveTitle,
      body: l10n.enrollQueueRemoveBody(item.serial),
      action: l10n.enrollQueueRemoveAction,
      destructive: true,
    );
    if (ok && mounted) _queue.remove(item);
  }

  Future<void> _clear() async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(
      context,
      title: l10n.enrollQueueClearTitle,
      body: l10n.enrollQueueClearBody(_queue.items.length),
      action: l10n.enrollQueueRemoveAction,
      destructive: true,
    );
    if (ok && mounted) _queue.clear();
  }

  Future<void> _openDevice(QueueItem item) async {
    final device = item.run?.device;
    if (device == null) return;
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => DeviceScreen(
          repository: widget.repository,
          initial: device,
          demo: widget.demo,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: _queue,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: Text(l10n.enrollQueueTitle)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: _queue.isEmpty ? _empty(l10n) : _content(l10n),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _empty(AppLocalizations l10n) => [
    const SizedBox(height: 48),
    Icon(
      Icons.playlist_add_rounded,
      size: 64,
      color: Theme.of(context).colorScheme.outline,
    ),
    const SizedBox(height: 16),
    Text(l10n.enrollQueueEmpty, textAlign: TextAlign.center),
  ];

  List<Widget> _content(AppLocalizations l10n) {
    final scheme = Theme.of(context).colorScheme;
    return [
      Text(l10n.enrollQueueIntro),
      const SizedBox(height: 16),
      _summary(l10n),
      const SizedBox(height: 16),
      Card(
        child: SwitchListTile(
          value: _queue.waitForProfile,
          onChanged: (value) => _queue.waitForProfile = value,
          title: Text(l10n.enrollWaitProfileTitle),
          subtitle: Text(l10n.enrollWaitProfileHelp),
        ),
      ),
      const SizedBox(height: 16),
      Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          if (_queue.queuedCount > 0)
            FilledButton.icon(
              onPressed: _startAll,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(
                '${l10n.enrollQueueStartAll} (${_queue.queuedCount})',
              ),
            ),
          if (_queue.canSkip)
            OutlinedButton.icon(
              onPressed: _queue.skipWaitingAll,
              icon: const Icon(Icons.skip_next_rounded),
              label: Text(l10n.enrollSkipWaitAll),
            ),
          TextButton.icon(
            onPressed: _clear,
            style: TextButton.styleFrom(foregroundColor: scheme.error),
            icon: const Icon(Icons.delete_sweep_outlined),
            label: Text(l10n.enrollQueueClear),
          ),
        ],
      ),
      if (_queue.activeCount > 0) ...[
        const SizedBox(height: 16),
        Notice(l10n.enrollBackgroundNote),
      ],
      if (_queue.allDone) ...[const SizedBox(height: 16), _result(l10n)],
      const SizedBox(height: 16),
      for (final item in _queue.items) _tile(l10n, item),
    ];
  }

  /// Counts per state and the overall progress.
  Widget _summary(AppLocalizations l10n) {
    final scheme = Theme.of(context).colorScheme;
    final items = _queue.items;
    final steps = EnrollStep.values.length * items.length;
    final finished = items.fold<int>(
      0,
      (sum, item) => sum + (item.run?.completedSteps ?? 0),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final state in QueueState.values)
                  if (_queue.count(state) > 0)
                    Chip(
                      avatar: Icon(
                        queueStateIcon(state),
                        size: 18,
                        color: queueStateColor(scheme, state),
                      ),
                      label: Text(
                        '${queueStateLabel(l10n, state)}: ${_queue.count(state)}',
                      ),
                    ),
              ],
            ),
            if (_queue.activeCount > 0) ...[
              const SizedBox(height: 12),
              LinearProgressIndicator(value: finished / steps),
            ],
          ],
        ),
      ),
    );
  }

  /// Message when every device of the queue is finished.
  Widget _result(AppLocalizations l10n) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final ok = _queue.items.every(
      (i) => i.state == QueueState.ready || i.state == QueueState.registered,
    );
    final color = ok ? brandTeal : scheme.error;
    return Card(
      color: color.withValues(alpha: .1),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              ok ? Icons.check_circle_rounded : Icons.warning_amber_rounded,
              color: color,
              size: 32,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ok
                        ? l10n.enrollQueueReadyTitle
                        : l10n.enrollIncompleteTitle,
                    style: text.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    ok ? l10n.enrollQueueReadyBody : l10n.enrollIncompleteBody,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// One line under the device name: the step that runs or the outcome.
  String _statusLine(AppLocalizations l10n, QueueItem item) {
    final run = item.run;
    final label = queueStateLabel(l10n, item.state);
    final current = run?.current;
    if (current != null) {
      return '$label · ${l10n.enrollStepOf(run!.completedSteps + 1, EnrollStep.values.length, enrollStepLabel(l10n, current))}';
    }
    return switch (item.state) {
      QueueState.ready => '$label · ${l10n.enrollHintReady}',
      QueueState.registered => '$label · ${l10n.enrollHintRegistered}',
      QueueState.failed => '$label · ${l10n.failure(run!.fatal!)}',
      _ => label,
    };
  }

  Widget _tile(AppLocalizations l10n, QueueItem item) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final run = item.run;
    final state = item.state;
    final open = _expanded.contains(item.id);
    final plan = item.plan;
    final user = plan.user;
    return Card(
      child: Column(
        children: [
          ListTile(
            onTap: () => setState(
              () => open ? _expanded.remove(item.id) : _expanded.add(item.id),
            ),
            leading: state == QueueState.running
                ? const SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 3),
                  )
                : Icon(
                    queueStateIcon(state),
                    color: queueStateColor(scheme, state),
                  ),
            title: Text(
              plan.computerName.isEmpty
                  ? item.serial
                  : '${item.serial} · ${plan.computerName}',
              style: text.titleSmall,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_statusLine(l10n, item)),
                if (state == QueueState.running) ...[
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: run!.completedSteps / EnrollStep.values.length,
                  ),
                ],
              ],
            ),
            trailing: IconButton(
              tooltip: l10n.enrollQueueRemove,
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: () => _remove(item),
            ),
          ),
          if (open) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _detail(
                    l10n.groupTagLabel,
                    plan.groupTag.isEmpty ? l10n.noGroupTag : plan.groupTag,
                  ),
                  _detail(
                    l10n.enrollUserTitle,
                    user == null
                        ? l10n.enrollUserNone
                        : '${user.name} (${user.upn})',
                  ),
                  _detail(
                    l10n.enrollGroupsTitle,
                    plan.groups.isEmpty
                        ? l10n.enrollNoGroups
                        : plan.groups.map((g) => g.name).join(', '),
                  ),
                ],
              ),
            ),
            if (run != null) EnrollStepList(run: run),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  if (run != null && run.canSkip)
                    OutlinedButton.icon(
                      onPressed: run.skipWaiting,
                      icon: const Icon(Icons.skip_next_rounded),
                      label: Text(l10n.enrollSkipWait),
                    ),
                  if (run?.device != null)
                    OutlinedButton.icon(
                      onPressed: () => _openDevice(item),
                      icon: const Icon(Icons.laptop_rounded),
                      label: Text(l10n.enrollOpenDevice),
                    ),
                  if (run != null &&
                      run.finished &&
                      run.device != null &&
                      run.status(EnrollStep.profile) != StepStatus.done)
                    OutlinedButton.icon(
                      onPressed: () => unawaited(run.waitForProfileAgain()),
                      icon: const Icon(Icons.refresh_rounded),
                      label: Text(l10n.enrollWaitAgain),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _detail(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 130,
          child: Text(label, style: Theme.of(context).textTheme.bodySmall),
        ),
        Expanded(child: Text(value)),
      ],
    ),
  );
}
