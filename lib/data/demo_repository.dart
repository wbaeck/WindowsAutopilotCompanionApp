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
// | 1.5.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Demo enrollment:
// |         |            |                                   | import, groups.
// | 1.6.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Demo user Peter
// |         |            |                                   | Parker, tag
// |         |            |                                   | Bern_DE, recently
// |         |            |                                   | enrolled devices.
// | 1.7.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Details of the
// |         |            |                                   | recently enrolled
// |         |            |                                   | demo devices.
// -----------------------------------------------------------------------------

import '../domain/hardware_hash.dart';
import '../domain/models.dart';
import 'graph_repository.dart';

/// Offline repository with two fictitious devices and one demo user.
class DemoRepository implements DeviceRepository {
  DemoRepository({DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;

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
      groupTag: 'Bern_DE',
      manufacturer: 'HP',
      model: 'EliteBook 840',
      enrollmentState: 'enrolled',
      userPrincipalName: 'peter@contoso.com',
      userDisplayName: 'Peter Parker',
    ),
  ];

  /// The only user returned by the demo user search.
  static const demoUser = DirectoryUser(
    id: '33333333-3333-4333-8333-333333333333',
    name: 'Peter Parker',
    upn: 'peter@contoso.com',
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
    final index = _devices.indexWhere((d) => d.id == id);
    if (index < 0) throw AppFailure.of(MessageCode.demoDeviceNotFound);
    final found = _devices[index];
    // A newly enrolled demo device gets its profile on the second read.
    if (found.profileStatus == 'pending' &&
        (_profileReads[id] = (_profileReads[id] ?? 0) + 1) > 1) {
      _devices[index] = found.copyWith(profileStatus: 'assignedInSync');
    }
    return _devices[index];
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

  /// Fictitious security groups of the demo workspace.
  static const demoGroups = <DirectoryGroup>[
    DirectoryGroup(
      id: 'dddddddd-1111-4111-8111-dddddddddddd',
      name: 'Autopilot – Zurich Engineering',
      description: 'Demo group. Devices of the engineering team in Zurich.',
    ),
    DirectoryGroup(
      id: 'dddddddd-2222-4222-8222-dddddddddddd',
      name: 'Autopilot – Bern_DE',
      description: 'Demo group. Devices in Bern.',
    ),
    DirectoryGroup(
      id: 'dddddddd-3333-4333-8333-dddddddddddd',
      name: 'Autopilot – Kiosk devices',
      description: 'Demo group. Shared kiosk devices.',
    ),
  ];

  /// Group IDs per device ID that were added through [addToGroup].
  final memberships = <String, Set<String>>{};

  final _imports = <String, _DemoImport>{};
  final _profileReads = <String, int>{};
  int _nextId = 0;

  String _newId(String prefix) =>
      '$prefix-0000-4000-8000-${(++_nextId).toString().padLeft(12, '0')}';

  @override
  Future<String> importHardwareHash(
    HardwareHashRecord record, {
    String groupTag = '',
  }) async {
    final tagError = groupTagIssue(groupTag);
    if (tagError != null) throw AppFailure.of(tagError);
    final id = _newId('eeeeeeee');
    _imports[id] = _DemoImport(record, groupTag.trim());
    return id;
  }

  /// The demo import needs two reads: pending first, then complete.
  @override
  Future<ImportState> importState(String importId) async {
    final entry = _imports[importId];
    if (entry == null) throw AppFailure.of(MessageCode.demoDeviceNotFound);
    if (entry.reads++ < 1) {
      return const ImportState(status: ImportStatus.pending);
    }
    final registered = entry.registrationId ??= _register(entry);
    return ImportState(
      status: ImportStatus.complete,
      registrationId: registered,
    );
  }

  String _register(_DemoImport entry) {
    final id = _newId('ffffffff');
    _devices.add(
      AutopilotDevice(
        id: id,
        serial: entry.record.serial,
        groupTag: entry.groupTag,
        manufacturer: 'Demo',
        model: 'New device',
        enrollmentState: 'notContacted',
        entraDeviceId: _newId('abababab'),
        profileStatus: 'pending',
      ),
    );
    return id;
  }

  @override
  Future<void> removeImport(String importId) async {
    _imports.remove(importId);
  }

  @override
  Future<void> syncAutopilot() async {}

  @override
  Future<List<DirectoryGroup>> groups(String query) async {
    if (query.trim().length < 2) {
      throw AppFailure.of(MessageCode.searchTooShort);
    }
    final needle = query.trim().toLowerCase();
    return demoGroups
        .where((g) => g.name.toLowerCase().contains(needle))
        .toList();
  }

  @override
  Future<void> addToGroup(AutopilotDevice device, DirectoryGroup group) async {
    if (!device.hasEntraDevice) {
      throw AppFailure.of(MessageCode.enrollEntraObjectMissing);
    }
    memberships.putIfAbsent(device.id, () => {}).add(group.id);
  }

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

  /// Fictitious Intune devices: name, user, minutes since the enrollment.
  static const _enrolledSamples = <(String, DirectoryUser?, int, String)>[
    ('CC-BRN-021', demoUser, 12, 'compliant'),
    ('CC-ZRH-077', null, 26, 'inGracePeriod'),
    ('CC-BRN-022', demoUser, 48, 'compliant'),
    ('CC-ZRH-078', null, 140, 'noncompliant'),
    ('CC-BRN-023', demoUser, 390, 'compliant'),
    ('CC-ZRH-079', null, 800, 'compliant'),
    ('CC-BRN-024', demoUser, 1300, 'compliant'),
  ];

  @override
  Future<EnrolledList> enrolledSince(DateTime since) async {
    final now = _clock().toUtc();
    final devices = <EnrolledDevice>[
      for (final (index, sample) in _enrolledSamples.indexed)
        EnrolledDevice(
          id: 'cdcdcdcd-0000-4000-8000-${index.toString().padLeft(12, '0')}',
          name: sample.$1,
          enrolledAt: now.subtract(Duration(minutes: sample.$3)),
          serial: 'DEMO-ENR-${(index + 1).toString().padLeft(4, '0')}',
          userPrincipalName: sample.$2?.upn ?? '',
          userDisplayName: sample.$2?.name ?? '',
          operatingSystem: 'Windows',
          osVersion: '10.0.26100.${2000 + index}',
          manufacturer: index.isEven ? 'Lenovo' : 'HP',
          model: index.isEven ? 'ThinkPad T14' : 'EliteBook 840',
          complianceState: sample.$4,
          entraDeviceId:
              'cdcdcdcd-1111-4111-8111-${index.toString().padLeft(12, '0')}',
        ),
    ];
    return EnrolledList(
      devices.where((d) => !d.enrolledAt.isBefore(since.toUtc())).toList(),
    );
  }

  /// Bern devices have the tag Bern_DE and its group; Zurich devices the tag of
  /// the engineering team. The last demo device is not in Autopilot.
  @override
  Future<EnrolledDetails> enrolledDetails(EnrolledDevice device) async {
    if (device.name == 'CC-ZRH-079') return const EnrolledDetails();
    final bern = device.name.contains('BRN');
    return EnrolledDetails(
      hasAutopilot: true,
      groupTag: bern ? 'Bern_DE' : 'Zurich • Engineering',
      userName: device.userDisplayName,
      userUpn: device.userPrincipalName,
      groups: [
        bern ? 'Autopilot – Bern_DE' : 'Autopilot – Zurich Engineering',
        'All Windows devices',
      ],
    );
  }

  void _replace(String id, AutopilotDevice Function(AutopilotDevice) change) {
    final index = _devices.indexWhere((item) => item.id == id);
    if (index < 0) throw AppFailure.of(MessageCode.demoDeviceNotFound);
    _devices[index] = change(_devices[index]);
  }
}

/// A hardware hash that was "imported" into the demo workspace.
class _DemoImport {
  _DemoImport(this.record, this.groupTag);

  final HardwareHashRecord record;
  final String groupTag;
  int reads = 0;
  String? registrationId;
}
