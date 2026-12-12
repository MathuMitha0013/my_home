import '../../core/l10n/l10n.dart';
import '../../domain/entities/property_enums.dart';
import '../../domain/entities/settings.dart';

enum FormFieldType {
  text,
  number,
  decimal,
  money,
  phone,
  multiline,
  dropdown,
  chips,
  date,
  yesNo,
  checkbox,
  autoCalculated,
  unitArea,
  gps,
  documentRow,
  mediaPlaceholder,
}

typedef L10nText = String Function(AppLocalizations l10n);

class FormOption {
  const FormOption({required this.value, required this.label});

  final String value;
  final L10nText label;
}

class FormFieldDef {
  const FormFieldDef({
    required this.key,
    required this.type,
    required this.label,
    this.literalLabel,
    this.helper,
    this.required = false,
    this.isPrivate = false,
    this.isAreaSource = false,
    this.suffix,
    this.options = const <FormOption>[],
    this.units = const <AreaUnit>[],
  });

  final String key;
  final FormFieldType type;
  final L10nText label;
  final String? literalLabel;
  final L10nText? helper;
  final bool required;
  final bool isPrivate;
  final bool isAreaSource;
  final L10nText? suffix;
  final List<FormOption> options;
  final List<AreaUnit> units;

  String resolveLabel(AppLocalizations l10n) => literalLabel ?? label(l10n);
}

class FormSectionDef {
  const FormSectionDef({
    required this.id,
    required this.title,
    required this.fields,
  });

  final String id;
  final L10nText title;
  final List<FormFieldDef> fields;
}

/// Schema definitions for all 6 property categories + custom categories matching `MASTER_SPEC.md` §7.
abstract final class PropertyFormSchemas {
  static List<FormSectionDef> forCategory(
    PropertyCategoryType category, {
    CustomCategoryDefinition? customCategory,
  }) {
    return switch (category) {
      PropertyCategoryType.land => _land(),
      PropertyCategoryType.plots => _plot(),
      PropertyCategoryType.houses => _house(),
      PropertyCategoryType.apartments => _apartment(),
      PropertyCategoryType.rentals => _rental(),
      PropertyCategoryType.commercial => _commercial(),
      PropertyCategoryType.custom => _custom(customCategory),
    };
  }

  static List<FormOption> get _statusOptions => [
        FormOption(
          value: PropertyStatus.available.name,
          label: (l) => l.statusAvailable,
        ),
        FormOption(
          value: PropertyStatus.reserved.name,
          label: (l) => l.statusReserved,
        ),
        FormOption(
          value: PropertyStatus.onHold.name,
          label: (l) => l.statusOnHold,
        ),
        FormOption(
          value: PropertyStatus.sold.name,
          label: (l) => l.statusSold,
        ),
        FormOption(
          value: PropertyStatus.rented.name,
          label: (l) => l.statusRented,
        ),
        FormOption(
          value: PropertyStatus.withdrawn.name,
          label: (l) => l.statusWithdrawn,
        ),
      ];

  static List<FormOption> get _districtOptions => [
        FormOption(value: 'Coimbatore', label: (l) => l.distCoimbatore),
        FormOption(value: 'Erode', label: (l) => l.distErode),
        FormOption(value: 'Salem', label: (l) => l.distSalem),
        FormOption(value: 'Tiruppur', label: (l) => l.distTiruppur),
        FormOption(value: 'Madurai', label: (l) => l.distMadurai),
      ];

  static List<FormOption> get _facingOptions => [
        FormOption(value: PropertyFacing.east.name, label: (l) => l.facingEast),
        FormOption(value: PropertyFacing.west.name, label: (l) => l.facingWest),
        FormOption(value: PropertyFacing.north.name, label: (l) => l.facingNorth),
        FormOption(value: PropertyFacing.south.name, label: (l) => l.facingSouth),
      ];

