// -----------------------------------------------------------------------------
// File:        test/support/test_support.dart
// Module:      Tests / Shared support
// Description: Shared fakes and helpers for unit and widget tests:
//              * [FakeTokens]          – TokenProvider counting calls.
//              * [FakeSession]         – scripted AuthorizationSession.
//              * [ScriptedRepository]  – DemoRepository with failure hooks.
//              * [loadAppFonts]        – loads Inter + Material icons so
//                                        goldens render real glyphs.
//              * [setSurface]          – sets a logical test window size.
//              * [hostFor]             – wraps a screen in the app theme.
//              * [FakeAuthenticator]   – scripted biometric AppAuthenticator.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-22 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-11-30 | Wolfgang Bäck                     | FakeAuthenticator.
// | 1.2.0   | 2026-11-30 | Wolfgang Bäck                     | Group tag hooks of
// |         |            |                                   | ScriptedRepository.
// -----------------------------------------------------------------------------

import 'dart:async';

import 'package:autopilot_companion/data/auth_service.dart';
import 'package:autopilot_companion/data/biometric_service.dart';
import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/l10n/app_localizations.dart';
import 'package:autopilot_companion/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Valid GUIDs used across tests.
const tenantA = '11111111-1111-4111-8111-111111111111';
const tenantB = '22222222-2222-4222-8222-222222222222';
const clientId = '44444444-4444-4444-8444-444444444444';

/// TokenProvider that returns a fixed token and counts the calls.
class FakeTokens implements TokenProvider {
  int calls = 0;

  @override
  Future<String> accessToken() async {
    calls++;
    return 'test-token';
  }
}

/// AuthorizationSession whose browser result is computed by [respond].
///
/// By default it answers with `?code=abc&state=<state from request>`.
class FakeSession implements AuthorizationSession {
  FakeSession({this.respond});

  /// Maps the authorize URL to the callback URI (or throws).
  final Uri Function(Uri authorizeUrl)? respond;

  Uri? lastAuthorizeUrl;
  String? lastExpectedState;
  int closeCalls = 0;

  @override
  Uri get redirectUri => Uri.parse('http://localhost:5000/callback');

  @override
  Future<Uri> authorize(Uri authorizeUrl, String expectedState) async {
    lastAuthorizeUrl = authorizeUrl;
    lastExpectedState = expectedState;
    final custom = respond;
    if (custom != null) return custom(authorizeUrl);
    return redirectUri.replace(
      queryParameters: {
        'code': 'abc',
        'state': authorizeUrl.queryParameters['state']!,
      },
    );
  }

  @override
  Future<void> close() async => closeCalls++;
}

/// Demo repository with optional failures and a call log.
class ScriptedRepository extends DemoRepository {
  ScriptedRepository({
    this.failDevices = false,
    this.failContext = false,
    this.failTags = false,
    this.context,
    this.tags,
    this.tagsGate,
  });

  bool failDevices;
  bool failContext;

  /// Makes [groupTags] fail like a Graph error.
  bool failTags;
  DeviceContext? context;

  /// Fixed group tag list; `null` uses the tags of the demo devices.
  List<String>? tags;

  /// When set, [groupTags] waits for it (simulates a slow request).
  Completer<void>? tagsGate;
  final calls = <String>[];

  @override
  Future<List<String>> groupTags() async {
    calls.add('groupTags');
    await tagsGate?.future;
    if (failTags) throw const AppFailure('HTTP 500: Graph error.');
    return tags ?? await super.groupTags();
  }

  @override
  Future<DevicePage> devices({String serial = '', Uri? nextLink}) async {
    calls.add('devices:$serial');
    if (failDevices) throw const AppFailure('HTTP 403: Permission missing.');
    return super.devices(serial: serial, nextLink: nextLink);
  }

  @override
  Future<DeviceContext> contextFor(AutopilotDevice device) async {
    calls.add('context:${device.id}');
    if (failContext) throw const AppFailure('HTTP 500: Graph error.');
    return context ?? await super.contextFor(device);
  }
}

/// Loads the bundled Inter font and the Material icon font.
Future<void> loadAppFonts() async {
  final inter = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter.ttf'));
  final icons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await inter.load();
  await icons.load();
}

/// Sets the test window to [size] logical pixels and resets it afterwards.
void setSurface(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// Wraps [home] in a MaterialApp using the production theme and the app's
/// localization delegates. [locale] selects the language (default: English).
Widget hostFor(
  Widget home, {
  Brightness brightness = Brightness.light,
  Locale locale = const Locale('en'),
}) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: companionTheme(brightness),
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

/// Scripted [AppAuthenticator]: returns [outcomes] in order, then [fallback].
class FakeAuthenticator implements AppAuthenticator {
  FakeAuthenticator({
    this.deviceStatus = BiometricStatus.available,
    List<BiometricOutcome> outcomes = const [],
    this.fallback = BiometricOutcome.success,
  }) : outcomes = [...outcomes];

  BiometricStatus deviceStatus;
  final List<BiometricOutcome> outcomes;
  BiometricOutcome fallback;

  /// Reasons of all prompts that were shown.
  final reasons = <String>[];

  @override
  Future<BiometricStatus> status() async => deviceStatus;

  @override
  Future<BiometricOutcome> authenticate(String reason) async {
    reasons.add(reason);
    return outcomes.isEmpty ? fallback : outcomes.removeAt(0);
  }
}

/// Scrolls the last scrollable until [finder] is visible.
Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: find.byType(Scrollable).last,
  );
  await tester.pumpAndSettle();
}

/// Decodes the logo for real (the test clock does not run image decoding), so
/// that screens with the [BrandMark] show it in screenshots.
Future<void> precacheLogo(WidgetTester tester) async {
  await tester.runAsync(() async {
    final context = tester.element(find.byType(MaterialApp).first);
    await precacheImage(const AssetImage(BrandMark.asset), context);
  });
  await tester.pump();
}

/// Compares [finder] with the golden image [file] after the logo is decoded.
Future<void> expectGolden(
  WidgetTester tester,
  Finder finder,
  String file,
) async {
  await precacheLogo(tester);
  await expectLater(finder, matchesGoldenFile(file));
}
