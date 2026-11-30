// -----------------------------------------------------------------------------
// File:        lib/ui/device_code_dialog.dart
// Module:      UI / Device code sign-in
// Description: Dialog of the device code sign-in (MFA). Shows the short code
//              and the Microsoft sign-in page, lets the user copy the code or
//              open the page in the system browser and keeps waiting while the
//              sign-in is completed there. The page URL is only opened when
//              [isTrustedSignInPage] accepts it. Cancel aborts the sign-in.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-11-21 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/auth_service.dart';
import '../l10n/app_localizations.dart';

/// Opens [url] in the system browser. Injectable for tests.
typedef PageLauncher = Future<bool> Function(Uri url);

Future<bool> _launchExternal(Uri url) =>
    launchUrl(url, mode: LaunchMode.externalApplication);

/// Dialog that shows [challenge] while the sign-in waits for the user.
///
/// [onCancel] is called when the user cancels; the dialog closes itself in
/// that case. When the sign-in ends otherwise the caller closes the dialog.
class DeviceCodeDialog extends StatefulWidget {
  const DeviceCodeDialog({
    super.key,
    required this.challenge,
    required this.onCancel,
    this.mfaNote = false,
    this.launch = _launchExternal,
  });

  final DeviceCodeChallenge challenge;
  final VoidCallback onCancel;

  /// Adds the note that MFA is why a code sign-in is used.
  final bool mfaNote;

  final PageLauncher launch;

  @override
  State<DeviceCodeDialog> createState() => _DeviceCodeDialogState();
}

class _DeviceCodeDialogState extends State<DeviceCodeDialog> {
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.challenge.userCode));
    if (mounted) setState(() => _copied = true);
  }

  Future<void> _open() async {
    final page = widget.challenge.verificationUri;
    if (!isTrustedSignInPage(page)) return;
    await widget.launch(page);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final page = widget.challenge.verificationUri;
    return PopScope(
      canPop: false,
      child: AlertDialog(
        title: Text(l10n.deviceCodeDialogTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.mfaNote) ...[
                Text(l10n.deviceCodeMfaNote),
                const SizedBox(height: 12),
              ],
              Text(l10n.deviceCodeInstruction('${page.host}${page.path}')),
              const SizedBox(height: 16),
              Semantics(
                label: l10n.deviceCodeCodeLabel,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer.withValues(alpha: .5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: SelectableText(
                    widget.challenge.userCode,
                    textAlign: TextAlign.center,
                    style: text.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 4,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: _copy,
                    icon: const Icon(Icons.copy_rounded),
                    label: Text(l10n.deviceCodeCopy),
                  ),
                  FilledButton.icon(
                    onPressed: _open,
                    icon: const Icon(Icons.open_in_new_rounded),
                    label: Text(l10n.deviceCodeOpen),
                  ),
                ],
              ),
              if (_copied) ...[
                const SizedBox(height: 8),
                Text(l10n.deviceCodeCopied, style: text.bodySmall),
              ],
              const SizedBox(height: 20),
              Row(
                children: [
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(l10n.deviceCodeWaiting)),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              widget.onCancel();
              Navigator.of(context).pop();
            },
            child: Text(l10n.cancel),
          ),
        ],
      ),
    );
  }
}