  static List<FormOption> get _bedOptions => [
        FormOption(value: '1', label: (_) => '1'),
        FormOption(value: '2', label: (_) => '2'),
        FormOption(value: '3', label: (_) => '3'),
        FormOption(value: '4', label: (_) => '4'),
        FormOption(value: '5+', label: (l) => l.optFiveOrMore),
      ];

  static FormSectionDef _basic({List<FormFieldDef> extra = const []}) =>
      FormSectionDef(
        id: 'basic',
        title: (l) => l.formSectionBasic,
        fields: [
          FormFieldDef(
            key: 'name',
            type: FormFieldType.text,
            label: (l) => l.formFieldPropertyName,
            helper: (l) => l.formFieldPropertyNameHelp,
            required: true,
          ),
          ...extra,
          FormFieldDef(
            key: 'purpose',
            type: FormFieldType.dropdown,
            label: (l) => l.formFieldPurpose,
            options: [
              FormOption(value: PropertyPurpose.sale.name, label: (l) => l.purposeSale),
              FormOption(value: PropertyPurpose.rent.name, label: (l) => l.purposeRent),
              FormOption(value: PropertyPurpose.lease.name, label: (l) => l.purposeLease),
            ],
          ),
          FormFieldDef(
            key: 'status',
            type: FormFieldType.dropdown,
            label: (l) => l.formFieldStatus,
            options: _statusOptions,
          ),
          FormFieldDef(
            key: 'desc',
            type: FormFieldType.multiline,
            label: (l) => l.formFieldDescription,
          ),
        ],
      );

  static FormSectionDef _location() => FormSectionDef(
        id: 'location',
        title: (l) => l.formSectionLocation,
        fields: [
          FormFieldDef(
            key: 'village',
            type: FormFieldType.text,
            label: (l) => l.formFieldVillage,
            required: true,
          ),
          FormFieldDef(
            key: 'taluk',
            type: FormFieldType.text,
            label: (l) => l.formFieldTaluk,
          ),
          FormFieldDef(
            key: 'city',
            type: FormFieldType.text,
            label: (l) => l.formFieldCity,
          ),
          FormFieldDef(
            key: 'district',
            type: FormFieldType.dropdown,
            label: (l) => l.formFieldDistrict,
            required: true,
            options: _districtOptions,
          ),
          FormFieldDef(
            key: 'street',
            type: FormFieldType.text,
            label: (l) => l.formFieldStreet,
          ),
          FormFieldDef(
            key: 'pin',
            type: FormFieldType.number,
            label: (l) => l.formFieldPincode,
            helper: (l) => l.formFieldPincodeHelp,
          ),
          FormFieldDef(
            key: 'landmark',
            type: FormFieldType.text,
            label: (l) => l.formFieldLandmark,
          ),
          FormFieldDef(
            key: 'survey',
            type: FormFieldType.text,
            label: (l) => l.formFieldSurvey,
          ),
          FormFieldDef(
            key: 'gps',
            type: FormFieldType.gps,
            label: (l) => l.formFieldGps,
          ),
          FormFieldDef(
            key: 'mapLink',
            type: FormFieldType.text,
            label: (l) => l.formFieldMapLink,
          ),
        ],
      );

  static FormSectionDef _documents(List<(String, L10nText)> docs) =>
      FormSectionDef(
        id: 'documents',
        title: (l) => l.formSectionDocuments,
        fields: docs
            .map(
              (d) => FormFieldDef(
                key: 'doc:${d.$1}',
                type: FormFieldType.documentRow,
                label: d.$2,
              ),
            )
            .toList(),
      );

  static FormSectionDef _owner() => FormSectionDef(
        id: 'owner',
        title: (l) => l.formSectionOwner,
        fields: [
          FormFieldDef(
            key: 'oname',
            type: FormFieldType.text,
            label: (l) => l.formFieldOwnerName,
          ),
          FormFieldDef(
            key: 'ophone',
            type: FormFieldType.phone,
            label: (l) => l.formFieldOwnerPhone,
            helper: (l) => l.privacyNoteCustomerPdf,
            isPrivate: true,
          ),
          FormFieldDef(
            key: 'oalt',
            type: FormFieldType.phone,
            label: (l) => l.formFieldAlternatePhone,
            helper: (l) => l.privacyNoteCustomerPdf,
            isPrivate: true,
          ),
        ],
      );

