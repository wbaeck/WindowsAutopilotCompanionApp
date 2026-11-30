// -----------------------------------------------------------------------------
// File:        lib/ui/app_lock_gate.dart
// Module:      UI / App lock
// Description: Puts the optional app lock in front of the whole app.
//              * [AppLockScope] gives screens access to the [AppLockController]
//                (settings page, sign-in and scanner use it).
//              * [AppLockGate] sits in `MaterialApp.builder`, listens to the
//                app lifecycle and overlays the navigator with the [LockScreen]
//                or, while the app is in the background on a phone, with an
//                opaque privacy cover. After a cold start with the lock
//                enabled the app content is not built at all until the user
//                unlocked, so saved credentials are not even loaded.
//              * [LockScreen] offers the unlock button (it also prompts once
//                automatically) and a reset link as recovery. The screen uses
//                no dialogs and tooltips because it lives above the navigator.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';

import '../data/app_lock_controller.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'theme.dart';

/// Makes the [AppLockController] available to the widget tree.
class AppLockScope extends InheritedNotifier<AppLockController> {
  const AppLockScope({
    super.key,
    required AppLockController controller,
    required super.child,
  }) : super(notifier: controller);

  /// Returns the controller or `null` when the tree has no scope (e.g. a
  /// screen pumped on its own in tests).
  static AppLockController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppLockScope>()?.notifier;

  /// Same as [maybeOf] but without registering for rebuilds. Use it inside
  /// callbacks.
  static AppLockController? read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppLockScope>()?.notifier;
}

/// Runs [action] without locking the app when it leaves the foreground, if an
/// app lock is present. Without a lock it simply runs [action].
Future<T> keepAppUnlocked<T>(
  BuildContext context,
  Future<T> Function() action,
) {
  final lock = AppLockScope.read(context);
  return lock == null ? action() : lock.keepUnlocked(action);
}

/// Hides [child] behind the lock screen or the privacy cover when needed.
class AppLockGate extends StatefulWidget {
  const AppLockGate({super.key, required this.controller, required this.child});

  final AppLockController controller;

  /// The navigator of the app.
  final Widget child;

  @override
  State<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends State<AppLockGate> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) =>
      widget.controller.onLifecycleChanged(state);

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.controller,
    builder: (context, _) {
      final lock = widget.controller;
      if (!lock.loaded) return const PrivacyCover();
      final contentReady = !lock.enabled || lock.everUnlocked;
      final blocked = lock.locked || lock.covered;
      return Stack(
        fit: StackFit.expand,
        children: [
          // The same element stays alive while the cover is shown, so the
          // navigator keeps its pages.
          if (contentReady)
            ExcludeFocus(
              excluding: blocked,
              child: ExcludeSemantics(
                excluding: blocked,
                child: IgnorePointer(ignoring: blocked, child: widget.child),
              ),
            ),
          if (lock.locked)
            LockScreen(key: const ValueKey('lock-screen'), controller: lock)
          else if (lock.covered)
            const PrivacyCover(),
        ],
      );
    },
  );
}

/// Opaque, branded surface that shows no app content.
class PrivacyCover extends StatelessWidget {
  const PrivacyCover({super.key});

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Theme.of(context).colorScheme.surface,
    child: const Center(child: BrandMark(size: 72)),
  );
}

/// Full screen "unlock" page.
class LockScreen extends StatefulWidget {
  const LockScreen({super.key, required this.controller});

  final AppLockController controller;

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  bool _confirmReset = false;

  @override
  void initState() {
    super.initState();
    // One automatic prompt per lock; afterwards the user taps "Unlock".
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_unlock());
    });
  }

  Future<void> _unlock() =>
      widget.controller.unlock(AppLocalizations.of(context).lockUnlockReason);

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.controller,
    builder: (context, _) {
      final l10n = AppLocalizations.of(context);
      final text = Theme.of(context).textTheme;
      final lock = widget.controller;
      final error = lock.error;
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: BrandMark(size: 72)),
                    const SizedBox(height: 24),
                    Text(
                      l10n.lockTitle,
                      style: text.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.lockBody,
                      style: text.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    if (error != null) ...[
                      const SizedBox(height: 20),
                      Notice(l10n.failure(error), error: true),
                    ],
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: lock.authenticating ? null : _unlock,
                      icon: lock.authenticating
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.fingerprint_rounded),
                      label: Text(l10n.lockUnlockButton),
                    ),
                    const SizedBox(height: 8),
                    if (_confirmReset) ...[
                      const SizedBox(height: 8),
                      Text(
                        l10n.lockResetTitle,
                        style: text.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Notice(l10n.lockResetBody),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () =>
                                  setState(() => _confirmReset = false),
                              child: Text(l10n.cancel),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton.tonal(
                              onPressed: lock.resetApp,
                              child: Text(
                                l10n.lockResetConfirm,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else
                      TextButton(
                        onPressed: lock.authenticating
                            ? null
                            : () => setState(() => _confirmReset = true),
                        child: Text(l10n.lockResetLink),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
