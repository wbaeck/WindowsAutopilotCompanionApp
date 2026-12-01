// -----------------------------------------------------------------------------
// File:        lib/ui/workspace_screen.dart
// Module:      UI / Workspace
// Description: Main workspace after sign-in (or in offline demo mode). Lists
//              Windows Autopilot device identities with server-side serial
//              search and paging, starts the QR/barcode scanner to locate a
//              device and shows a transparent connection/scope overview.
//              Layout adapts between a NavigationRail (>= 900 px) and a
//              bottom NavigationBar (phones).
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English UI, docs,
// |         |            |                                   | metric overflow fix.
// | 1.2.0   | 2026-10-24 | Wolfgang Bäck                     | Localized texts,
// |         |            |                                   | language menu.
// | 1.3.0   | 2026-11-30 | Wolfgang Bäck                     | Apps tab (Intune
// |         |            |                                   | app lookup).
// | 1.4.0   | 2026-12-01 | Wolfgang Bäck                     | Enroll tab (new
// |         |            |                                   | devices).
// | 1.5.0   | 2026-12-01 | Wolfgang Bäck                     | Owns the
// |         |            |                                   | enrollment queue;
// |         |            |                                   | Recent tab.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';

import '../data/enrollment_queue.dart';
import '../data/graph_repository.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'app_lookup_view.dart';
import 'device_screen.dart';
import 'enroll_view.dart';
import 'language_menu.dart';
import 'recent_view.dart';
import 'scanner_screen.dart';
import 'theme.dart';

/// Root screen of an authenticated (or demo) session.
///
/// [repository] supplies the data (Graph or demo), [tenant] is the tenant ID
/// used to verify scanned codes, [user] is the display name/UPN shown in the
/// header and [demo] switches on the offline demo banner.
class WorkspaceScreen extends StatefulWidget {
  const WorkspaceScreen({
    super.key,
    required this.repository,
    required this.tenant,
    required this.user,
    required this.demo,
    this.queue,
  });
  final DeviceRepository repository;
  final String tenant;
  final String user;
  final bool demo;

  /// Enrollment queue to use instead of the default one (tests).
  final EnrollmentQueue? queue;
  @override
  State<WorkspaceScreen> createState() => _WorkspaceScreenState();
}

class _WorkspaceScreenState extends State<WorkspaceScreen> {
  // Serial number search box.
  final _search = TextEditingController();
  final _devices = <AutopilotDevice>[];
  Uri? _next;
  bool _busy = false;
  AppFailure? _error;
  int _tab = 0;
  // Monotonic request counter; responses of outdated requests are ignored.
  int _request = 0;
  // Devices to enroll. Owned here so the enrollments go on when the tab changes.
  late final EnrollmentQueue _queue;

  @override
  void initState() {
    super.initState();
    _queue =
        widget.queue ??
        EnrollmentQueue(
          widget.repository,
          pollInterval: widget.demo
              ? const Duration(milliseconds: 800)
              : const Duration(seconds: 5),
        );
    unawaited(_load());
  }

  @override
  void dispose() {
    _queue.dispose();
    _search.dispose();
    super.dispose();
  }

