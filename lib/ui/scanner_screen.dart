// -----------------------------------------------------------------------------
// File:        lib/ui/scanner_screen.dart
// Module:      UI / Scanning
// Description: Scanner page for QR codes and barcodes (serial number, device
//              name label, encoded text). Input sources:
//              * Android/iOS: live camera via mobile_scanner (on-device ML).
//              * Windows: camera preview with an explicit still capture.
//              * All platforms: PNG/JPEG import and keyboard wedge / manual
//                text entry (USB or Bluetooth scanners).
//              The camera only starts after the user taps "Start camera".
//              Pops the page with the decoded text; never acts on it itself.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English UI, docs,
// |         |            |                                   | temp file cleanup.
// | 1.2.0   | 2026-10-24 | Wolfgang Bäck                     | Localized texts;
// |         |            |                                   | errors keep their
// |         |            |                                   | [MessageCode].
// | 1.3.0   | 2026-11-30 | Wolfgang Bäck                     | Camera start and
// |         |            |                                   | image picker keep
// |         |            |                                   | the app lock quiet.
// | 1.4.0   | 2026-12-01 | Wolfgang Bäck                     | Hardware hash
// |         |            |                                   | mode: collects
// |         |            |                                   | QR code series,
// |         |            |                                   | CSV import.
// | 1.5.0   | 2026-12-01 | Wolfgang Bäck                     | Rotating QR series:
// |         |            |                                   | part overview,
// |         |            |                                   | cycle hint, start
// |         |            |                                   | over, haptics,
// |         |            |                                   | automatic capture
// |         |            |                                   | on Windows.
// | 1.5.1   | 2026-12-01 | Wolfgang Bäck                     | The script shows
// |         |            |                                   | a code for 1 second
// |         |            |                                   | by default: hint and
// |         |            |                                   | capture rate.
// | 1.6.0   | 2026-12-01 | Wolfgang Bäck                     | Part overview as
// |         |            |                                   | green (scanned) and
// |         |            |                                   | red (missing) numbers,
// |         |            |                                   | last part outlined.
// -----------------------------------------------------------------------------

import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../data/barcode_decoder.dart';
import '../domain/hardware_hash.dart';
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'app_lock_gate.dart';
import 'theme.dart';

/// Part overview colors (white text on both reaches contrast 4.5:1 or more).
const partScannedColor = Color(0xFF2E7D32);
const partMissingColor = Color(0xFFC62828);

/// Maximum accepted image import size.
const maxImportBytes = 20 * 1024 * 1024;

/// Returns an error text if [raw] cannot be returned as scan result.
String? validateScanText(String raw) => scanTextIssue(raw)?.english;

