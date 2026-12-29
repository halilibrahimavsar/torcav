import 'dart:async';

import 'package:flutter/material.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/port_scan_event.dart';
import '../../domain/entities/service_fingerprint.dart';
import '../../domain/usecases/port_scan_usecase.dart';

enum _PortScanState { idle, scanning, done }

enum _PortScanMode { common, all, custom }

/// Advanced, reactive port-scan panel shared by the LAN device card and the
/// network topology node inspector.
///
/// Drives [PortScanUseCase] directly (no bloc), streaming live progress and
/// banner-grabbed [ServiceFingerprint]s. Supports common / all / custom-range
/// scan modes.
class PortScanPanel extends StatefulWidget {
  const PortScanPanel({
    super.key,
    required this.ip,
    this.initialServices = const [],
    this.onScanned,
  });

  /// Called when a scan of the usual ports (or all of them) has finished,
  /// with what answered. A hand-picked range does not count: finding nothing
  /// in ports 1–2 says nothing about the device.
  final ValueChanged<List<ServiceFingerprint>>? onScanned;

  /// Target host IP to probe.
  final String ip;

  /// Services already discovered (e.g. during the LAN sweep) used to
  /// pre-populate the panel.
  final List<ServiceFingerprint> initialServices;

  @override
  State<PortScanPanel> createState() => _PortScanPanelState();
}

class _PortScanPanelState extends State<PortScanPanel> {
  _PortScanState _portScanState = _PortScanState.idle;
  final List<ServiceFingerprint> _scannedServices = [];
  StreamSubscription<PortScanEvent>? _scanSub;
  int _scannedPortCount = 0;
  int _totalPortsToScan = 25; // Default for target ports
  int? _currentPortScanning;

  late final TextEditingController _startPortController;
  late final TextEditingController _endPortController;
  _PortScanMode _scanMode = _PortScanMode.common;

  @override
  void initState() {
    super.initState();
    _startPortController = TextEditingController(text: '1');
    _endPortController = TextEditingController(text: '1024');
    _scannedServices.addAll(widget.initialServices);
    if (_scannedServices.isNotEmpty) {
      _portScanState = _PortScanState.done;
    }
  }

  @override
  void dispose() {
    _scanSub?.cancel();
    _startPortController.dispose();
    _endPortController.dispose();
    super.dispose();
  }

  /// Devam eden port taramasını durdurur — özellikle 65535 portluk "tümü"
  /// modunda kullanıcının aramayı iptal edebilmesi için.
  void _stopPortScan() {
    _scanSub?.cancel();
    _scanSub = null;
    if (!mounted) return;
    setState(() {
      _portScanState = _PortScanState.done;
      _currentPortScanning = null;
    });
  }

