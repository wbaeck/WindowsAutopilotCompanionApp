// -----------------------------------------------------------------------------
// File:        test/hardware_hash_test.dart
// Module:      Tests / Domain / Enrollment
// Description: Unit tests for lib/domain/hardware_hash.dart: the CSV of
//              Get-WindowsAutopilotInfo, validation of every value, the
//              "AHH1" QR series (any order, duplicates, other series, wrong
//              data) and a series that the PowerShell script made.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-12-01 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-12-01 | Wolfgang Bäck                     | Missing parts, long
// |         |            |                                   | rotating series.
// -----------------------------------------------------------------------------

import 'dart:convert';
import 'dart:io';

import 'package:autopilot_companion/domain/hardware_hash.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';

const _hash = 'T0EAAAABQUJDREVGR0hJSktMQUJDREVGR0hJSktMQUJDREVGR0hJSktM';

HardwareHashRecord _record({
  String groupTag = 'Kiosk',
  String user = 'john@contoso.com',
  String name = 'KIOSK-001',
  List<String> groups = const ['Autopilot - Kiosk'],
}) => HardwareHashRecord.validated(
  serial: 'PF4X81',
  hardwareHash: _hash,
  groupTag: groupTag,
  assignedUser: user,
  computerName: name,
  groupNames: groups,
);

MessageCode? _code(void Function() body) {
  try {
    body();
  } on AppFailure catch (error) {
    return error.code;
  }
  return null;
}

