import 'package:flutter/foundation.dart';

import 'property_enums.dart';

/// Visit record summary attached to a property.
@immutable
class PropertyVisitItem {
  const PropertyVisitItem({
    required this.customerName,
    required this.dateLabel,
    required this.feedback,
  });

  final String customerName;
  final String dateLabel;
  final String feedback;
}

/// Price and status audit history entry attached to a property.
@immutable
class PropertyPriceHistoryItem {
  const PropertyPriceHistoryItem({
    required this.dateLabel,
    required this.pricePaise,
    this.statusSnapshot = '',
  });

  final String dateLabel;
  final int pricePaise;
  final String statusSnapshot;
}

/// Timeline / private note entry attached to a property.
@immutable
class PropertyNoteItem {
  const PropertyNoteItem({
    required this.id,
    required this.text,
    required this.dateLabel,
    this.isPrivate = false,
  });

  final String id;
  final String text;
  final String dateLabel;
  final bool isPrivate;
}

/// Core property entity following `MASTER_SPEC.md` data rules.
///
/// Money fields use integer paise (`int`). Area uses canonical `sq.ft * 100`.
/// Dates are stored in UTC.
@immutable
class PropertyEntity {
  const PropertyEntity({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    required this.purpose,
    required this.status,
    required this.village,
    required this.taluk,
    required this.district,
    required this.pincode,
    required this.surveyNumber,
    required this.gpsCoordinates,
    required this.primaryUnit,
    required this.areaSqFtX100,
    required this.askingPricePaise,
    this.negotiationPricePaise,
    this.isFavorite = false,
    this.isShortlisted = false,
    this.isArchived = false,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.builtUpSqFtX100 = 0,
    this.carpetSqFtX100 = 0,
    this.landAreaCents = 0,
    this.frontageFt = 0,
    this.dimensions = '',
    this.facing = PropertyFacing.east,
    this.projectName = '',
    this.bedrooms = '',
    this.bathrooms = '',
    this.floors = '',
    this.floor = '',
    this.totalFloors = '',
    this.buildingAgeYears = '',
    this.parking = '',
    this.furnishing = '',
    this.preferredTenant = '',
    this.commercialType = '',
    this.facilities = const <String>[],
    this.documents = const <String, DocumentStatus>{},
    this.brokeragePercent = 0,
    this.advancePaise = 0,
    this.maintenancePaise = 0,
    this.securityDepositPaise = 0,
    this.expectedRentPaise = 0,
    this.ownerName = '',
    this.ownerPhone = '',
    this.ownerAltPhone = '',
    this.internalRemarks = '',
    this.photoCount = 0,
    this.visits = const <PropertyVisitItem>[],
    this.priceHistory = const <PropertyPriceHistoryItem>[],
    this.customCategoryId,
    this.customCategoryName = '',
    this.customFieldValues = const <String, String>{},
    this.description = '',
    this.city = '',
    this.streetArea = '',
    this.landmark = '',
    this.mapLink = '',
    this.latitude,
    this.longitude,
    this.udsSqFtX100 = 0,
    this.roadWidthFt = '',
    this.roadAccess = '',
    this.landShape = '',
    this.plotNumber = '',
    this.layoutName = '',
    this.flatNumber = '',
    this.builderName = '',
    this.reraNumber = '',
    this.leaseDuration = '',
    this.guidelineValuePaise = 0,
    this.marketValuePaise = 0,
    this.bankLoanAvailable = false,
    this.bankName = '',
    this.loanNotes = '',
    this.notes = const <PropertyNoteItem>[],
  });

  final String id;
  final String code;
  final String name;
  final PropertyCategoryType category;
  final PropertyPurpose purpose;
  final PropertyStatus status;
  final String village;
  final String taluk;
  final String district;
  final String pincode;
  final String surveyNumber;
  final String gpsCoordinates;
  final AreaUnit primaryUnit;
  final int areaSqFtX100;
  final int askingPricePaise;
  final int? negotiationPricePaise;
  final bool isFavorite;
  final bool isShortlisted;
  final bool isArchived;
  final DateTime createdAtUtc;
  final DateTime updatedAtUtc;

