// -----------------------------------------------------------------------------
// File:        lib/ui/device_screen.dart
// Module:      UI / Device detail
// Description: Detail and edit page for a single Windows Autopilot device
//              identity. Lets the operator change the planned device name
//              (typed or scanned), choose the group tag from the tags that
//              Autopilot devices of the tenant already use (or clear it; a
//              new tag needs a confirmation), assign or remove the Autopilot
//              user and inspect the read-only Intune/Entra state.
//              Every write is preceded by a confirmation dialog and an
//              optimistic-concurrency check (fresh read before write).
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | English UI, docs.
// | 1.2.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Localized texts;
// |         |            |                                   | errors keep their
// |         |            |                                   | [MessageCode].
// | 1.3.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Group tag quick
// |         |            |                                   | choice chips.
// | 1.4.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Group tag is a
// |         |            |                                   | dropdown of the
// |         |            |                                   | tags used in
// |         |            |                                   | Intune; new tags
// |         |            |                                   | need confirmation.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';

import '../data/graph_repository.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'group_tag_field.dart';
import 'pickers.dart';
import 'scanner_screen.dart';
import 'theme.dart';

/// Detail page for one Autopilot device.
///
/// [initial] is the device snapshot from the list; it is re-read before
/// every write. In [demo] mode all writes go to the in-memory demo store.
class DeviceScreen extends StatefulWidget {
  const DeviceScreen({
    super.key,
    required this.repository,
    required this.initial,
    required this.demo,
  });
  final DeviceRepository repository;
  final AutopilotDevice initial;
  final bool demo;
  @override
  State<DeviceScreen> createState() => _DeviceScreenState();
}

class _DeviceScreenState extends State<DeviceScreen> {
  final _form = GlobalKey<FormState>();
  final _tagField = GlobalKey<GroupTagFieldState>();
  final _name = TextEditingController();
  late AutopilotDevice _device = widget.initial;
  // Selected group tag of the draft; empty means "no group tag".
  String _groupTag = '';
  DeviceContext? _context;
  bool _busy = false;
  // True after a write was accepted: inputs stay locked until reloaded,
  // because Graph applies Autopilot changes asynchronously.
  bool _pending = false;
  AppFailure? _error;
  AppFailure? _contextError;
  // Success notes are kept as functions so they follow a language change.
  String Function(AppLocalizations l10n)? _message;
  @override
  void initState() {
    super.initState();
    _setFields();
    unawaited(_loadContext());
  }

  /// Copies the current device values into the form fields.
  void _setFields() {
    _name.text = _device.name;
    _groupTag = _device.groupTag;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  /// Whether the form differs from the last known cloud state.
  bool get _dirty =>
      _name.text.trim() != _device.name || _groupTag != _device.groupTag;

  /// Loads the read-only Intune/Entra context (may legitimately be empty
  /// during pre-provisioning).
  Future<void> _loadContext() async {
    try {
      final data = await widget.repository.contextFor(_device);
      if (mounted) {
        setState(() {
          _context = data;
          _contextError = null;
        });
      }
    } on AppFailure catch (error) {
      if (mounted) setState(() => _contextError = error);
    }
  }

  /// Shows a confirmation dialog; resolves to `false` when dismissed.
  Future<bool> _confirm(String title, String description) async =>
      await showDialog<bool>(
        context: context,
        builder: (context) {
          final l10n = AppLocalizations.of(context);
          return AlertDialog(
            title: Text(title),
            content: SingleChildScrollView(child: Text(description)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(
                  widget.demo ? l10n.confirmDemo : l10n.confirmChange,
                ),
              ),
            ],
          );
        },
      ) ??
      false;

