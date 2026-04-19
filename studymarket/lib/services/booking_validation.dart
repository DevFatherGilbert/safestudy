/// Validation helpers for booking form (Rwanda phone + email).
class BookingValidation {
  BookingValidation._();

  /// Rwanda mobile: +250 then 7 + 8 digits (common carrier prefixes 2/3/8/9).
  static final RegExp rwandaMobile = RegExp(r'^\+2507[2389]\d{7}$');

  static String normalizePhone(String raw) =>
      raw.replaceAll(RegExp(r'\s'), '');

  static bool isValidRwandaPhone(String raw) {
    final n = normalizePhone(raw);
    return rwandaMobile.hasMatch(n);
  }

  static bool isValidEmail(String raw) {
    final v = raw.trim();
    if (v.isEmpty) return false;
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v);
  }
}