  static FormSectionDef _remarks() => FormSectionDef(
        id: 'remarks',
        title: (l) => l.formSectionRemarks,
        fields: [
          FormFieldDef(
            key: 'rem',
            type: FormFieldType.multiline,
            label: (l) => l.formFieldRemarks,
            helper: (l) => l.privacyNoteCustomerPdf,
          ),
        ],
      );

  static FormSectionDef _media() => FormSectionDef(
        id: 'media',
        title: (l) => l.formSectionMedia,
        fields: [
          FormFieldDef(
            key: 'media',
            type: FormFieldType.mediaPlaceholder,
            label: (l) => l.formSectionMedia,
          ),
        ],
      );

  static List<FormSectionDef> _land() => [
        _basic(),
        _location(),
        FormSectionDef(
          id: 'measurements',
          title: (l) => l.formSectionMeasurements,
          fields: [
            FormFieldDef(
              key: 'area',
              type: FormFieldType.unitArea,
              label: (l) => l.galleryFieldArea,
              required: true,
              units: const [
                AreaUnit.cents,
                AreaUnit.acres,
                AreaUnit.sqft,
                AreaUnit.grounds,
                AreaUnit.sqm,
              ],
            ),
            FormFieldDef(
              key: 'face',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldFacing,
              options: _facingOptions,
            ),
            FormFieldDef(
              key: 'roadW',
              type: FormFieldType.text,
              label: (l) => l.formFieldRoadWidth,
              suffix: (l) => l.unitFtShort,
            ),
            FormFieldDef(
              key: 'roadAcc',
              type: FormFieldType.text,
              label: (l) => l.formFieldRoadAccess,
            ),
            FormFieldDef(
              key: 'shape',
              type: FormFieldType.text,
              label: (l) => l.formFieldLandShape,
            ),
          ],
        ),
        FormSectionDef(
          id: 'pricing',
          title: (l) => l.formSectionPricing,
          fields: [
            FormFieldDef(
              key: 'price',
              type: FormFieldType.money,
              label: (l) => l.detailAskingPrice,
              required: true,
            ),
            FormFieldDef(
              key: 'neg',
              type: FormFieldType.money,
              label: (l) => l.detailNegotiationPrice,
              helper: (l) => l.detailInternalPdfNote,
              isPrivate: true,
            ),
            FormFieldDef(
              key: 'guideline',
              type: FormFieldType.money,
              label: (l) => l.formFieldGuidelineValue,
            ),
            FormFieldDef(
              key: 'market',
              type: FormFieldType.money,
              label: (l) => l.formFieldMarketValue,
            ),
            FormFieldDef(
              key: 'pc',
              type: FormFieldType.autoCalculated,
              label: (l) => l.formFieldPricePerCent,
            ),
            FormFieldDef(
              key: 'ps',
              type: FormFieldType.autoCalculated,
              label: (l) => l.formFieldPricePerSqft,
            ),
          ],
        ),
        FormSectionDef(
          id: 'facilities',
          title: (l) => l.formSectionFacilities,
          fields: [
            FormFieldDef(
              key: 'fac',
              type: FormFieldType.chips,
              label: (l) => l.formSectionFacilities,
              options: [
                FormOption(value: 'Road access', label: (l) => l.facRoadAccess),
                FormOption(value: 'Electricity', label: (l) => l.facElectricity),
                FormOption(value: 'Water', label: (l) => l.facWater),
                FormOption(value: 'Borewell', label: (l) => l.facBorewell),
                FormOption(value: 'Drainage', label: (l) => l.facDrainage),
                FormOption(value: 'Fencing', label: (l) => l.facFencing),
                FormOption(value: 'Compound wall', label: (l) => l.facCompoundWall),
              ],
            ),
          ],
        ),
        _documents([
          ('Patta', (l) => l.docPatta),
          ('Chitta', (l) => l.docChitta),
          ('Adangal', (l) => l.docAdangal),
          ('Encumbrance certificate (EC)', (l) => l.docEc),
          ('FMB sketch', (l) => l.docFmb),
          ('Parent document', (l) => l.docParent),
          ('Sale deed', (l) => l.docSaleDeed),
          ('Approvals', (l) => l.docApprovals),
        ]),
        FormSectionDef(
          id: 'financial',
          title: (l) => l.formSectionFinancial,
          fields: [
            FormFieldDef(
              key: 'bp',
              type: FormFieldType.decimal,
              label: (l) => l.formFieldBrokeragePct,
              suffix: (_) => '%',
              helper: (l) => l.formFieldBrokeragePctHelp,
            ),
            FormFieldDef(
              key: 'brk',
              type: FormFieldType.autoCalculated,
              label: (l) => l.formFieldExpectedBrokerage,
            ),
            FormFieldDef(
              key: 'adv',
              type: FormFieldType.money,
              label: (l) => l.formFieldAdvanceReceived,
            ),
            FormFieldDef(
              key: 'loan',
              type: FormFieldType.checkbox,
              label: (l) => l.formFieldBankLoan,
            ),
            FormFieldDef(
              key: 'bankName',
              type: FormFieldType.text,
              label: (l) => l.formFieldBankName,
            ),
            FormFieldDef(
              key: 'loanNotes',
              type: FormFieldType.multiline,
              label: (l) => l.formFieldLoanNotes,
            ),
          ],
        ),
        _owner(),
        _remarks(),
        _media(),
      ];

