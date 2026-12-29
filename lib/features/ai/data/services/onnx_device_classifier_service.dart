import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:onnxruntime/onnxruntime.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import '../../../../core/utils/vendor_name.dart';
import '../../../network_scan/domain/entities/host_scan_result.dart';
import '../../domain/services/device_classifier.dart';
import '../stores/device_label_override_store.dart';

/// Parameters for running the ONNX batch inference in an isolate.
class _IsolateInferenceParams {
  const _IsolateInferenceParams({
    required this.modelPath,
    required this.hosts,
    required this.features,
  });
  final String modelPath;
  final List<HostScanResult> hosts;
  final List<Float32List> features;
}

/// Runs the device classifier ONNX model on-device.
///
/// Loaded once as a lazy singleton and reused for all classifications.
@lazySingleton
class OnnxDeviceClassifierService {
  OnnxDeviceClassifierService(this._overrideStore);

  final DeviceLabelOverrideStore _overrideStore;
  OrtSession? _session;
  String? _modelPath;
  bool _initFailed = false;
  Completer<void>? _initCompleter;

  /// Classify a single host.
  ///
  /// If the user has set a manual label for this MAC address, that label is
  /// returned immediately with confidence 1.0 — skipping model inference.
  Future<DeviceClassification?> classify(HostScanResult host) async {
    final override = await _overrideFor(host);
    if (override != null) {
      return DeviceClassification(deviceType: override, confidence: 1.0);
    }
    final features = DeviceFeatureExtractor.extractFeatures(host);
    // Nothing known about the device: a guess would only be the model's bias.
    if (_isBlank(features)) return null;
    return _classifyFeatures(features, host);
  }

  static bool _isBlank(Float32List features) => features.every((v) => v == 0);

  Future<String?> _overrideFor(HostScanResult host) async {
    final id = host.identity;
    return id == null ? null : _overrideStore.get(id);
  }

  /// Classify a batch of hosts in a background isolate.
  ///
  /// Each host is classified with the ONNX model. If the model is unavailable
  /// or confidence is below [_confidenceThreshold], falls back to a
  /// vendor-name heuristic so callers always get a best-effort label.
  Future<List<DeviceClassification?>> classifyBatch(
    List<HostScanResult> hosts,
  ) async {
    if (hosts.isEmpty) return [];

    // Ensure session is initialized to get the model path
    await _ensureSession();

    final overrides = <String, String?>{};
    for (final host in hosts) {
      if (host.identity case final id?) {
        overrides[id] = await _overrideFor(host);
      }
    }

    if (_modelPath == null) {
      // Fallback if model failed to load
      return hosts.map((h) {
        final override = overrides[h.identity];
        if (override != null) {
          return DeviceClassification(deviceType: override, confidence: 1.0);
        }
        return _vendorHeuristic(h);
      }).toList();
    }

    // Run feature extraction and ONNX inference in a single background isolate.
    // Copy the model path into a local so the closure does not capture `this`
    // (which holds the non-sendable OrtSession native handle).
    final modelPath = _modelPath!;
    final batchResults = await Isolate.run(() {
      final features =
          hosts.map(DeviceFeatureExtractor.extractFeatures).toList();
      return _runBatchInferenceInIsolate(
        _IsolateInferenceParams(
          modelPath: modelPath,
          hosts: hosts,
          features: features,
        ),
      );
    });

    final results = <DeviceClassification?>[];
    for (var i = 0; i < hosts.length; i++) {
      final override = overrides[hosts[i].identity];
      if (override != null) {
        results.add(
          DeviceClassification(deviceType: override, confidence: 1.0),
        );
      } else {
        results.add(batchResults[i]);
      }
    }
    return results;
  }

