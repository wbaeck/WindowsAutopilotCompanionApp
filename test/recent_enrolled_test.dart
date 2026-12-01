// -----------------------------------------------------------------------------
// File:        test/recent_enrolled_test.dart
// Module:      Tests / Recently enrolled devices
// Description: Tests for the list of recently enrolled Intune devices: the
//              [EnrolledDevice] mapping and the custom hours check, the Graph
//              query (filter, paging, sorting, truncation), the demo data and
//              the Recent tab (periods, custom hours, errors, empty list).
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Wolfgang Bäck                     | Initial version.
// -----------------------------------------------------------------------------

import 'dart:convert';

import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/data/graph_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/l10n/app_localizations.dart';
import 'package:autopilot_companion/l10n/localized_messages.dart';
import 'package:autopilot_companion/ui/recent_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/test_support.dart';

final l10n = lookupAppLocalizations(const Locale('en'));
final _now = DateTime.utc(2026, 12, 1, 12);

Map<String, dynamic> _managed(
  String id,
  String name,
  DateTime enrolled, {
  String compliance = 'compliant',
}) => {
  'id': id,
  'deviceName': name,
  'serialNumber': 'S-$name',
  'userPrincipalName': 'peter@contoso.com',
  'userDisplayName': 'Peter Parker',
  'operatingSystem': 'Windows',
  'osVersion': '10.0.26100.1',
  'manufacturer': 'Lenovo',
  'model': 'T14',
  'complianceState': compliance,
  'enrolledDateTime': enrolled.toIso8601String(),
};

GraphRepository _repoWith(
  Future<http.Response> Function(http.Request) handler,
) => GraphRepository(MockClient(handler), FakeTokens());

http.Response _json(Object body) => http.Response(jsonEncode(body), 200);