  static List<FormSectionDef> _plot() => [
        _basic(
          extra: [
            FormFieldDef(
              key: 'plotNo',
              type: FormFieldType.text,
              label: (l) => l.formFieldPlotNumber,
            ),
            FormFieldDef(
              key: 'layout',
              type: FormFieldType.text,
              label: (l) => l.formFieldLayoutName,
            ),
          ],
        ),
        _location(),
        FormSectionDef(
          id: 'measurements',
          title: (l) => l.formSectionMeasurements,
          fields: [
            FormFieldDef(
              key: 'area',
              type: FormFieldType.unitArea,
              label: (l) => l.galleryFieldArea,
              required: true,
              units: const [
                AreaUnit.cents,
                AreaUnit.sqft,
                AreaUnit.grounds,
                AreaUnit.sqm,
              ],
            ),
            FormFieldDef(
              key: 'face',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldFacing,
              options: _facingOptions,
            ),
            FormFieldDef(
              key: 'dim',
              type: FormFieldType.text,
              label: (l) => l.formFieldDimensions,
              helper: (l) => l.formFieldDimensionsHelp,
            ),
            FormFieldDef(
              key: 'roadW',
              type: FormFieldType.text,
              label: (l) => l.formFieldRoadWidth,
              suffix: (l) => l.unitFtShort,
            ),
          ],
        ),
        FormSectionDef(
          id: 'pricing',
          title: (l) => l.formSectionPricing,
          fields: [
            FormFieldDef(
              key: 'price',
              type: FormFieldType.money,
              label: (l) => l.detailAskingPrice,
              required: true,
            ),
            FormFieldDef(
              key: 'pc',
              type: FormFieldType.autoCalculated,
              label: (l) => l.formFieldPricePerCent,
            ),
            FormFieldDef(
              key: 'ps',
              type: FormFieldType.autoCalculated,
              label: (l) => l.formFieldPricePerSqft,
            ),
          ],
        ),
        _documents([
          ('Patta', (l) => l.docPatta),
          ('Approvals', (l) => l.docApprovals),
          ('Encumbrance certificate (EC)', (l) => l.docEc),
        ]),
        _owner(),
        _remarks(),
        _media(),
      ];

