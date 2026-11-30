// -----------------------------------------------------------------------------
// File:        lib/data/graph_repository.dart
// Module:      Data / Microsoft Graph
// Description: [DeviceRepository] contract and its Microsoft Graph v1.0
//              implementation for Windows Autopilot, Intune and Entra data.
//              Security rules enforced here:
//              * Bearer tokens are only sent to https://graph.microsoft.com/v1.0.
//              * Redirects are never followed; continuation links are checked.
//              * IDs are validated as GUIDs before they become URL segments.
//              * Mutations are sent once and never retried automatically.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | English, docs,
// |         |            |                                   | shared validators.
// | 1.2.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Failures carry a
// |         |            |                                   | [MessageCode] for
// |         |            |                                   | localization.
// | 1.3.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Intune app lookup
// |         |            |                                   | (app, apps).
// | 1.4.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Group tags already
// |         |            |                                   | used in the tenant
// |         |            |                                   | (groupTags).
// -----------------------------------------------------------------------------

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../domain/models.dart';
import 'auth_service.dart';

/// Data access used by the UI. Implemented by [GraphRepository] and the
/// offline demo repository.
abstract interface class DeviceRepository {
  /// Display name and UPN of the signed-in account.
  Future<Map<String, dynamic>> profile();

  /// Lists Autopilot devices whose serial number contains [serial].
  /// Pass [nextLink] from a previous page to load the next page.
  Future<DevicePage> devices({String serial = '', Uri? nextLink});

  /// Loads one Autopilot device by its Autopilot identity ID (ZtdId).
  Future<AutopilotDevice> device(String id);

  /// Loads related Intune and Entra records; missing records yield null.
  Future<DeviceContext> contextFor(AutopilotDevice device);

  /// Searches users by display name or UPN prefix (max. 25 results).
  Future<List<DirectoryUser>> users(String query);

  /// Sets the planned device name and the group tag.
  Future<void> update(AutopilotDevice device, String name, String groupTag);

  /// Assigns [user] to the Autopilot device, or removes it when null.
  Future<void> assign(AutopilotDevice device, DirectoryUser? user);

  /// Loads one Intune app by its ID; `null` when no such app exists.
  Future<IntuneApp?> app(String id);

  /// Finds Intune apps whose name or publisher contains [query] (max. 50).
  Future<List<IntuneApp>> apps(String query);

  /// Group tags that Autopilot devices of the tenant already use, without
  /// blanks and duplicates, sorted by name.
  Future<List<String>> groupTags();
}

/// Microsoft Graph v1.0 implementation of [DeviceRepository].
class GraphRepository implements DeviceRepository {
  GraphRepository(this.client, this.auth);

  final http.Client client;
  final TokenProvider auth;

  static const _timeout = Duration(seconds: 40);
  static const _emptyGuid = '00000000-0000-0000-0000-000000000000';

  /// Builds a Graph v1.0 URI for [path] and optional [query] parameters.
  static Uri uri(String path, [Map<String, String>? query]) =>
      Uri.https('graph.microsoft.com', '/v1.0/$path', query);

  /// Escapes a value for an OData string literal (`'` becomes `''`).
  static String escape(String input) => input.replaceAll("'", "''");

  /// Returns true if [endpoint] may receive the bearer token.
  static bool isTrustedEndpoint(Uri endpoint) =>
      endpoint.scheme == 'https' &&
      endpoint.host == 'graph.microsoft.com' &&
      endpoint.port == 443 &&
      endpoint.userInfo.isEmpty &&
      endpoint.path.startsWith('/v1.0/');

  static String _id(String id) {
    if (!guidPattern.hasMatch(id)) {
      throw AppFailure.of(MessageCode.invalidDeviceId);
    }
    return id;
  }

  /// Maps an HTTP error status to an actionable (English) message.
  static String describeStatus(int status, {String? retryAfter}) =>
      describeHttpStatus(status, retryAfter: retryAfter);

