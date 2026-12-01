// -----------------------------------------------------------------------------
// File:        lib/ui/enroll_screen.dart
// Module:      UI / Enrollment
// Description: Settings of a new device that was scanned as
//              [HardwareHashRecord] (from the QR codes of
//              get-windowsautopilotinfocommunity -QRCode or a CSV): group tag
//              (drop-down of the tags used in Intune, a new tag needs
//              confirmation), primary user and groups. Values that came with
//              the QR codes are filled in; user and groups are looked up in the
//              tenant by name. "Add to queue" puts the device into the
//              [EnrollmentQueue]; nothing is sent to Microsoft before the
//              queue is started on the queue page.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Settings only;
// |         |            |                                   | "Add to queue"
// |         |            |                                   | replaces the
// |         |            |                                   | immediate start.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';

import '../data/enrollment_queue.dart';
import '../data/enrollment_service.dart';
import '../data/graph_repository.dart';
import '../domain/hardware_hash.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'group_tag_field.dart';
import 'pickers.dart';
import 'theme.dart';

/// Settings page of one new device; pops 	rue when it was queued.
class EnrollScreen extends StatefulWidget {
  const EnrollScreen({
    super.key,
    required this.repository,
    required this.queue,
    required this.record,
  });

  final DeviceRepository repository;
  final EnrollmentQueue queue;
  final HardwareHashRecord record;

  @override
  State<EnrollScreen> createState() => _EnrollScreenState();
}