  static List<FormSectionDef> _house() => [
        _basic(),
        _location(),
        FormSectionDef(
          id: 'measurements',
          title: (l) => l.formSectionMeasurements,
          fields: [
            FormFieldDef(
              key: 'sqft',
              type: FormFieldType.decimal,
              label: (l) => l.formFieldBuiltUpArea,
              suffix: (l) => l.unitSqftShort,
              isAreaSource: true,
            ),
            FormFieldDef(
              key: 'land',
              type: FormFieldType.decimal,
              label: (l) => l.formFieldLandArea,
              suffix: (l) => l.unitCentsShort,
            ),
          ],
        ),
        FormSectionDef(
          id: 'details',
          title: (l) => l.formSectionDetails,
          fields: [
            FormFieldDef(
              key: 'bed',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldBedrooms,
              options: _bedOptions,
            ),
            FormFieldDef(
              key: 'bath',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldBathrooms,
              options: _bedOptions,
            ),
            FormFieldDef(
              key: 'fl',
              type: FormFieldType.number,
              label: (l) => l.formFieldFloors,
            ),
            FormFieldDef(
              key: 'age',
              type: FormFieldType.number,
              label: (l) => l.formFieldBuildingAge,
              suffix: (l) => l.unitYearsShort,
            ),
          ],
        ),
        FormSectionDef(
          id: 'pricing',
          title: (l) => l.formSectionPricing,
          fields: [
            FormFieldDef(
              key: 'price',
              type: FormFieldType.money,
              label: (l) => l.detailAskingPrice,
              required: true,
            ),
            FormFieldDef(
              key: 'neg',
              type: FormFieldType.money,
              label: (l) => l.detailNegotiationPrice,
              helper: (l) => l.detailInternalPdfNote,
              isPrivate: true,
            ),
            FormFieldDef(
              key: 'ps',
              type: FormFieldType.autoCalculated,
              label: (l) => l.formFieldPricePerSqft,
            ),
          ],
        ),
        _documents([
          ('Patta', (l) => l.docPatta),
          ('Encumbrance certificate (EC)', (l) => l.docEc),
          ('Sale deed', (l) => l.docSaleDeed),
          ('Approvals', (l) => l.docApprovals),
        ]),
        _owner(),
        _remarks(),
        _media(),
      ];

  static List<FormSectionDef> _apartment() => [
        _basic(
          extra: [
            FormFieldDef(
              key: 'proj',
              type: FormFieldType.text,
              label: (l) => l.formFieldProjectName,
            ),
            FormFieldDef(
              key: 'flatNo',
              type: FormFieldType.text,
              label: (l) => l.formFieldFlatNumber,
            ),
          ],
        ),
        _location(),
        FormSectionDef(
          id: 'measurements',
          title: (l) => l.formSectionMeasurements,
          fields: [
            FormFieldDef(
              key: 'sqft',
              type: FormFieldType.decimal,
              label: (l) => l.formFieldSuperBuiltUpArea,
              suffix: (l) => l.unitSqftShort,
              isAreaSource: true,
            ),
            FormFieldDef(
              key: 'carpet',
              type: FormFieldType.decimal,
              label: (l) => l.formFieldCarpetArea,
              suffix: (l) => l.unitSqftShort,
            ),
            FormFieldDef(
              key: 'uds',
              type: FormFieldType.decimal,
              label: (l) => l.formFieldUds,
              suffix: (l) => l.unitSqftShort,
            ),
          ],
        ),
        FormSectionDef(
          id: 'details',
          title: (l) => l.formSectionDetails,
          fields: [
            FormFieldDef(
              key: 'bhk',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldBedrooms,
              options: _bedOptions,
            ),
            FormFieldDef(
              key: 'fl',
              type: FormFieldType.number,
              label: (l) => l.formFieldFloor,
            ),
            FormFieldDef(
              key: 'tf',
              type: FormFieldType.number,
              label: (l) => l.formFieldTotalFloors,
            ),
            FormFieldDef(
              key: 'face',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldFacing,
              options: _facingOptions,
            ),
            FormFieldDef(
              key: 'park',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldParking,
              options: [
                FormOption(value: 'None', label: (l) => l.optParkingNone),
                FormOption(value: 'Bike', label: (l) => l.optParkingBike),
                FormOption(value: 'Car', label: (l) => l.optParkingCar),
                FormOption(value: 'Bike and car', label: (l) => l.optParkingBoth),
              ],
            ),
            FormFieldDef(
              key: 'builder',
              type: FormFieldType.text,
              label: (l) => l.formFieldBuilder,
            ),
            FormFieldDef(
              key: 'rera',
              type: FormFieldType.text,
              label: (l) => l.formFieldRera,
            ),
          ],
        ),
        FormSectionDef(
          id: 'pricing',
          title: (l) => l.formSectionPricing,
          fields: [
            FormFieldDef(
              key: 'price',
              type: FormFieldType.money,
              label: (l) => l.detailAskingPrice,
              required: true,
            ),
            FormFieldDef(
              key: 'maint',
              type: FormFieldType.money,
              label: (l) => l.formFieldMaintenance,
              helper: (l) => l.formFieldMaintenanceHelp,
            ),
            FormFieldDef(
              key: 'ps',
              type: FormFieldType.autoCalculated,
              label: (l) => l.formFieldPricePerSqft,
            ),
          ],
        ),
        _documents([
          ('Sale deed', (l) => l.docSaleDeed),
          ('Approvals', (l) => l.docApprovals),
          ('Encumbrance certificate (EC)', (l) => l.docEc),
        ]),
        _owner(),
        _remarks(),
        _media(),
      ];

