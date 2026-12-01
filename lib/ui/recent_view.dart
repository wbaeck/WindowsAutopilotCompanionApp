// -----------------------------------------------------------------------------
// File:        lib/ui/recent_view.dart
// Module:      UI / Recently enrolled devices
// Description: "Recent" tab of the workspace: lists the devices that enrolled
//              in Intune in the last 30 minutes, 1, 4, 12 or 24 hours, or in a
//              custom number of hours (1 to 720). Shows name, serial number,
//              user, operating system, compliance and the enrollment time of
//              every device, newest first. Read-only; the list is loaded again
//              on every change of the period and with the refresh button.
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
import 'recent_detail_screen.dart';
import 'theme.dart';

/// The periods that can be chosen with one tap.
enum RecentPeriod {
  minutes30(Duration(minutes: 30)),
  hour1(Duration(hours: 1)),
  hours4(Duration(hours: 4)),
  hours12(Duration(hours: 12)),
  hours24(Duration(hours: 24));

  const RecentPeriod(this.duration);

  final Duration duration;
}

/// Tab with the recently enrolled Intune devices.
class RecentView extends StatefulWidget {
  const RecentView({super.key, required this.repository, this.clock});

  final DeviceRepository repository;

  /// Replaces the current time (tests).
  final DateTime Function()? clock;

  @override
  State<RecentView> createState() => _RecentViewState();
}

class _RecentViewState extends State<RecentView> {
  // The selected period; `null` while the custom hours are selected.
  RecentPeriod? _period = RecentPeriod.hours4;
  Duration _duration = RecentPeriod.hours4.duration;
  final _custom = TextEditingController();
  String? _customError;
  EnrolledList? _list;
  AppFailure? _error;
  bool _busy = false;
  int _request = 0;