/// Code-based variant of [validateScanText] for localized UI.
MessageCode? scanTextIssue(String raw) {
  final text = raw.trim();
  if (text.isEmpty) return MessageCode.scanEmpty;
  if (text.length > ScanPayload.maxLength) return MessageCode.scanTooLarge;
  return null;
}

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key, this.title, this.collector});

  /// Page title; defaults to the localized "Scan code".
  final String? title;

  /// Hardware hash mode: scanned codes are the parts of a hardware hash. The
  /// page stays open until [HardwareHashCollector] is complete and then pops
  /// the [HardwareHashRecord] instead of a text.
  final HardwareHashCollector? collector;

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final _manual = TextEditingController();
  MobileScannerController? _mobile;
  CameraController? _windows;
  bool _cameraEnabled = false;
  bool _busy = false;
  bool _done = false;
  AppFailure? _error;

  bool get _isWindows => !kIsWeb && Platform.isWindows;

  @override
  void dispose() {
    unawaited(_stopCamera());
    _manual.dispose();
    super.dispose();
  }

  /// Starts the platform camera after an explicit user action.
  Future<void> _startCamera() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      // The camera permission prompt must not lock the app.
      await keepAppUnlocked(context, () async {
        if (_isWindows) {
          final cameras = await availableCameras();
          if (cameras.isEmpty) {
            throw AppFailure.of(MessageCode.cameraNotFound);
          }
          final controller = CameraController(
            cameras.first,
            ResolutionPreset.high,
            enableAudio: false,
          );
          await controller.initialize();
          _windows = controller;
        } else {
          _mobile = MobileScannerController(
            detectionSpeed: DetectionSpeed.noDuplicates,
          );
        }
      });
      if (mounted) setState(() => _cameraEnabled = true);
      // The codes of a hardware hash change every few seconds, so Windows
      // takes pictures on its own until the series is complete.
      if (_isWindows && widget.collector != null && _windows != null) {
        unawaited(_autoCaptureLoop());
      }
    } on CameraException catch (error) {
      await _stopCamera();
      if (mounted) {
        setState(
          () => _error = AppFailure.of(MessageCode.cameraUnavailable, [
            error.code,
          ]),
        );
      }
    } on MobileScannerException catch (error) {
      await _stopCamera();
      if (mounted) {
        setState(
          () => _error = AppFailure.of(MessageCode.cameraUnavailable, [
            error.errorCode.name,
          ]),
        );
      }
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _stopCamera() async {
    final windows = _windows;
    final mobile = _mobile;
    _windows = null;
    _mobile = null;
    _cameraEnabled = false;
    await windows?.dispose();
    await mobile?.dispose();
  }

  /// Validates [raw] and closes the page with it (only once).
  void _finish(String raw) {
    if (_done || !mounted) return;
    final collector = widget.collector;
    if (collector != null) {
      _collect(collector, raw);
      return;
    }
    final problem = scanTextIssue(raw);
    if (problem != null) {
      setState(() => _error = AppFailure.of(problem));
      return;
    }
    _done = true;
    Navigator.pop(context, raw.trim());
  }

  /// Hardware hash mode: adds [raw] to [collector] and closes the page with
  /// the record as soon as all parts are there.
  void _collect(HardwareHashCollector collector, String raw) {
    try {
      final added = collector.add(raw);
      setState(() => _error = null);
      if (collector.isComplete) {
        _done = true;
        unawaited(HapticFeedback.mediumImpact());
        unawaited(_stopCamera());
        Navigator.pop(context, collector.record);
      } else if (added) {
        unawaited(HapticFeedback.selectionClick());
      }
    } on AppFailure catch (error) {
      setState(() => _error = error);
    }
  }

  /// Hardware hash mode: reads a CSV or text file of Get-WindowsAutopilotInfo.
  Future<void> _importCsv() async {
    final typeLabel = AppLocalizations.of(context).hashCsvTypeLabel;
    final lock = AppLockScope.read(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _stopCamera();
      Future<XFile?> pick() => openFile(
        acceptedTypeGroups: [
          XTypeGroup(
            label: typeLabel,
            extensions: const ['csv', 'txt'],
            uniformTypeIdentifiers: const [
              'public.comma-separated-values-text',
              'public.plain-text',
            ],
          ),
        ],
      );
      final file = await (lock == null ? pick() : lock.keepUnlocked(pick));
      if (file != null) {
        if (await file.length() > HardwareHashRecord.maxHashLength * 2) {
          throw AppFailure.of(MessageCode.hashFormatInvalid);
        }
        _finish(await file.readAsString());
      }
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    } on FileSystemException {
      if (mounted) {
        setState(() => _error = AppFailure.of(MessageCode.imageFileUnopenable));
      }
    } on PlatformException catch (error) {
      if (mounted) {
        setState(
          () => _error = AppFailure.of(MessageCode.imageSelectionUnavailable, [
            error.code,
          ]),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<String> _readFile(XFile file) async {
    if (await file.length() > maxImportBytes) {
      throw AppFailure.of(MessageCode.imageFileTooLarge);
    }
    // Decoding runs in a background isolate to keep the UI responsive.
    return compute(decodeBarcodeImage, await file.readAsBytes());
  }

  Future<void> _importImage() async {
    final typeLabel = AppLocalizations.of(context).imageTypeLabel;
    final lock = AppLockScope.read(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _stopCamera();
      Future<XFile?> pick() => openFile(
        acceptedTypeGroups: [
          XTypeGroup(
            label: typeLabel,
            extensions: const ['png', 'jpg', 'jpeg'],
            uniformTypeIdentifiers: const ['public.png', 'public.jpeg'],
          ),
        ],
      );
      // The picker may move the app to the background; that must not lock it.
      final file = await (lock == null ? pick() : lock.keepUnlocked(pick));
      if (file != null) _finish(await _readFile(file));
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    } on FileSystemException {
      if (mounted) {
        setState(() => _error = AppFailure.of(MessageCode.imageFileUnopenable));
      }
    } on PlatformException catch (error) {
      if (mounted) {
        setState(
          () => _error = AppFailure.of(MessageCode.imageSelectionUnavailable, [
            error.code,
          ]),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Windows, hardware hash mode: takes a picture about every second, reads it
  /// and feeds the codes to the collector, until the series is complete or the
  /// camera is stopped. Pictures without a readable code are ignored.
  Future<void> _autoCaptureLoop() async {
    while (mounted && !_done && _cameraEnabled && _windows != null) {
      if (!_busy) await _autoCaptureOnce();
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
  }

  Future<void> _autoCaptureOnce() async {
    final camera = _windows;
    final collector = widget.collector;
    if (camera == null || collector == null) return;
    File? temporary;
    String? text;
    try {
      final photo = await camera.takePicture();
      temporary = File(photo.path);
      text = await _readFile(photo);
    } on AppFailure catch (error) {
      // No code in this picture is normal while the codes change.
      if (error.code != MessageCode.noCodeFound && mounted) {
        setState(() => _error = error);
      }
    } on CameraException {
      // The next round tries again.
    } on FileSystemException {
      // The picture could not be read; the next round tries again.
    } finally {
      if (temporary != null) {
        try {
          if (await temporary.exists()) await temporary.delete();
        } on FileSystemException {
          // Cleaned up with the cache; the next pictures are not affected.
        }
      }
    }
    if (text != null && mounted && !_done) _collect(collector, text);
  }

  /// Windows only: takes a still picture, decodes it and deletes the file.
  Future<void> _captureWindows() async {
    final camera = _windows;
    if (camera == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    File? temporary;
    String? result;
    var cleaned = true;
    try {
      final photo = await camera.takePicture();
      temporary = File(photo.path);
      result = await _readFile(photo);
    } on CameraException catch (error) {
      if (mounted) {
        setState(
          () => _error = AppFailure.of(MessageCode.captureFailed, [error.code]),
        );
      }
    } on AppFailure catch (error) {
      if (mounted) setState(() => _error = error);
    } on FileSystemException {
      cleaned = false;
      if (mounted) {
        setState(
          () => _error = AppFailure.of(MessageCode.captureProcessFailed),
        );
      }
    } finally {
      if (temporary != null && await temporary.exists()) {
        try {
          await temporary.delete();
        } on FileSystemException {
          cleaned = false;
          if (mounted) {
            setState(
              () => _error = AppFailure.of(MessageCode.captureDeleteFailed),
            );
          }
        }
      }
      if (mounted) setState(() => _busy = false);
    }
    // Only return a result once the captured photo is gone from disk.
    if (result != null && cleaned) _finish(result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final collector = widget.collector;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title ??
              (collector == null ? l10n.scanCodeTitle : l10n.hashScanTitle),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Notice(
                  collector == null ? l10n.scanNotice : l10n.hashScanNotice,
                ),
                if (collector != null) ...[
                  const SizedBox(height: 16),
                  _progress(l10n, collector),
                ],
                const SizedBox(height: 20),
                _preview(l10n),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    if (!_cameraEnabled)
                      FilledButton.icon(
                        onPressed: _busy ? null : _startCamera,
                        icon: const Icon(Icons.photo_camera_outlined),
                        label: Text(l10n.startCamera),
                      ),
                    if (_cameraEnabled && _isWindows && collector == null)
                      FilledButton.icon(
                        onPressed: _busy ? null : _captureWindows,
                        icon: const Icon(Icons.camera_alt_rounded),
                        label: Text(l10n.captureDecode),
                      ),
                    if (_cameraEnabled)
                      OutlinedButton.icon(
                        onPressed: _busy
                            ? null
                            : () async {
                                await _stopCamera();
                                if (mounted) setState(() {});
                              },
                        icon: const Icon(Icons.videocam_off_outlined),
                        label: Text(l10n.stopCamera),
                      ),
                    OutlinedButton.icon(
                      onPressed: _busy ? null : _importImage,
                      icon: const Icon(Icons.image_outlined),
                      label: Text(l10n.importImage),
                    ),
                    if (collector != null)
                      OutlinedButton.icon(
                        onPressed: _busy ? null : _importCsv,
                        icon: const Icon(Icons.description_outlined),
                        label: Text(l10n.hashImportCsv),
                      ),
                    if (collector != null && collector.received > 0)
                      OutlinedButton.icon(
                        onPressed: _busy
                            ? null
                            : () => setState(() {
                                collector.reset();
                                _error = null;
                              }),
                        icon: const Icon(Icons.restart_alt_rounded),
                        label: Text(l10n.hashStartOver),
                      ),
                  ],
                ),
                if (_error != null) ...[
                  const SizedBox(height: 16),
                  Notice(l10n.failure(_error!), error: true),
                ],
                const Divider(height: 48),
                Text(
                  collector == null ? l10n.manualTitle : l10n.hashManualLabel,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  collector == null ? l10n.manualHint : l10n.hashManualHint,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _manual,
                  autofocus: false,
                  maxLines: collector == null ? 3 : 6,
                  minLines: collector == null ? 1 : 3,
                  textInputAction: collector == null
                      ? TextInputAction.done
                      : TextInputAction.newline,
                  decoration: InputDecoration(
                    labelText: collector == null
                        ? l10n.codeContentLabel
                        : l10n.hashManualLabel,
                    hintText: collector == null ? l10n.codeContentHint : null,
                    prefixIcon: const Icon(Icons.keyboard_outlined),
                  ),
                  onSubmitted: collector == null ? _finish : null,
                ),
                const SizedBox(height: 12),
                FilledButton.tonalIcon(
                  onPressed: _busy ? null : () => _finish(_manual.text),
                  icon: const Icon(Icons.check_rounded),
                  label: Text(l10n.useText),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Hardware hash mode: which parts of the series were scanned (green) and
  /// which are still missing (red), and how long one round of the codes takes.
  Widget _progress(AppLocalizations l10n, HardwareHashCollector collector) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final total = collector.total;
    final missing = collector.missing;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              collector.fraction == null
                  ? l10n.hashWaitingFirst
                  : l10n.hashProgress(collector.received, total),
              style: text.titleSmall,
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(value: collector.fraction ?? 0),
            if (total > 1) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (var i = 1; i <= total; i++)
                    _partTile(i, collector, scheme, text),
                ],
              ),
              if (missing.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  l10n.hashMissingParts(missing.join(', ')),
                  style: text.bodySmall,
                ),
              ],
              const SizedBox(height: 8),
              Text(l10n.hashCycleHint(total, total), style: text.bodySmall),
            ],
            if (_cameraEnabled && _isWindows) ...[
              const SizedBox(height: 8),
              Text(l10n.hashAutoScan, style: text.bodySmall),
            ],
          ],
        ),
      ),
    );
  }

  /// One number of the part overview: green once scanned, red while missing;
  /// the part that was scanned last has an outline.
  Widget _partTile(
    int index,
    HardwareHashCollector collector,
    ColorScheme scheme,
    TextTheme text,
  ) {
    final done = collector.has(index);
    return Semantics(
      label: '$index',
      child: Container(
        key: ValueKey('part-$index-${done ? 'ok' : 'missing'}'),
        width: 32,
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: done ? partScannedColor : partMissingColor,
          border: collector.lastIndex == index
              ? Border.all(color: scheme.onSurface, width: 2)
              : null,
        ),
        child: Text(
          '$index',
          style: text.labelMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _preview(AppLocalizations l10n) => Semantics(
    label: _cameraEnabled ? l10n.cameraPreview : l10n.cameraOff,
    child: Container(
      height: 300,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF141B30),
        borderRadius: BorderRadius.circular(24),
      ),
      child: !_cameraEnabled
          ? const Center(
              child: Icon(
                Icons.qr_code_scanner_rounded,
                size: 100,
                color: Color(0xFFB8C5FF),
              ),
            )
          : _windows != null
          ? CameraPreview(_windows!)
          : MobileScanner(
              controller: _mobile,
              onDetect: (capture) {
                for (final code in capture.barcodes) {
                  final value = code.rawValue;
                  if (value != null && value.trim().isNotEmpty) {
                    _finish(value);
                    return;
                  }
                }
              },
            ),
    ),
  );
}
