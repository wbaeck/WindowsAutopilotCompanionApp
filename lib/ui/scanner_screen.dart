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
// | 1.0.0   | 2026-10-20 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | English UI, docs,
// |         |            |                                   | temp file cleanup.
// | 1.2.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Localized texts;
// |         |            |                                   | errors keep their
// |         |            |                                   | [MessageCode].
// | 1.3.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Camera start and
// |         |            |                                   | image picker keep
// |         |            |                                   | the app lock quiet.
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
import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../l10n/localized_messages.dart';
import 'app_lock_gate.dart';
import 'theme.dart';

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
  const ScannerScreen({super.key, this.title});

  /// Page title; defaults to the localized "Scan code".
  final String? title;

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
    final problem = scanTextIssue(raw);
    if (problem != null) {
      setState(() => _error = AppFailure.of(problem));
      return;
    }
    _done = true;
    Navigator.pop(context, raw.trim());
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
    return Scaffold(
      appBar: AppBar(title: Text(widget.title ?? l10n.scanCodeTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Notice(l10n.scanNotice),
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
                    if (_cameraEnabled && _isWindows)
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
                  ],
                ),
                if (_error != null) ...[
                  const SizedBox(height: 16),
                  Notice(l10n.failure(_error!), error: true),
                ],
                const Divider(height: 48),
                Text(
                  l10n.manualTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.manualHint,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _manual,
                  autofocus: false,
                  maxLines: 3,
                  minLines: 1,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    labelText: l10n.codeContentLabel,
                    hintText: l10n.codeContentHint,
                    prefixIcon: const Icon(Icons.keyboard_outlined),
                  ),
                  onSubmitted: _finish,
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