  static List<DeviceClassification?> _runBatchInferenceInIsolate(
    _IsolateInferenceParams params,
  ) {
    OrtEnv.instance.init();
    OrtSession? session;
    OrtSessionOptions? sessionOptions;

    try {
      sessionOptions = OrtSessionOptions();
      session = OrtSession.fromFile(File(params.modelPath), sessionOptions);
    } catch (_) {
      // Failed to load model in isolate, fallback to heuristic for all
      return params.hosts.map((h) => _vendorHeuristic(h)).toList();
    }

    final results = <DeviceClassification?>[];

    try {
      for (var i = 0; i < params.hosts.length; i++) {
        final host = params.hosts[i];
        final features = params.features[i];
        if (_isBlank(features)) {
          results.add(null);
          continue;
        }

        final inputOrt = OrtValueTensor.createTensorWithDataList(features, [
          1,
          DeviceFeatureExtractor.featureDim,
        ]);
        final runOptions = OrtRunOptions();
        try {
          final outputs = session.run(runOptions, {'features': inputOrt});
          try {
            if (outputs.isEmpty || outputs.first == null) {
              results.add(_vendorHeuristic(host));
              continue;
            }

            final raw = outputs.first!.value;
            List<double> logits;

            if (raw is List<List<double>> && raw.isNotEmpty) {
              logits = raw.first;
            } else if (raw is List) {
              logits = raw.map((e) => e is num ? e.toDouble() : 0.0).toList();
            } else {
              results.add(_vendorHeuristic(host));
              continue;
            }

            if (logits.isEmpty) {
              results.add(_vendorHeuristic(host));
              continue;
            }

            final result = DeviceFeatureExtractor.decodeOutput(logits);
            if (result.confidence >= _confidenceThreshold) {
              results.add(result);
            } else {
              results.add(_vendorHeuristic(host) ?? result);
            }
          } finally {
            for (final tensor in outputs) {
              tensor?.release();
            }
          }
        } catch (_) {
          results.add(_vendorHeuristic(host));
        } finally {
          inputOrt.release();
          runOptions.release();
        }
      }
    } finally {
      session.release();
      sessionOptions.release();
      // We don't release OrtEnv in the isolate as it could be tricky,
      // but the isolate will die anyway.
    }

    return results;
  }

  /// Confidence below this threshold triggers the vendor heuristic fallback.
  static const double _confidenceThreshold = 0.50;

  /// Classifies a pre-extracted feature vector, falling back to a vendor
  /// heuristic when the model is unavailable or under-confident.
  Future<DeviceClassification?> _classifyFeatures(
    Float32List features,
    HostScanResult host,
  ) async {
    final session = await _ensureSession();
    if (session != null) {
      final inputOrt = OrtValueTensor.createTensorWithDataList(features, [
        1,
        DeviceFeatureExtractor.featureDim,
      ]);
      final runOptions = OrtRunOptions();
      try {
        final outputs = session.run(runOptions, {'features': inputOrt});
        try {
          if (outputs.isEmpty) return _vendorHeuristic(host);

          final outputTensor = outputs.first;
          if (outputTensor == null) return _vendorHeuristic(host);

          final raw = outputTensor.value;
          final List<double> logits;

          if (raw is List<List<double>> && raw.isNotEmpty) {
            logits = raw.first;
          } else if (raw is List) {
            // ONNX plugin'i bazen int dönebilir; non-num eleman varsa
            // 0.0 ile doldur — outer fallback yine vendor heuristic'i sağlıyor.
            logits = raw.map((e) => e is num ? e.toDouble() : 0.0).toList();
          } else {
            return _vendorHeuristic(host);
          }

          if (logits.isEmpty) return _vendorHeuristic(host);

          final result = DeviceFeatureExtractor.decodeOutput(logits);
          if (result.confidence >= _confidenceThreshold) return result;
          return _vendorHeuristic(host) ?? result;
        } finally {
          for (final tensor in outputs) {
            tensor?.release();
          }
        }
      } catch (_) {
        return _vendorHeuristic(host);
      } finally {
        inputOrt.release();
        runOptions.release();
      }
    }
    return _vendorHeuristic(host);
  }

