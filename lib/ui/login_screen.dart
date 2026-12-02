// -----------------------------------------------------------------------------
// File:        lib/ui/login_screen.dart
// Module:      UI / Sign-in
// Description: Connection screen. Collects the tenant ID and the public client
//              ID of the customer's own Entra app registration, starts the
//              Microsoft sign-in in the system browser and opens the workspace.
//              Also offers the labelled offline demo and the privacy dialog.
//              No Microsoft passwords are ever entered in the app.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English UI, docs.
// | 1.2.0   | 2026-10-24 | Wolfgang Bäck                     | Localized texts,
// |         |            |                                   | language menu.
// | 1.3.0   | 2026-10-24 | Wolfgang Bäck                     | Authentication
// |         |            |                                   | method, optional
// |         |            |                                   | saved credentials,
// |         |            |                                   | settings entry.
// | 1.4.0   | 2026-11-30 | Wolfgang Bäck                     | Sign-in runs
// |         |            |                                   | without triggering
// |         |            |                                   | the app lock.
// | 1.5.0   | 2026-11-30 | Wolfgang Bäck                     | Product title,
// |         |            |                                   | reference links
// |         |            |                                   | and trademark
// |         |            |                                   | notice.
// | 1.6.0   | 2026-11-30 | Wolfgang Bäck                     | Right-to-left safe
// |         |            |                                   | hero padding.
// | 1.7.0   | 2026-12-02 | Wolfgang Bäck                     | Browser sign-in
// |         |            |                                   | needs only the user
// |         |            |                                   | name; own app
// |         |            |                                   | registration is an
// |         |            |                                   | optional section.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/auth_service.dart';
import '../data/demo_repository.dart';
import '../data/graph_repository.dart';
import '../data/settings_repository.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'app_lock_gate.dart';
import 'device_code_dialog.dart';
import 'language_menu.dart';
import 'settings_screen.dart';
import 'theme.dart';
import 'workspace_screen.dart';

/// Preference keys for the only persisted values (see settings_repository).
export '../data/settings_repository.dart' show tenantIdKey, clientIdKey;

/// Placeholder tenant shown in demo mode.
const demoTenantId = '00000000-0000-0000-0000-000000000000';

/// Microsoft sample app this app is the successor of (archived).
final microsoftCompanionUrl = Uri.parse(
  'https://github.com/microsoft/WindowsAutopilotCompanion',
);

/// Power Apps companion whose ideas (user assignment, group tag list, app
/// lookup) were adopted.
final powerAppsCompanionUrl = Uri.parse(
  'https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/',
);

