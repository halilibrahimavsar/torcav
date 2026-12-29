import '../../../../core/l10n/app_localizations.dart';
import '../../domain/entities/network_scan_profile.dart';

extension ScanProfileName on NetworkScanProfile {
  String label(AppLocalizations l10n) => switch (this) {
    NetworkScanProfile.fast => l10n.scanProfileFast,
    NetworkScanProfile.balanced => l10n.scanProfileBalanced,
    NetworkScanProfile.aggressive => l10n.scanProfileThorough,
  };
}
