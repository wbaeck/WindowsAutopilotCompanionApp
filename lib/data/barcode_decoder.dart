// -----------------------------------------------------------------------------
// File:        lib/data/barcode_decoder.dart
// Module:      Data / Scanning
// Description: Platform independent decoder for QR codes and 1D/2D barcodes in
//              PNG or JPEG images. Used for image import on all platforms and
//              for still captures on Windows. Runs in a background isolate
//              (via `compute`) and never uploads image data.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English, docs,
// |         |            |                                   | format/size guard.
// | 1.2.0   | 2026-10-24 | Wolfgang Bäck                     | Localizable
// |         |            |                                   | failure codes.
// -----------------------------------------------------------------------------

import 'dart:typed_data';

import 'package:image/image.dart' as img;
import 'package:zxing_lib/common.dart';
import 'package:zxing_lib/zxing.dart';

import '../domain/models.dart';

/// Largest accepted image (25 megapixels) to bound memory usage.
const maxDecodePixels = 25000000;

/// Longest edge used for decoding; larger images are downscaled.
const maxDecodeEdge = 2000;

/// Decodes the first QR code or barcode found in [bytes].
///
/// Throws [AppFailure] for unsupported formats, oversized or corrupt images
/// and images without a readable code.
String decodeBarcodeImage(Uint8List bytes) {
  final decoder = img.findDecoderForData(bytes);
  if (decoder is! img.PngDecoder && decoder is! img.JpegDecoder) {
    throw AppFailure.of(MessageCode.imageFormat);
  }
  img.Image? decoded;
  try {
    // Read the header first so huge images are rejected before decoding.
    final info = decoder!.startDecode(bytes);
    if (info == null ||
        info.width <= 0 ||
        info.height <= 0 ||
        info.width * info.height > maxDecodePixels) {
      throw AppFailure.of(MessageCode.imageTooLarge);
    }
    decoded = decoder.decodeFrame(0);
  } on img.ImageException {
    throw AppFailure.of(MessageCode.imageCorrupt);
  }
  if (decoded == null) {
    throw AppFailure.of(MessageCode.imageUnreadable);
  }
  final image = _normalize(decoded);
  // Dense codes (for example the parts of a hardware hash) are sometimes not
  // found at the first try. Retry as a clean generated code, then smaller.
  final attempts = <(img.Image, bool)>[
    (image, false),
    (image, true),
    if (image.width > 800 || image.height > 800) (_fit(image, 800), false),
    if (image.width > 800 || image.height > 800) (_fit(image, 800), true),
  ];
  for (final (candidate, pure) in attempts) {
    final source = RGBLuminanceSource.orig(
      candidate.width,
      candidate.height,
      _luminance(candidate),
    );
    try {
      return MultiFormatReader()
          .decode(
            BinaryBitmap(HybridBinarizer(source)),
            DecodeHint(tryHarder: true, pureBarcode: pure),
          )
          .text;
    } on ReaderException {
      continue;
    }
  }
  throw AppFailure.of(MessageCode.noCodeFound);
}

/// Scales [image] so that its longest edge is [edge].
img.Image _fit(img.Image image, int edge) {
  final landscape = image.width >= image.height;
  return img.copyResize(
    image,
    width: landscape ? edge : null,
    height: landscape ? null : edge,
    interpolation: img.Interpolation.average,
  );
}

/// Applies EXIF orientation and limits the longest edge to [maxDecodeEdge].
img.Image _normalize(img.Image decoded) {
  final oriented = img.bakeOrientation(decoded);
  if (oriented.width <= maxDecodeEdge && oriented.height <= maxDecodeEdge) {
    return oriented;
  }
  final landscape = oriented.width >= oriented.height;
  return img.copyResize(
    oriented,
    width: landscape ? maxDecodeEdge : null,
    height: landscape ? null : maxDecodeEdge,
  );
}

/// Converts [image] to one 8-bit luminance value per pixel.
Uint8List _luminance(img.Image image) {
  final pixels = Uint8List(image.width * image.height);
  var index = 0;
  for (final pixel in image) {
    pixels[index++] = RGBLuminanceSource.getLuminance(
      pixel.r.toInt(),
      pixel.g.toInt(),
      pixel.b.toInt(),
    );
  }
  return pixels;
}
