// -----------------------------------------------------------------------------
// File:        lib/data/demo_repository.dart
// Module:      Data / Demo
// Description: In-memory [DeviceRepository] with fictitious devices. Powers the
//              clearly labelled offline demo mode (exploration and app store
//              review). It is never used as a fallback for real errors and
//              never contacts any network service.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | English, docs,
// |         |            |                                   | validation parity.
// | 1.2.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Localizable
// |         |            |                                   | failure codes.
// | 1.3.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Demo apps for the
// |         |            |                                   | app lookup.
// | 1.4.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Group tags used by
// |         |            |                                   | the demo devices.
// -----------------------------------------------------------------------------

import '../domain/models.dart';
import 'graph_repository.dart';

/// Offline repository with two fictitious devices and one demo user.
class DemoRepository implements DeviceRepository {
  final _devices = <AutopilotDevice>[
    const AutopilotDevice(
      id: '11111111-1111-4111-8111-111111111111',
      serial: 'DEMO-PF4X81',
      name: 'CC-ZRH-042',
      groupTag: 'Zurich • Engineering',
      manufacturer: 'Lenovo',
      model: 'ThinkPad T14',
      enrollmentState: 'notContacted',
    ),
    const AutopilotDevice(
      id: '22222222-2222-4222-8222-222222222222',
      serial: 'DEMO-8CG527',
      name: 'CC-BRN-018',
      groupTag: 'Bern',
      manufacturer: 'HP',
      model: 'EliteBook 840',
      enrollmentState: 'enrolled',
      userPrincipalName: 'alex@example.invalid',
      userDisplayName: 'Alex Demo',
    ),
  ];

  /// The only user returned by the demo user search.
  static const demoUser = DirectoryUser(
    id: '33333333-3333-4333-8333-333333333333',
    name: 'Alex Demo',
    upn: 'alex@example.invalid',
  );

  @override
  Future<Map<String, dynamic>> profile() async => {
    'displayName': 'Demo Workspace',
    'userPrincipalName': 'offline@example.invalid',
  };

  @override
  Future<DevicePage> devices({String serial = '', Uri? nextLink}) async =>
      DevicePage(
        _devices
            .where((d) => d.serial.toLowerCase().contains(serial.toLowerCase()))
            .toList(),
        null,
      );

  @override
  Future<AutopilotDevice> device(String id) async {
    final matches = _devices.where((d) => d.id == id);
    if (matches.isEmpty) throw AppFailure.of(MessageCode.demoDeviceNotFound);
    return matches.first;
  }

  @override
  Future<DeviceContext> contextFor(AutopilotDevice device) async =>
      const DeviceContext();

  @override
  Future<List<DirectoryUser>> users(String query) async {
    if (query.trim().length < 2) {
      throw AppFailure.of(MessageCode.searchTooShort);
    }
    final needle = query.trim().toLowerCase();
    return [demoUser]
        .where((u) => '${u.name} ${u.upn}'.toLowerCase().contains(needle))
        .toList();
  }

  @override
  Future<void> update(
    AutopilotDevice device,
    String name,
    String groupTag,
  ) async {
    // Same validation as the Graph repository so the demo behaves alike.
    final nameError = deviceNameIssue(name);
    if (nameError != null) throw AppFailure.of(nameError);
    final tagError = groupTagIssue(groupTag);
    if (tagError != null) throw AppFailure.of(tagError);
    _replace(
      device.id,
      (d) => d.copyWith(name: name.trim(), groupTag: groupTag.trim()),
    );
  }

  @override
  Future<void> assign(AutopilotDevice device, DirectoryUser? user) async {
    _replace(
      device.id,
      (d) => d.copyWith(
        userPrincipalName: user?.upn ?? '',
        userDisplayName: user?.name ?? '',
      ),
    );
  }

  /// Fictitious Intune apps of the demo workspace.
  static final demoApps = <IntuneApp>[
    IntuneApp(
      id: 'aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa',
      name: 'Contoso VPN Client',
      publisher: 'Contoso Ltd.',
      description: 'Demo app. Connects the device to the corporate network.',
      kind: 'win32LobApp',
      created: DateTime.utc(2026, 3, 2, 9, 30),
      modified: DateTime.utc(2026, 10, 14, 15, 5),
      assigned: true,
      publishingState: 'published',
    ),
    IntuneApp(
      id: 'bbbbbbbb-2222-4222-8222-bbbbbbbbbbbb',
      name: 'Fabrikam PDF Reader',
      publisher: 'Fabrikam Inc.',
      description: 'Demo app. Opens and annotates PDF files.',
      kind: 'winGetApp',
      created: DateTime.utc(2026, 5, 20, 8),
      modified: DateTime.utc(2026, 9, 1, 12),
      assigned: true,
      publishingState: 'published',
    ),
    IntuneApp(
      id: 'cccccccc-3333-4333-8333-cccccccccccc',
      name: 'Contoso Security Agent',
      publisher: 'Contoso Ltd.',
      description: 'Demo app. Not assigned yet.',
      kind: 'win32LobApp',
      created: DateTime.utc(2026, 8, 11, 7, 45),
      modified: DateTime.utc(2026, 8, 11, 7, 45),
      assigned: false,
      publishingState: 'processing',
    ),
  ];

  @override
  Future<List<String>> groupTags() async => GraphRepository.sortedGroupTags({
    for (final device in _devices)
      if (device.groupTag.trim().isNotEmpty) device.groupTag.trim(),
  });

  @override
  Future<IntuneApp?> app(String id) async {
    if (!guidPattern.hasMatch(id)) {
      throw AppFailure.of(MessageCode.invalidAppId);
    }
    final matches = demoApps.where((a) => a.id == id.toLowerCase());
    return matches.isEmpty ? null : matches.first;
  }

  @override
  Future<List<IntuneApp>> apps(String query) async {
    final needle = query.trim().toLowerCase();
    if (needle.length < 2) throw AppFailure.of(MessageCode.appQueryInvalid);
    return demoApps
        .where(
          (a) => '${a.name}\n${a.publisher}'.toLowerCase().contains(needle),
        )
        .toList();
  }

  void _replace(String id, AutopilotDevice Function(AutopilotDevice) change) {
    final index = _devices.indexWhere((item) => item.id == id);
    if (index < 0) throw AppFailure.of(MessageCode.demoDeviceNotFound);
    _devices[index] = change(_devices[index]);
  }
}