  final int builtUpSqFtX100;
  final int carpetSqFtX100;
  final double landAreaCents;
  final double frontageFt;
  final String dimensions;
  final PropertyFacing facing;
  final String projectName;
  final String bedrooms;
  final String bathrooms;
  final String floors;
  final String floor;
  final String totalFloors;
  final String buildingAgeYears;
  final String parking;
  final String furnishing;
  final String preferredTenant;
  final String commercialType;
  final List<String> facilities;
  final Map<String, DocumentStatus> documents;
  final double brokeragePercent;
  final int advancePaise;
  final int maintenancePaise;
  final int securityDepositPaise;
  final int expectedRentPaise;
  final String ownerName;
  final String ownerPhone;
  final String ownerAltPhone;
  final String internalRemarks;
  final int photoCount;
  final List<PropertyVisitItem> visits;
  final List<PropertyPriceHistoryItem> priceHistory;
  final String? customCategoryId;
  final String customCategoryName;
  final Map<String, String> customFieldValues;
  final String description;
  final String city;
  final String streetArea;
  final String landmark;
  final String mapLink;
  final double? latitude;
  final double? longitude;
  final int udsSqFtX100;
  final String roadWidthFt;
  final String roadAccess;
  final String landShape;
  final String plotNumber;
  final String layoutName;
  final String flatNumber;
  final String builderName;
  final String reraNumber;
  final String leaseDuration;
  final int guidelineValuePaise;
  final int marketValuePaise;
  final bool bankLoanAvailable;
  final String bankName;
  final String loanNotes;
  final List<PropertyNoteItem> notes;

  String get locationDisplay =>
      [village, district].where((s) => s.trim().isNotEmpty).join(', ');

  int get effectiveAreaSqFtX100 =>
      areaSqFtX100 > 0 ? areaSqFtX100 : builtUpSqFtX100;

  int get expectedBrokeragePaise =>
      ((askingPricePaise * brokeragePercent) / 100.0).round();

