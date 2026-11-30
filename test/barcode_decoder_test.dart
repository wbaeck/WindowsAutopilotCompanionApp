// -----------------------------------------------------------------------------
// File:        test/barcode_decoder_test.dart
// Module:      Tests / Data / Image decoding
// Description: Unit tests for lib/data/barcode_decoder.dart. Real QR codes and
//              1D barcodes are rendered with zxing, encoded as PNG/JPEG and
//              decoded again, so the full image pipeline is tested (format
//              detection, downscaling, luminance conversion, zxing reader).
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | English, JPEG,
// |         |            |                                   | downscale and
// |         |            |                                   | negative cases.
// -----------------------------------------------------------------------------

import 'dart:typed_data';

import 'package:autopilot_companion/data/barcode_decoder.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:zxing_lib/zxing.dart';

/// Renders [value] as [format] into an RGB image of [width] x [height].
img.Image renderCode(
  String value,
  BarcodeFormat format, {
  int width = 600,
  int height = 300,
}) {
  final matrix = MultiFormatWriter().encode(value, format, width, height);
  final image = img.Image(width: matrix.width, height: matrix.height);
  for (var y = 0; y < image.height; y++) {
    for (var x = 0; x < image.width; x++) {
      final color = matrix.get(x, y) ? 0 : 255;
      image.setPixelRgb(x, y, color, color, color);
    }
  }
  return image;
}

Uint8List png(img.Image image) => Uint8List.fromList(img.encodePng(image));

void main() {
  group('decodeBarcodeImage – supported codes', () {
    test('decodes a pre-provisioning QR image', () {
      const text = '{"ZtdId":"11111111-1111-4111-8111-111111111111"}';
      expect(
        decodeBarcodeImage(png(renderCode(text, BarcodeFormat.qrCode))),
        text,
      );
    });
    test('decodes a plain-text QR (serial number)', () {
      expect(
        decodeBarcodeImage(png(renderCode('PF4X81', BarcodeFormat.qrCode))),
        'PF4X81',
      );
    });
    test('decodes a Code 128 serial-number barcode', () {
      expect(
        decodeBarcodeImage(png(renderCode('PF123ABC', BarcodeFormat.code128))),
        'PF123ABC',
      );
    });
    test('decodes a Code 39 client-name barcode', () {
      expect(
        decodeBarcodeImage(png(renderCode('CC-ZRH-042', BarcodeFormat.code39))),
        'CC-ZRH-042',
      );
    });
    test('decodes a Data Matrix label', () {
      expect(
        decodeBarcodeImage(
          png(
            renderCode(
              'CC-BRN-018',
              BarcodeFormat.dataMatrix,
              width: 300,
              height: 300,
            ),
          ),
        ),
        'CC-BRN-018',
      );
    });
    test('decodes a JPEG photo', () {
      final jpeg = Uint8List.fromList(
        img.encodeJpg(
          renderCode('PF-JPEG-1', BarcodeFormat.qrCode),
          quality: 95,
        ),
      );
      expect(decodeBarcodeImage(jpeg), 'PF-JPEG-1');
    });
    test('downscales images larger than maxDecodeEdge', () {
      final large = renderCode(
        'PF-LARGE',
        BarcodeFormat.qrCode,
        width: maxDecodeEdge + 600,
        height: maxDecodeEdge + 600,
      );
      expect(large.width, greaterThan(maxDecodeEdge));
      expect(decodeBarcodeImage(png(large)), 'PF-LARGE');
    });
  });

  group('decodeBarcodeImage – rejected input', () {
    test('rejects random bytes', () {
      expect(
        () => decodeBarcodeImage(Uint8List.fromList([1, 2, 3])),
        throwsA(isA<AppFailure>()),
      );
    });
    test('rejects formats other than PNG/JPEG', () {
      final gif = Uint8List.fromList(
        img.encodeGif(img.Image(width: 8, height: 8)),
      );
      expect(
        () => decodeBarcodeImage(gif),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.message,
            'm',
            contains('PNG or JPEG'),
          ),
        ),
      );
    });
    test('reports a blank image as "no readable code"', () {
      final blank = img.Image(width: 200, height: 200)
        ..clear(img.ColorRgb8(255, 255, 255));
      expect(
        () => decodeBarcodeImage(png(blank)),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.message,
            'm',
            contains('No readable'),
          ),
        ),
      );
    });
    test('rejects a truncated PNG', () {
      final bytes = png(renderCode('PF', BarcodeFormat.qrCode));
      expect(
        () => decodeBarcodeImage(Uint8List.sublistView(bytes, 0, 60)),
        throwsA(isA<AppFailure>()),
      );
    });
  });

  group('limits', () {
    test('pixel and edge limits are sane', () {
      expect(maxDecodePixels, 25000000);
      expect(maxDecodeEdge, lessThan(4000));
    });
  });
}
