// -----------------------------------------------------------------------------
// File:        lib/ui/enroll_steps.dart
// Module:      UI / Enrollment
// Description: Shared building blocks to show the progress of an enrollment:
//              the list of the seven steps of an [EnrollmentRun] and the
//              labels, icons and colors of the overview states of a queue item.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Wolfgang Bäck                     | Initial version,
// |         |            |                                   | moved from the
// |         |            |                                   | enroll screen.
// -----------------------------------------------------------------------------

import 'package:flutter/material.dart';

import '../data/enrollment_queue.dart';
import '../data/enrollment_service.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'theme.dart';

/// Name of [step] in the active language.
String enrollStepLabel(AppLocalizations l10n, EnrollStep step) =>
    switch (step) {
      EnrollStep.check => l10n.enrollStepCheck,
      EnrollStep.import => l10n.enrollStepImport,
      EnrollStep.register => l10n.enrollStepRegister,
      EnrollStep.groupTag => l10n.enrollStepGroupTag,
      EnrollStep.user => l10n.enrollStepUser,
      EnrollStep.groups => l10n.enrollStepGroups,
      EnrollStep.profile => l10n.enrollStepProfile,
    };

/// Name of the overview [state] of a queue item.
String queueStateLabel(AppLocalizations l10n, QueueState state) =>
    switch (state) {
      QueueState.queued => l10n.enrollStateQueued,
      QueueState.running => l10n.enrollStateRunning,
      QueueState.ready => l10n.enrollStateReady,
      QueueState.registered => l10n.enrollStateRegistered,
      QueueState.attention => l10n.enrollStateAttention,
      QueueState.failed => l10n.enrollStateFailed,
      QueueState.stopped => l10n.enrollStateStopped,
    };

/// Icon of the overview [state] of a queue item.
IconData queueStateIcon(QueueState state) => switch (state) {
  QueueState.queued => Icons.schedule_rounded,
  QueueState.running => Icons.sync_rounded,
  QueueState.ready => Icons.check_circle_rounded,
  QueueState.registered => Icons.task_alt_rounded,
  QueueState.attention => Icons.warning_amber_rounded,
  QueueState.failed => Icons.error_rounded,
  QueueState.stopped => Icons.stop_circle_outlined,
};

/// Color of the overview [state] of a queue item.
Color queueStateColor(ColorScheme scheme, QueueState state) => switch (state) {
  QueueState.ready || QueueState.registered => brandTeal,
  QueueState.attention => Colors.orange.shade800,
  QueueState.failed => scheme.error,
  QueueState.queued || QueueState.stopped => scheme.outline,
  QueueState.running => scheme.primary,
};

/// The seven steps of [run] with their status and problems.
class EnrollStepList extends StatelessWidget {
  const EnrollStepList({super.key, required this.run});

  final EnrollmentRun run;

  static const _icons = <StepStatus, IconData>{
    StepStatus.waiting: Icons.radio_button_unchecked,
    StepStatus.done: Icons.check_circle_rounded,
    StepStatus.failed: Icons.error_rounded,
    StepStatus.skipped: Icons.remove_circle_outline,
  };

  static String _statusLabel(AppLocalizations l10n, StepStatus status) =>
      switch (status) {
        StepStatus.waiting => l10n.enrollStatusWaiting,
        StepStatus.running => l10n.enrollStatusRunning,
        StepStatus.done => l10n.enrollStatusDone,
        StepStatus.failed => l10n.enrollStatusFailed,
        StepStatus.skipped => l10n.enrollStatusSkipped,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        for (final step in EnrollStep.values)
          ListTile(
            dense: true,
            leading: run.status(step) == StepStatus.running
                ? const SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 3),
                  )
                : Icon(
                    _icons[run.status(step)],
                    color: switch (run.status(step)) {
                      StepStatus.done => brandTeal,
                      StepStatus.failed => scheme.error,
                      _ => scheme.outline,
                    },
                  ),
            title: Text(enrollStepLabel(l10n, step)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_statusLabel(l10n, run.status(step))),
                for (final failure in run.failures(step))
                  Text(
                    l10n.failure(failure),
                    style: TextStyle(color: scheme.error),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