  void _startPortScan() {
    if (_portScanState == _PortScanState.scanning) return;

    List<int>? customPorts;
    int expectedTotal = 25; // Default for target ports

    switch (_scanMode) {
      case _PortScanMode.common:
        customPorts = null;
        expectedTotal = 25; // Matches the PortScanDataSource default count
        break;
      case _PortScanMode.all:
        customPorts = List.generate(65535, (i) => i + 1);
        expectedTotal = 65535;
        break;
      case _PortScanMode.custom:
        final start = int.tryParse(_startPortController.text) ?? 1;
        final end = int.tryParse(_endPortController.text) ?? 1024;
        if (start > 0 && end >= start && end <= 65535) {
          customPorts = List.generate(end - start + 1, (i) => start + i);
          expectedTotal = customPorts.length;
        } else {
          return;
        }
        break;
    }

    setState(() {
      _portScanState = _PortScanState.scanning;
      _scannedPortCount = 0;
      _totalPortsToScan = expectedTotal;
    });

    final useCase = getIt<PortScanUseCase>();
    _scanSub = useCase
        .callReactive(widget.ip, ports: customPorts)
        .listen(
          (event) {
            if (!mounted) return;
            setState(() {
              _scannedPortCount = event.scannedCount;
              _totalPortsToScan = event.totalCount;
              _currentPortScanning = event.currentPort;

              if (event.discovery != null) {
                final service = event.discovery!;
                if (!_scannedServices.any((s) => s.port == service.port)) {
                  _scannedServices.add(service);
                }
              }
            });
          },
          onDone: () {
            if (!mounted) return;
            setState(() {
              _portScanState = _PortScanState.done;
              _scannedPortCount = _totalPortsToScan;
              _currentPortScanning = null;
            });
            if (_scanMode != _PortScanMode.custom) {
              widget.onScanned?.call(List.unmodifiable(_scannedServices));
            }
          },
          onError: (_) {
            if (!mounted) return;
            setState(() {
              _portScanState = _PortScanState.done;
              _currentPortScanning = null;
            });
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    return _PortScanSection(
      services: _scannedServices,
      scanState: _portScanState,
      scannedPortCount: _scannedPortCount,
      totalPortsToScan: _totalPortsToScan,
      currentPort: _currentPortScanning,
      onScanRequested: _startPortScan,
      onStopRequested: _stopPortScan,
      scanMode: _scanMode,
      onModeChanged: (mode) => setState(() => _scanMode = mode),
      startPortController: _startPortController,
      endPortController: _endPortController,
    );
  }
}

// ── Port Scan Section ──────────────────────────────────────────────

class _PortScanSection extends StatelessWidget {
  final List<ServiceFingerprint> services;
  final _PortScanState scanState;
  final int scannedPortCount;
  final int totalPortsToScan;
  final int? currentPort;
  final VoidCallback onScanRequested;
  final VoidCallback onStopRequested;
  final _PortScanMode scanMode;
  final ValueChanged<_PortScanMode> onModeChanged;
  final TextEditingController startPortController;
  final TextEditingController endPortController;

  const _PortScanSection({
    required this.services,
    required this.scanState,
    required this.scannedPortCount,
    required this.totalPortsToScan,
    this.currentPort,
    required this.onScanRequested,
    required this.onStopRequested,
    required this.scanMode,
    required this.onModeChanged,
    required this.startPortController,
    required this.endPortController,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final quiet = context.type.bodySmall.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final scanning = scanState == _PortScanState.scanning;
    final port = currentPort;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final (mode, label) in [
              (_PortScanMode.common, l10n.portScanCommonPorts),
              (_PortScanMode.all, l10n.portScanAllPorts),
              (_PortScanMode.custom, l10n.portScanCustomRange),
            ])
              ChoiceChip(
                label: Text(label),
                selected: scanMode == mode,
                onSelected: scanning ? null : (_) => onModeChanged(mode),
              ),
          ],
        ),
        if (scanMode == _PortScanMode.all && !scanning) ...[
          const SizedBox(height: 8),
          Text(l10n.portScanFullScanWarning, style: quiet),
        ],
        if (scanMode == _PortScanMode.custom && !scanning) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _PortField(
                  controller: startPortController,
                  label: l10n.portScanStartPort,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _PortField(
                  controller: endPortController,
                  label: l10n.portScanEndPort,
                ),
              ),
            ],
          ),
          ListenableBuilder(
            listenable: Listenable.merge([
              startPortController,
              endPortController,
            ]),
            builder: (context, _) {
              final start = int.tryParse(startPortController.text) ?? 1;
              final end = int.tryParse(endPortController.text) ?? 1024;
              if (end - start <= 1000) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(l10n.portScanTooManyPorts, style: quiet),
              );
            },
          ),
        ],
        const SizedBox(height: 12),
        if (scanning) ...[
          Text(
            port != null
                ? l10n.portScanProbing(port)
                : services.isEmpty
                ? l10n.portScanSearching
                : l10n.portScanFoundCount(services.length),
            style: quiet,
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value:
                totalPortsToScan > 0 ? scannedPortCount / totalPortsToScan : 0,
          ),
          const SizedBox(height: 12),
        ] else if (scanState == _PortScanState.done && services.isEmpty) ...[
          Text(l10n.noOpenPortsFound, style: context.type.section),
          const SizedBox(height: 12),
        ],
        if (services.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final s in services) _ServiceChip(service: s)],
          ),
          const SizedBox(height: 12),
        ],
        OutlinedButton(
          key: const ValueKey('port-scan'),
          onPressed: scanning ? onStopRequested : onScanRequested,
          child: Text(scanning ? l10n.cancelLabel : l10n.scanPortsCaps),
        ),
      ],
    );
  }
}

class _PortField extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const _PortField({required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.type.label.copyWith(
            fontWeight: FontWeight.bold,
            color: scheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          height: 36,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: scheme.onSurface.withValues(alpha: 0.1)),
          ),
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            style: GoogleFonts.shareTechMono(
              fontSize: 12,
              color: scheme.onSurface,
            ),
            decoration: const InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Service Chip ──────────────────────────────────────────────────

/// One service that answered: its port and what usually runs there. How much
/// it matters is the badge's verdict, said once for the whole device.
class _ServiceChip extends StatelessWidget {
  const _ServiceChip({required this.service});

  final ServiceFingerprint service;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        [
          '${service.port}',
          service.serviceName,
          if (service.product.isNotEmpty) service.product,
        ].join(' · '),
        style: context.type.label.copyWith(color: scheme.onSurface),
      ),
    );
  }
}