/// Returns an error text unless [value] is a GUID.
String? validateGuidField(String? value) => guidIssue(value)?.english;

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.auth,
    required this.client,
    this.settings,
    this.pageLauncher,
  });

  final AuthService auth;
  final http.Client client;

  /// Authentication settings and optional saved credentials. Defaults to the
  /// platform keychain/keystore; tests inject an in-memory store.
  final SettingsRepository? settings;

  /// Opens the Microsoft sign-in page of the device code dialog. Defaults to
  /// the system browser; tests inject a fake.
  final PageLauncher? pageLauncher;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  // Optional build-time defaults: --dart-define=TENANT_ID=... / CLIENT_ID=...
  final _tenant = TextEditingController(
    text: const String.fromEnvironment('TENANT_ID'),
  );
  final _clientId = TextEditingController(
    text: const String.fromEnvironment('CLIENT_ID'),
  );
  final _username = TextEditingController();
  final _password = TextEditingController();
  final _secret = TextEditingController();
  late final SettingsRepository _settings =
      widget.settings ?? SettingsRepository();
  AuthMethod _method = AuthMethod.interactive;
  bool _remember = false;
  bool _showSecret = false;

  /// Whether the optional "own app registration" section of the browser
  /// sign-in is expanded.
  bool _showOwnApp = false;
  bool _busy = false;
  bool _loading = true;
  AppFailure? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  /// Restores previously saved IDs without overriding build-time defaults,
  /// plus the authentication method and (if allowed) saved credentials.
  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      if (_tenant.text.isEmpty) {
        _tenant.text = prefs.getString(tenantIdKey) ?? '';
      }
      if (_clientId.text.isEmpty) {
        _clientId.text = prefs.getString(clientIdKey) ?? '';
      }
      // Saved or preset IDs of an own app registration stay visible.
      _showOwnApp = _tenant.text.isNotEmpty || _clientId.text.isNotEmpty;
      await _loadSettings();
    } on PlatformException {
      if (mounted) {
        setState(() => _error = AppFailure.of(MessageCode.configLoadFailed));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// Loads method, "save credentials" switch and saved credentials.
  Future<void> _loadSettings() async {
    final method = await _settings.loadMethod();
    final remember = await _settings.loadRemember();
    final saved = await _settings.loadCredentials();
    if (!mounted) return;
    setState(() {
      _method = method;
      _remember = remember;
      if (_username.text.isEmpty) _username.text = saved.username;
      if (_password.text.isEmpty) _password.text = saved.password;
      if (_secret.text.isEmpty) _secret.text = saved.clientSecret;
    });
  }

  /// Opens the settings page and applies its changes afterwards.
  Future<void> _openSettings() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsScreen(settings: _settings),
      ),
    );
    await _loadSettings();
  }

  @override
  void dispose() {
    _tenant.dispose();
    _clientId.dispose();
    _username.dispose();
    _password.dispose();
    _secret.dispose();
    super.dispose();
  }

  /// Shows the device code dialog; [cancel] is triggered by its Cancel button.
  /// Returns a function that closes the dialog if it is still open.
  void Function() _showDeviceCode(
    DeviceCodeChallenge challenge,
    SignInCancel cancel, {
    bool mfaNote = false,
  }) {
    var open = true;
    final navigator = Navigator.of(context);
    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => DeviceCodeDialog(
          challenge: challenge,
          mfaNote: mfaNote,
          onCancel: cancel.cancel,
          launch: widget.pageLauncher ?? _defaultLauncher,
        ),
      ).whenComplete(() => open = false),
    );
    return () {
      if (open && navigator.mounted) navigator.pop();
    };
  }

  static Future<bool> _defaultLauncher(Uri url) =>
      launchUrl(url, mode: LaunchMode.externalApplication);

  /// Signs in with [method]. A user name and password sign-in that Microsoft
  /// rejects because of MFA continues automatically as a device code sign-in.
  Future<void> _authenticate(TenantConfig config, AuthMethod method) =>
      // The browser or the authenticator app takes over while the user signs
      // in; coming back must not trigger the app lock.
      keepAppUnlocked(context, () => _signIn(config, method));

  Future<void> _signIn(TenantConfig config, AuthMethod method) async {
    final cancel = SignInCancel();
    void Function()? closeDialog;
    Future<void> run(AuthMethod used, {bool mfaNote = false}) async {
      try {
        widget.auth.requestGroupAccess = await _settings.loadGroupAccess();
        await widget.auth.signIn(
          config,
          method: used,
          username: _username.text,
          password: _password.text,
          clientSecret: _secret.text,
          cancel: cancel,
          onDeviceCode: (challenge) {
            if (mounted) {
              closeDialog = _showDeviceCode(
                challenge,
                cancel,
                mfaNote: mfaNote,
              );
            }
          },
        );
      } finally {
        closeDialog?.call();
        closeDialog = null;
      }
    }

    try {
      await run(method);
    } on AppFailure catch (error) {
      if (method == AuthMethod.password &&
          error.code == MessageCode.mfaRequired &&
          mounted) {
        await run(AuthMethod.deviceCode, mfaNote: true);
      } else {
        rethrow;
      }
    }
  }

  Future<void> _connect() async {
    if (!_form.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    final method = _method;
    setState(() {
      _busy = true;
      _error = null;
    });
    // User sign-ins need no IDs: the tenant comes from the domain of the user
    // name and the app is built in. Only an own app registration (browser
    // sign-in) or the enterprise app use the entered IDs.
    final byUsername = method != AuthMethod.enterpriseApp && !_usesOwnApp;
    final config = byUsername
        ? TenantConfig(
            tenantId: tenantDomainOf(_username.text) ?? '',
            clientId: defaultPublicClientId,
          )
        : TenantConfig(
            tenantId: _tenant.text.trim(),
            clientId: _clientId.text.trim(),
          );
    AppFailure? saveFailure;
    try {
      if (!byUsername) {
        final prefs = await SharedPreferences.getInstance();
        final savedTenant = await prefs.setString(tenantIdKey, config.tenantId);
        final savedClient = await prefs.setString(clientIdKey, config.clientId);
        if (!savedTenant || !savedClient) {
          throw AppFailure.of(MessageCode.configSaveFailed);
        }
      }
      await _authenticate(config, method);
      // The method that actually signed in (password may have continued as
      // device code because of MFA).
      final used = widget.auth.method ?? method;
      // Secrets are only written after a successful sign-in and only if the
      // user switched on "Save credentials" in the settings.
      if (_remember && used != AuthMethod.interactive) {
        try {
          await _settings.saveCredentials(
            SavedCredentials(
              username:
                  used == AuthMethod.password || used == AuthMethod.deviceCode
                  ? _username.text.trim()
                  : '',
              password: used == AuthMethod.password ? _password.text : '',
              clientSecret: used == AuthMethod.enterpriseApp
                  ? _secret.text
                  : '',
            ),
          );
        } on AppFailure catch (error) {
          saveFailure = error;
        }
      }
      final repository = GraphRepository(widget.client, widget.auth);
      // An app-only token has no signed-in user, so /me is not available.
      final user = used == AuthMethod.enterpriseApp
          ? l10n.enterpriseUser(config.clientId)
          : (await repository.profile())['displayName'] as String? ??
                l10n.accountFallback;
      if (!mounted) return;
      // Prefer the tenant GUID from the token (domain names cannot be
      // compared with the tenant ID inside scanned codes).
      await _open(
        repository,
        widget.auth.tenantId ?? config.tenantId,
        user,
        false,
      );
      if (saveFailure != null && mounted) {
        setState(() => _error = saveFailure);
      }
    } on AppFailure catch (error) {
      widget.auth.clear();
      if (mounted) setState(() => _error = error);
    } on FormatException {
      widget.auth.clear();
      if (mounted) {
        setState(
          () => _error = AppFailure.of(MessageCode.signInResponseInvalid),
        );
      }
    } on PlatformException {
      if (mounted) {
        setState(() => _error = AppFailure.of(MessageCode.configSaveFailed));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Opens the workspace and discards tokens when the user returns.
  Future<void> _open(
    DeviceRepository repo,
    String tenant,
    String user,
    bool demo,
  ) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => WorkspaceScreen(
          repository: repo,
          tenant: tenant,
          user: user,
          demo: demo,
        ),
      ),
    );
    widget.auth.clear();
  }

  Future<void> _forget() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final removedTenant = await prefs.remove(tenantIdKey);
      final removedClient = await prefs.remove(clientIdKey);
      if (!removedTenant || !removedClient) {
        throw AppFailure.of(MessageCode.configDeleteFailed);
      }
      _tenant.clear();
      _clientId.clear();
      _showOwnApp = false;
      _username.clear();
      _password.clear();
      _secret.clear();
      await _settings.clearCredentials();
      if (mounted) setState(() => _error = null);
    } on PlatformException {
      if (mounted) {
        setState(() => _error = AppFailure.of(MessageCode.configDeleteFailed));
      }
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          // Fixed header row so the buttons never overlap the scrolling form.
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const LanguageMenu(),
                  IconButton(
                    tooltip: AppLocalizations.of(context).settingsTooltip,
                    onPressed: _busy ? null : _openSettings,
                    icon: const Icon(Icons.settings_outlined),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 1000;
                return SingleChildScrollView(
                  padding: EdgeInsets.all(wide ? 48 : 20),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - (wide ? 96 : 40),
                    ),
                    child: Center(
                      child: wide
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(child: _hero(context)),
                                Flexible(child: _formCard(context)),
                              ],
                            )
                          : _formCard(context),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );

  /// Marketing panel shown next to the form on wide screens.
  Widget _hero(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 72),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Chip(label: Text(l10n.loginHeroChip)),
          const SizedBox(height: 28),
          Text(
            l10n.loginHeroTitle,
            style: text.displayLarge?.copyWith(
              fontWeight: FontWeight.w800,
              height: 1.05,
              letterSpacing: -2,
            ),
          ),
          const SizedBox(height: 24),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Text(l10n.loginHeroSubtitle, style: text.titleLarge),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              const Chip(
                avatar: Icon(Icons.verified_user_outlined, size: 18),
                label: Text('Entra ID'),
              ),
              const Chip(
                avatar: Icon(Icons.devices_outlined, size: 18),
                label: Text('Microsoft Intune'),
              ),
              Chip(
                avatar: const Icon(Icons.qr_code_2, size: 18),
                label: Text(l10n.chipQrBarcode),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// True when the method shows the user name field.
  bool get _usesUsername => _method != AuthMethod.enterpriseApp;

  /// True when the browser sign-in uses the IDs of an own app registration
  /// instead of the built-in client.
  bool get _usesOwnApp =>
      _method == AuthMethod.interactive &&
      _showOwnApp &&
      (_tenant.text.trim().isNotEmpty || _clientId.text.trim().isNotEmpty);

  /// Tenant and app ID fields (enterprise app, own app registration).
  List<Widget> _idFields(AppLocalizations l10n, bool locked) {
    // An empty own app registration section is ignored.
    String? validate(String? value) =>
        _method == AuthMethod.enterpriseApp || _usesOwnApp
        ? l10n.issue(guidIssue(value))
        : null;
    return [
      TextFormField(
        controller: _tenant,
        enabled: !locked,
        autocorrect: false,
        decoration: InputDecoration(
          labelText: l10n.tenantIdLabel,
          hintText: 'xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx',
          prefixIcon: const Icon(Icons.domain_outlined),
        ),
        validator: validate,
      ),
      const SizedBox(height: 16),
      TextFormField(
        controller: _clientId,
        enabled: !locked,
        autocorrect: false,
        decoration: InputDecoration(
          labelText: l10n.clientIdLabel,
          prefixIcon: const Icon(Icons.key_outlined),
        ),
        validator: validate,
        textInputAction: _method == AuthMethod.interactive
            ? TextInputAction.done
            : TextInputAction.next,
        onFieldSubmitted: (_) {
          if (_method == AuthMethod.interactive && !_busy) {
            unawaited(_connect());
          }
        },
      ),
    ];
  }

  /// Expands or collapses the optional own app registration section.
  Widget _ownAppToggle(AppLocalizations l10n, bool locked) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: TextButton.icon(
      onPressed: locked
          ? null
          : () => setState(() => _showOwnApp = !_showOwnApp),
      icon: Icon(_showOwnApp ? Icons.expand_less : Icons.expand_more),
      label: Text(l10n.ownAppRegistration),
    ),
  );

  /// Shows the selected authentication method with a shortcut to Settings.
  Widget _methodRow(AppLocalizations l10n, bool locked) {
    final name = switch (_method) {
      AuthMethod.interactive => l10n.authInteractiveShort,
      AuthMethod.deviceCode => l10n.authDeviceCodeShort,
      AuthMethod.password => l10n.authPasswordShort,
      AuthMethod.enterpriseApp => l10n.authEnterpriseShort,
    };
    return Row(
      children: [
        Icon(
          Icons.verified_user_outlined,
          size: 18,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(l10n.authMethodLabel(name))),
        TextButton(
          onPressed: locked ? null : _openSettings,
          child: Text(l10n.changeAuth),
        ),
      ],
    );
  }

  /// Password-like field with a show/hide toggle. Autofill and suggestions
  /// are off so the value is not handed to keyboards or autofill services.
  Widget _secretField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool locked,
    required AppLocalizations l10n,
  }) => TextFormField(
    controller: controller,
    enabled: !locked,
    obscureText: !_showSecret,
    autocorrect: false,
    enableSuggestions: false,
    textInputAction: TextInputAction.done,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      suffixIcon: IconButton(
        tooltip: _showSecret ? l10n.hideSecret : l10n.showSecret,
        onPressed: () => setState(() => _showSecret = !_showSecret),
        icon: Icon(
          _showSecret
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
        ),
      ),
    ),
    validator: (value) => l10n.issue(requiredIssue(value)),
    onFieldSubmitted: (_) {
      if (!_busy) unawaited(_connect());
    },
  );

  Widget _formCard(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final locked = _busy || _loading;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 490),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Row(
                  children: [
                    BrandMark(),
                    SizedBox(width: 14),
                    Text(
                      'CARECON',
                      style: TextStyle(
                        letterSpacing: 3,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                // Product title: says what this app is (the Microsoft Intune
                // Autopilot companion) before the sign-in headline.
                Semantics(
                  header: true,
                  child: Text(
                    l10n.loginAppTitle,
                    key: const ValueKey('login-app-title'),
                    style: text.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(l10n.loginAppSubtitle, style: text.bodyMedium),
                const SizedBox(height: 24),
                Text(
                  l10n.loginTitle,
                  style: text.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 12),
                Text(switch (_method) {
                  AuthMethod.interactive => l10n.loginIntro,
                  AuthMethod.deviceCode => l10n.loginIntroDeviceCode,
                  AuthMethod.password => l10n.loginIntroPassword,
                  AuthMethod.enterpriseApp => l10n.loginIntroEnterprise,
                }, style: text.bodyLarge),
                const SizedBox(height: 12),
                _methodRow(l10n, locked),
                const SizedBox(height: 16),
                // User sign-ins need no IDs: the tenant comes from the user
                // name, the app is built in. The enterprise app needs IDs.
                if (_method == AuthMethod.enterpriseApp)
                  ..._idFields(l10n, locked),
                if (_usesUsername) ...[
                  TextFormField(
                    controller: _username,
                    enabled: !locked,
                    autocorrect: false,
                    enableSuggestions: false,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: _method == AuthMethod.password
                        ? TextInputAction.next
                        : TextInputAction.done,
                    onFieldSubmitted: (_) {
                      if (_method != AuthMethod.password && !_busy) {
                        unawaited(_connect());
                      }
                    },
                    decoration: InputDecoration(
                      labelText: l10n.usernameLabel,
                      hintText: 'name@company.com',
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                    // With an own app registration the user name is only a
                    // hint for the Microsoft page.
                    validator: (value) =>
                        _usesOwnApp && (value ?? '').trim().isEmpty
                        ? null
                        : l10n.issue(usernameIssue(value)),
                  ),
                  if (_method == AuthMethod.password) ...[
                    const SizedBox(height: 16),
                    _secretField(
                      controller: _password,
                      label: l10n.passwordLabel,
                      icon: Icons.lock_outline,
                      locked: locked,
                      l10n: l10n,
                    ),
                  ],
                  if (_method == AuthMethod.interactive) ...[
                    const SizedBox(height: 8),
                    _ownAppToggle(l10n, locked),
                    if (_showOwnApp) ...[
                      Text(l10n.ownAppRegistrationHint, style: text.bodySmall),
                      const SizedBox(height: 12),
                      ..._idFields(l10n, locked),
                    ],
                  ],
                ],
                if (_method == AuthMethod.enterpriseApp) ...[
                  const SizedBox(height: 16),
                  _secretField(
                    controller: _secret,
                    label: l10n.clientSecretLabel,
                    icon: Icons.vpn_key_outlined,
                    locked: locked,
                    l10n: l10n,
                  ),
                ],
                const SizedBox(height: 16),
                Text(switch (_method) {
                  AuthMethod.interactive => l10n.clientSecretNote,
                  AuthMethod.deviceCode => l10n.clientSecretNoteDeviceCode,
                  AuthMethod.password => l10n.clientSecretNotePassword,
                  AuthMethod.enterpriseApp => l10n.clientSecretNoteEnterprise,
                }, style: text.bodySmall),
                if (_remember && _method != AuthMethod.interactive) ...[
                  const SizedBox(height: 8),
                  Text(l10n.rememberNote, style: text.bodySmall),
                ],
                if (_error != null) ...[
                  const SizedBox(height: 16),
                  Notice(l10n.failure(_error!), error: true),
                ],
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: locked ? null : _connect,
                  icon: _busy
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.login_rounded),
                  label: Text(
                    _busy
                        ? l10n.signingIn
                        : _method == AuthMethod.enterpriseApp
                        ? l10n.signInEnterprise
                        : _method == AuthMethod.deviceCode
                        ? l10n.signInDeviceCode
                        : l10n.signInButton,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: locked
                      ? null
                      : () => _open(
                          DemoRepository(),
                          demoTenantId,
                          l10n.demoWorkspaceName,
                          true,
                        ),
                  icon: const Icon(Icons.science_outlined),
                  label: Text(l10n.exploreDemo),
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    TextButton(
                      onPressed: _busy ? null : () => showPrivacy(context),
                      child: Text(l10n.privacyButton),
                    ),
                    TextButton(
                      onPressed: locked ? null : _forget,
                      child: Text(l10n.clearConfig),
                    ),
                  ],
                ),
                const Divider(),
                _references(l10n, text),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Opens a reference link in the system browser; shows an error when the
  /// browser cannot be started.
  Future<void> _openLink(Uri url) async {
    final launch = widget.pageLauncher ?? _defaultLauncher;
    var opened = false;
    try {
      opened = await launch(url);
    } on PlatformException {
      opened = false;
    }
    if (!opened && mounted) {
      setState(() => _error = AppFailure.of(MessageCode.browserNotOpened));
    }
  }

  /// Source projects this app builds on, plus the trademark notice that the
  /// app stores expect for apps that refer to Microsoft products.
  Widget _references(AppLocalizations l10n, TextTheme text) {
    Widget link(String label, Uri url) => Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton.icon(
        onPressed: () => _openLink(url),
        icon: const Icon(Icons.open_in_new_rounded, size: 16),
        label: Text(label, textAlign: TextAlign.start),
        style: TextButton.styleFrom(
          alignment: AlignmentDirectional.centerStart,
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.loginRefsTitle, style: text.titleSmall),
        const SizedBox(height: 4),
        Text(l10n.loginRefsIntro, style: text.bodySmall),
        link(l10n.loginRefMicrosoft, microsoftCompanionUrl),
        link(l10n.loginRefMike, powerAppsCompanionUrl),
        const SizedBox(height: 4),
        Text(l10n.loginDisclaimer, style: text.bodySmall),
      ],
    );
  }
}