void main() {
  setUpAll(loadAppFonts);

  group('EnrolledDevice', () {
    test('maps a managed device', () {
      final device = EnrolledDevice.tryFromJson(
        _managed('a', 'CC-1', _now, compliance: 'noncompliant'),
      )!;
      expect(device.name, 'CC-1');
      expect(device.serial, 'S-CC-1');
      expect(device.enrolledAt, _now);
      expect(device.userDisplayName, 'Peter Parker');
      expect(device.complianceState, 'noncompliant');
    });

    test('ignores entries without id or enrollment time', () {
      expect(EnrolledDevice.tryFromJson({'id': 'a'}), isNull);
      expect(
        EnrolledDevice.tryFromJson({'enrolledDateTime': _now.toString()}),
        isNull,
      );
    });

    test('missing optional values become empty', () {
      final device = EnrolledDevice.tryFromJson({
        'id': 'a',
        'enrolledDateTime': _now.toIso8601String(),
      })!;
      expect(device.name, isEmpty);
      expect(device.userPrincipalName, isEmpty);
    });
  });

  group('custom hours', () {
    test('accepts 1 to 720 whole hours', () {
      expect(parseRecentHours('1'), 1);
      expect(parseRecentHours(' 36 '), 36);
      expect(parseRecentHours('720'), 720);
    });

    test('rejects everything else', () {
      for (final bad in ['', '0', '-3', '721', '1.5', 'abc', null]) {
        expect(parseRecentHours(bad), isNull, reason: '$bad');
        expect(recentHoursIssue(bad), MessageCode.recentHoursInvalid);
      }
      expect(recentHoursIssue('12'), isNull);
    });
  });

  group('GraphRepository.enrolledSince', () {
    test('filters on the enrollment time and sorts newest first', () async {
      final repo = _repoWith((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/v1.0/deviceManagement/managedDevices');
        expect(
          request.url.queryParameters[r'$filter'],
          'enrolledDateTime ge 2026-12-01T08:00:00Z',
        );
        expect(
          request.url.queryParameters[r'$select'],
          contains('serialNumber'),
        );
        return _json({
          'value': [
            _managed('a', 'OLD', _now.subtract(const Duration(hours: 3))),
            _managed('b', 'NEW', _now.subtract(const Duration(minutes: 5))),
          ],
        });
      });
      final list = await repo.enrolledSince(
        DateTime.utc(2026, 12, 1, 8, 0, 0, 123),
      );
      expect(list.devices.map((d) => d.name), ['NEW', 'OLD']);
      expect(list.truncated, isFalse);
    });

    test('follows the paging links', () async {
      var pages = 0;
      final repo = _repoWith((request) async {
        pages++;
        if (pages == 1) {
          return _json({
            'value': [_managed('a', 'ONE', _now)],
            '@odata.nextLink':
                'https://graph.microsoft.com/v1.0/deviceManagement/managedDevices?\$skiptoken=2',
          });
        }
        expect(request.url.queryParameters[r'$skiptoken'], '2');
        return _json({
          'value': [_managed('b', 'TWO', _now)],
        });
      });
      final list = await repo.enrolledSince(_now);
      expect(list.devices, hasLength(2));
      expect(pages, 2);
    });

    test('stops after ten pages and says so', () async {
      var pages = 0;
      final repo = _repoWith((_) async {
        pages++;
        return _json({
          'value': [_managed('d$pages', 'D$pages', _now)],
          '@odata.nextLink':
              'https://graph.microsoft.com/v1.0/deviceManagement/managedDevices?\$skiptoken=$pages',
        });
      });
      final list = await repo.enrolledSince(_now);
      expect(pages, 10);
      expect(list.truncated, isTrue);
    });

    test('an untrusted paging link is refused', () async {
      final repo = _repoWith((_) async {
        return _json({
          'value': const [],
          '@odata.nextLink': 'https://evil.example/v1.0/x',
        });
      });
      await expectLater(repo.enrolledSince(_now), throwsA(isA<AppFailure>()));
    });

    test('a Graph error is reported', () async {
      final repo = _repoWith((_) async => http.Response('', 403));
      await expectLater(repo.enrolledSince(_now), throwsA(isA<AppFailure>()));
    });
  });

  group('DemoRepository.enrolledSince', () {
    test('returns the devices of the period only, newest first', () async {
      final repo = DemoRepository(clock: () => _now);
      final half = await repo.enrolledSince(
        _now.subtract(const Duration(minutes: 30)),
      );
      expect(half.devices.map((d) => d.name), ['CC-BRN-021', 'CC-ZRH-077']);
      final day = await repo.enrolledSince(
        _now.subtract(const Duration(hours: 24)),
      );
      expect(day.devices, hasLength(7));
      expect(
        day.devices.map((d) => d.enrolledAt).toList(),
        orderedEquals(
          day.devices.map((d) => d.enrolledAt).toList()
            ..sort((a, b) => b.compareTo(a)),
        ),
      );
    });
  });

  group('Recent tab', () {
    Future<void> pump(WidgetTester tester, DeviceRepository repo) async {
      setSurface(tester, const Size(900, 2400));
      await tester.pumpWidget(
        hostFor(
          Scaffold(
            body: RecentView(repository: repo, clock: () => _now),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('shows the last four hours at first', (tester) async {
      await pump(tester, DemoRepository(clock: () => _now));
      expect(
        find.text(l10n.recentSummary(l10n.recentPeriodHours(4), 4)),
        findsOneWidget,
      );
      expect(find.text('CC-BRN-021'), findsOneWidget);
      expect(find.text('CC-ZRH-078'), findsOneWidget);
      expect(find.text('CC-BRN-023'), findsNothing);
      expect(find.text(l10n.recentAgoMinutes(12)), findsOneWidget);
      expect(find.text(l10n.recentAgoHours(2)), findsOneWidget);
      expect(find.text(l10n.recentComplianceNot), findsOneWidget);
      expect(find.text(l10n.recentComplianceUnknown), findsOneWidget);
    });

    testWidgets('a period can be chosen with one tap', (tester) async {
      await pump(tester, DemoRepository(clock: () => _now));
      await tester.tap(find.text(l10n.recentPeriodMinutes(30)));
      await tester.pumpAndSettle();
      expect(
        find.text(l10n.recentSummary(l10n.recentPeriodMinutes(30), 2)),
        findsOneWidget,
      );
      await tester.tap(find.text(l10n.recentPeriodHours(24)));
      await tester.pumpAndSettle();
      expect(
        find.text(l10n.recentSummary(l10n.recentPeriodHours(24), 7)),
        findsOneWidget,
      );
    });

    testWidgets('custom hours are checked and applied', (tester) async {
      await pump(tester, DemoRepository(clock: () => _now));
      await tester.tap(find.text(l10n.recentCustom));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '999');
      await tester.tap(find.text(l10n.recentCustomApply));
      await tester.pumpAndSettle();
      expect(find.text(l10n.msgRecentHoursInvalid), findsOneWidget);

      await tester.enterText(find.byType(TextField), '36');
      await tester.tap(find.text(l10n.recentCustomApply));
      await tester.pumpAndSettle();
      expect(find.text(l10n.msgRecentHoursInvalid), findsNothing);
      expect(
        find.text(l10n.recentSummary(l10n.recentPeriodHours(36), 7)),
        findsOneWidget,
      );
    });

    testWidgets('an empty period says so', (tester) async {
      await pump(tester, _Fixed(const EnrolledList([])));
      expect(find.text(l10n.recentEmpty), findsOneWidget);
    });

    testWidgets('a truncated list is marked', (tester) async {
      final device = EnrolledDevice.tryFromJson(_managed('a', 'CC-1', _now))!;
      await pump(tester, _Fixed(EnrolledList([device], truncated: true)));
      expect(find.text(l10n.recentTruncated(1)), findsOneWidget);
    });

    testWidgets('an error is shown and refresh loads again', (tester) async {
      final repo = _Fixed(null);
      await pump(tester, repo);
      expect(
        find.text(l10n.failure(AppFailure.of(MessageCode.graphTimeout))),
        findsOneWidget,
      );
      repo.result = const EnrolledList([]);
      await tester.tap(find.byTooltip(l10n.recentRefresh));
      await tester.pumpAndSettle();
      expect(find.text(l10n.recentEmpty), findsOneWidget);
      expect(repo.calls, 2);
    });
  });

  group('GraphRepository.enrolledDetails', () {
    final device = EnrolledDevice.tryFromJson({
      ..._managed('a', 'CC-1', _now),
      'azureADDeviceId': tenantB,
    })!;

    Map<String, dynamic> autopilot(String serial, {String user = ''}) => {
      'id': tenantA,
      'serialNumber': serial,
      'groupTag': 'Bern_DE',
      'userPrincipalName': user,
      'addressableUserName': user.isEmpty ? '' : 'Anna Autopilot',
    };

    GraphRepository repoWith({
      List<Map<String, dynamic>> autopilotDevices = const [],
      int memberOfStatus = 200,
      List<String>? requested,
    }) => _repoWith((request) async {
      final path = request.url.path;
      requested?.add(path);
      if (path.endsWith('/windowsAutopilotDeviceIdentities')) {
        expect(request.url.queryParameters[r'$filter'], contains('S-CC-1'));
        return _json({'value': autopilotDevices});
      }
      if (path == '/v1.0/devices') {
        expect(
          request.url.queryParameters[r'$filter'],
          "deviceId eq '$tenantB'",
        );
        return _json({
          'value': [
            {'id': clientId},
          ],
        });
      }
      expect(path, '/v1.0/devices/$clientId/memberOf/microsoft.graph.group');
      if (memberOfStatus != 200) return http.Response('', memberOfStatus);
      return _json({
        'value': [
          {'displayName': 'zeta group'},
          {'displayName': 'Alpha group'},
          {'id': 'no name'},
        ],
      });
    });

    test('reads tag, assigned user and sorted groups', () async {
      final repo = repoWith(
        autopilotDevices: [
          autopilot('S-CC-10', user: 'wrong@contoso.com'),
          autopilot('s-cc-1', user: 'anna@contoso.com'),
        ],
      );
      final details = await repo.enrolledDetails(device);
      expect(details.hasAutopilot, isTrue);
      expect(details.groupTag, 'Bern_DE');
      expect(details.userUpn, 'anna@contoso.com');
      expect(details.userName, 'Anna Autopilot');
      expect(details.groups, ['Alpha group', 'zeta group']);
      expect(details.groupsFailure, isNull);
    });

    test('uses the Intune user when Autopilot has no assigned user', () async {
      final repo = repoWith(autopilotDevices: [autopilot('S-CC-1')]);
      final details = await repo.enrolledDetails(device);
      expect(details.userUpn, 'peter@contoso.com');
      expect(details.userName, 'Peter Parker');
    });

    test('a device that is not in Autopilot has no tag', () async {
      final repo = repoWith();
      final details = await repo.enrolledDetails(device);
      expect(details.hasAutopilot, isFalse);
      expect(details.groupTag, isEmpty);
      expect(details.userUpn, 'peter@contoso.com');
      expect(details.groups, hasLength(2));
    });

    test('missing group permission keeps the rest of the details', () async {
      final repo = repoWith(
        autopilotDevices: [autopilot('S-CC-1', user: 'anna@contoso.com')],
        memberOfStatus: 403,
      );
      final details = await repo.enrolledDetails(device);
      expect(details.groupTag, 'Bern_DE');
      expect(details.groups, isEmpty);
      expect(details.groupsFailure?.code, MessageCode.graphHttp);
    });

    test('without an Entra device ID no group request is made', () async {
      final requested = <String>[];
      final repo = repoWith(requested: requested);
      final plain = EnrolledDevice.tryFromJson(_managed('a', 'CC-1', _now))!;
      final details = await repo.enrolledDetails(plain);
      expect(details.groups, isEmpty);
      expect(requested.where((p) => p.contains('/devices')), isEmpty);
    });

    test('a failing Autopilot lookup is reported', () async {
      final repo = _repoWith((_) async => http.Response('', 500));
      await expectLater(
        repo.enrolledDetails(device),
        throwsA(isA<AppFailure>()),
      );
    });
  });

  group('DemoRepository.enrolledDetails', () {
    test('Bern devices have their tag, user and group', () async {
      final repo = DemoRepository(clock: () => _now);
      final list = await repo.enrolledSince(
        _now.subtract(const Duration(hours: 24)),
      );
      final bern = list.devices.firstWhere((d) => d.name == 'CC-BRN-021');
      final details = await repo.enrolledDetails(bern);
      expect(details.groupTag, 'Bern_DE');
      expect(details.userUpn, 'peter@contoso.com');
      expect(details.groups, contains('Autopilot – Bern_DE'));
    });

    test('the last demo device is not in Autopilot', () async {
      final repo = DemoRepository(clock: () => _now);
      final list = await repo.enrolledSince(
        _now.subtract(const Duration(hours: 24)),
      );
      final other = list.devices.firstWhere((d) => d.name == 'CC-ZRH-079');
      expect((await repo.enrolledDetails(other)).hasAutopilot, isFalse);
    });
  });

  group('device details page', () {
    Future<void> openFirst(
      WidgetTester tester,
      DeviceRepository repo, {
      String name = 'CC-BRN-021',
    }) async {
      setSurface(tester, const Size(900, 2400));
      await tester.pumpWidget(
        hostFor(
          Scaffold(
            body: RecentView(repository: repo, clock: () => _now),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.recentPeriodHours(24)));
      await tester.pumpAndSettle();
      await tester.tap(find.text(name));
      await tester.pumpAndSettle();
    }

    testWidgets('tapping a device shows tag, user and groups', (tester) async {
      await openFirst(tester, DemoRepository(clock: () => _now));
      expect(find.text(l10n.recentDetailsTitle), findsOneWidget);
      expect(find.text('CC-BRN-021'), findsOneWidget);
      expect(find.text('DEMO-ENR-0001'), findsOneWidget);
      expect(find.text('Bern_DE'), findsOneWidget);
      expect(find.text('Peter Parker (peter@contoso.com)'), findsOneWidget);
      expect(find.widgetWithText(Chip, 'Autopilot – Bern_DE'), findsOneWidget);
      expect(find.text(l10n.recentNoAutopilot), findsNothing);
    });

    testWidgets('a device outside Autopilot is explained', (tester) async {
      await openFirst(
        tester,
        DemoRepository(clock: () => _now),
        name: 'CC-ZRH-079',
      );
      expect(find.text(l10n.recentNoAutopilot), findsOneWidget);
      expect(find.text(l10n.noGroupTag), findsOneWidget);
      expect(find.text(l10n.enrollUserNone), findsOneWidget);
      expect(find.text(l10n.enrollNoGroups), findsOneWidget);
    });

    testWidgets('missing group permission is explained', (tester) async {
      final repo = _Fixed(
        EnrolledList([
          EnrolledDevice.tryFromJson(_managed('a', 'CC-BRN-021', _now))!,
        ]),
        details: EnrolledDetails(
          hasAutopilot: true,
          groupTag: 'Bern_DE',
          groupsFailure: AppFailure.of(MessageCode.graphHttp, [
            403,
            null,
            null,
          ]),
        ),
      );
      setSurface(tester, const Size(900, 2400));
      await tester.pumpWidget(
        hostFor(
          Scaffold(
            body: RecentView(repository: repo, clock: () => _now),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('CC-BRN-021'));
      await tester.pumpAndSettle();
      expect(find.text(l10n.recentGroupsFailed), findsOneWidget);
      expect(find.text('Bern_DE'), findsOneWidget);
    });

    testWidgets('a failed lookup can be retried', (tester) async {
      final repo = _Fixed(
        EnrolledList([
          EnrolledDevice.tryFromJson(_managed('a', 'CC-BRN-021', _now))!,
        ]),
      );
      setSurface(tester, const Size(900, 2400));
      await tester.pumpWidget(
        hostFor(
          Scaffold(
            body: RecentView(repository: repo, clock: () => _now),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('CC-BRN-021'));
      await tester.pumpAndSettle();
      expect(
        find.text(l10n.failure(AppFailure.of(MessageCode.graphTimeout))),
        findsOneWidget,
      );
      repo.details = const EnrolledDetails(hasAutopilot: true, groupTag: 'Lab');
      await tester.tap(find.text(l10n.recentRefresh));
      await tester.pumpAndSettle();
      expect(find.text('Lab'), findsOneWidget);
      expect(repo.detailCalls, 2);
    });
  });
}

/// Repository that answers every query with [result], or fails when `null`.
class _Fixed extends DemoRepository {
  _Fixed(this.result, {this.details});

  EnrolledList? result;
  EnrolledDetails? details;
  int calls = 0;
  int detailCalls = 0;

  @override
  Future<EnrolledDetails> enrolledDetails(EnrolledDevice device) async {
    detailCalls++;
    return details ?? (throw AppFailure.of(MessageCode.graphTimeout));
  }

  @override
  Future<EnrolledList> enrolledSince(DateTime since) async {
    calls++;
    return result ?? (throw AppFailure.of(MessageCode.graphTimeout));
  }
}
