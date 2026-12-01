// -----------------------------------------------------------------------------
// File:        lib/domain/hardware_hash.dart
// Module:      Domain / Enrollment
// Description: Everything the app needs to enroll a new device, as produced by
//              the community version of Get-WindowsAutopilotInfo
//              (get-windowsautopilotinfocommunity.ps1 -QRCode ...) and the
//              transport formats the app accepts:
//              * "AHH1" QR codes: a series of parts that carry a JSON object
//                with serial number, hardware hash, group tag, user, computer
//                name and groups (one QR code cannot hold a hardware hash),
//              * the CSV of the script (-OutputFile), with or without header.
//              [HardwareHashCollector] gathers the parts of a series in any
//              order, verifies them with a SHA-256 prefix and returns the
//              [HardwareHashRecord]. Pure Dart: no I/O, no Flutter.
//
//              Part format:  AHH1|<set>|<index>/<total>|<data>
//              set   = first 8 hex digits of SHA-256 (UTF-8) of the payload
//              data  = a slice of the payload, a compact JSON object:
//                      {"serialNumber","productKey","groupTag","assignedUser",
//                       "computerName","addToGroup":[...],"hardwareHash"}
//                      (all but serialNumber and hardwareHash are optional)
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Collector: missing parts.
// | 1.2.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Collector: lastIndex;
// |         |            |                                   | series of 20+ parts.
// -----------------------------------------------------------------------------

import 'dart:convert';

import 'package:crypto/crypto.dart';

import 'models.dart';

final _control = RegExp(r'[\x00-\x1f]');
final _base64 = RegExp(r'^[A-Za-z0-9+/]+={0,2}$');
final _setId = RegExp(r'^[0-9a-f]{8}$');

/// Prefix of every part of a QR code series.
const hardwareHashPartPrefix = 'AHH1|';

/// A device to register in Windows Autopilot, with what the technician
/// planned for it.
class HardwareHashRecord {
  const HardwareHashRecord({
    required this.serial,
    required this.hardwareHash,
    this.productKey = '',
    this.groupTag = '',
    this.assignedUser = '',
    this.computerName = '',
    this.groupNames = const [],
  });

  /// Longest accepted hash (Base64 characters).
  static const maxHashLength = 32768;

  /// Most groups a device can be added to in one enrollment.
  static const maxGroups = 20;

  /// BIOS serial number of the device.
  final String serial;

  /// Base64 hardware hash (`Hardware Hash` column of the script).
  final String hardwareHash;

  /// Windows product key / product ID column of the script (usually empty).
  final String productKey;

  /// Group tag chosen in the script (`-GroupTag`), empty for none.
  final String groupTag;

  /// UPN of the primary user (`-AssignedUser`), empty for none.
  final String assignedUser;

  /// Planned device name (`-AssignedComputerName`), empty for none.
  final String computerName;

  /// Display names of the groups the device joins (`-AddToGroup`).
  final List<String> groupNames;

  /// Validates all values and returns the record; throws [AppFailure].
  factory HardwareHashRecord.validated({
    required String serial,
    required String hardwareHash,
    String productKey = '',
    String groupTag = '',
    String assignedUser = '',
    String computerName = '',
    Iterable<String> groupNames = const [],
  }) {
    final name = serial.trim();
    if (name.isEmpty || name.length > 128 || name.contains(_control)) {
      throw AppFailure.of(MessageCode.hashSerialInvalid);
    }
    final key = productKey.trim();
    final tag = groupTag.trim();
    final user = assignedUser.trim();
    final computer = computerName.trim();
    final groups = <String>[
      for (final group in groupNames)
        if (group.trim().isNotEmpty) group.trim(),
    ];
    if (key.length > 64 ||
        key.contains(_control) ||
        groupTagIssue(tag) != null ||
        user.length > 256 ||
        user.contains(_control) ||
        (user.isNotEmpty && !user.contains('@')) ||
        deviceNameIssue(computer) != null ||
        groups.length > maxGroups ||
        groups.any((g) => g.length > 256 || g.contains(_control))) {
      throw AppFailure.of(MessageCode.hashFormatInvalid);
    }
    final hash = hardwareHash.replaceAll(RegExp(r'\s'), '');
    if (hash.length < 16 ||
        hash.length > maxHashLength ||
        hash.length % 4 != 0 ||
        !_base64.hasMatch(hash)) {
      throw AppFailure.of(MessageCode.hashDataInvalid);
    }
    try {
      base64.decode(hash);
    } on FormatException {
      throw AppFailure.of(MessageCode.hashDataInvalid);
    }
    return HardwareHashRecord(
      serial: name,
      hardwareHash: hash,
      productKey: key,
      groupTag: tag,
      assignedUser: user,
      computerName: computer,
      groupNames: List.unmodifiable(groups),
    );
  }

