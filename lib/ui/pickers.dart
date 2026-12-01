// -----------------------------------------------------------------------------
// File:        lib/ui/pickers.dart
// Module:      UI / Shared widgets
// Description: Search dialogs for directory objects: [UserPickerDialog] finds
//              a user (Autopilot primary user) and [GroupPickerDialog] finds a
//              security group a new device is added to. Both pop the selected
//              object and never change anything themselves.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Extracted from
// |         |            |                                   | device_screen;
// |         |            |                                   | group picker.
// -----------------------------------------------------------------------------

import 'package:flutter/material.dart';

import '../data/graph_repository.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';

/// Dialog that searches users in the tenant (prefix search, max 25 hits)
/// and pops the selected [DirectoryUser].
class UserPickerDialog extends StatefulWidget {
  const UserPickerDialog({super.key, required this.repository});

  final DeviceRepository repository;

  @override
  State<UserPickerDialog> createState() => _UserPickerDialogState();
}

class _UserPickerDialogState extends State<UserPickerDialog> {
  final _query = TextEditingController();
  var _users = <DirectoryUser>[];
  bool _busy = false;
  AppFailure? _error;

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    if (_query.text.trim().length < 2) {
      setState(() => _error = AppFailure.of(MessageCode.pickerQueryTooShort));
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _users = [];
    });
    try {
      final users = await widget.repository.users(_query.text);
      if (mounted) {
        setState(() {
          _users = users;
          if (users.isEmpty) _error = AppFailure.of(MessageCode.noUsersFound);
        });
      }
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.pickerTitle),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _query,
              enabled: !_busy,
              autofocus: true,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(labelText: l10n.pickerLabel),
            ),
            const SizedBox(height: 12),
            if (_busy) const LinearProgressIndicator(),
            if (_error != null) Text(l10n.failure(_error!)),
            const SizedBox(height: 12),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: _users
                    .map(
                      (user) => ListTile(
                        title: Text(user.name),
                        subtitle: Text(user.upn),
                        trailing: const Icon(Icons.add_circle_outline),
                        onTap: () => Navigator.pop(context, user),
                      ),
                    )
                    .toList(),
              ),
            ),
            Text(l10n.pickerLimit),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _busy ? null : _search,
          child: Text(l10n.pickerSearch),
        ),
      ],
    );
  }
}

/// Dialog that searches security groups by name prefix (max 25 hits) and pops
/// the selected [DirectoryGroup]. Groups in [exclude] are not offered again.
class GroupPickerDialog extends StatefulWidget {
  const GroupPickerDialog({
    super.key,
    required this.repository,
    this.exclude = const {},
  });

  final DeviceRepository repository;

  /// IDs of groups that are already selected.
  final Set<String> exclude;

  @override
  State<GroupPickerDialog> createState() => _GroupPickerDialogState();
}

class _GroupPickerDialogState extends State<GroupPickerDialog> {
  final _query = TextEditingController();
  var _groups = <DirectoryGroup>[];
  bool _busy = false;
  AppFailure? _error;

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    if (_query.text.trim().length < 2) {
      setState(() => _error = AppFailure.of(MessageCode.pickerQueryTooShort));
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _groups = [];
    });
    try {
      final found = (await widget.repository.groups(
        _query.text,
      )).where((g) => !widget.exclude.contains(g.id)).toList();
      if (mounted) {
        setState(() {
          _groups = found;
          if (found.isEmpty) _error = AppFailure.of(MessageCode.noGroupsFound);
        });
      }
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.groupPickerTitle),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _query,
              enabled: !_busy,
              autofocus: true,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(labelText: l10n.groupPickerLabel),
            ),
            const SizedBox(height: 12),
            if (_busy) const LinearProgressIndicator(),
            if (_error != null) Text(l10n.failure(_error!)),
            const SizedBox(height: 12),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: _groups
                    .map(
                      (group) => ListTile(
                        title: Text(group.name),
                        subtitle: group.description.isEmpty
                            ? null
                            : Text(
                                group.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                        trailing: const Icon(Icons.add_circle_outline),
                        onTap: () => Navigator.pop(context, group),
                      ),
                    )
                    .toList(),
              ),
            ),
            Text(l10n.groupPickerLimit),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _busy ? null : _search,
          child: Text(l10n.pickerSearch),
        ),
      ],
    );
  }
}