  /// Loads the first page (or, with [more], the next page) of devices.
  ///
  /// Duplicate IDs across pages are filtered; stale responses are dropped.
  Future<void> _load({bool more = false}) async {
    final request = ++_request;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final page = await widget.repository.devices(
        serial: _search.text.trim(),
        nextLink: more ? _next : null,
      );
      if (!mounted || request != _request) return;
      setState(() {
        if (!more) _devices.clear();
        final ids = _devices.map((d) => d.id).toSet();
        _devices.addAll(page.devices.where((d) => ids.add(d.id)));
        _next = page.nextLink;
      });
    } on AppFailure catch (error) {
      if (mounted && request == _request) {
        setState(() => _error = error);
      }
    } finally {
      if (mounted && request == _request) setState(() => _busy = false);
    }
  }

  /// Opens the device detail screen and refreshes the list afterwards.
  Future<void> _open(AutopilotDevice device) async {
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
    if (mounted) await _load();
  }

  /// Scans a code, verifies the tenant, asks for confirmation and then
  /// opens the matching device (by Autopilot ID or exact serial match).
  /// A scanned code never triggers a change on its own.
  Future<void> _scan() async {
    final raw = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const ScannerScreen()),
    );
    if (raw == null || !mounted) return;
    try {
      final payload = ScanPayload.parse(raw);
      payload.verifyTenant(widget.tenant);
      final l10n = AppLocalizations.of(context);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.findDeviceTitle),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.findDeviceIntro),
                const SizedBox(height: 12),
                SelectableText(
                  payload.autopilotId != null
                      ? l10n.findAutopilotId(payload.autopilotId!)
                      : l10n.findSerial(payload.serial ?? l10n.notIncluded),
                ),
                const SizedBox(height: 8),
                SelectableText(l10n.findTenant(widget.tenant)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.findDeviceAction),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
      if (payload.autopilotId != null) {
        setState(() {
          _busy = true;
          _error = null;
        });
        try {
          final device = await widget.repository.device(payload.autopilotId!);
          if (mounted) await _open(device);
        } finally {
          if (mounted) setState(() => _busy = false);
        }
      } else if (payload.serial != null) {
        _search.text = payload.serial!;
        await _load();
        final exact = _devices
            .where(
              (d) => d.serial.toLowerCase() == payload.serial!.toLowerCase(),
            )
            .toList();
        if (mounted && _error == null && exact.length == 1) {
          await _open(exact.single);
        }
      } else {
        throw AppFailure.of(MessageCode.nameOnlyCode);
      }
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        body: SafeArea(
          child: Row(
            children: [
              if (wide)
                NavigationRail(
                  selectedIndex: _tab,
                  extended: MediaQuery.sizeOf(context).width >= 1200,
                  onDestinationSelected: _busy
                      ? null
                      : (index) => setState(() => _tab = index),
                  leading: const Padding(
                    padding: EdgeInsets.all(20),
                    child: BrandMark(),
                  ),
                  trailing: Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: IconButton(
                          tooltip: l10n.endSessionTooltip,
                          onPressed: _busy
                              ? null
                              : () => Navigator.pop(context),
                          icon: const Icon(Icons.logout_rounded),
                        ),
                      ),
                    ),
                  ),
                  destinations: [
                    NavigationRailDestination(
                      icon: const Icon(Icons.space_dashboard_outlined),
                      selectedIcon: const Icon(Icons.space_dashboard_rounded),
                      label: Text(l10n.navWorkspace),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.add_to_queue_outlined),
                      selectedIcon: const Icon(Icons.add_to_queue_rounded),
                      label: Text(l10n.navEnroll),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.history_toggle_off_outlined),
                      selectedIcon: const Icon(Icons.history_rounded),
                      label: Text(l10n.navRecent),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.apps_outlined),
                      selectedIcon: const Icon(Icons.apps_rounded),
                      label: Text(l10n.navApps),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.tune_rounded),
                      label: Text(l10n.navConnection),
                    ),
                  ],
                ),
              Expanded(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      child: Row(
                        children: [
                          if (!wide) ...[
                            const BrandMark(size: 36),
                            const SizedBox(width: 12),
                          ],
                          Expanded(
                            child: Text(
                              'Autopilot Companion',
                              style: text.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          if (wide) ...[
                            Icon(
                              Icons.circle,
                              size: 8,
                              color: widget.demo ? Colors.orange : brandTeal,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                widget.user,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 16),
                          ],
                          const LanguageMenu(),
                          IconButton(
                            tooltip: l10n.privacyButton,
                            onPressed: () => showPrivacy(context),
                            icon: const Icon(Icons.shield_outlined),
                          ),
                          if (!wide)
                            IconButton(
                              tooltip: l10n.endSessionTooltip,
                              onPressed: _busy
                                  ? null
                                  : () => Navigator.pop(context),
                              icon: const Icon(Icons.logout_rounded),
                            ),
                        ],
                      ),
                    ),
                    if (_busy) const LinearProgressIndicator(minHeight: 2),
                    Expanded(
                      child: switch (_tab) {
                        4 => _connection(),
                        3 => AppLookupView(repository: widget.repository),
                        2 => RecentView(repository: widget.repository),
                        1 => EnrollView(
                          repository: widget.repository,
                          queue: _queue,
                          demo: widget.demo,
                        ),
                        _ => RefreshIndicator(
                          onRefresh: _busy ? () async {} : _load,
                          child: ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.fromLTRB(
                              wide ? 36 : 20,
                              8,
                              wide ? 36 : 20,
                              32,
                            ),
                            children: [
                              if (widget.demo) ...[
                                Notice(l10n.demoBanner),
                                const SizedBox(height: 20),
                              ],
                              _hero(),
                              const SizedBox(height: 24),
                              Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: [
                                  _metric(
                                    Icons.devices_rounded,
                                    '${_devices.length}',
                                    _next == null
                                        ? l10n.metricDevicesLoaded
                                        : l10n.metricLoadedMore,
                                  ),
                                  _metric(
                                    Icons.qr_code_scanner_rounded,
                                    'QR + Barcode',
                                    l10n.metricOnDevice,
                                  ),
                                  _metric(
                                    Icons.verified_user_outlined,
                                    widget.demo
                                        ? l10n.metricOffline
                                        : 'Entra ID',
                                    l10n.metricDelegated,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 32),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      l10n.devicesTitle,
                                      style: text.titleLarge?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: l10n.reloadDevices,
                                    onPressed: _busy ? null : _load,
                                    icon: const Icon(Icons.refresh_rounded),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: _search,
                                      enabled: !_busy,
                                      decoration: InputDecoration(
                                        hintText: l10n.searchSerialHint,
                                        prefixIcon: const Icon(
                                          Icons.search_rounded,
                                        ),
                                      ),
                                      onSubmitted: (_) => _load(),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  FilledButton(
                                    onPressed: _busy ? null : _load,
                                    child: const Icon(
                                      Icons.arrow_forward_rounded,
                                    ),
                                  ),
                                ],
                              ),
                              if (_error != null) ...[
                                const SizedBox(height: 16),
                                Notice(l10n.failure(_error!), error: true),
                              ],
                              const SizedBox(height: 16),
                              if (_devices.isEmpty && !_busy)
                                Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(36),
                                    child: Column(
                                      children: [
                                        const Icon(
                                          Icons.inventory_2_outlined,
                                          size: 48,
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          _error == null
                                              ? l10n.emptyDevicesTitle
                                              : l10n.emptyDevicesError,
                                          style: text.titleMedium,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          l10n.emptyDevicesBody,
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ..._devices.map(
                                (device) => Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Card(
                                    child: ListTile(
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 20,
                                            vertical: 10,
                                          ),
                                      leading: CircleAvatar(
                                        backgroundColor: Theme.of(
                                          context,
                                        ).colorScheme.primaryContainer,
                                        child: const Icon(Icons.laptop_rounded),
                                      ),
                                      title: Text(
                                        device.name.isEmpty
                                            ? device.serial
                                            : device.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      subtitle: Text(
                                        '${device.manufacturer} ${device.model}\n'
                                        '${device.serial}  •  ${device.groupTag.isEmpty ? l10n.noGroupTag : device.groupTag}',
                                      ),
                                      isThreeLine: true,
                                      trailing: const Icon(
                                        Icons.chevron_right_rounded,
                                      ),
                                      onTap: _busy ? null : () => _open(device),
                                    ),
                                  ),
                                ),
                              ),
                              if (_next != null)
                                OutlinedButton(
                                  onPressed: _busy
                                      ? null
                                      : () => _load(more: true),
                                  child: Text(l10n.loadMoreDevices),
                                ),
                            ],
                          ),
                        ),
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: wide
            ? null
            : NavigationBar(
                selectedIndex: _tab,
                onDestinationSelected: _busy
                    ? null
                    : (index) => setState(() => _tab = index),
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.space_dashboard_outlined),
                    label: l10n.navWorkspace,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.add_to_queue_outlined),
                    label: l10n.navEnroll,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.history_toggle_off_outlined),
                    selectedIcon: const Icon(Icons.history_rounded),
                    label: l10n.navRecent,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.apps_outlined),
                    label: l10n.navApps,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.tune_rounded),
                    label: l10n.navConnection,
                  ),
                ],
              ),
      ),
    );
  }

  /// Gradient hero card with the primary call to action (scan).
  Widget _hero() {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF283FA7), Color(0xFF5264D9), Color(0xFF786AE2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.heroKicker,
            style: const TextStyle(
              color: Colors.white,
              letterSpacing: 1.8,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.heroHeadline,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              letterSpacing: -.8,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.heroBody,
            style: const TextStyle(color: Colors.white, height: 1.6),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF283FA7),
            ),
            onPressed: _busy ? null : _scan,
            icon: const Icon(Icons.qr_code_scanner_rounded),
            label: Text(l10n.scanDeviceCode),
          ),
        ],
      ),
    );
  }

  /// Small KPI card (icon, value, caption) used in the metrics row.
  Widget _metric(IconData icon, String value, String label) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 16),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                  ),
                ),
                Text(label, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  /// "Connection" tab: tenant, account, data sources and scope limits.
  Widget _connection() {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          l10n.connectionTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 24),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.demo ? l10n.demoWorkspaceName : 'Microsoft Graph v1.0',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                SelectableText(
                  l10n.connectionDetails(widget.tenant, widget.user),
                ),
                const Divider(),
                Text(l10n.connectionBody),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  onPressed: () => showPrivacy(context),
                  icon: const Icon(Icons.privacy_tip_outlined),
                  label: Text(l10n.showPrivacyNotice),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