  /// Re-reads the device from the repository (asks before discarding a draft).
  Future<void> _reload() async {
    final l10n = AppLocalizations.of(context);
    if (_dirty &&
        !_pending &&
        !await _confirm(l10n.discardDraftTitle, l10n.reloadDiscardBody)) {
      return;
    }
    if (!mounted) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final fresh = await widget.repository.device(_device.id);
      if (!mounted) return;
      setState(() {
        _device = fresh;
        _setFields();
        _pending = false;
        _message = (l) => widget.demo ? l.reloadedDemo : l.reloadedCloud;
      });
      await _loadContext();
      await _tagField.currentState?.reload();
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Validates, confirms and writes name/group tag after a concurrency check.
  Future<void> _save() async {
    if (!_form.currentState!.validate() || !_dirty) return;
    final l10n = AppLocalizations.of(context);
    final name = _name.text.trim();
    final tag = _groupTag;
    final confirmed = await _confirm(
      l10n.saveConfirmTitle,
      l10n.saveConfirmBody(
        _device.serial,
        _device.id,
        _device.name,
        name,
        _device.groupTag,
        tag,
      ),
    );
    if (!confirmed || !mounted) return;
    setState(() {
      _busy = true;
      _error = null;
      _message = null;
    });
    try {
      final fresh = await widget.repository.device(_device.id);
      if (fresh.name != _device.name || fresh.groupTag != _device.groupTag) {
        throw AppFailure.of(MessageCode.configChanged);
      }
      await widget.repository.update(_device, name, tag);
      if (mounted) {
        setState(() {
          _pending = true;
          _message = (l) => widget.demo ? l.saveDoneDemo : l.saveDoneCloud;
        });
      }
    } on AppFailure catch (error) {
      if (mounted) {
        setState(() {
          _error = error;
          _pending = true;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Assigns [user] as Autopilot user, or removes the assignment if null.
  Future<void> _changeUser(DirectoryUser? user) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await _confirm(
      user == null ? l10n.assignRemoveTitle : l10n.assignTitle,
      l10n.assignConfirmBody(
        _device.serial,
        _device.userPrincipalName.isEmpty
            ? l10n.notAssignedShort
            : _device.userPrincipalName,
        user?.upn ?? l10n.noAssignmentShort,
      ),
    );
    if (!confirmed || !mounted) return;
    setState(() {
      _busy = true;
      _error = null;
      _message = null;
    });
    try {
      final fresh = await widget.repository.device(_device.id);
      if (fresh.userPrincipalName != _device.userPrincipalName) {
        throw AppFailure.of(MessageCode.assignmentChanged);
      }
      await widget.repository.assign(_device, user);
      if (mounted) {
        setState(() {
          _pending = true;
          _message = (l) => widget.demo ? l.assignDoneDemo : l.assignDoneCloud;
        });
      }
    } on AppFailure catch (error) {
      if (mounted) {
        setState(() {
          _error = error;
          _pending = true;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Opens the tenant user search dialog.
  Future<void> _pickUser() async {
    final user = await showDialog<DirectoryUser>(
      context: context,
      builder: (_) => UserPickerDialog(repository: widget.repository),
    );
    if (user != null && mounted) await _changeUser(user);
  }

  /// Scans a device name label and puts it into the draft (no cloud write).
  Future<void> _scanName() async {
    final l10n = AppLocalizations.of(context);
    final raw = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => ScannerScreen(title: l10n.scanNameTitle),
      ),
    );
    if (raw == null || !mounted) return;
    try {
      final payload = ScanPayload.parse(raw);
      final name =
          payload.deviceName ??
          (payload.autopilotId == null ? payload.serial : null);
      if (name == null) throw AppFailure.of(MessageCode.noNameInCode);
      final validation = deviceNameIssue(name);
      if (validation != null) throw AppFailure.of(validation);
      if (await _confirm(
        l10n.useScannedNameTitle,
        l10n.useScannedNameBody(name),
      )) {
        if (mounted) setState(() => _name.text = name);
      }
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final locked = _busy || _pending;
    return PopScope(
      canPop: !_busy && !_dirty,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop || _busy) return;
        if (_pending ||
            await _confirm(l10n.discardDraftTitle, l10n.leaveDiscardBody)) {
          if (context.mounted) {
            setState(() => _setFields());
            Navigator.pop(context);
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.configureDevice),
          actions: [
            IconButton(
              tooltip: l10n.reloadState,
              onPressed: _busy ? null : _reload,
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
        ),
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1080),
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  if (_busy) const LinearProgressIndicator(),
                  if (widget.demo) ...[
                    Notice(l10n.demoDeviceBanner),
                    const SizedBox(height: 16),
                  ],
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Row(
                        children: [
                          const BrandMark(size: 60),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _device.name.isEmpty
                                      ? l10n.newClient
                                      : _device.name,
                                  style: text.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${_device.manufacturer} ${_device.model}',
                                ),
                                SelectableText(
                                  l10n.serialShort(_device.serial),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (_error != null) ...[
                    Notice(l10n.failure(_error!), error: true),
                    const SizedBox(height: 16),
                  ],
                  if (_message != null) ...[
                    Notice(_message!(l10n)),
                    const SizedBox(height: 16),
                  ],
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _form,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.autopilotConfigTitle,
                              style: text.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(l10n.autopilotConfigIntro),
                            const SizedBox(height: 24),
                            TextFormField(
                              controller: _name,
                              enabled: !locked,
                              validator: (value) =>
                                  l10n.issue(deviceNameIssue(value)),
                              onChanged: (_) => setState(() {}),
                              decoration: InputDecoration(
                                labelText: l10n.plannedNameLabel,
                                helperText: l10n.plannedNameHelper,
                                suffixIcon: IconButton(
                                  tooltip: l10n.scanNameTooltip,
                                  onPressed: locked ? null : _scanName,
                                  icon: const Icon(
                                    Icons.qr_code_scanner_rounded,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            GroupTagField(
                              key: _tagField,
                              repository: widget.repository,
                              value: _groupTag,
                              ownTag: _device.groupTag,
                              enabled: !locked,
                              busy: _busy,
                              onChanged: (tag) =>
                                  setState(() => _groupTag = tag),
                            ),
                            const SizedBox(height: 12),
                            FilledButton.icon(
                              onPressed: locked || !_dirty ? null : _save,
                              icon: const Icon(Icons.check_rounded),
                              label: Text(l10n.reviewSave),
                            ),
                            if (_pending) ...[
                              const SizedBox(height: 12),
                              OutlinedButton.icon(
                                onPressed: _busy ? null : _reload,
                                icon: const Icon(Icons.refresh),
                                label: Text(l10n.reloadCloudState),
                              ),
                            ],
                          ],
                        ),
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
                          Text(l10n.autopilotUserTitle, style: text.titleLarge),
                          const SizedBox(height: 16),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const CircleAvatar(
                              child: Icon(Icons.person_outline),
                            ),
                            title: Text(
                              _device.userDisplayName.isEmpty
                                  ? l10n.noDisplayName
                                  : _device.userDisplayName,
                            ),
                            subtitle: Text(
                              _device.userPrincipalName.isEmpty
                                  ? l10n.noUserAssigned
                                  : _device.userPrincipalName,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              OutlinedButton.icon(
                                onPressed: locked ? null : _pickUser,
                                icon: const Icon(Icons.person_search_outlined),
                                label: Text(l10n.selectUser),
                              ),
                              if (_device.userPrincipalName.isNotEmpty)
                                TextButton.icon(
                                  onPressed: locked
                                      ? null
                                      : () => _changeUser(null),
                                  icon: const Icon(
                                    Icons.person_remove_outlined,
                                  ),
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
                          Text(l10n.identityTitle, style: text.titleLarge),
                          const SizedBox(height: 16),
                          _row(l10n.labelAutopilotId, _device.id),
                          _row(l10n.labelSerialReadOnly, _device.serial),
                          _row(
                            l10n.labelEnrollmentState,
                            _device.enrollmentState,
                          ),
                          if (_contextError != null) ...[
                            Notice(
                              l10n.contextNotLoaded(
                                l10n.failure(_contextError!),
                              ),
                              error: true,
                            ),
                            TextButton(
                              onPressed: _loadContext,
                              child: Text(l10n.tryAgain),
                            ),
                          ] else if (_context == null)
                            const LinearProgressIndicator()
                          else ...[
                            const Divider(),
                            Text('INTUNE', style: text.labelLarge),
                            const SizedBox(height: 8),
                            if (_context!.intune == null)
                              Text(l10n.noIntuneRecord)
                            else ...[
                              _row(
                                l10n.labelCurrentName,
                                _context!.intune!['deviceName'],
                              ),
                              _row(
                                l10n.labelOs,
                                _context!.intune!['osVersion'],
                              ),
                              _row(
                                l10n.labelCompliance,
                                _context!.intune!['complianceState'],
                              ),
                              _row(
                                l10n.labelLastSync,
                                _context!.intune!['lastSyncDateTime'],
                              ),
                              _row(
                                l10n.labelIntuneUser,
                                _context!.intune!['userPrincipalName'],
                              ),
                            ],
                            const Divider(),
                            Text('ENTRA ID', style: text.labelLarge),
                            const SizedBox(height: 8),
                            if (_context!.entra == null)
                              Text(l10n.noEntraIdentity)
                            else ...[
                              _row(
                                l10n.labelDisplayName,
                                _context!.entra!['displayName'],
                              ),
                              _row(
                                l10n.labelDeviceId,
                                _context!.entra!['deviceId'],
                              ),
                              _row(
                                l10n.labelJoinType,
                                _context!.entra!['trustType'],
                              ),
                              _row(
                                l10n.labelEnabled,
                                _context!.entra!['accountEnabled'],
                              ),
                            ],
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Label/value row; empty values are rendered as an em dash.
  Widget _row(String label, Object? value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 3),
        SelectableText(value == null || value == '' ? '—' : '$value'),
      ],
    ),
  );
}