void main() {
  group('CSV of Get-WindowsAutopilotInfo', () {
    test('reads the standard header and row', () {
      final record = HardwareHashRecord.parseCsv(
        'Device Serial Number,Windows Product ID,Hardware Hash\r\n'
        'PF4X81,,$_hash\r\n',
      );
      expect(record.serial, 'PF4X81');
      expect(record.hardwareHash, _hash);
      expect(record.groupTag, isEmpty);
    });

    test('reads group tag and assigned user columns', () {
      final record = HardwareHashRecord.parseCsv(
        'Device Serial Number,Windows Product ID,Hardware Hash,Group Tag,Assigned User\n'
        'PF4X81,,$_hash,Kiosk,john@contoso.com',
      );
      expect(record.groupTag, 'Kiosk');
      expect(record.assignedUser, 'john@contoso.com');
    });

    test('works without a header row', () {
      final record = HardwareHashRecord.parseCsv('PF4X81,,$_hash');
      expect(record.serial, 'PF4X81');
    });

    test('accepts tab separated text and quoted fields', () {
      expect(
        HardwareHashRecord.parseCsv('"PF4X81"\t\t"$_hash"').serial,
        'PF4X81',
      );
    });

    test('rejects a header without data and unrelated text', () {
      expect(
        _code(
          () => HardwareHashRecord.parseCsv(
            'Device Serial Number,Windows Product ID,Hardware Hash',
          ),
        ),
        MessageCode.hashFormatInvalid,
      );
      expect(
        _code(() => HardwareHashRecord.parseCsv('hello')),
        MessageCode.hashFormatInvalid,
      );
      expect(
        _code(() => HardwareHashRecord.parseCsv('   ')),
        MessageCode.hashFormatInvalid,
      );
    });
  });

  group('validation', () {
    test('rejects bad serial numbers', () {
      for (final serial in ['', ' ', 'a\nb', 'x' * 129]) {
        expect(
          _code(
            () => HardwareHashRecord.validated(
              serial: serial,
              hardwareHash: _hash,
            ),
          ),
          MessageCode.hashSerialInvalid,
          reason: serial,
        );
      }
    });

    test('rejects hashes that are not Base64', () {
      for (final hash in ['', 'short', 'abc*abc*abc*abc*', '${_hash}A']) {
        expect(
          _code(
            () => HardwareHashRecord.validated(serial: 'S', hardwareHash: hash),
          ),
          MessageCode.hashDataInvalid,
          reason: hash,
        );
      }
    });

    test('removes white space from the hash', () {
      final record = HardwareHashRecord.validated(
        serial: 'S',
        hardwareHash: '${_hash.substring(0, 20)}\n ${_hash.substring(20)}',
      );
      expect(record.hardwareHash, _hash);
    });

    test('rejects invalid settings', () {
      expect(_code(() => _record(user: 'no-at-sign')), isNotNull);
      expect(_code(() => _record(name: '1234567890123456')), isNotNull);
      expect(_code(() => _record(groupTag: 'x' * 129)), isNotNull);
      expect(
        _code(() => _record(groups: List.generate(21, (i) => 'g$i'))),
        isNotNull,
      );
    });

    test('blank group names are dropped', () {
      expect(_record(groups: const ['a', ' ', 'b']).groupNames, ['a', 'b']);
    });
  });

  group('QR code series', () {
    test('a record survives being cut into parts and read back', () {
      final record = _record();
      final parts = hardwareHashParts(record, partSize: 90);
      expect(parts.length, greaterThan(2));
      final collector = HardwareHashCollector();
      for (final part in parts) {
        collector.add(part);
      }
      final read = collector.record!;
      expect(read.serial, 'PF4X81');
      expect(read.hardwareHash, _hash);
      expect(read.groupTag, 'Kiosk');
      expect(read.assignedUser, 'john@contoso.com');
      expect(read.computerName, 'KIOSK-001');
      expect(read.groupNames, ['Autopilot - Kiosk']);
    });

    test('a short record fits into one code', () {
      final parts = hardwareHashParts(_record(), partSize: 2000);
      expect(parts, hasLength(1));
      final collector = HardwareHashCollector()..add(parts.single);
      expect(collector.isComplete, isTrue);
    });

    test('the order does not matter and repeats are ignored', () {
      final parts = hardwareHashParts(_record(), partSize: 90);
      final collector = HardwareHashCollector();
      for (final part in [...parts.reversed, parts.first, parts.last]) {
        collector.add(part);
        if (collector.isComplete) break;
      }
      expect(collector.isComplete, isTrue);
      expect(collector.add(parts.first), isFalse);
    });

    test('reports progress', () {
      final parts = hardwareHashParts(_record(), partSize: 90);
      final collector = HardwareHashCollector();
      expect(collector.fraction, isNull);
      expect(collector.add(parts[1]), isTrue);
      expect(collector.received, 1);
      expect(collector.total, parts.length);
      expect(collector.add(parts[1]), isFalse);
      expect(collector.received, 1);
      expect(collector.fraction, closeTo(1 / parts.length, 1e-9));
    });

    test('reports which parts are still missing', () {
      final parts = hardwareHashParts(_record(), partSize: 90);
      final collector = HardwareHashCollector();
      expect(collector.missing, isEmpty);
      collector
        ..add(parts[1])
        ..add(parts.last);
      expect(collector.has(2), isTrue);
      expect(collector.has(1), isFalse);
      expect(collector.missing, [
        for (var i = 1; i <= parts.length; i++)
          if (i != 2 && i != parts.length) i,
      ]);
      collector.reset();
      expect(collector.received, 0);
      expect(collector.missing, isEmpty);
    });

    test('reads the 11 codes that the script of QRCODE.md produces', () {
      // Made by Get-AutopilotQrParts of get-windowsautopilotinfocommunity.ps1:
      // 4000 characters of hardware hash, parts of 400 characters, PowerShell
      // JSON escapes (\u003c, \u0026 ...) and a non-ASCII group name.
      final vector =
          jsonDecode(File('test/data/long_qr_vector.json').readAsStringSync())
              as Map<String, dynamic>;
      final parts = (vector['parts'] as List).cast<String>();
      expect(parts, hasLength(11));
      expect(parts.every((p) => p.startsWith('AHH1|')), isTrue);

      // The camera joins at part 7, sees repeats and finishes in one round.
      final collector = HardwareHashCollector();
      for (var n = 6; !collector.isComplete; n++) {
        collector.add(parts[n % parts.length]);
        collector.add(parts[n % parts.length]);
      }
      final read = collector.record!;
      expect(read.hardwareHash, vector['hardwareHash']);
      expect(read.hardwareHash, hasLength(4000));
      expect(read.serial, 'PF4X81');
      expect(read.groupTag, 'Bern_DE');
      expect(read.assignedUser, 'peter@contoso.com');
      expect(read.computerName, 'CC-NEW-001');
      expect(read.groupNames, vector['groups']);
    });

    test('the codes can also be pasted one per line', () {
      final vector =
          jsonDecode(File('test/data/long_qr_vector.json').readAsStringSync())
              as Map<String, dynamic>;
      final parts = (vector['parts'] as List).cast<String>();
      final collector = HardwareHashCollector();
      for (final part in parts.reversed) {
        collector.add('  $part\r\n');
      }
      expect(collector.isComplete, isTrue);
      expect(collector.record!.groupNames, hasLength(3));
    });
    test('a long hash needs about eleven codes that rotate', () {
      // 3000 bytes of hardware hash are 4000 Base64 characters, as seen on real
      // devices; the script shows them in parts of 400 characters.
      final hash = base64.encode(
        List<int>.generate(3000, (i) => (i * 31) % 256),
      );
      final record = HardwareHashRecord.validated(
        serial: 'PF4X81',
        hardwareHash: hash,
        groupTag: 'Kiosk',
      );
      final parts = hardwareHashParts(record, partSize: 400);
      expect(parts.length, inInclusiveRange(10, 12));
      // The camera joins in the middle of a round and sees the codes in a
      // loop; every code is seen at least once within two rounds.
      final collector = HardwareHashCollector();
      var shown = 0;
      for (var n = 5; !collector.isComplete && shown < parts.length * 2; n++) {
        collector.add(parts[n % parts.length]);
        shown++;
      }
      expect(collector.isComplete, isTrue);
      expect(shown, lessThanOrEqualTo(parts.length));
      expect(collector.record!.hardwareHash, hash);
    });
    test('a series of 20 and more codes is collected and tracked', () {
      // 7500 bytes of hardware hash in parts of 400 characters give 25 codes.
      final hash = base64.encode(
        List<int>.generate(7500, (i) => (i * 37) % 256),
      );
      final record = HardwareHashRecord.validated(
        serial: 'PF4X81',
        hardwareHash: hash,
        groupTag: 'Bern_DE',
      );
      final parts = hardwareHashParts(record, partSize: 400);
      expect(parts.length, inInclusiveRange(20, 30));
      final collector = HardwareHashCollector();
      expect(collector.lastIndex, isNull);
      for (var n = 12; !collector.isComplete; n++) {
        final index = n % parts.length + 1;
        collector.add(parts[index - 1]);
        if (!collector.isComplete) expect(collector.lastIndex, index);
        expect(collector.has(index), isTrue);
      }
      expect(collector.record!.hardwareHash, hash);
      expect(collector.received, parts.length);
    });

    test('a part of another series starts over', () {
      final first = hardwareHashParts(_record(), partSize: 90);
      final other = hardwareHashParts(_record(groupTag: 'Other'), partSize: 90);
      final collector = HardwareHashCollector()
        ..add(first[0])
        ..add(other[0]);
      expect(collector.received, 1);
      for (final part in other) {
        collector.add(part);
      }
      expect(collector.record!.groupTag, 'Other');
    });

    test('damaged data is detected by the check sum', () {
      final parts = hardwareHashParts(_record(), partSize: 90);
      final collector = HardwareHashCollector();
      for (var i = 0; i < parts.length - 1; i++) {
        collector.add(parts[i]);
      }
      final damaged = parts.last.replaceFirst('"}', ' }');
      expect(
        _code(() => collector.add(damaged)),
        MessageCode.hashPartsMismatch,
      );
      expect(collector.received, 0);
    });

    test('rejects malformed parts', () {
      for (final part in [
        'AHH1|short',
        'AHH1|zzzzzzzz|1/2|data',
        'AHH1|abcdef01|0/2|data',
        'AHH1|abcdef01|3/2|data',
        'AHH1|abcdef01|x/2|data',
        'AHH1|abcdef01|1/101|data',
      ]) {
        expect(
          _code(() => HardwareHashCollector().add(part)),
          MessageCode.hashPartInvalid,
          reason: part,
        );
      }
    });

    test('a different text for a known part is rejected', () {
      final parts = hardwareHashParts(_record(), partSize: 90);
      final collector = HardwareHashCollector()..add(parts[0]);
      final changed = '${parts[0].substring(0, parts[0].length - 1)}X';
      expect(_code(() => collector.add(changed)), MessageCode.hashPartInvalid);
    });

    test('a whole CSV text completes at once', () {
      final collector = HardwareHashCollector()
        ..add('PF4X81,,$_hash,Kiosk,john@contoso.com');
      expect(collector.isComplete, isTrue);
      expect(collector.fraction, 1);
      expect(collector.record!.groupTag, 'Kiosk');
    });

    test('plain text that is no hardware hash is rejected', () {
      expect(
        _code(() => HardwareHashCollector().add('PF4X81')),
        MessageCode.hashFormatInvalid,
      );
    });

    test('reads the series made by get-windowsautopilotinfocommunity -QRCode', () {
      // Produced by Get-AutopilotQrParts of the PowerShell script
      // (-GroupTag Kiosk -AssignedUser ... -AddToGroup ... -QRPartSize 100).
      const fromScript = [
        'AHH1|b5b660ce|1/3|{"serialNumber":"PF4X81","groupTag":"Kiosk","assignedUser":"john@contoso.com","computerName":"KIOSK-',
        'AHH1|b5b660ce|2/3|001","addToGroup":["Autopilot - Kiosk"],"hardwareHash":"T0EAAAABQUJDREVGR0hJSktMQUJDREVGR0hJSktMQUJD',
        'AHH1|b5b660ce|3/3|REVGR0hJSktM"}',
      ];
      final collector = HardwareHashCollector();
      for (final part in fromScript.reversed) {
        collector.add(part);
      }
      final record = collector.record!;
      expect(record.serial, 'PF4X81');
      expect(record.hardwareHash, _hash);
      expect(record.computerName, 'KIOSK-001');
      expect(record.groupNames, ['Autopilot - Kiosk']);
    });
  });
}
