/// Vendor texts that stand for "the platform would not say". Android hides
/// other devices' hardware addresses, so these are placeholders for people,
/// never the name of a maker.
abstract final class VendorName {
  static const _placeholders = {
    'Unknown',
    'Unknown (Android Limited)',
    'Android Device (Restricted)',
    'Android Device (MAC Restricted)',
  };

  /// [vendor] when it names a maker, otherwise ''.
  static String known(String vendor) =>
      _placeholders.contains(vendor) ? '' : vendor;
}
