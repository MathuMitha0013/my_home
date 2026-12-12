import 'package:intl/intl.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/utils/area_converter.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/property.dart';
import '../../../domain/entities/property_enums.dart';

/// UI display helpers mapping domain enums & values to localized strings.
abstract final class PropertyFormatters {
  static String statusLabel(AppLocalizations l10n, PropertyStatus status) {
    return switch (status) {
      PropertyStatus.available => l10n.statusAvailable,
      PropertyStatus.reserved => l10n.statusReserved,
      PropertyStatus.sold => l10n.statusSold,
      PropertyStatus.rented => l10n.statusRented,
      PropertyStatus.onHold => l10n.statusOnHold,
      PropertyStatus.withdrawn => l10n.statusWithdrawn,
    };
  }

  static AppChipTone statusTone(PropertyStatus status) {
    return switch (status) {
      PropertyStatus.available => AppChipTone.success,
      PropertyStatus.reserved => AppChipTone.warning,
      PropertyStatus.sold => AppChipTone.sold,
      PropertyStatus.rented => AppChipTone.primary,
      PropertyStatus.onHold => AppChipTone.neutral,
      PropertyStatus.withdrawn => AppChipTone.neutral,
    };
  }

  static String categoryLabel(
    AppLocalizations l10n,
    PropertyCategoryType category,
  ) {
    return switch (category) {
      PropertyCategoryType.land => l10n.categoryLand,
      PropertyCategoryType.plots => l10n.categoryPlots,
      PropertyCategoryType.houses => l10n.categoryHouses,
      PropertyCategoryType.apartments => l10n.categoryApartments,
      PropertyCategoryType.rentals => l10n.categoryRentals,
      PropertyCategoryType.commercial => l10n.categoryCommercial,
      PropertyCategoryType.custom => l10n.categoryCustom,
    };
  }

  static AppIconType categoryIcon(PropertyCategoryType category) {
    return switch (category) {
      PropertyCategoryType.land => AppIconType.land,
      PropertyCategoryType.plots => AppIconType.pin,
      PropertyCategoryType.houses => AppIconType.home,
      PropertyCategoryType.apartments => AppIconType.building,
      PropertyCategoryType.rentals => AppIconType.key,
      PropertyCategoryType.commercial => AppIconType.shop,
      PropertyCategoryType.custom => AppIconType.plus,
    };
  }

  static String sortLabel(AppLocalizations l10n, PropertySortOrder order) {
    return switch (order) {
      PropertySortOrder.newest => l10n.sortNewest,
      PropertySortOrder.oldest => l10n.sortOldest,
      PropertySortOrder.priceLowToHigh => l10n.sortPriceLowHigh,
      PropertySortOrder.priceHighToLow => l10n.sortPriceHighLow,
      PropertySortOrder.areaLargeToSmall => l10n.sortAreaLargeSmall,
      PropertySortOrder.nameAscending => l10n.sortNameAZ,
    };
  }

  static String facingLabel(AppLocalizations l10n, PropertyFacing facing) {
    return switch (facing) {
      PropertyFacing.east => l10n.facingEast,
      PropertyFacing.west => l10n.facingWest,
      PropertyFacing.north => l10n.facingNorth,
      PropertyFacing.south => l10n.facingSouth,
      PropertyFacing.northEast => l10n.facingEast,
      PropertyFacing.northWest => l10n.facingWest,
      PropertyFacing.southEast => l10n.facingSouth,
      PropertyFacing.southWest => l10n.facingWest,
    };
  }

  static String unitLabel(AppLocalizations l10n, AreaUnit unit) {
    return switch (unit) {
      AreaUnit.cents => l10n.galleryUnitCents,
      AreaUnit.acres => l10n.galleryUnitAcres,
      AreaUnit.sqft => l10n.galleryUnitSqft,
      AreaUnit.grounds => l10n.galleryUnitGrounds,
      AreaUnit.sqm => 'Sq.m',
    };
  }

  static String areaSummary(AppLocalizations l10n, PropertyEntity p) {
    final sqFtX100 = p.effectiveAreaSqFtX100;
    if (sqFtX100 <= 0) return '—';
    final primary = AreaConverter.formatUnitValue(sqFtX100, p.primaryUnit);
    final sqFt = AreaConverter.formatUnitValue(sqFtX100, AreaUnit.sqft);

    if (p.primaryUnit == AreaUnit.sqft) {
      if (p.landAreaCents > 0) {
        final cents = p.landAreaCents % 1 == 0
            ? p.landAreaCents.toInt().toString()
            : p.landAreaCents.toStringAsFixed(1);
        return '$sqFt ${l10n.unitSqftShort} · $cents ${l10n.unitCentsShort}';
      }
      return '$sqFt ${l10n.unitSqftShort}';
    }

    if (p.primaryUnit == AreaUnit.acres) {
      final cents = AreaConverter.formatUnitValue(sqFtX100, AreaUnit.cents);
      return '$primary ${l10n.galleryUnitAcres.toLowerCase()} · $cents ${l10n.unitCentsShort}';
    }

    final unitShort = p.primaryUnit == AreaUnit.cents
        ? l10n.unitCentsShort
        : unitLabel(l10n, p.primaryUnit).toLowerCase();
    return '$primary $unitShort · $sqFt ${l10n.unitSqftShort}';
  }

  static String unitPriceSummary(AppLocalizations l10n, PropertyEntity p) {
    if (p.category == PropertyCategoryType.rentals) {
      return l10n.unitRentPerMonth;
    }
    final sqFtX100 = p.effectiveAreaSqFtX100;
    if (sqFtX100 <= 0 || p.askingPricePaise <= 0) return '—';

    if (p.category == PropertyCategoryType.land ||
        (p.category == PropertyCategoryType.plots &&
            p.primaryUnit == AreaUnit.cents)) {
      final cents = AreaConverter.fromCanonical(sqFtX100, AreaUnit.cents);
      if (cents > 0) {
        final perCentPaise = (p.askingPricePaise / cents).round();
        return l10n.unitPerCent(MoneyFormatter.formatFullPaise(perCentPaise));
      }
    }

    final sqFt = AreaConverter.fromCanonical(sqFtX100, AreaUnit.sqft);
    if (sqFt <= 0) return '—';
    final perSqFtPaise = (p.askingPricePaise / sqFt).round();
    return l10n.unitPerSqft(MoneyFormatter.formatFullPaise(perSqFtPaise));
  }

  static String maskPhone(String phone) {
    final trimmed = phone.trim();
    if (trimmed.length < 4) return '••••';
    return '${trimmed.substring(0, 2)}••••••${trimmed.substring(trimmed.length - 2)}';
  }

  static String formatDate(DateTime utcDate) {
    final local = utcDate.toLocal();
    return DateFormat('dd MMM yyyy').format(local);
  }
}