  /// OUI/vendor-name heuristic fallback returning a best-effort device type.
  static DeviceClassification? _vendorHeuristic(HostScanResult host) {
    final v = VendorName.known(host.vendor).toLowerCase();
    final h = host.hostName.toLowerCase();

    if (_matches(v, h, ['apple', 'iphone', 'ipad'])) {
      return const DeviceClassification(
        deviceType: 'Mobile Device',
        confidence: 0.6,
      );
    }
    if (_matches(v, h, ['samsung', 'huawei', 'xiaomi', 'oppo', 'oneplus'])) {
      return const DeviceClassification(
        deviceType: 'Mobile Device',
        confidence: 0.6,
      );
    }
    if (_matches(v, h, [
      'cisco',
      'netgear',
      'tp-link',
      'tplink',
      'asus',
      'dlink',
      'linksys',
      'ubiquiti',
      'mikrotik',
    ])) {
      return const DeviceClassification(
        deviceType: 'Router/Gateway',
        confidence: 0.65,
      );
    }
    if (_matches(v, h, [
      'hp ',
      'hewlett',
      'canon',
      'epson',
      'brother',
      'lexmark',
      'xerox',
      'ricoh',
    ])) {
      return const DeviceClassification(
        deviceType: 'Printer',
        confidence: 0.65,
      );
    }
    if (_matches(v, h, [
      'synology',
      'qnap',
      'drobo',
      'western digital',
      'wd ',
      'seagate',
      'nas',
    ])) {
      return const DeviceClassification(
        deviceType: 'NAS/Storage',
        confidence: 0.65,
      );
    }
    if (_matches(v, h, [
      'sony',
      'lg ',
      'samsung',
      'philips',
      'panasonic',
      'tv',
      'bravia',
      'vizio',
    ])) {
      if (h.contains('tv') ||
          v.contains('tv') ||
          h.contains('bravia') ||
          h.contains('vizio')) {
        return const DeviceClassification(
          deviceType: 'Smart TV',
          confidence: 0.6,
        );
      }
    }
    if (_matches(v, h, [
      'hikvision',
      'dahua',
      'axis',
      'camera',
      'cam-',
      'ipcam',
    ])) {
      return const DeviceClassification(
        deviceType: 'IP Camera',
        confidence: 0.65,
      );
    }
    if (_matches(v, h, ['amazon', 'echo', 'google', 'sonos', 'speaker'])) {
      return const DeviceClassification(
        deviceType: 'Smart Speaker',
        confidence: 0.6,
      );
    }
    if (_matches(v, h, [
      'raspberry',
      'arduino',
      'esp32',
      'esp8266',
      'sensor',
      'iot',
    ])) {
      return const DeviceClassification(
        deviceType: 'IoT Sensor',
        confidence: 0.55,
      );
    }
    if (_matches(v, h, [
      'dell',
      'lenovo',
      'acer',
      'asus',
      'msi',
      'laptop',
      'desktop',
      'pc',
    ])) {
      return const DeviceClassification(
        deviceType: 'Desktop',
        confidence: 0.55,
      );
    }
    if (_matches(v, h, ['nintendo', 'playstation', 'xbox', 'valve', 'steam'])) {
      return const DeviceClassification(
        deviceType: 'Game Console',
        confidence: 0.65,
      );
    }
    return null;
  }

  static bool _matches(String vendor, String hostname, List<String> keywords) {
    return keywords.any((k) => vendor.contains(k) || hostname.contains(k));
  }

  Future<OrtSession?> _ensureSession() async {
    if (_session != null) return _session;
    if (_initFailed) return null;

    if (_initCompleter != null) {
      await _initCompleter!.future;
      return _session;
    }

    _initCompleter = Completer<void>();
    try {
      OrtEnv.instance.init();

      // Copy asset to a temp file since OrtSession needs a file path.
      final modelBytes = await rootBundle.load(
        'assets/models/device_classifier.onnx',
      );
      final tempDir = await getTemporaryDirectory();
      final modelFile = File(p.join(tempDir.path, 'device_classifier.onnx'));

      _modelPath = modelFile.path;

      // Check if file already exists to avoid redundant writes
      if (!await modelFile.exists()) {
        await modelFile.writeAsBytes(
          modelBytes.buffer.asUint8List(),
          flush: true,
        );
      }

      final sessionOptions = OrtSessionOptions();
      _session = OrtSession.fromFile(modelFile, sessionOptions);
      sessionOptions.release();
      _initCompleter!.complete();
      return _session;
    } catch (_) {
      _initFailed = true;
      _initCompleter!.complete();
      return null;
    } finally {
      _initCompleter = null;
    }
  }

  @disposeMethod
  void dispose() {
    _session?.release();
    _session = null;
  }
}