  /// Parses the CSV of `Get-WindowsAutopilotInfo -OutputFile`:
  /// `Device Serial Number,Windows Product ID,Hardware Hash[,Group Tag,
  /// Assigned User]`. A header row is optional; without it the columns are
  /// serial number, product ID and hash. Tab separated text is accepted too.
  factory HardwareHashRecord.parseCsv(String input) {
    final text = input.trim();
    if (text.isEmpty || text.length > maxHashLength * 2) {
      throw AppFailure.of(MessageCode.hashFormatInvalid);
    }
    final lines = text
        .split(RegExp(r'\r?\n'))
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
    final separator = !lines.first.contains(',') && lines.first.contains('\t')
        ? '\t'
        : ',';
    var serial = 0, product = 1, hash = 2, tag = 3, user = 4;
    var dataLine = 0;
    final names = _splitFields(
      lines.first,
      separator,
    ).map((f) => f.toLowerCase().trim()).toList();
    if (names.any((name) => name.contains('hardware hash'))) {
      serial = names.indexWhere((name) => name.contains('serial'));
      product = names.indexWhere((name) => name.contains('product'));
      hash = names.indexWhere((name) => name.contains('hardware hash'));
      tag = names.indexWhere((name) => name.contains('group tag'));
      user = names.indexWhere((name) => name.contains('assigned user'));
      dataLine = 1;
      if (serial < 0 || lines.length < 2) {
        throw AppFailure.of(MessageCode.hashFormatInvalid);
      }
    }
    final fields = _splitFields(lines[dataLine], separator);
    String at(int index) =>
        index >= 0 && index < fields.length ? fields[index] : '';
    if (at(hash).isEmpty) throw AppFailure.of(MessageCode.hashFormatInvalid);
    return HardwareHashRecord.validated(
      serial: at(serial),
      productKey: at(product),
      hardwareHash: at(hash),
      groupTag: at(tag),
      assignedUser: at(user),
    );
  }

  /// Parses the JSON payload of an "AHH1" series.
  factory HardwareHashRecord.fromPayload(String payload) {
    final Object? decoded;
    try {
      decoded = jsonDecode(payload);
    } on FormatException {
      throw AppFailure.of(MessageCode.hashPartInvalid);
    }
    if (decoded is! Map<String, dynamic>) {
      throw AppFailure.of(MessageCode.hashPartInvalid);
    }
    final map = decoded;
    String text(String key) {
      final value = map[key];
      if (value == null) return '';
      if (value is! String) throw AppFailure.of(MessageCode.hashPartInvalid);
      return value;
    }

    final groups = map['addToGroup'];
    if (groups != null &&
        (groups is! List || groups.any((group) => group is! String))) {
      throw AppFailure.of(MessageCode.hashPartInvalid);
    }
    return HardwareHashRecord.validated(
      serial: text('serialNumber'),
      productKey: text('productKey'),
      hardwareHash: text('hardwareHash'),
      groupTag: text('groupTag'),
      assignedUser: text('assignedUser'),
      computerName: text('computerName'),
      groupNames: groups == null ? const [] : (groups as List).cast<String>(),
    );
  }

  /// Splits [line] at [separator]; double quotes group a field.
  static List<String> _splitFields(String line, String separator) {
    final fields = <String>[];
    final current = StringBuffer();
    var quoted = false;
    for (var i = 0; i < line.length; i++) {
      final char = line[i];
      if (char == '"') {
        quoted = !quoted;
      } else if (char == separator && !quoted) {
        fields.add(current.toString().trim());
        current.clear();
      } else {
        current.write(char);
      }
    }
    fields.add(current.toString().trim());
    return fields;
  }

  /// The JSON text that is cut into QR parts.
  String get payload => jsonEncode({
    'serialNumber': serial,
    if (productKey.isNotEmpty) 'productKey': productKey,
    if (groupTag.isNotEmpty) 'groupTag': groupTag,
    if (assignedUser.isNotEmpty) 'assignedUser': assignedUser,
    if (computerName.isNotEmpty) 'computerName': computerName,
    if (groupNames.isNotEmpty) 'addToGroup': groupNames,
    'hardwareHash': hardwareHash,
  });
}

