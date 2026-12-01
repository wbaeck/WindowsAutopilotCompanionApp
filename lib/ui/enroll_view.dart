// -----------------------------------------------------------------------------
// File:        lib/ui/enroll_view.dart
// Module:      UI / Enrollment
// Description: "Enroll" tab of the workspace: explains in seven steps how to
//              enroll a brand-new device (Shift+F10 during OOBE, install and
//              run get-windowsautopilotinfocommunity -QRCode, scan, choose
//              group tag / user / groups, wait, restart) with copyable
//              commands, and starts the scan of the hardware hash. Scanned
//              devices go to the enrollment queue, which is summarized at the
//              top of the page. In the demo a sample hardware hash can be used
//              instead of a real scan.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-12-01 | Wolfgang Bäck                     | Queue summary,
// |         |            |                                   | demo user Peter
// |         |            |                                   | Parker and tag
// |         |            |                                   | Bern_DE.
// | 1.2.0   | 2026-12-01 | Wolfgang Bäck                     | Step 7 also shows
// |         |            |                                   | Restart-Computer.
// -----------------------------------------------------------------------------

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/enrollment_queue.dart';
import '../data/graph_repository.dart';
import '../domain/hardware_hash.dart';
import '../l10n/app_localizations.dart';
import 'enroll_queue_screen.dart';
import 'enroll_screen.dart';
import 'enroll_steps.dart';
import 'scanner_screen.dart';

/// Commands shown in the guide. They are PowerShell, so never translated.
const enrollCommandPowerShell = 'powershell';
const enrollCommandPolicy = 'Set-ExecutionPolicy Bypass -Scope Process -Force';
const enrollCommandInstall =
    'Install-Script -Name get-windowsautopilotinfocommunity -Force';
const enrollCommandRun =
    'get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" '
    '-AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"';
const enrollCommandRestartPowerShell = 'Restart-Computer';
const enrollCommandRestart = 'shutdown /r /t 0';

/// A sample record for the offline demo; [number] makes the serial number
/// unique so several samples can be queued.
HardwareHashRecord demoHardwareHash([int number = 1]) {
  final suffix = number.toString().padLeft(4, '0');
  return HardwareHashRecord.validated(
    serial: 'DEMO-NEW-$suffix',
    hardwareHash: base64.encode(
      List<int>.generate(96, (i) => (i * 7 + number) % 256),
    ),
    groupTag: 'Bern_DE',
    assignedUser: 'peter@contoso.com',
    computerName: 'CC-NEW-${number.toString().padLeft(3, '0')}',
    groupNames: const ['Autopilot – Bern_DE'],
  );
}

/// Guide and entry point of the enrollment.
class EnrollView extends StatelessWidget {
  const EnrollView({
    super.key,
    required this.repository,
    required this.queue,
    required this.demo,
  });

  final DeviceRepository repository;
  final EnrollmentQueue queue;
  final bool demo;

