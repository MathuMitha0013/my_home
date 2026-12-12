import 'package:flutter_test/flutter_test.dart';
import 'package:my_home/core/utils/area_converter.dart';
import 'package:my_home/core/utils/money_formatter.dart';
import 'package:my_home/domain/entities/property_enums.dart';

void main() {
  group('MoneyFormatter', () {
    test('formats Indian lakhs and crores from integer paise', () {
      expect(MoneyFormatter.formatPaise(380000000), '₹38,00,000');
      expect(MoneyFormatter.formatPaise(1250000000), '₹1.25 Cr');
      expect(
        MoneyFormatter.formatFullPaise(1250000000),
        '₹1,25,00,000',
      );
      expect(MoneyFormatter.formatPaise(1400000), '₹14,000');
    });

    test('parses rupees string to integer paise cleanly', () {
      expect(MoneyFormatter.parseRupeesToPaise('3800000'), 380000000);
      expect(MoneyFormatter.parseRupeesToPaise('₹38,00,000'), 380000000);
      expect(MoneyFormatter.parseRupeesToPaise('100.50'), 10050);
      expect(MoneyFormatter.parseRupeesToPaise('abc'), isNull);
    });
  });

  group('AreaConverter', () {
    test('converts acres, cents, grounds, sq.m to canonical sq.ft * 100', () {
      final oneAcre = AreaConverter.toCanonicalSqFtX100(1, AreaUnit.acres);
      expect(oneAcre, 4356000);
      expect(AreaConverter.fromCanonical(oneAcre, AreaUnit.cents), closeTo(100, 0.01));
      expect(AreaConverter.fromCanonical(oneAcre, AreaUnit.sqft), 43560);

      final oneCent = AreaConverter.toCanonicalSqFtX100(1, AreaUnit.cents);
      expect(oneCent, 43560);
      expect(AreaConverter.fromCanonical(oneCent, AreaUnit.sqft), closeTo(435.6, 0.01));

      final oneGround = AreaConverter.toCanonicalSqFtX100(1, AreaUnit.grounds);
      expect(oneGround, 240000);

      final tenSqM = AreaConverter.toCanonicalSqFtX100(10, AreaUnit.sqm);
      expect(tenSqM, 10764);
    });
  });
}
