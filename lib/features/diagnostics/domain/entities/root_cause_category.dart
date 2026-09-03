/// Five root-cause buckets the Speed Doctor can classify a slow connection
/// into, plus a healthy fallback when no threshold is breached.
enum RootCauseCategory {
  weakSignal,
  crowdedChannel,
  bufferbloat,
  ispSlow,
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
