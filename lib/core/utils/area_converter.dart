import 'package:intl/intl.dart';

import '../../domain/entities/property_enums.dart';

/// Canonical area conversion engine using `sq.ft * 100` integer storage.
///
/// Exact factors from `MASTER_SPEC.md` §4:
/// - 1 acre = 43,560 sq.ft = 100 cents
/// - 1 cent = 435.6 sq.ft
/// - 1 ground = 2,400 sq.ft
/// - 1 sq.m = 10.7639 sq.ft
abstract final class AreaConverter {
  static const double sqFtPerAcre = 43560.0;
  static const double sqFtPerCent = 435.6;
  static const double sqFtPerGround = 2400.0;
  static const double sqFtPerSqMeter = 10.7639;

  static final NumberFormat _indianTwoDec = NumberFormat('#,##,##0.##', 'en_IN');
  static final NumberFormat _indianOneDec = NumberFormat('#,##,##0.#', 'en_IN');

  /// Converts a user-entered value in [unit] to canonical `sq.ft * 100` integer.
  static int toCanonicalSqFtX100(double value, AreaUnit unit) {
    if (value <= 0 || value.isNaN || value.isInfinite) return 0;
    final sqFt = switch (unit) {
      AreaUnit.sqft => value,
      AreaUnit.cents => value * sqFtPerCent,
      AreaUnit.acres => value * sqFtPerAcre,
      AreaUnit.grounds => value * sqFtPerGround,
      AreaUnit.sqm => value * sqFtPerSqMeter,
    };
    return (sqFt * 100).round();
  }

  /// Converts canonical `sq.ft * 100` to [unit] value.
  static double fromCanonical(int sqFtX100, AreaUnit unit) {
    if (sqFtX100 <= 0) return 0;
    final sqFt = sqFtX100 / 100.0;
    return switch (unit) {
      AreaUnit.sqft => sqFt,
      AreaUnit.cents => sqFt / sqFtPerCent,
      AreaUnit.acres => sqFt / sqFtPerAcre,
      AreaUnit.grounds => sqFt / sqFtPerGround,
      AreaUnit.sqm => sqFt / sqFtPerSqMeter,
    };
  }

  /// Formats derived unit value with Indian grouping.
  static String formatUnitValue(int sqFtX100, AreaUnit unit) {
    final val = fromCanonical(sqFtX100, unit);
    if (val == 0) return '0';
    if (unit == AreaUnit.sqft) {
      final rounded = double.parse(val.toStringAsFixed(1));
      return _indianOneDec.format(rounded);
    }
    final rounded = double.parse(val.toStringAsFixed(2));
    return _indianTwoDec.format(rounded);
  }
}
