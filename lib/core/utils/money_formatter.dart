import 'package:intl/intl.dart';

/// Indian rupee formatting and integer-paise conversion utilities.
///
/// Money is always stored as integer paise (`int64`). Never uses `double` for storage.
abstract final class MoneyFormatter {
  static final NumberFormat _indianIntFormat = NumberFormat('#,##,##0', 'en_IN');

  /// Formats integer paise using Indian grouping (`₹38,00,000` or `₹1.25 Cr`).
  static String formatPaise(int paise, {bool compactCrore = true}) {
    final negative = paise < 0;
    final absRupees = (paise.abs() + 50) ~/ 100;

    final String body;
    if (compactCrore && absRupees >= 10000000) {
      // Exact integer scaling to 2 decimal places in crores without float drift.
      final hundredths = (absRupees * 100 + 5000000) ~/ 10000000;
      final whole = hundredths ~/ 100;
      final frac = hundredths % 100;
      if (frac == 0) {
        body = '₹$whole Cr';
      } else if (frac % 10 == 0) {
        body = '₹$whole.${frac ~/ 10} Cr';
      } else {
        body = '₹$whole.${frac.toString().padLeft(2, '0')} Cr';
      }
    } else {
      body = '₹${_indianIntFormat.format(absRupees)}';
    }

    return negative ? '-$body' : body;
  }

  /// Formats integer paise always in full rupee digits (`₹1,25,00,000`).
  static String formatFullPaise(int paise) =>
      formatPaise(paise, compactCrore: false);

  /// Formats a plain integer count with Indian grouping.
  static String formatIndianInt(int value) => _indianIntFormat.format(value);

  /// Parses user rupee text (e.g. `3800000` or `38,00,000` or `12500000.50`) into integer paise.
  /// Returns `null` if invalid.
  static int? parseRupeesToPaise(String raw) {
    final cleaned = raw.replaceAll(RegExp(r'[₹,\s]'), '').trim();
    if (cleaned.isEmpty) return null;

    final parts = cleaned.split('.');
    if (parts.length > 2) return null;

    final negative = parts[0].startsWith('-');
    final wholeStr = negative ? parts[0].substring(1) : parts[0];
    if (wholeStr.isEmpty || !RegExp(r'^\d+$').hasMatch(wholeStr)) return null;

    final whole = int.tryParse(wholeStr);
    if (whole == null) return null;

    int paiseFrac = 0;
    if (parts.length == 2) {
      final fracRaw = parts[1];
      if (!RegExp(r'^\d*$').hasMatch(fracRaw)) return null;
      final padded = '${fracRaw}00'.substring(0, 2);
      paiseFrac = int.parse(padded);
    }

    final total = whole * 100 + paiseFrac;
    return negative ? -total : total;
  }

  /// Converts paise to whole rupees string for numeric text inputs.
  static String paiseToInputRupees(int paise) {
    if (paise == 0) return '';
    final rupees = paise ~/ 100;
    final rem = paise % 100;
    if (rem == 0) return rupees.toString();
    return '$rupees.${rem.toString().padLeft(2, '0')}';
  }
}