  PropertyEntity copyWith({
    String? id,
    String? code,
    String? name,
    PropertyCategoryType? category,
    PropertyPurpose? purpose,
    PropertyStatus? status,
    String? village,
    String? taluk,
    String? district,
    String? pincode,
    String? surveyNumber,
    String? gpsCoordinates,
    AreaUnit? primaryUnit,
    int? areaSqFtX100,
    int? askingPricePaise,
    int? negotiationPricePaise,
    bool? isFavorite,
    bool? isShortlisted,
    bool? isArchived,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
    int? builtUpSqFtX100,
    int? carpetSqFtX100,
    double? landAreaCents,
    double? frontageFt,
    String? dimensions,
    PropertyFacing? facing,
    String? projectName,
    String? bedrooms,
    String? bathrooms,
    String? floors,
    String? floor,
    String? totalFloors,
    String? buildingAgeYears,
    String? parking,
    String? furnishing,
    String? preferredTenant,
    String? commercialType,
    List<String>? facilities,
    Map<String, DocumentStatus>? documents,
    double? brokeragePercent,
    int? advancePaise,
    int? maintenancePaise,
    int? securityDepositPaise,
    int? expectedRentPaise,
    String? ownerName,
    String? ownerPhone,
    String? ownerAltPhone,
    String? internalRemarks,
    int? photoCount,
    List<PropertyVisitItem>? visits,
    List<PropertyPriceHistoryItem>? priceHistory,
    String? customCategoryId,
    String? customCategoryName,
    Map<String, String>? customFieldValues,
    String? description,
    String? city,
    String? streetArea,
    String? landmark,
    String? mapLink,
    double? latitude,
    double? longitude,
    int? udsSqFtX100,
    String? roadWidthFt,
    String? roadAccess,
    String? landShape,
    String? plotNumber,
    String? layoutName,
    String? flatNumber,
    String? builderName,
    String? reraNumber,
    String? leaseDuration,
    int? guidelineValuePaise,
    int? marketValuePaise,
    bool? bankLoanAvailable,
    String? bankName,
    String? loanNotes,
    List<PropertyNoteItem>? notes,
  }) {
    return PropertyEntity(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      category: category ?? this.category,
      purpose: purpose ?? this.purpose,
      status: status ?? this.status,
      village: village ?? this.village,
      taluk: taluk ?? this.taluk,
      district: district ?? this.district,
      pincode: pincode ?? this.pincode,
      surveyNumber: surveyNumber ?? this.surveyNumber,
      gpsCoordinates: gpsCoordinates ?? this.gpsCoordinates,
      primaryUnit: primaryUnit ?? this.primaryUnit,
      areaSqFtX100: areaSqFtX100 ?? this.areaSqFtX100,
      askingPricePaise: askingPricePaise ?? this.askingPricePaise,
      negotiationPricePaise: negotiationPricePaise ?? this.negotiationPricePaise,
      isFavorite: isFavorite ?? this.isFavorite,
      isShortlisted: isShortlisted ?? this.isShortlisted,
      isArchived: isArchived ?? this.isArchived,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      builtUpSqFtX100: builtUpSqFtX100 ?? this.builtUpSqFtX100,
      carpetSqFtX100: carpetSqFtX100 ?? this.carpetSqFtX100,
      landAreaCents: landAreaCents ?? this.landAreaCents,
      frontageFt: frontageFt ?? this.frontageFt,
      dimensions: dimensions ?? this.dimensions,
      facing: facing ?? this.facing,
      projectName: projectName ?? this.projectName,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      floors: floors ?? this.floors,
      floor: floor ?? this.floor,
      totalFloors: totalFloors ?? this.totalFloors,
      buildingAgeYears: buildingAgeYears ?? this.buildingAgeYears,
      parking: parking ?? this.parking,
      furnishing: furnishing ?? this.furnishing,
      preferredTenant: preferredTenant ?? this.preferredTenant,
      commercialType: commercialType ?? this.commercialType,
      facilities: facilities ?? this.facilities,
      documents: documents ?? this.documents,
      brokeragePercent: brokeragePercent ?? this.brokeragePercent,
      advancePaise: advancePaise ?? this.advancePaise,
      maintenancePaise: maintenancePaise ?? this.maintenancePaise,
      securityDepositPaise: securityDepositPaise ?? this.securityDepositPaise,
      expectedRentPaise: expectedRentPaise ?? this.expectedRentPaise,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      ownerAltPhone: ownerAltPhone ?? this.ownerAltPhone,
      internalRemarks: internalRemarks ?? this.internalRemarks,
      photoCount: photoCount ?? this.photoCount,
      visits: visits ?? this.visits,
      priceHistory: priceHistory ?? this.priceHistory,
      customCategoryId: customCategoryId ?? this.customCategoryId,
      customCategoryName: customCategoryName ?? this.customCategoryName,
      customFieldValues: customFieldValues ?? this.customFieldValues,
      description: description ?? this.description,
      city: city ?? this.city,
      streetArea: streetArea ?? this.streetArea,
      landmark: landmark ?? this.landmark,
      mapLink: mapLink ?? this.mapLink,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      udsSqFtX100: udsSqFtX100 ?? this.udsSqFtX100,
      roadWidthFt: roadWidthFt ?? this.roadWidthFt,
      roadAccess: roadAccess ?? this.roadAccess,
      landShape: landShape ?? this.landShape,
      plotNumber: plotNumber ?? this.plotNumber,
      layoutName: layoutName ?? this.layoutName,
      flatNumber: flatNumber ?? this.flatNumber,
      builderName: builderName ?? this.builderName,
      reraNumber: reraNumber ?? this.reraNumber,
      leaseDuration: leaseDuration ?? this.leaseDuration,
      guidelineValuePaise: guidelineValuePaise ?? this.guidelineValuePaise,
      marketValuePaise: marketValuePaise ?? this.marketValuePaise,
      bankLoanAvailable: bankLoanAvailable ?? this.bankLoanAvailable,
      bankName: bankName ?? this.bankName,
      loanNotes: loanNotes ?? this.loanNotes,
      notes: notes ?? this.notes,
    );
  }
}

/// Reminder summary displayed on the Home dashboard.
@immutable
class ReminderSummary {
  const ReminderSummary({
    required this.id,
    required this.title,
    required this.subtitle,
  });

  final String id;
  final String title;
  final String subtitle;
}

/// Dashboard summary stream payload.
@immutable
class DashboardSummary {
  const DashboardSummary({
    required this.agentName,
    required this.totalCount,
    required this.availableCount,
    required this.soldCount,
    required this.shortlistedCount,
    required this.customerCount,
    required this.recentProperties,
    required this.upcomingReminders,
  });

  final String agentName;
  final int totalCount;
  final int availableCount;
  final int soldCount;
  final int shortlistedCount;
  final int customerCount;
  final List<PropertyEntity> recentProperties;
  final List<ReminderSummary> upcomingReminders;
}