  Future<Map<String, dynamic>?> _request(
    String method,
    Uri endpoint, {
    Map<String, dynamic>? body,
    bool missingOk = false,
  }) async {
    if (!isTrustedEndpoint(endpoint)) {
      throw AppFailure.of(MessageCode.untrustedEndpoint);
    }
    try {
      final token = await auth.accessToken();
      final request = http.Request(method, endpoint)
        ..followRedirects = false
        ..headers.addAll({
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        });
      if (body != null) request.body = jsonEncode(body);
      final response = await http.Response.fromStream(
        await client.send(request).timeout(_timeout),
      ).timeout(_timeout);
      if (missingOk && response.statusCode == 404) return null;
      if (response.statusCode < 200 || response.statusCode >= 300) {
        final requestId = response.headers['request-id'];
        // The raw body is never shown; it may contain internal details.
        throw AppFailure.of(MessageCode.graphHttp, [
          response.statusCode,
          response.headers['retry-after'],
          requestId,
        ]);
      }
      if (response.body.isEmpty) return null;
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw AppFailure.of(MessageCode.graphUnexpectedFormat);
      }
      return decoded;
    } on SocketException {
      throw AppFailure.of(MessageCode.graphNoNetwork);
    } on http.ClientException {
      throw AppFailure.of(MessageCode.graphUnreachable);
    } on TimeoutException {
      throw AppFailure.of(MessageCode.graphTimeout);
    } on FormatException {
      throw AppFailure.of(MessageCode.graphUnreadable);
    }
  }

  @override
  Future<Map<String, dynamic>> profile() async => (await _request(
    'GET',
    uri('me', {r'$select': 'displayName,userPrincipalName'}),
  ))!;

  @override
  Future<DevicePage> devices({String serial = '', Uri? nextLink}) async {
    final term = serial.trim();
    final data = (await _request(
      'GET',
      nextLink ??
          uri('deviceManagement/windowsAutopilotDeviceIdentities', {
            r'$top': '25',
            if (term.isNotEmpty)
              r'$filter': "contains(serialNumber,'${escape(term)}')",
          }),
    ))!;
    final next = data['@odata.nextLink'];
    return DevicePage(
      (data['value'] as List)
          .map((item) => AutopilotDevice.fromJson(item as Map<String, dynamic>))
          .toList(),
      next == null ? null : Uri.parse(next as String),
    );
  }

  @override
  Future<AutopilotDevice> device(String id) async => AutopilotDevice.fromJson(
    (await _request(
      'GET',
      uri('deviceManagement/windowsAutopilotDeviceIdentities/${_id(id)}'),
    ))!,
  );

  @override
  Future<DeviceContext> contextFor(AutopilotDevice device) async {
    final managed = device.managedDeviceId;
    final entra = device.entraDeviceId;
    Map<String, dynamic>? managedData;
    Map<String, dynamic>? entraData;
    if (managed.isNotEmpty && managed != _emptyGuid) {
      managedData = await _request(
        'GET',
        uri('deviceManagement/managedDevices/${_id(managed)}', {
          r'$select':
              'id,deviceName,operatingSystem,osVersion,complianceState,lastSyncDateTime,userPrincipalName',
        }),
        missingOk: true,
      );
    }
    if (entra.isNotEmpty && entra != _emptyGuid) {
      // Entra `deviceId` differs from the directory object ID; use a filter.
      final result = (await _request(
        'GET',
        uri('devices', {
          r'$filter': "deviceId eq '${_id(entra)}'",
          r'$select':
              'id,deviceId,displayName,accountEnabled,trustType,isManaged',
        }),
      ))!;
      final values = result['value'] as List;
      if (values.isNotEmpty) entraData = values.first as Map<String, dynamic>;
    }
    return DeviceContext(intune: managedData, entra: entraData);
  }

  @override
  Future<List<DirectoryUser>> users(String query) async {
    if (query.trim().length < 2) {
      throw AppFailure.of(MessageCode.searchTooShort);
    }
    final value = escape(query.trim());
    final data = (await _request(
      'GET',
      uri('users', {
        r'$filter':
            "startswith(displayName,'$value') or startswith(userPrincipalName,'$value')",
        r'$select': 'id,displayName,userPrincipalName',
        r'$top': '25',
      }),
    ))!;
    return (data['value'] as List)
        .map((value) => DirectoryUser.fromJson(value as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> update(
    AutopilotDevice device,
    String name,
    String groupTag,
  ) async {
    final nameError = deviceNameIssue(name);
    if (nameError != null) throw AppFailure.of(nameError);
    final tagError = groupTagIssue(groupTag);
    if (tagError != null) throw AppFailure.of(tagError);
    // The serial number is a hardware identifier and is never sent.
    await _request(
      'POST',
      uri(
        'deviceManagement/windowsAutopilotDeviceIdentities/${_id(device.id)}/updateDeviceProperties',
      ),
      body: {'displayName': name.trim(), 'groupTag': groupTag.trim()},
    );
  }

  @override
  Future<void> assign(AutopilotDevice device, DirectoryUser? user) async {
    final action = user == null
        ? 'unassignUserFromDevice'
        : 'assignUserToDevice';
    await _request(
      'POST',
      uri(
        'deviceManagement/windowsAutopilotDeviceIdentities/${_id(device.id)}/$action',
      ),
      body: user == null
          ? <String, dynamic>{}
          : {'userPrincipalName': user.upn, 'addressableUserName': user.name},
    );
  }

  static const _appSelect =
      'id,displayName,publisher,description,createdDateTime,lastModifiedDateTime,isAssigned,publishingState';

  /// Most pages read by the app name search (100 apps per page).
  static const _maxAppPages = 10;

  /// Most apps returned by [apps].
  static const maxAppResults = 50;

  @override
  Future<IntuneApp?> app(String id) async {
    if (!guidPattern.hasMatch(id)) {
      throw AppFailure.of(MessageCode.invalidAppId);
    }
    final data = await _request(
      'GET',
      uri('deviceAppManagement/mobileApps/$id', {r'$select': _appSelect}),
      missingOk: true,
    );
    return data == null ? null : IntuneApp.fromJson(data);
  }

  @override
  Future<List<IntuneApp>> apps(String query) async {
    final needle = query.trim().toLowerCase();
    if (needle.length < 2) throw AppFailure.of(MessageCode.appQueryInvalid);
    // The mobileApps collection has no reliable server-side text filter, so
    // the pages are read and filtered here.
    final found = <IntuneApp>[];
    Uri? next = uri('deviceAppManagement/mobileApps', {
      r'$select': _appSelect,
      r'$top': '100',
    });
    for (var page = 0; next != null && page < _maxAppPages; page++) {
      final data = (await _request('GET', next))!;
      for (final item in data['value'] as List) {
        final app = IntuneApp.fromJson(item as Map<String, dynamic>);
        if ('${app.name}\n${app.publisher}'.toLowerCase().contains(needle)) {
          found.add(app);
        }
      }
      final link = data['@odata.nextLink'];
      next = link == null ? null : Uri.parse(link as String);
    }
    found.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return found.take(maxAppResults).toList();
  }

  /// Most pages read for the group tag list (500 devices per page).
  static const _maxTagPages = 20;

  @override
  Future<List<String>> groupTags() async {
    final tags = <String>{};
    Uri? next = uri('deviceManagement/windowsAutopilotDeviceIdentities', {
      r'$select': 'groupTag',
      r'$top': '500',
    });
    for (var page = 0; next != null && page < _maxTagPages; page++) {
      final data = (await _request('GET', next))!;
      for (final item in data['value'] as List) {
        final tag = ((item as Map<String, dynamic>)['groupTag'] as String?)
            ?.trim();
        if (tag != null && tag.isNotEmpty) tags.add(tag);
      }
      final link = data['@odata.nextLink'];
      next = link == null ? null : Uri.parse(link as String);
    }
    return sortedGroupTags(tags);
  }

  /// Sorts [tags] by name, ignoring case (ties by exact spelling).
  static List<String> sortedGroupTags(Iterable<String> tags) =>
      tags.toList()..sort((a, b) {
        final byName = a.toLowerCase().compareTo(b.toLowerCase());
        return byName != 0 ? byName : a.compareTo(b);
      });
}
