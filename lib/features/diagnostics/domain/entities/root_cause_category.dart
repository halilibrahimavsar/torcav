/// Root-cause buckets the Speed Doctor can classify a slow connection into,
/// plus a healthy fallback when no threshold is breached.
///
/// New values go before [healthy]; persistence uses the name, so order is
/// free to change.
enum RootCauseCategory {
  /// Connected to the router, but nothing beyond it answers. Leads every
  /// other finding: a weak signal hardly matters while there is no internet.
  noInternet,
  weakSignal,

  /// The phone's Wi-Fi link rate is too low to carry the plan, even though
  /// the signal may be strong (typically 2.4 GHz). The fix is on the Wi-Fi
  /// side, not the provider's.
  wifiLinkLimited,
  crowdedChannel,
  bufferbloat,
  ispSlow,

  /// Slow over mobile data: the operator's network, not the home line.
  mobileSlow,
  slowDns,
  healthy,
}

extension RootCauseCategoryCodec on RootCauseCategory {
  /// Stable identifier for persistence. Uses the enum name so a stored row
  /// stays readable in an exported database dump.
  String get storageKey => name;
}

/// Parses a [RootCauseCategory.storageKey]. An unrecognised value — a row
/// written by a newer build, or a category later removed — degrades to
/// [RootCauseCategory.healthy] rather than failing the whole read.
RootCauseCategory rootCauseFromStorageKey(String? key) {
  for (final category in RootCauseCategory.values) {
    if (category.name == key) return category;
  }
  return RootCauseCategory.healthy;
}