  static List<FormSectionDef> _rental() => [
        _basic(),
        _location(),
        FormSectionDef(
          id: 'measurements',
          title: (l) => l.formSectionMeasurements,
          fields: [
            FormFieldDef(
              key: 'sqft',
              type: FormFieldType.decimal,
              label: (l) => l.formFieldBuiltUpArea,
              suffix: (l) => l.unitSqftShort,
              isAreaSource: true,
            ),
          ],
        ),
        FormSectionDef(
          id: 'details',
          title: (l) => l.formSectionDetails,
          fields: [
            FormFieldDef(
              key: 'bhk',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldBedrooms,
              options: _bedOptions,
            ),
            FormFieldDef(
              key: 'furn',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldFurnishing,
              options: [
                FormOption(value: 'Unfurnished', label: (l) => l.optFurnUnfurnished),
                FormOption(value: 'Semi-furnished', label: (l) => l.optFurnSemi),
                FormOption(value: 'Furnished', label: (l) => l.optFurnFull),
              ],
            ),
            FormFieldDef(
              key: 'ten',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldPreferredTenant,
              options: [
                FormOption(value: 'Family', label: (l) => l.optTenantFamily),
                FormOption(value: 'Bachelors', label: (l) => l.optTenantBachelors),
                FormOption(value: 'Any', label: (l) => l.optTenantAny),
              ],
            ),
            FormFieldDef(
              key: 'lease',
              type: FormFieldType.text,
              label: (l) => l.formFieldLeaseDuration,
            ),
          ],
        ),
        FormSectionDef(
          id: 'pricing',
          title: (l) => l.formSectionPricing,
          fields: [
            FormFieldDef(
              key: 'price',
              type: FormFieldType.money,
              label: (l) => l.formFieldMonthlyRent,
              required: true,
            ),
            FormFieldDef(
              key: 'dep',
              type: FormFieldType.money,
              label: (l) => l.formFieldSecurityDeposit,
            ),
          ],
        ),
        _owner(),
        _remarks(),
        _media(),
      ];