  /// Opens the settings of [record]; tells the user when it was queued.
  Future<void> _open(BuildContext context, HardwareHashRecord record) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    final added = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            EnrollScreen(repository: repository, queue: queue, record: record),
      ),
    );
    if (added == true) {
      messenger.hideCurrentSnackBar();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.enrollQueueAdded(record.serial))),
      );
    }
  }

  Future<void> _scan(BuildContext context) async {
    final record = await Navigator.push<HardwareHashRecord>(
      context,
      MaterialPageRoute(
        builder: (_) => ScannerScreen(collector: HardwareHashCollector()),
      ),
    );
    if (record != null && context.mounted) await _open(context, record);
  }

  Future<void> _openQueue(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    return Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) =>
            EnrollQueueScreen(queue: queue, repository: repository, demo: demo),
      ),
    );
  }

  /// Next demo sample that is not in the queue yet.
  HardwareHashRecord _nextSample() {
    var number = 1;
    while (queue.contains(demoHardwareHash(number).serial)) {
      number++;
    }
    return demoHardwareHash(number);
  }

  /// Summary of the queue with the buttons to open and start it.
  Widget _queueCard(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.enrollQueueTitle, style: text.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final state in QueueState.values)
                  if (queue.count(state) > 0)
                    Chip(
                      avatar: Icon(
                        queueStateIcon(state),
                        size: 18,
                        color: queueStateColor(scheme, state),
                      ),
                      label: Text(
                        '${queueStateLabel(l10n, state)}: ${queue.count(state)}',
                      ),
                    ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: () => _openQueue(context),
                  icon: const Icon(Icons.format_list_bulleted_rounded),
                  label: Text(l10n.enrollQueueOpen),
                ),
                if (queue.queuedCount > 0)
                  OutlinedButton.icon(
                    onPressed: () =>
                        confirmStartQueue(context, queue, demo: demo),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: Text(
                      '${l10n.enrollQueueStartAll} (${queue.queuedCount})',
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: queue,
      builder: (context, _) => _page(context),
    );
  }

  Widget _page(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return ListView(
      padding: EdgeInsets.fromLTRB(wide ? 36 : 20, 8, wide ? 36 : 20, 32),
      children: [
        Text(l10n.enrollTitle, style: text.headlineSmall),
        const SizedBox(height: 8),
        Text(l10n.enrollIntro),
        const SizedBox(height: 20),
        if (!queue.isEmpty) ...[
          _queueCard(context),
          const SizedBox(height: 20),
        ],
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () => _scan(context),
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: Text(l10n.enrollScanButton),
            ),
            if (demo)
              OutlinedButton.icon(
                onPressed: () => _open(context, _nextSample()),
                icon: const Icon(Icons.science_outlined),
                label: Text(l10n.enrollDemoSample),
              ),
          ],
        ),
        const SizedBox(height: 28),
        Text(l10n.enrollGuideTitle, style: text.titleLarge),
        const SizedBox(height: 12),
        _Step(1, l10n.enrollStep1Title, l10n.enrollStep1Body, const [
          enrollCommandPowerShell,
        ]),
        _Step(2, l10n.enrollStep2Title, l10n.enrollStep2Body, const [
          enrollCommandPolicy,
          enrollCommandInstall,
        ]),
        _Step(3, l10n.enrollStep3Title, l10n.enrollStep3Body, const [
          enrollCommandRun,
        ]),
        _Step(4, l10n.enrollStep4Title, l10n.enrollStep4Body),
        _Step(5, l10n.enrollStep5Title, l10n.enrollStep5Body),
        _Step(6, l10n.enrollStep6Title, l10n.enrollStep6Body),
        _Step(7, l10n.enrollStep7Title, l10n.enrollStep7Body, const [
          enrollCommandRestartPowerShell,
          enrollCommandRestart,
        ]),
      ],
    );
  }
}

/// One numbered step of the guide with optional copyable commands.
class _Step extends StatelessWidget {
  const _Step(this.number, this.title, this.body, [this.commands = const []]);

  final int number;
  final String title;
  final String body;
  final List<String> commands;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(radius: 16, child: Text('$number')),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: text.titleMedium),
                    const SizedBox(height: 6),
                    Text(body),
                    for (final command in commands) ...[
                      const SizedBox(height: 10),
                      _CommandBlock(command),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A command in a monospace box with a copy button.
class _CommandBlock extends StatelessWidget {
  const _CommandBlock(this.command);

  final String command;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.only(start: 12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Directionality(
              // Commands are always left to right, also in Arabic or Urdu.
              textDirection: TextDirection.ltr,
              child: SelectableText(
                command,
                style: const TextStyle(
                  fontFamily: 'Consolas',
                  fontFamilyFallback: ['Menlo', 'Roboto Mono', 'monospace'],
                  fontSize: 13,
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.enrollCopy,
            icon: const Icon(Icons.copy_rounded, size: 20),
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              await Clipboard.setData(ClipboardData(text: command));
              messenger.showSnackBar(
                SnackBar(content: Text(l10n.enrollCopied)),
              );
            },
          ),
        ],
      ),
    );
  }
}
