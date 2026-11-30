// -----------------------------------------------------------------------------
// File:        lib/ui/app_lookup_view.dart
// Module:      UI / Intune app lookup
// Description: "Apps" tab of the workspace. Finds an Intune app by the app ID
//              (GUID) or by a part of its name. The ID is what the Intune
//              Management Extension log and the Enrollment Status Page (ESP)
//              troubleshooting show, so the lookup tells which app is behind
//              it. A pasted log line works too: the first GUID in the text is
//              used. The view is read-only and never changes an app.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/graph_repository.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'theme.dart';

/// Search box and result list for Intune apps.
class AppLookupView extends StatefulWidget {
  const AppLookupView({super.key, required this.repository});

  final DeviceRepository repository;

  @override
  State<AppLookupView> createState() => _AppLookupViewState();
}

class _AppLookupViewState extends State<AppLookupView> {
  final _query = TextEditingController();
  final _results = <IntuneApp>[];
  bool _busy = false;
  bool _searched = false;
  AppFailure? _error;
  // Responses of outdated requests are ignored.
  int _request = 0;

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final text = _query.text.trim();
    final id = extractGuid(text);
    final request = ++_request;
    if (id == null && text.length < 2) {
      setState(() {
        _error = AppFailure.of(MessageCode.appQueryInvalid);
        _results.clear();
        _searched = false;
      });
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final List<IntuneApp> found;
      if (id != null) {
        final app = await widget.repository.app(id);
        found = app == null ? const [] : [app];
      } else {
        found = await widget.repository.apps(text);
      }
      if (!mounted || request != _request) return;
      setState(() {
        _results
          ..clear()
          ..addAll(found);
        _searched = true;
      });
    } on AppFailure catch (error) {
      if (mounted && request == _request) {
        setState(() {
          _error = error;
          _results.clear();
          _searched = false;
        });
      }
    } finally {
      if (mounted && request == _request) setState(() => _busy = false);
    }
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text == null || text.trim().isEmpty || !mounted) return;
    _query.text = text.trim();
    await _search();
  }

  Future<void> _copy(IntuneApp app) async {
    try {
      await Clipboard.setData(ClipboardData(text: app.id));
    } on PlatformException {
      // No clipboard available: nothing was copied, so nothing is confirmed.
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).appsIdCopied)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Column(
      children: [
        if (_busy) const LinearProgressIndicator(minHeight: 2),
        Expanded(
          child: ListView(
            padding: EdgeInsets.fromLTRB(wide ? 36 : 20, 8, wide ? 36 : 20, 32),
            children: [
              Text(
                l10n.appsTitle,
                style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(l10n.appsIntro),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _query,
                      enabled: !_busy,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: l10n.appsSearchHint,
                        prefixIcon: const Icon(Icons.apps_rounded),
                        suffixIcon: IconButton(
                          tooltip: l10n.appsPaste,
                          onPressed: _busy ? null : _paste,
                          icon: const Icon(Icons.content_paste_rounded),
                        ),
                      ),
                      onSubmitted: (_) => _search(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Tooltip(
                    message: l10n.appsSearchAction,
                    child: FilledButton(
                      onPressed: _busy ? null : _search,
                      child: const Icon(Icons.arrow_forward_rounded),
                    ),
                  ),
                ],
              ),
              if (_error != null) ...[
                const SizedBox(height: 16),
                Notice(l10n.failure(_error!), error: true),
              ],
              const SizedBox(height: 16),
              if (_searched && _results.isEmpty && !_busy)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(36),
                    child: Column(
                      children: [
                        const Icon(Icons.search_off_rounded, size: 48),
                        const SizedBox(height: 16),
                        Text(l10n.appsEmptyTitle, style: text.titleMedium),
                        const SizedBox(height: 8),
                        Text(l10n.appsEmptyBody, textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                ),
              if (_results.isNotEmpty) ...[
                Text(
                  l10n.appsResultCount(_results.length),
                  style: text.labelLarge,
                ),
                const SizedBox(height: 8),
              ],
              for (final app in _results)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _AppCard(app: app, onCopy: () => _copy(app)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Result card of one app: name, type, state, ID with copy button and dates.
class _AppCard extends StatelessWidget {
  const _AppCard({required this.app, required this.onCopy});

  final IntuneApp app;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final formatter = MaterialLocalizations.of(context);
    String when(DateTime value) {
      final local = value.toLocal();
      return '${formatter.formatShortDate(local)} '
          '${formatter.formatTimeOfDay(TimeOfDay.fromDateTime(local), alwaysUse24HourFormat: true)}';
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              app.name.isEmpty ? app.id : app.name,
              style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            if (app.publisher.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(l10n.appsPublisher(app.publisher)),
            ],
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (app.kind.isNotEmpty) Chip(label: Text(app.kind)),
                Chip(
                  avatar: Icon(
                    app.assigned
                        ? Icons.check_circle_outline
                        : Icons.remove_circle_outline,
                    size: 18,
                  ),
                  label: Text(
                    app.assigned ? l10n.appsAssigned : l10n.appsNotAssigned,
                  ),
                ),
                if (app.publishingState.isNotEmpty)
                  Chip(label: Text(app.publishingState)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Semantics(
                    label: l10n.appsIdLabel,
                    child: SelectableText(
                      app.id,
                      style: text.bodyMedium?.copyWith(
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.appsCopyId,
                  onPressed: onCopy,
                  icon: const Icon(Icons.copy_rounded),
                ),
              ],
            ),
            if (app.created != null)
              Text(l10n.appsCreated(when(app.created!)), style: text.bodySmall),
            if (app.modified != null)
              Text(
                l10n.appsModified(when(app.modified!)),
                style: text.bodySmall,
              ),
            if (app.description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                app.description,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
