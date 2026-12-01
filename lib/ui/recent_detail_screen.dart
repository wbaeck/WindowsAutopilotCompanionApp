// -----------------------------------------------------------------------------
// File:        lib/ui/recent_detail_screen.dart
// Module:      UI / Recently enrolled devices
// Description: Details of one device of the "Recent" list: serial number,
//              hardware, operating system and enrollment time from Intune, and
//              from Autopilot and Entra the group tag, the assigned user and
//              the groups the device is a member of. The extra data is loaded
//              when the page opens; a missing permission for the groups or a
//              device that is not in Autopilot is explained instead of hiding
//              the rest. Read-only.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';

import '../data/graph_repository.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'theme.dart';

/// Page with the details of the enrolled [device].
class RecentDetailScreen extends StatefulWidget {
  const RecentDetailScreen({
    super.key,
    required this.repository,
    required this.device,
  });

  final DeviceRepository repository;
  final EnrolledDevice device;

  @override
  State<RecentDetailScreen> createState() => _RecentDetailScreenState();
}

class _RecentDetailScreenState extends State<RecentDetailScreen> {
  EnrolledDetails? _details;
  AppFailure? _error;
  bool _busy = true;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final details = await widget.repository.enrolledDetails(widget.device);
      if (mounted) setState(() => _details = details);
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final device = widget.device;
    final details = _details;
    final material = MaterialLocalizations.of(context);
    final local = device.enrolledAt.toLocal();
    final when =
        '${material.formatShortDate(local)} '
        '${material.formatTimeOfDay(TimeOfDay.fromDateTime(local), alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context))}';
    final system = [
      device.operatingSystem,
      device.osVersion,
    ].where((s) => s.isNotEmpty).join(' ');
    final hardware = [
      device.manufacturer,
      device.model,
    ].where((s) => s.isNotEmpty).join(' ');
    return Scaffold(
      appBar: AppBar(title: Text(l10n.recentDetailsTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          device.name.isEmpty ? device.serial : device.name,
                          style: text.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        _row(l10n.enrollSerialLabel, device.serial),
                        _row(l10n.recentHardwareLabel, hardware),
                        _row(l10n.recentSystemLabel, system),
                        _row(l10n.recentEnrolledLabel, when),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                if (_busy) const LinearProgressIndicator(),
                if (_error != null) ...[
                  Notice(l10n.failure(_error!), error: true),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: OutlinedButton.icon(
                      onPressed: _load,
                      icon: const Icon(Icons.refresh_rounded),
                      label: Text(l10n.recentRefresh),
                    ),
                  ),
                ],
                if (details != null) ..._detailCards(l10n, details),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _detailCards(AppLocalizations l10n, EnrolledDetails details) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final user = details.userUpn.isEmpty
        ? l10n.enrollUserNone
        : details.userName.isEmpty
        ? details.userUpn
        : '${details.userName} (${details.userUpn})';
    return [
      if (!details.hasAutopilot) ...[
        Notice(l10n.recentNoAutopilot),
        const SizedBox(height: 20),
      ],
      Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _row(
                l10n.groupTagLabel,
                details.groupTag.isEmpty ? l10n.noGroupTag : details.groupTag,
              ),
              _row(l10n.enrollUserTitle, user),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.enrollGroupsTitle, style: text.titleLarge),
              const SizedBox(height: 12),
              if (details.groupsFailure != null) ...[
                Notice(l10n.recentGroupsFailed, error: true),
                const SizedBox(height: 8),
                Text(
                  l10n.failure(details.groupsFailure!),
                  style: text.bodySmall?.copyWith(color: scheme.error),
                ),
              ] else if (details.groups.isEmpty)
                Text(l10n.enrollNoGroups)
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final group in details.groups)
                      Chip(
                        avatar: const Icon(Icons.group_outlined, size: 18),
                        label: Text(group),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
    ];
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 130,
          child: Text(label, style: Theme.of(context).textTheme.bodySmall),
        ),
        Expanded(child: SelectableText(value.isEmpty ? '—' : value)),
      ],
    ),
  );
}