/// First 8 hex digits of the SHA-256 of [payload]; names a QR code series.
String hardwareHashSetId(String payload) =>
    sha256.convert(utf8.encode(payload)).toString().substring(0, 8);

/// Cuts [record] into QR code texts of at most [partSize] data characters,
/// exactly like `-QRCode` of the PowerShell script does.
List<String> hardwareHashParts(
  HardwareHashRecord record, {
  int partSize = 500,
}) {
  final payload = record.payload;
  final set = hardwareHashSetId(payload);
  final total = (payload.length / partSize).ceil();
  return [
    for (var i = 0; i < total; i++)
      '$hardwareHashPartPrefix$set|${i + 1}/$total|'
          '${payload.substring(i * partSize, (i + 1) * partSize > payload.length ? payload.length : (i + 1) * partSize)}',
  ];
}

/// Collects scanned codes until a complete [HardwareHashRecord] exists.
///
/// Accepts the parts of one series in any order and any number of times, and
/// a whole CSV text. Scanning a part of another series starts over.
class HardwareHashCollector {
  String? _set;
  int _total = 0;
  final _parts = <int, String>{};
  int? _lastIndex;
  HardwareHashRecord? _record;

  /// Most parts of one series.
  static const maxParts = 100;

  /// The result once [isComplete].
  HardwareHashRecord? get record => _record;
  bool get isComplete => _record != null;

  /// Number of distinct parts collected so far.
  int get received => _record != null ? total : _parts.length;

  /// Number of parts of the series; 0 before the first part.
  int get total => _record != null && _total == 0 ? 1 : _total;

  /// Progress between 0 and 1, or `null` before the first part.
  double? get fraction => total == 0 ? null : received / total;

  /// Numbers (1 to [total]) of the parts that are still missing, in order; empty
  /// before the first part and once the series is complete.
  List<int> get missing => _record != null || _total == 0
      ? const []
      : [
          for (var i = 1; i <= _total; i++)
            if (!_parts.containsKey(i)) i,
        ];

  /// Number (1-based) of the part that was scanned last; `null` before the
  /// first part and after [reset].
  int? get lastIndex => _lastIndex;

  /// True when part [index] (1-based) of the current series was collected.
  bool has(int index) => _record != null || _parts.containsKey(index);

  /// Forgets everything collected so far.
  void reset() {
    _set = null;
    _total = 0;
    _parts.clear();
    _lastIndex = null;
    _record = null;
  }

  /// Feeds one scanned or pasted [raw] text. Returns `true` when it added
  /// something new. Throws [AppFailure] for text that is not hardware hash
  /// data; the collected parts are kept in that case.
  bool add(String raw) {
    final text = raw.trim();
    if (_record != null) return false;
    if (!text.startsWith(hardwareHashPartPrefix)) {
      _record = HardwareHashRecord.parseCsv(text);
      _total = 0;
      return true;
    }
    return _addPart(text);
  }

  bool _addPart(String text) {
    final pieces = text.split('|');
    if (pieces.length < 4) throw AppFailure.of(MessageCode.hashPartInvalid);
    final set = pieces[1];
    final position = pieces[2].split('/');
    final index = position.length == 2 ? int.tryParse(position[0]) : null;
    final total = position.length == 2 ? int.tryParse(position[1]) : null;
    if (!_setId.hasMatch(set) ||
        index == null ||
        total == null ||
        total < 1 ||
        total > maxParts ||
        index < 1 ||
        index > total) {
      throw AppFailure.of(MessageCode.hashPartInvalid);
    }
    final data = pieces.sublist(3).join('|');
    if (_set != set || _total != total) {
      _parts.clear();
      _set = set;
      _total = total;
    }
    _lastIndex = index;
    final known = _parts[index];
    if (known != null) {
      if (known != data) throw AppFailure.of(MessageCode.hashPartInvalid);
      return false;
    }
    _parts[index] = data;
    if (_parts.length == total) _assemble();
    return true;
  }

  void _assemble() {
    final payload = [for (var i = 1; i <= _total; i++) _parts[i]!].join();
    if (hardwareHashSetId(payload) != _set) {
      reset();
      throw AppFailure.of(MessageCode.hashPartsMismatch);
    }
    try {
      _record = HardwareHashRecord.fromPayload(payload);
    } on AppFailure {
      reset();
      rethrow;
    }
  }
}
