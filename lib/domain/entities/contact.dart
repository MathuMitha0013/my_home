import 'package:flutter/foundation.dart';

import 'property.dart';
import 'property_enums.dart';

/// Whether a customer is looking to buy or rent.
enum CustomerLookFor {
  buy,
  rent,
}

/// Reason type behind a property-customer match score.
enum MatchReasonKind {
  categoryMatch,
  budgetExact,
  budgetNear,
  preferredVillage,
  sameDistrict,
  sizeExact,
  sizeDiffers,
}

/// Customer entity with contact info and property requirement preferences.
///
/// Money fields use integer paise; area bounds use canonical `sq.ft * 100`.
@immutable
class CustomerEntity {
  const CustomerEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.place,
    required this.district,
    required this.lookFor,
    required this.preferredCategory,
    required this.minBudgetPaise,
    required this.maxBudgetPaise,
    this.preferredVillages = const <String>[],
    this.minAreaSqFtX100 = 0,
    this.maxAreaSqFtX100 = 0,
    this.lastContactLabel = '',
    this.notes = '',
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });

  final String id;
  final String name;
  final String phone;
  final String place;
  final String district;
  final CustomerLookFor lookFor;
  final PropertyCategoryType preferredCategory;
  final int minBudgetPaise;
  final int maxBudgetPaise;
  final List<String> preferredVillages;
  final int minAreaSqFtX100;
  final int maxAreaSqFtX100;
  final String lastContactLabel;
  final String notes;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;

  String get initial =>
      name.trim().isEmpty ? '?' : name.trim().substring(0, 1).toUpperCase();

  CustomerEntity copyWith({
    String? id,
    String? name,
    String? phone,
    String? place,
    String? district,
    CustomerLookFor? lookFor,
    PropertyCategoryType? preferredCategory,
    int? minBudgetPaise,
    int? maxBudgetPaise,
    List<String>? preferredVillages,
    int? minAreaSqFtX100,
    int? maxAreaSqFtX100,
    String? lastContactLabel,
    String? notes,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
  }) {
    return CustomerEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      place: place ?? this.place,
      district: district ?? this.district,
      lookFor: lookFor ?? this.lookFor,
      preferredCategory: preferredCategory ?? this.preferredCategory,
      minBudgetPaise: minBudgetPaise ?? this.minBudgetPaise,
      maxBudgetPaise: maxBudgetPaise ?? this.maxBudgetPaise,
      preferredVillages: preferredVillages ?? this.preferredVillages,
      minAreaSqFtX100: minAreaSqFtX100 ?? this.minAreaSqFtX100,
      maxAreaSqFtX100: maxAreaSqFtX100 ?? this.maxAreaSqFtX100,
      lastContactLabel: lastContactLabel ?? this.lastContactLabel,
      notes: notes ?? this.notes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    );
  }
}

/// Property owner contact entity.
@immutable
class OwnerEntity {
  const OwnerEntity({
    required this.id,
    required this.name,
    required this.phone,
    this.alternatePhone = '',
    required this.villageOrArea,
    required this.district,
    this.linkedPropertyCodes = const <String>[],
    this.notes = '',
    required this.createdAtUtc,
    required this.updatedAtUtc,
  });

  final String id;
  final String name;
  final String phone;
  final String alternatePhone;
  final String villageOrArea;
  final String district;
  final List<String> linkedPropertyCodes;
  final String notes;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;

  String get initial =>
      name.trim().isEmpty ? '?' : name.trim().substring(0, 1).toUpperCase();

  String get placeDisplay =>
      [villageOrArea, district].where((s) => s.trim().isNotEmpty).join(', ');

  OwnerEntity copyWith({
    String? id,
    String? name,
    String? phone,
    String? alternatePhone,
    String? villageOrArea,
    String? district,
    List<String>? linkedPropertyCodes,
    String? notes,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
  }) {
    return OwnerEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      alternatePhone: alternatePhone ?? this.alternatePhone,
      villageOrArea: villageOrArea ?? this.villageOrArea,
      district: district ?? this.district,
      linkedPropertyCodes: linkedPropertyCodes ?? this.linkedPropertyCodes,
      notes: notes ?? this.notes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    );
  }
}

/// Adjustable weights (normalised to 100%) for customer-property matching.
@immutable
class MatchingWeights {
  const MatchingWeights({
    this.category = 30,
    this.budget = 30,
    this.location = 25,
    this.size = 15,
  });

  static const MatchingWeights defaults = MatchingWeights();

  final int category;
  final int budget;
  final int location;
  final int size;

  int get total => category + budget + location + size;

  bool get isValid => total > 0;

  int normalizedPercent(int rawWeight) {
    final t = total <= 0 ? 1 : total;
    return ((rawWeight / t) * 100).round();
  }

  MatchingWeights copyWith({
    int? category,
    int? budget,
    int? location,
    int? size,
  }) {
    return MatchingWeights(
      category: category ?? this.category,
      budget: budget ?? this.budget,
      location: location ?? this.location,
      size: size ?? this.size,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MatchingWeights &&
          other.category == category &&
          other.budget == budget &&
          other.location == location &&
          other.size == size;

  @override
  int get hashCode => Object.hash(category, budget, location, size);
}

/// Single reason chip attached to a match score.
@immutable
class MatchReason {
  const MatchReason({required this.kind, required this.isPositive});

  final MatchReasonKind kind;
  final bool isPositive;
}

/// Scored property match result for a customer.
@immutable
class PropertyMatchResult {
  const PropertyMatchResult({
    required this.property,
    required this.scorePercent,
    required this.isFullMatch,
    required this.reasons,
  });

  final PropertyEntity property;
  final int scorePercent;
  final bool isFullMatch;
  final List<MatchReason> reasons;
}
