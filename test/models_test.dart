// -----------------------------------------------------------------------------
// File:        test/models_test.dart
// Module:      Tests / Domain
// Description: Unit tests for lib/domain/models.dart: GUID pattern, failures,
//              tenant configuration, JSON mapping, copyWith, the QR/barcode
//              payload parser (all supported formats and rejection rules),
//              tenant verification and the name / group tag validators.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English, one group
// |         |            |                                   | per function, more
// |         |            |                                   | edge cases.
// | 1.2.0   | 2026-12-02 | Wolfgang Bäck                     | Built-in public
// |         |            |                                   | client is Graph
// |         |            |                                   | Command Line Tools.
// -----------------------------------------------------------------------------

import 'dart:convert';

import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/test_support.dart';

void main() {
  group('guidPattern', () {
    test('accepts lower- and upper-case GUIDs', () {
      expect(guidPattern.hasMatch(tenantA), isTrue);
      expect(guidPattern.hasMatch(tenantA.toUpperCase()), isTrue);
    });
    test('rejects braces, domains and truncated values', () {
      for (final value in [
        '{$tenantA}',
        'contoso.onmicrosoft.com',
        tenantA.substring(1),
        '$tenantA ',
        '',
      ]) {
        expect(guidPattern.hasMatch(value), isFalse, reason: value);
      }
    });
  });

  group('AppFailure', () {
    test('toString returns the displayable message', () {
      expect(const AppFailure('Boom').toString(), 'Boom');
      expect(const AppFailure('Boom').message, 'Boom');
    });
    test('is an Exception', () {
      expect(const AppFailure('x'), isA<Exception>());
    });
  });

  group('TenantConfig', () {
    test('is valid with two GUIDs', () {
      expect(
        const TenantConfig(tenantId: tenantA, clientId: clientId).isValid,
        isTrue,
      );
    });
    test('rejects domain names and empty values', () {
      expect(
        const TenantConfig(tenantId: 'contoso.com', clientId: clientId).isValid,
        isFalse,
      );
      expect(
        const TenantConfig(tenantId: tenantA, clientId: '').isValid,
        isFalse,
      );
    });
  });

  group('AutopilotDevice', () {
    test('fromJson maps all Graph properties', () {
      final device = AutopilotDevice.fromJson({
        'id': tenantA,
        'serialNumber': 'PF1',
        'displayName': 'CC-1',
        'groupTag': 'ZRH',
        'manufacturer': 'Lenovo',
        'model': 'T14',
        'userPrincipalName': 'a@b.invalid',
        'addressableUserName': 'Alex',
        'enrollmentState': 'enrolled',
        'managedDeviceId': tenantB,
        'azureActiveDirectoryDeviceId': clientId,
      });
      expect(device.id, tenantA);
      expect(device.serial, 'PF1');
      expect(device.name, 'CC-1');
      expect(device.groupTag, 'ZRH');
      expect(device.manufacturer, 'Lenovo');
      expect(device.model, 'T14');
      expect(device.userPrincipalName, 'a@b.invalid');
      expect(device.userDisplayName, 'Alex');
      expect(device.enrollmentState, 'enrolled');
      expect(device.managedDeviceId, tenantB);
      expect(device.entraDeviceId, clientId);
    });
    test('fromJson turns missing optional values into empty strings', () {
      final device = AutopilotDevice.fromJson({'id': tenantA});
      expect(device.serial, isEmpty);
      expect(device.name, isEmpty);
      expect(device.groupTag, isEmpty);
      expect(device.entraDeviceId, isEmpty);
    });
    test('copyWith replaces only configurable values', () {
      const original = AutopilotDevice(
        id: tenantA,
        serial: 'PF1',
        name: 'OLD',
        groupTag: 'A',
        model: 'T14',
      );
      final copy = original.copyWith(name: 'NEW', userPrincipalName: 'u@x');
      expect(copy.name, 'NEW');
      expect(copy.groupTag, 'A');
      expect(copy.userPrincipalName, 'u@x');
      expect(copy.id, tenantA);
      expect(copy.serial, 'PF1');
      expect(copy.model, 'T14');
      expect(original.name, 'OLD', reason: 'original stays immutable');
    });
  });

  group('DirectoryUser / DevicePage / DeviceContext', () {
    test('DirectoryUser.fromJson maps name and UPN', () {
      final user = DirectoryUser.fromJson({
        'id': tenantA,
        'displayName': 'Alex',
        'userPrincipalName': 'alex@example.invalid',
      });
      expect(user.id, tenantA);
      expect(user.name, 'Alex');
      expect(user.upn, 'alex@example.invalid');
    });
    test('DirectoryUser.fromJson tolerates missing names', () {
      final user = DirectoryUser.fromJson({'id': tenantA});
      expect(user.name, isEmpty);
      expect(user.upn, isEmpty);
    });
    test('DevicePage and DeviceContext keep their values', () {
      final page = DevicePage(const [], Uri.parse('https://x.invalid'));
      expect(page.devices, isEmpty);
      expect(page.nextLink!.host, 'x.invalid');
      const context = DeviceContext();
      expect(context.intune, isNull);
      expect(context.entra, isNull);
    });
  });

  group('ScanPayload.parse – supported formats', () {
    test('reads the original flat ZtdId format', () {
      final payload = ScanPayload.parse(
        '{"ZtdId":"$tenantA","SerialNumber":"PF123"}',
      );
      expect(payload.autopilotId, tenantA);
      expect(payload.serial, 'PF123');
    });
    test('reads BlockSequence with outer TenantId', () {
      final payload = ScanPayload.parse(
        jsonEncode({
          'TenantId': tenantB,
          'BlockSequence': {'ZtdId': tenantA, 'TotalBlocks': 1},
        }),
      );
      expect(payload.autopilotId, tenantA);
      expect(payload.tenantId, tenantB);
    });
    test('keys are case-insensitive', () {
      final payload = ScanPayload.parse('{"ztdid":"$tenantA"}');
      expect(payload.autopilotId, tenantA);
    });
    test('reads JSON wrapped in a JSON string', () {
      expect(
        ScanPayload.parse(jsonEncode('{"ZtdId":"$tenantA"}')).autopilotId,
        tenantA,
      );
    });
    test('plain text becomes a trimmed serial number', () {
      final payload = ScanPayload.parse('  PF123  ');
      expect(payload.serial, 'PF123');
      expect(payload.raw, 'PF123');
      expect(payload.autopilotId, isNull);
    });
    test('reads DeviceName and DisplayName labels', () {
      expect(ScanPayload.parse('{"DeviceName":"CC-042"}').deviceName, 'CC-042');
      expect(
        ScanPayload.parse('{"DisplayName":"CC-043"}').deviceName,
        'CC-043',
      );
    });
    test('text that is not a JSON object is only a search term', () {
      final payload = ScanPayload.parse('[1,2,3]');
      expect(payload.serial, '[1,2,3]');
      expect(payload.autopilotId, isNull);
      expect(payload.tenantId, isNull);
    });
    test('accepts exactly the maximum length of plain text', () {
      expect(ScanPayload.parse('A' * 256).serial, hasLength(256));
    });
  });

  group('ScanPayload.parse – rejected input', () {
    for (final raw in [
      '',
      '   ',
      '{"ZtdId":"invalid"}',
      '{"TenantId":"wrong","SerialNumber":"PF"}',
      '{"BlockSequence":{"ZtdId":"$tenantA","TotalBlocks":2}}',
      '{"something":"unknown"}',
      '{"SerialNumber":123}',
      '{"SerialNumber":"bad\\nvalue"}',
      '{bad json}',
      '"just a string"',
      'https://untrusted.invalid/device',
      'ms-settings://anything',
      'bad\u0000value',
    ]) {
      test('rejects ${jsonEncode(raw)}', () {
        expect(() => ScanPayload.parse(raw), throwsA(isA<AppFailure>()));
      });
    }
    test('rejects plain text longer than 256 characters', () {
      expect(() => ScanPayload.parse('A' * 257), throwsA(isA<AppFailure>()));
    });
    test('rejects payloads larger than 16 KB', () {
      expect(
        () => ScanPayload.parse('A' * (ScanPayload.maxLength + 1)),
        throwsA(isA<AppFailure>()),
      );
    });
    test('rejects JSON field values longer than 256 characters', () {
      expect(
        () => ScanPayload.parse(jsonEncode({'SerialNumber': 'A' * 257})),
        throwsA(isA<AppFailure>()),
      );
    });
  });

  group('ScanPayload.verifyTenant', () {
    test('accepts the same tenant regardless of case', () {
      ScanPayload.parse(
        '{"TenantId":"$tenantA","ZtdId":"$tenantA"}',
      ).verifyTenant(tenantA.toUpperCase());
    });
    test('accepts codes without a tenant', () {
      ScanPayload.parse('PF123').verifyTenant(tenantB);
    });
    test('skips the check while the tenant is only known by its domain', () {
      ScanPayload.parse(
        '{"TenantId":"$tenantA","ZtdId":"$tenantA"}',
      ).verifyTenant('contoso.com');
    });
    test('rejects a code of another tenant', () {
      final payload = ScanPayload.parse(
        '{"TenantId":"$tenantA","ZtdId":"$tenantA"}',
      );
      expect(
        () => payload.verifyTenant(tenantB),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.message,
            'message',
            contains('different tenant'),
          ),
        ),
      );
    });
  });

  group('validateDeviceName', () {
    for (final name in [
      null,
      '',
      '   ',
      'CC-ZRH-042',
      'A',
      'CLIENT123456789',
      'pc1',
    ]) {
      test('accepts ${jsonEncode(name)}', () {
        expect(validateDeviceName(name), isNull);
      });
    }
    for (final name in [
      '1234',
      '-CLIENT',
      'CLIENT-',
      'TOO-LONG-12345678',
      'MY PC',
      'ä-client',
      'CC_042',
      'CC.042',
    ]) {
      test('rejects "$name"', () {
        expect(validateDeviceName(name), isNotNull);
      });
    }
  });

  group('validateGroupTag', () {
    test('accepts empty, normal and 128-character tags', () {
      expect(validateGroupTag(null), isNull);
      expect(validateGroupTag(''), isNull);
      expect(validateGroupTag('Zurich • Engineering'), isNull);
      expect(validateGroupTag('x' * 128), isNull);
    });
    test('rejects tags longer than 128 characters', () {
      expect(validateGroupTag('x' * 129), contains('128'));
    });
    test('rejects control characters', () {
      expect(validateGroupTag('a\tb'), isNotNull);
      expect(validateGroupTag('a\nb'), isNotNull);
    });
  });

  group('tenant domain of a user name', () {
    test('is read from the part after the last @, in lower case', () {
      expect(tenantDomainOf('alex@contoso.com'), 'contoso.com');
      expect(
        tenantDomainOf('  Alex@Contoso.ONMICROSOFT.com '),
        'contoso.onmicrosoft.com',
      );
      expect(tenantDomainOf('a@b@fabrikam.de'), 'fabrikam.de');
    });
    test('is null without a usable domain', () {
      for (final input in [
        '',
        'alex',
        '@contoso.com',
        'alex@',
        'alex@localhost',
        'alex@con toso.com',
        'alex@contoso.com/path',
        'alex@https://contoso.com',
        'alex@-bad.com',
      ]) {
        expect(tenantDomainOf(input), isNull, reason: input);
      }
    });
    test('isTenantDomain rejects schemes, paths and ports', () {
      expect(isTenantDomain('contoso.com'), isTrue);
      expect(isTenantDomain('sub.contoso.co.uk'), isTrue);
      expect(isTenantDomain('contoso'), isFalse);
      expect(isTenantDomain('https://contoso.com'), isFalse);
      expect(isTenantDomain('contoso.com:443'), isFalse);
    });
  });

  group('TenantConfig.isValidFor', () {
    const domainConfig = TenantConfig(
      tenantId: 'contoso.com',
      clientId: defaultPublicClientId,
    );
    test('user sign-ins accept a tenant domain', () {
      expect(domainConfig.isValidFor(AuthMethod.password), isTrue);
      expect(domainConfig.isValidFor(AuthMethod.deviceCode), isTrue);
      expect(domainConfig.isValidFor(AuthMethod.interactive), isTrue);
    });
    test('the enterprise app still requires GUIDs', () {
      expect(domainConfig.isValidFor(AuthMethod.enterpriseApp), isFalse);
    });
    test('password sign-in still rejects an empty or invalid tenant', () {
      const empty = TenantConfig(tenantId: '', clientId: defaultPublicClientId);
      const bad = TenantConfig(tenantId: 'not a domain', clientId: clientId);
      expect(empty.isValidFor(AuthMethod.password), isFalse);
      expect(bad.isValidFor(AuthMethod.password), isFalse);
    });
    test(
      'the built-in public client is Microsoft Graph Command Line Tools',
      () {
        // The former Intune PowerShell client (d1ddf0e4-...) was retired by
        // Microsoft and fails with AADSTS700016 in every tenant.
        expect(defaultPublicClientId, '14d82eec-204b-4c2f-b7e8-296a70dab67e');
        expect(guidPattern.hasMatch(defaultPublicClientId), isTrue);
      },
    );
  });

  group('usernameIssue', () {
    test('requires a name@company.com style user name', () {
      expect(usernameIssue('alex@contoso.com'), isNull);
      expect(usernameIssue(''), MessageCode.fieldRequired);
      expect(usernameIssue('   '), MessageCode.fieldRequired);
      expect(usernameIssue(null), MessageCode.fieldRequired);
      expect(usernameIssue('alex'), MessageCode.usernameInvalid);
      expect(usernameIssue('alex@'), MessageCode.usernameInvalid);
    });
  });
}