  DateTime _now() => (widget.clock ?? DateTime.now)();

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void dispose() {
    _custom.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final request = ++_request;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final list = await widget.repository.enrolledSince(
        _now().subtract(_duration),
      );
      if (mounted && request == _request) setState(() => _list = list);
    } on AppFailure catch (error) {
      if (mounted && request == _request) {
        setState(() {
          _error = error;
          _list = null;
        });
      }
    } finally {
      if (mounted && request == _request) setState(() => _busy = false);
    }
  }

  void _choose(RecentPeriod period) {
    setState(() {
      _period = period;
      _duration = period.duration;
      _customError = null;
    });
    unawaited(_load());
  }

  void _applyCustom() {
    final hours = parseRecentHours(_custom.text);
    if (hours == null) {
      setState(() {
        _period = null;
        _customError = AppLocalizations.of(
          context,
        ).message(MessageCode.recentHoursInvalid);
      });
      return;
    }
    setState(() {
      _period = null;
      _duration = Duration(hours: hours);
      _customError = null;
    });
    unawaited(_load());
  }

  /// "30 min", "4 h": the text of a duration that is a multiple of a minute.
  String _periodLabel(AppLocalizations l10n, Duration duration) =>
      duration.inMinutes < 60
      ? l10n.recentPeriodMinutes(duration.inMinutes)
      : l10n.recentPeriodHours(duration.inHours);

  String _ago(AppLocalizations l10n, DateTime enrolled) {
    final age = _now().toUtc().difference(enrolled);
    return age.inMinutes < 60
        ? l10n.recentAgoMinutes(age.inMinutes < 0 ? 0 : age.inMinutes)
        : l10n.recentAgoHours(age.inHours);
  }

  String _complianceLabel(AppLocalizations l10n, String state) =>
      switch (state) {
        'compliant' => l10n.recentComplianceOk,
        'noncompliant' => l10n.recentComplianceNot,
        _ => l10n.recentComplianceUnknown,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final list = _list;
    return ListView(
      padding: EdgeInsets.fromLTRB(wide ? 36 : 20, 8, wide ? 36 : 20, 32),
      children: [
        Row(
          children: [
            Expanded(child: Text(l10n.recentTitle, style: text.headlineSmall)),
            IconButton(
              tooltip: l10n.recentRefresh,
              onPressed: _busy ? null : _load,
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(l10n.recentIntro),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final period in RecentPeriod.values)
              ChoiceChip(
                label: Text(_periodLabel(l10n, period.duration)),
                selected: _period == period,
                onSelected: (_) => _choose(period),
              ),
            ChoiceChip(
              label: Text(l10n.recentCustom),
              selected: _period == null,
              onSelected: (_) => setState(() => _period = null),
            ),
          ],
        ),
        if (_period == null) ...[
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 180,
                child: TextField(
                  controller: _custom,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.recentCustomLabel,
                    errorText: _customError,
                  ),
                  onSubmitted: (_) => _applyCustom(),
                ),
              ),
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: FilledButton(
                  onPressed: _applyCustom,
                  child: Text(l10n.recentCustomApply),
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 16),
        if (_busy) const LinearProgressIndicator(),
        if (_error != null) Notice(l10n.failure(_error!), error: true),
        if (list != null) ...[
          Text(
            l10n.recentSummary(
              _periodLabel(l10n, _duration),
              list.devices.length,
            ),
            style: text.titleMedium,
          ),
          const SizedBox(height: 12),
          if (list.devices.isEmpty) Text(l10n.recentEmpty),
          if (list.truncated) ...[
            Notice(l10n.recentTruncated(list.devices.length)),
            const SizedBox(height: 12),
          ],
          for (final device in list.devices) _tile(l10n, device),
        ],
      ],
    );
  }

  Widget _tile(AppLocalizations l10n, EnrolledDevice device) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final material = MaterialLocalizations.of(context);
    final local = device.enrolledAt.toLocal();
    final when =
        '${material.formatShortDate(local)} '
        '${material.formatTimeOfDay(TimeOfDay.fromDateTime(local), alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context))}';
    final compliant = device.complianceState == 'compliant';
    final user = device.userPrincipalName.isEmpty
        ? l10n.enrollUserNone
        : device.userDisplayName.isEmpty
        ? device.userPrincipalName
        : '${device.userDisplayName} (${device.userPrincipalName})';
    final system = [
      device.operatingSystem,
      device.osVersion,
    ].where((s) => s.isNotEmpty).join(' ');
    final hardware = [
      device.manufacturer,
      device.model,
    ].where((s) => s.isNotEmpty).join(' ');
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => RecentDetailScreen(
              repository: widget.repository,
              device: device,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      device.name.isEmpty ? device.serial : device.name,
                      style: text.titleMedium,
                    ),
                  ),
                  Text(
                    _ago(l10n, device.enrolledAt),
                    style: text.labelLarge?.copyWith(color: scheme.primary),
                  ),
                  Icon(Icons.chevron_right_rounded, color: scheme.outline),
                ],
              ),
              const SizedBox(height: 8),
              _line(Icons.confirmation_number_outlined, device.serial),
              _line(Icons.person_outline, user),
              if (system.isNotEmpty || hardware.isNotEmpty)
                _line(
                  Icons.laptop_windows_outlined,
                  [hardware, system].where((s) => s.isNotEmpty).join(' · '),
                ),
              _line(Icons.event_available_outlined, when),
              const SizedBox(height: 8),
              Chip(
                avatar: Icon(
                  compliant ? Icons.verified_outlined : Icons.help_outline,
                  size: 18,
                  color: compliant ? brandTeal : scheme.outline,
                ),
                label: Text(_complianceLabel(l10n, device.complianceState)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _line(IconData icon, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Icon(icon, size: 18, color: Theme.of(context).colorScheme.outline),
        const SizedBox(width: 8),
        Expanded(child: Text(value.isEmpty ? '—' : value)),
      ],
    ),
  );
}
