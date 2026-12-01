// -----------------------------------------------------------------------------
// File:        lib/ui/group_tag_field.dart
// Module:      UI / Shared widgets
// Description: Group tag drop-down used on the device page and when enrolling
//              a new device. It lists the group tags that Autopilot devices of
//              the tenant already use (loaded from Intune), offers "No group
//              tag" to clear the tag, and lets the user add a new tag only
//              after typing it and confirming it explicitly. The owner keeps
//              the selected value and is told about every change.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Extracted from
// |         |            |                                   | device_screen.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';

import '../data/graph_repository.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'theme.dart';

/// Drop-down of existing group tags with a confirmed "add new" entry.
class GroupTagField extends StatefulWidget {
  const GroupTagField({
    super.key,
    required this.repository,
    required this.value,
    required this.onChanged,
    this.ownTag = '',
    this.enabled = true,
    this.busy = false,
    this.onTagsLoaded,
  });

  final DeviceRepository repository;

  /// Selected tag; empty means "no group tag".
  final String value;
  final ValueChanged<String> onChanged;

  /// Called with the tags of the tenant once they are loaded (an empty list
  /// when loading failed).
  final ValueChanged<List<String>>? onTagsLoaded;

  /// The device's own tag, offered even if no other device uses it.
  final String ownTag;
  final bool enabled;

  /// Disables the "reload" button while the owner is busy.
  final bool busy;

  @override
  State<GroupTagField> createState() => GroupTagFieldState();
}

class GroupTagFieldState extends State<GroupTagField> {
  /// Dropdown value of the "Add new group tag" entry (never a real tag).
  static const _addNewValue = '\u0000add-new-group-tag';

  // Group tags already used in the tenant; null while they are loading.
  List<String>? _knownTags;
  AppFailure? _tagsError;
  // Tags added by the user and confirmed but not saved yet.
  final _newTags = <String>{};
  int _revision = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  /// Every tag the dropdown offers.
  List<String> get _options => GraphRepository.sortedGroupTags({
    ...?_knownTags,
    if (widget.ownTag.isNotEmpty) widget.ownTag,
    ..._newTags,
    if (widget.value.isNotEmpty) widget.value,
  });

  /// Display text of [tag]: "No group tag" for the empty tag and a "(new)"
  /// suffix for a tag that was added here and does not exist in Intune yet.
  String _label(AppLocalizations l10n, String tag) {
    if (tag.isEmpty) return l10n.noGroupTag;
    final isNew =
        _newTags.contains(tag) && !(_knownTags ?? const []).contains(tag);
    return isNew ? l10n.groupTagNewItem(tag) : tag;
  }

  Future<void> _load() async {
    try {
      final tags = await widget.repository.groupTags();
      if (mounted) {
        setState(() {
          _knownTags = tags;
          _tagsError = null;
        });
        widget.onTagsLoaded?.call(tags);
      }
    } on AppFailure catch (error) {
      // The device's own tag and "No group tag" stay selectable; adding a tag
      // still needs a confirmation.
      if (mounted) {
        setState(() {
          _knownTags = const [];
          _tagsError = error;
        });
        widget.onTagsLoaded?.call(const []);
      }
    }
  }

  /// Asks for the explicit confirmation of [tag], a tag that is not used in
  /// the tenant yet (for example one that came from a QR code), and selects
  /// it when confirmed.
  Future<void> confirmNew(String tag) async {
    final existing = findGroupTag(_options, tag);
    if (existing != null) {
      widget.onChanged(existing);
    } else if (await _confirmNew(tag) && mounted) {
      setState(() => _newTags.add(tag));
      widget.onChanged(tag);
    }
    if (mounted) setState(() => _revision++);
  }

  /// Loads the tag list from Intune again.
  Future<void> reload() async {
    setState(() {
      _knownTags = null;
      _tagsError = null;
    });
    await _load();
  }

  void _onSelected(String? value) {
    if (value == null) return;
    if (value == _addNewValue) {
      unawaited(_addNew());
    } else {
      widget.onChanged(value);
    }
  }

  /// Asks for a new group tag name and, unless it already exists, for the
  /// confirmation that a new tag is really wanted.
  Future<void> _addNew() async {
    final input = await showDialog<String>(
      context: context,
      builder: (_) => const _NewGroupTagDialog(),
    );
    if (input != null && mounted) {
      final existing = findGroupTag(_options, input);
      if (existing != null) {
        widget.onChanged(existing);
      } else if (await _confirmNew(input) && mounted) {
        setState(() => _newTags.add(input));
        widget.onChanged(input);
      }
    }
    if (mounted) setState(() => _revision++);
  }

  /// Warns that [tag] does not exist in Intune yet; `true` when confirmed.
  Future<bool> _confirmNew(String tag) async =>
      await showDialog<bool>(
        context: context,
        builder: (context) {
          final l10n = AppLocalizations.of(context);
          return AlertDialog(
            title: Text(l10n.groupTagConfirmTitle),
            content: SingleChildScrollView(
              child: Text(l10n.groupTagConfirmBody(tag)),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n.groupTagConfirmAction),
              ),
            ],
          );
        },
      ) ??
      false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final options = _options;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<String>(
          // The key restarts the field after a dialog so it never keeps
          // showing "Add new group tag".
          key: ValueKey('group-tag-$_revision-${widget.value}'),
          initialValue: widget.value,
          isExpanded: true,
          // Without the list from Intune nothing can be checked, so the field
          // waits for it.
          onChanged: !widget.enabled || _knownTags == null ? null : _onSelected,
          decoration: InputDecoration(
            labelText: l10n.groupTagLabel,
            helperText: _knownTags == null
                ? l10n.groupTagsLoading
                : l10n.groupTagHelper,
            helperMaxLines: 5,
          ),
          // The field always shows the current tag, also while the dialog for
          // a new tag is open.
          selectedItemBuilder: (context) => [
            for (var i = 0; i < options.length + 2; i++)
              Text(_label(l10n, widget.value), overflow: TextOverflow.ellipsis),
          ],
          items: [
            DropdownMenuItem(value: '', child: Text(l10n.noGroupTag)),
            for (final tag in options)
              DropdownMenuItem(
                value: tag,
                child: Text(_label(l10n, tag), overflow: TextOverflow.ellipsis),
              ),
            DropdownMenuItem(
              value: _addNewValue,
              child: Row(
                children: [
                  const Icon(Icons.add_rounded, size: 18),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      l10n.groupTagAddNew,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (_tagsError != null) ...[
          const SizedBox(height: 8),
          Notice(l10n.failure(_tagsError!), error: true),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: widget.busy ? null : reload,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(l10n.groupTagsReload),
            ),
          ),
        ],
      ],
    );
  }
}

/// Dialog that asks for the name of a new group tag and returns it trimmed.
class _NewGroupTagDialog extends StatefulWidget {
  const _NewGroupTagDialog();

  @override
  State<_NewGroupTagDialog> createState() => _NewGroupTagDialogState();
}

class _NewGroupTagDialogState extends State<_NewGroupTagDialog> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    if (_form.currentState!.validate()) {
      Navigator.pop(context, _name.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.groupTagNewTitle),
      content: Form(
        key: _form,
        child: TextFormField(
          controller: _name,
          autofocus: true,
          maxLength: 128,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(labelText: l10n.groupTagNewLabel),
          validator: (value) => l10n.issue(newGroupTagIssue(value)),
          onFieldSubmitted: (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.groupTagNewContinue)),
      ],
    );
  }
}