class _EnrollScreenState extends State<EnrollScreen> {
  final _tagField = GlobalKey<GroupTagFieldState>();
  String _groupTag = '';
  // Group tag from the QR codes that is not used in the tenant yet.
  String? _tagFromCode;
  bool _tagsHandled = false;
  DirectoryUser? _user;
  final _groups = <DirectoryGroup>[];
  // Names from the QR codes that could not be found in the tenant.
  final _missing = <String>[];
  bool _prefilling = true;
  AppFailure? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_prefill());
  }

  /// Looks up the user and the groups of the QR codes in the tenant.
  Future<void> _prefill() async {
    final record = widget.record;
    final missing = <String>[];
    DirectoryUser? user;
    final groups = <DirectoryGroup>[];
    if (record.assignedUser.isNotEmpty) {
      try {
        final found = await widget.repository.users(record.assignedUser);
        for (final candidate in found) {
          if (candidate.upn.toLowerCase() ==
              record.assignedUser.toLowerCase()) {
            user = candidate;
          }
        }
      } on AppFailure {
        // Reported below like a user that does not exist.
      }
      if (user == null) missing.add(record.assignedUser);
    }
    for (final name in record.groupNames) {
      DirectoryGroup? match;
      try {
        for (final candidate in await widget.repository.groups(name)) {
          if (candidate.name.toLowerCase() == name.toLowerCase()) {
            match = candidate;
          }
        }
      } on AppFailure {
        // Reported below like a group that does not exist.
      }
      if (match == null) {
        missing.add(name);
      } else if (!groups.any((g) => g.id == match!.id)) {
        groups.add(match);
      }
    }
    if (!mounted) return;
    setState(() {
      _user = user;
      _groups.addAll(groups);
      _missing.addAll(missing);
      _prefilling = false;
    });
  }

  /// Selects the group tag of the QR codes once the tags of the tenant are
  /// known; a tag that is new needs the confirmation of the user.
  void _onTagsLoaded(List<String> tags) {
    if (_tagsHandled) return;
    _tagsHandled = true;
    final wanted = widget.record.groupTag;
    if (wanted.isEmpty) return;
    final match = findGroupTag(tags, wanted);
    setState(() {
      if (match != null) {
        _groupTag = match;
      } else {
        _tagFromCode = wanted;
      }
    });
  }

  Future<void> _pickUser() async {
    final user = await showDialog<DirectoryUser>(
      context: context,
      builder: (_) => UserPickerDialog(repository: widget.repository),
    );
    if (user != null && mounted) setState(() => _user = user);
  }

  Future<void> _addGroup() async {
    final group = await showDialog<DirectoryGroup>(
      context: context,
      builder: (_) => GroupPickerDialog(
        repository: widget.repository,
        exclude: {for (final g in _groups) g.id},
      ),
    );
    if (group != null && mounted) setState(() => _groups.add(group));
  }

  /// Adds the device with the chosen settings to the queue. Nothing is sent
  /// to Microsoft before the queue is started.
  void _addToQueue() {
    try {
      widget.queue.add(
        EnrollmentPlan(
          record: widget.record,
          groupTag: _groupTag,
          computerName: widget.record.computerName,
          user: _user,
          groups: List.of(_groups),
        ),
      );
    } on AppFailure catch (error) {
      setState(() => _error = error);
      return;
    }
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.enrollTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: _form(l10n),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _form(AppLocalizations l10n) {
    final text = Theme.of(context).textTheme;
    final record = widget.record;
    final user = _user;
    return [
      Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.enrollNewDeviceTitle, style: text.titleLarge),
              const SizedBox(height: 16),
              _row(l10n.enrollSerialLabel, record.serial),
              _row('', l10n.enrollHashLength(record.hardwareHash.length)),
              if (record.computerName.isNotEmpty)
                _row('', l10n.enrollPlannedName(record.computerName)),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),
      Text(l10n.enrollSettingsIntro),
      if (_prefilling) ...[
        const SizedBox(height: 12),
        const LinearProgressIndicator(),
      ],
      if (_missing.isNotEmpty) ...[
        const SizedBox(height: 12),
        Notice(l10n.enrollPrefillMissing(_missing.join(', ')), error: true),
      ],
      const SizedBox(height: 20),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GroupTagField(
                key: _tagField,
                repository: widget.repository,
                value: _groupTag,
                onChanged: (tag) => setState(() => _groupTag = tag),
                onTagsLoaded: _onTagsLoaded,
              ),
              if (_tagFromCode != null && _groupTag != _tagFromCode) ...[
                const SizedBox(height: 12),
                Notice(l10n.enrollTagFromCode(_tagFromCode!)),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: () =>
                        _tagField.currentState?.confirmNew(_tagFromCode!),
                    child: Text(l10n.enrollTagFromCodeAction),
                  ),
                ),
              ],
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
              Text(l10n.enrollUserTitle, style: text.titleLarge),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(child: Icon(Icons.person_outline)),
                title: Text(user == null ? l10n.enrollUserNone : user.name),
                subtitle: user == null ? null : Text(user.upn),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  OutlinedButton.icon(
                    onPressed: _pickUser,
                    icon: const Icon(Icons.person_search_outlined),
                    label: Text(l10n.selectUser),
                  ),
                  if (user != null)
                    TextButton.icon(
                      onPressed: () => setState(() => _user = null),
                      icon: const Icon(Icons.person_remove_outlined),
                      label: Text(l10n.removeAssignment),
                    ),
                ],
              ),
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
              const SizedBox(height: 8),
              Text(l10n.enrollGroupsHelp, style: text.bodySmall),
              const SizedBox(height: 12),
              if (_groups.isEmpty)
                Text(l10n.enrollNoGroups)
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final group in _groups)
                      InputChip(
                        label: Text(group.name),
                        deleteButtonTooltipMessage: l10n.enrollRemoveGroup,
                        onDeleted: () => setState(() => _groups.remove(group)),
                      ),
                  ],
                ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _addGroup,
                icon: const Icon(Icons.group_add_outlined),
                label: Text(l10n.enrollAddGroup),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 24),
      if (_error != null) ...[
        Notice(l10n.failure(_error!), error: true),
        const SizedBox(height: 12),
      ],
      FilledButton.icon(
        onPressed: _prefilling ? null : _addToQueue,
        icon: const Icon(Icons.playlist_add_rounded),
        label: Text(l10n.enrollStart),
      ),
    ];
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          SizedBox(
            width: 130,
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
        Expanded(child: SelectableText(value)),
      ],
    ),
  );
}