  static List<FormSectionDef> _commercial() => [
        _basic(),
        _location(),
        FormSectionDef(
          id: 'measurements',
          title: (l) => l.formSectionMeasurements,
          fields: [
            FormFieldDef(
              key: 'sqft',
              type: FormFieldType.decimal,
              label: (l) => l.formFieldBuiltUpArea,
              suffix: (l) => l.unitSqftShort,
              isAreaSource: true,
            ),
            FormFieldDef(
              key: 'front',
              type: FormFieldType.decimal,
              label: (l) => l.formFieldFrontage,
              suffix: (l) => l.unitFtShort,
            ),
          ],
        ),
        FormSectionDef(
          id: 'details',
          title: (l) => l.formSectionDetails,
          fields: [
            FormFieldDef(
              key: 'type',
              type: FormFieldType.dropdown,
              label: (l) => l.formFieldCommercialType,
              options: [
                FormOption(value: 'Shop', label: (l) => l.optCommShop),
                FormOption(value: 'Office', label: (l) => l.optCommOffice),
                FormOption(value: 'Warehouse', label: (l) => l.optCommWarehouse),
                FormOption(value: 'Showroom', label: (l) => l.optCommShowroom),
              ],
            ),
            FormFieldDef(
              key: 'fl',
              type: FormFieldType.text,
              label: (l) => l.formFieldFloor,
            ),
          ],
        ),
        FormSectionDef(
          id: 'pricing',
          title: (l) => l.formSectionPricing,
          fields: [
            FormFieldDef(
              key: 'price',
              type: FormFieldType.money,
              label: (l) => l.detailAskingPrice,
              required: true,
            ),
            FormFieldDef(
              key: 'ps',
              type: FormFieldType.autoCalculated,
              label: (l) => l.formFieldPricePerSqft,
            ),
            FormFieldDef(
              key: 'rent',
              type: FormFieldType.money,
              label: (l) => l.formFieldExpectedRent,
              helper: (l) => l.formFieldExpectedRentHelp,
            ),
          ],
        ),
        _documents([
          ('Sale deed', (l) => l.docSaleDeed),
          ('Approvals', (l) => l.docApprovals),
          ('Encumbrance certificate (EC)', (l) => l.docEc),
        ]),
        _owner(),
        _remarks(),
        _media(),
      ];

  static List<FormSectionDef> _custom(CustomCategoryDefinition? custom) {
    final customFields = custom?.fields ?? const <CustomFieldDefinition>[];
    return [
      _basic(),
      _location(),
      FormSectionDef(
        id: 'measurements',
        title: (l) => l.formSectionMeasurements,
        fields: [
          FormFieldDef(
            key: 'area',
            type: FormFieldType.unitArea,
            label: (l) => l.galleryFieldArea,
            required: false,
            units: const [
              AreaUnit.cents,
              AreaUnit.acres,
              AreaUnit.sqft,
              AreaUnit.grounds,
            ],
          ),
        ],
      ),
      if (customFields.isNotEmpty)
        FormSectionDef(
          id: 'custom_fields',
          title: (l) => custom?.name.isNotEmpty == true
              ? custom!.name
              : l.formCustomFieldsSection,
          fields: customFields.map((cf) {
            final fieldType = switch (cf.type) {
              CustomFieldType.text => FormFieldType.text,
              CustomFieldType.number => FormFieldType.number,
              CustomFieldType.date => FormFieldType.date,
              CustomFieldType.yesNo => FormFieldType.yesNo,
              CustomFieldType.choice => FormFieldType.text,
            };
            return FormFieldDef(
              key: 'cf:${cf.id}',
              type: fieldType,
              label: (_) => cf.name,
              literalLabel: cf.name,
              required: cf.required,
            );
          }).toList(),
        ),
      FormSectionDef(
        id: 'pricing',
        title: (l) => l.formSectionPricing,
        fields: [
          FormFieldDef(
            key: 'price',
            type: FormFieldType.money,
            label: (l) => l.detailAskingPrice,
            required: true,
          ),
          FormFieldDef(
            key: 'neg',
            type: FormFieldType.money,
            label: (l) => l.detailNegotiationPrice,
            helper: (l) => l.detailInternalPdfNote,
            isPrivate: true,
          ),
        ],
      ),
      _owner(),
      _remarks(),
      _media(),
    ];
  }
}
