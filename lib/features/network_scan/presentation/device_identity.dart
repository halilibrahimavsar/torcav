import 'package:flutter/material.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/utils/vendor_name.dart';
import '../domain/entities/host_scan_result.dart';

/// The kinds a person can answer "what is this?" with, and the stored device
/// type behind each. Six, because the full list is a classifier's vocabulary,
/// not something anybody wants to read through.
enum DeviceKind {
  smartHome('IoT Sensor', Icons.lightbulb_outline_rounded),
  phone('Mobile Device', Icons.smartphone_rounded),
  computer('Computer', Icons.laptop_rounded),
  tv('Smart TV', Icons.tv_rounded),
  printer('Printer', Icons.print_outlined),
  console('Game Console', Icons.sports_esports_outlined);

  const DeviceKind(this.type, this.icon);

  final String type;
  final IconData icon;
}

/// What the user told us about a device: a name, a kind, or neither.
typedef DeviceNote = ({String? name, String? type});

/// Who a device is, as far as anybody here knows.
class DeviceIdentity {
  const DeviceIdentity(
    this.host, {
    this.note = (name: null, type: null),
    this.isSelf = false,
  });

  final HostScanResult host;
  final DeviceNote note;
  final bool isSelf;

  String get _type => note.type ?? host.deviceType;

  bool get _typeKnown => _type.isNotEmpty && _type != 'Unknown';

  /// Somebody — the user or the device itself — says what this is. A bare
  /// network name like "ESP_4F21" does not count: it is a name, not an
  /// answer.
  bool get isRecognised =>
      isSelf || host.isGateway || note.name != null || _typeKnown;

  /// Nothing tells this device apart from the next one, so there is nothing
  /// to pin an answer to; it has to be found first.
  bool get canBeNamed => host.identity != null;

  String title(BuildContext context) {
    final l10n = context.l10n;
    final name = note.name;
    if (name != null) return name;
    if (isSelf) return l10n.deviceThisPhone;
    if (host.isGateway) return l10n.deviceRouter;
    if (host.hostName.trim().isNotEmpty) return host.hostName;
    if (_typeKnown) return context.translateDeviceType(_type);
    final vendor = VendorName.known(host.vendor);
    return vendor.isEmpty ? l10n.deviceNameless : vendor;
  }

  /// What the title does not say yet: the kind, the maker, the address.
  String subtitle(BuildContext context) {
    final heading = title(context);
    final vendor = VendorName.known(host.vendor);
    final parts = <String>{
      if (_typeKnown && !host.isGateway) context.translateDeviceType(_type),
      if (vendor.isNotEmpty) context.translateVendor(vendor),
      host.ip,
    }..remove(heading);
    return parts.join(' · ');
  }

  IconData get icon {
    if (isSelf) return Icons.smartphone_rounded;
    if (host.isGateway) return Icons.router_outlined;
    return switch (_type) {
      'Router/Gateway' || 'Access Point' => Icons.router_outlined,
      'Desktop' || 'Workstation' => Icons.desktop_windows_outlined,
      'Laptop' || 'Computer' => Icons.laptop_rounded,
      'Mobile Device' => Icons.smartphone_rounded,
      'Tablet' => Icons.tablet_android_rounded,
      'Smart TV' => Icons.tv_rounded,
      'Printer' || 'Printer/IoT' => Icons.print_outlined,
      'IoT Sensor' => Icons.lightbulb_outline_rounded,
      'NAS/Storage' || 'Server' => Icons.dns_outlined,
      'Game Console' => Icons.sports_esports_outlined,
      'IP Camera' => Icons.videocam_outlined,
      'Smart Speaker' => Icons.speaker_outlined,
      _ => Icons.help_outline_rounded,
    };
  }
}
