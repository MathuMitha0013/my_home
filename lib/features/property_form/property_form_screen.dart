import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/area_converter.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../data/repositories/property_draft_store.dart';
import '../../data/services/location_service.dart';
import '../../domain/entities/property.dart';
import '../../domain/entities/property_enums.dart';
import '../../domain/entities/settings.dart';
import '../properties/providers/property_providers.dart';
import '../properties/utils/property_formatters.dart';
import '../settings/providers/settings_providers.dart';
import 'property_form_field_builder.dart';
import 'property_form_schema.dart';
import 'providers/property_form_providers.dart';

/// Schema-driven Add / Edit Property form supporting all 6 categories + custom categories.
class PropertyFormScreen extends ConsumerStatefulWidget {
  const PropertyFormScreen({
    super.key,
    this.category,
    this.propertyId,
    this.customCategoryId,
  });

  final PropertyCategoryType? category;
  final String? propertyId;
  final String? customCategoryId;

  bool get isEdit => propertyId != null;

  @override
  ConsumerState<PropertyFormScreen> createState() => _PropertyFormScreenState();
}

class _PropertyFormScreenState extends ConsumerState<PropertyFormScreen> {
  final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{};
  final Map<String, String?> _dropdownValues = <String, String?>{};
  final Map<String, bool> _boolValues = <String, bool>{};
  final Map<String, String> _errors = <String, String>{};
  final Map<String, int> _sectionErrorCounts = <String, int>{};
  final Map<String, bool> _expandedSections = <String, bool>{};
  final Map<String, GlobalKey> _fieldKeys = <String, GlobalKey>{};
  final Set<String> _selectedFacilities = <String>{};
  final Map<String, DocumentStatus> _documentStatuses =
      <String, DocumentStatus>{};
  final ScrollController _scrollController = ScrollController();

  PropertyCategoryType _category = PropertyCategoryType.land;
  String? _customCategoryId;
  PropertyEntity? _editingProperty;
  PropertyFormDraft? _pendingDraft;
  AreaUnit _areaUnit = AreaUnit.cents;
  bool _loaded = false;
  bool _dirty = false;
  bool _savingDraft = false;
  String? _autoSavedTime;
  Timer? _autoSaveTimer;

  CustomCategoryDefinition? _resolveCustomCategory() {
    if (_category != PropertyCategoryType.custom) return null;
    final list = ref.read(settingsProvider).customCategories;
    if (list.isEmpty) return null;
    final targetId = _customCategoryId;
    if (targetId != null && targetId.isNotEmpty) {
      for (final c in list) {
        if (c.id == targetId) return c;
      }
    }
    return null;
  }

  String get _draftKey => PropertyDraftStore.draftKeyFor(
        category: _category,
        propertyId: widget.propertyId,
        customCategoryId: _customCategoryId,
      );

  @override
  void initState() {
    super.initState();
    _initForm();
  }

  Future<void> _initForm() async {
    _customCategoryId = widget.customCategoryId;
    if (widget.propertyId != null) {
      final p = await ref.read(getPropertyByIdUseCaseProvider)(widget.propertyId!);
      if (!mounted) return;
      if (p != null) {
        _editingProperty = p;
        _category = p.category;
        _customCategoryId = _customCategoryId ?? p.customCategoryId;
        _populateFromEntity(p);
      }
    } else {
      _category = widget.category ?? PropertyCategoryType.land;
      _dropdownValues['status'] = PropertyStatus.available.name;
      _dropdownValues['purpose'] = _category == PropertyCategoryType.rentals
          ? PropertyPurpose.rent.name
          : PropertyPurpose.sale.name;
    }

    PropertyFormDraft? existingDraft;
    try {
      existingDraft = await ref.read(propertyDraftStoreProvider).loadDraft(_draftKey);
    } catch (_) {
      // Ignore draft load errors if DB closed during navigation.
    }
    if (!mounted) return;

    final customCat = _resolveCustomCategory();
    final sections = PropertyFormSchemas.forCategory(
      _category,
      customCategory: customCat,
    );
    for (var i = 0; i < sections.length; i++) {
      _expandedSections.putIfAbsent(sections[i].id, () => i < 4);
    }

    setState(() {
      _pendingDraft = existingDraft;
      _loaded = true;
    });
  }

  void _populateFromEntity(PropertyEntity p) {
    _setCtrl('name', p.name);
    _dropdownValues['purpose'] = p.purpose.name;
    _dropdownValues['status'] = p.status.name;
    _setCtrl('desc', p.description);
    _setCtrl('village', p.village);
    _setCtrl('taluk', p.taluk);
    _setCtrl('city', p.city);
    _dropdownValues['district'] = p.district.isEmpty ? null : p.district;
    _setCtrl('street', p.streetArea);
    _setCtrl('pin', p.pincode);
    _setCtrl('landmark', p.landmark);
    _setCtrl('survey', p.surveyNumber);
    _setCtrl('gps', p.gpsCoordinates);
    _setCtrl('mapLink', p.mapLink);
    _areaUnit = p.primaryUnit;
    if (p.areaSqFtX100 > 0) {
      final val = AreaConverter.fromCanonical(p.areaSqFtX100, _areaUnit);
      _setCtrl('area', val == val.roundToDouble() ? val.toInt().toString() : val.toStringAsFixed(2));
    }
    if (p.builtUpSqFtX100 > 0) {
      _setCtrl('sqft', (p.builtUpSqFtX100 / 100.0).round().toString());
    }
    if (p.carpetSqFtX100 > 0) {
      _setCtrl('carpet', (p.carpetSqFtX100 / 100.0).round().toString());
    }
    if (p.udsSqFtX100 > 0) {
      _setCtrl('uds', (p.udsSqFtX100 / 100.0).round().toString());
    }
    if (p.landAreaCents > 0) {
      _setCtrl('land', p.landAreaCents.toString());
    }
    if (p.frontageFt > 0) {
      _setCtrl('front', p.frontageFt.toString());
    }
    _setCtrl('dim', p.dimensions);
    _dropdownValues['face'] = p.facing.name;
    _setCtrl('roadW', p.roadWidthFt);
    _setCtrl('roadAcc', p.roadAccess);
    _setCtrl('shape', p.landShape);
    _setCtrl('proj', p.projectName);
    _setCtrl('plotNo', p.plotNumber);
    _setCtrl('layout', p.layoutName);
    _setCtrl('flatNo', p.flatNumber);
    _setCtrl('builder', p.builderName);
    _setCtrl('rera', p.reraNumber);
    _setCtrl('lease', p.leaseDuration);
    if (p.bedrooms.isNotEmpty) _dropdownValues['bhk'] = p.bedrooms;
    if (p.bedrooms.isNotEmpty) _dropdownValues['bed'] = p.bedrooms;
    if (p.bathrooms.isNotEmpty) _dropdownValues['bath'] = p.bathrooms;
    _setCtrl('fl', p.floors.isNotEmpty ? p.floors : p.floor);
    _setCtrl('tf', p.totalFloors);
    _setCtrl('age', p.buildingAgeYears);
    if (p.parking.isNotEmpty) _dropdownValues['park'] = p.parking;
    if (p.furnishing.isNotEmpty) _dropdownValues['furn'] = p.furnishing;
    if (p.preferredTenant.isNotEmpty) _dropdownValues['ten'] = p.preferredTenant;
    if (p.commercialType.isNotEmpty) _dropdownValues['type'] = p.commercialType;

    _setCtrl('price', MoneyFormatter.paiseToInputRupees(p.askingPricePaise));
    if (p.negotiationPricePaise != null && p.negotiationPricePaise! > 0) {
      _setCtrl('neg', MoneyFormatter.paiseToInputRupees(p.negotiationPricePaise!));
    }
    if (p.guidelineValuePaise > 0) {
      _setCtrl('guideline', MoneyFormatter.paiseToInputRupees(p.guidelineValuePaise));
    }
    if (p.marketValuePaise > 0) {
      _setCtrl('market', MoneyFormatter.paiseToInputRupees(p.marketValuePaise));
    }
    if (p.maintenancePaise > 0) {
      _setCtrl('maint', MoneyFormatter.paiseToInputRupees(p.maintenancePaise));
    }
    if (p.securityDepositPaise > 0) {
      _setCtrl('dep', MoneyFormatter.paiseToInputRupees(p.securityDepositPaise));
    }
    if (p.expectedRentPaise > 0) {
      _setCtrl('rent', MoneyFormatter.paiseToInputRupees(p.expectedRentPaise));
    }
    if (p.advancePaise > 0) {
      _setCtrl('adv', MoneyFormatter.paiseToInputRupees(p.advancePaise));
    }
    if (p.brokeragePercent > 0) {
      _setCtrl(
        'bp',
        p.brokeragePercent == p.brokeragePercent.roundToDouble()
            ? p.brokeragePercent.toInt().toString()
            : p.brokeragePercent.toString(),
      );
    }
    _boolValues['loan'] = p.bankLoanAvailable;
    _setCtrl('bankName', p.bankName);
    _setCtrl('loanNotes', p.loanNotes);

    _selectedFacilities
      ..clear()
      ..addAll(p.facilities);
    _documentStatuses
      ..clear()
      ..addAll(p.documents);

    for (final entry in p.customFieldValues.entries) {
      _setCtrl('cf:${entry.key}', entry.value);
      _dropdownValues['cf:${entry.key}'] = entry.value;
    }

    _setCtrl('oname', p.ownerName);
    _setCtrl('ophone', p.ownerPhone);
    _setCtrl('oalt', p.ownerAltPhone);
    _setCtrl('rem', p.internalRemarks);
  }

  void _setCtrl(String key, String value) {
    _controllers.putIfAbsent(key, TextEditingController.new).text = value;
  }

  String _val(String key) => _controllers[key]?.text.trim() ?? '';

  int get _canonicalSqFtX100 {
    final areaStr = _val('area');
    if (areaStr.isNotEmpty) {
      final v = double.tryParse(areaStr) ?? 0;
      return AreaConverter.toCanonicalSqFtX100(v, _areaUnit);
    }
    final sqftStr = _val('sqft');
    if (sqftStr.isNotEmpty) {
      final v = double.tryParse(sqftStr) ?? 0;
      return AreaConverter.toCanonicalSqFtX100(v, AreaUnit.sqft);
    }
    return 0;
  }

  PropertyFormDraft _buildDraftSnapshot() {
    return PropertyFormDraft(
      draftKey: _draftKey,
      savedAtUtc: DateTime.now().toUtc(),
      areaUnit: _areaUnit,
      customCategoryId: _customCategoryId,
      textValues: {
        for (final e in _controllers.entries) e.key: e.value.text,
      },
      dropdownValues: Map<String, String?>.from(_dropdownValues),
      boolValues: Map<String, bool>.from(_boolValues),
      facilities: _selectedFacilities.toList(),
      documentStatuses: {
        for (final e in _documentStatuses.entries) e.key: e.value.name,
      },
    );
  }

  Future<void> _restorePendingDraft() async {
    final draft = _pendingDraft;
    if (draft == null) return;
    _customCategoryId = draft.customCategoryId ?? _customCategoryId;
    _areaUnit = draft.areaUnit;
    for (final entry in draft.textValues.entries) {
      _setCtrl(entry.key, entry.value);
    }
    _dropdownValues
      ..clear()
      ..addAll(draft.dropdownValues);
    _boolValues
      ..clear()
      ..addAll(draft.boolValues);
    _selectedFacilities
      ..clear()
      ..addAll(draft.facilities);
    _documentStatuses.clear();
    for (final entry in draft.documentStatuses.entries) {
      _documentStatuses[entry.key] = DocumentStatus.values.firstWhere(
        (d) => d.name == entry.value,
        orElse: () => DocumentStatus.notAvailable,
      );
    }
    setState(() {
      _pendingDraft = null;
      _dirty = true;
    });
    if (mounted) {
      showAppSnackBar(
        context: context,
        message: context.l10n.formDraftRestored,
        actionLabel: context.l10n.actionDismiss,
      );
    }
  }

  Future<void> _discardPendingDraft() async {
    setState(() => _pendingDraft = null);
    try {
      await ref.read(propertyDraftStoreProvider).clearDraft(_draftKey);
    } catch (_) {}
  }

  void _touch() {
    _dirty = true;
    _autoSaveTimer?.cancel();
    setState(() => _savingDraft = true);
    _autoSaveTimer = Timer(const Duration(milliseconds: 700), () async {
      if (!mounted) return;
      try {
        await ref.read(propertyDraftStoreProvider).saveDraft(_buildDraftSnapshot());
      } catch (_) {}
      if (!mounted) return;
      setState(() {
        _savingDraft = false;
        _autoSavedTime = DateFormat('HH:mm').format(DateTime.now());
      });
    });
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    _scrollController.dispose();
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _handleClose() async {
    if (!_dirty) {
      context.pop();
      return;
    }
    final l10n = context.l10n;
    final name = _val('name').isEmpty
        ? l10n.formDiscardDefaultName
        : _val('name');
    final discard = await showAppConfirmDialog(
      context: context,
      title: l10n.formDiscardTitle,
      message: l10n.formDiscardBody(name),
      cancelLabel: l10n.formKeepEditing,
      confirmLabel: l10n.formDiscardChanges,
      destructive: true,
    );
    if (discard && mounted) {
      try {
        await ref.read(propertyDraftStoreProvider).clearDraft(_draftKey);
      } catch (_) {}
      if (mounted) {
        context.pop();
      }
    }
  }

  static String _normalizePhone(String raw) {
    final compact = raw.replaceAll(RegExp(r'\s+'), '');
    if (compact.startsWith('+91') && compact.length == 13) {
      return compact.substring(3);
    }
    return compact;
  }

  bool _validateAndScroll() {
    final l10n = context.l10n;
    final sections = PropertyFormSchemas.forCategory(
      _category,
      customCategory: _resolveCustomCategory(),
    );
    _errors.clear();
    _sectionErrorCounts.clear();

    String? firstErrorKey;

    for (final sec in sections) {
      var count = 0;
      for (final field in sec.fields) {
        String? error;
        final labelLower = field.resolveLabel(l10n).toLowerCase();

        if (field.type == FormFieldType.dropdown) {
          final v = _dropdownValues[field.key];
          if (field.required && (v == null || v.isEmpty)) {
            error = l10n.formErrRequiredSelect(labelLower);
          }
        } else if (field.type == FormFieldType.unitArea) {
          final v = _val('area');
          if (field.required && v.isEmpty) {
            error = l10n.formErrRequiredEnter(labelLower);
          }
        } else if (field.type == FormFieldType.gps) {
          final v = _val(field.key);
          if (v.isNotEmpty && GpsCoordinateHelper.tryParse(v) == null) {
            error = l10n.formErrGpsRange;
          }
        } else if (field.type == FormFieldType.text ||
            field.type == FormFieldType.number ||
            field.type == FormFieldType.decimal ||
            field.type == FormFieldType.money ||
            field.type == FormFieldType.phone ||
            field.type == FormFieldType.date) {
          final v = _val(field.key);
          if (field.required && v.isEmpty) {
            error = l10n.formErrRequiredEnter(labelLower);
          } else if (field.key == 'price' && v.isNotEmpty) {
            final paise = MoneyFormatter.parseRupeesToPaise(v) ?? 0;
            if (paise <= 0) error = l10n.formErrPricePositive;
          } else if (field.key == 'neg' && v.isNotEmpty) {
            final negPaise = MoneyFormatter.parseRupeesToPaise(v) ?? 0;
            final askPaise =
                MoneyFormatter.parseRupeesToPaise(_val('price')) ?? 0;
            if (askPaise > 0 && negPaise > askPaise) {
              error = l10n.formErrNegAboveAsking;
            }
          } else if (field.key == 'pin' &&
              v.isNotEmpty &&
              !RegExp(r'^\d{6}$').hasMatch(v)) {
            error = l10n.formErrPincodeDigits;
          } else if (field.key == 'age' && v.isNotEmpty) {
            final numVal = int.tryParse(v);
            final curYear = DateTime.now().year;
            if (numVal != null &&
                numVal >= 1000 &&
                (numVal < 1900 || numVal > curYear)) {
              error = l10n.formErrConstructionYear(curYear);
            }
          } else if (field.type == FormFieldType.phone && v.isNotEmpty) {
            final normalized = _normalizePhone(v);
            if (!RegExp(r'^\d{10}$').hasMatch(normalized)) {
              error = l10n.formErrPhoneDigits;
            }
          }
        }

        if (error != null) {
          _errors[field.key] = error;
          count++;
          firstErrorKey ??= field.key;
        }
      }

      if (count > 0) {
        _sectionErrorCounts[sec.id] = count;
        _expandedSections[sec.id] = true;
      }
    }

    setState(() {});

    if (firstErrorKey != null) {
      final ctx = _fieldKeys[firstErrorKey]?.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          alignment: 0.3,
          duration: AppDurations.motion,
        );
      } else if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: AppDurations.motion,
          curve: Curves.easeOut,
        );
      }
      final totalErrors = _errors.length;
      showAppSnackBar(
        context: context,
        message: l10n.formFixFieldsToSave(totalErrors),
        actionLabel: l10n.actionDismiss,
      );
      return false;
    }

    return true;
  }

  Future<void> _save() async {
    if (!_validateAndScroll()) return;
    final l10n = context.l10n;
    final now = DateTime.now().toUtc();

    final statusName = _dropdownValues['status'] ?? PropertyStatus.available.name;
    final status = PropertyStatus.values.firstWhere(
      (s) => s.name == statusName,
      orElse: () => PropertyStatus.available,
    );

    final purposeName = _dropdownValues['purpose'] ??
        (_category == PropertyCategoryType.rentals
            ? PropertyPurpose.rent.name
            : PropertyPurpose.sale.name);
    final purpose = PropertyPurpose.values.firstWhere(
      (p) => p.name == purposeName,
      orElse: () => PropertyPurpose.sale,
    );

    final facingName = _dropdownValues['face'] ?? PropertyFacing.east.name;
    final facing = PropertyFacing.values.firstWhere(
      (f) => f.name == facingName,
      orElse: () => PropertyFacing.east,
    );

    final askingPaise =
        MoneyFormatter.parseRupeesToPaise(_val('price')) ?? 0;
    final negPaise = _val('neg').isEmpty
        ? null
        : MoneyFormatter.parseRupeesToPaise(_val('neg'));
    final parsedGps = GpsCoordinateHelper.tryParse(_val('gps'));

    final customCat = _resolveCustomCategory();
    final customFieldValues = <String, String>{};
    if (customCat != null) {
      for (final cf in customCat.fields) {
        final key = 'cf:${cf.id}';
        final val = cf.type == CustomFieldType.yesNo
            ? (_dropdownValues[key] ?? '')
            : _val(key);
        if (val.isNotEmpty) {
          customFieldValues[cf.id] = val;
        }
      }
    }

    final base = _editingProperty;
    final entity = PropertyEntity(
      id: base?.id ?? '',
      code: base?.code ?? '',
      name: _val('name'),
      category: _category,
      purpose: purpose,
      status: status,
      description: _val('desc'),
      village: _val('village'),
      taluk: _val('taluk'),
      city: _val('city'),
      district: _dropdownValues['district'] ?? '',
      streetArea: _val('street'),
      pincode: _val('pin'),
      landmark: _val('landmark'),
      surveyNumber: _val('survey'),
      gpsCoordinates: _val('gps'),
      latitude: parsedGps?.latitude,
      longitude: parsedGps?.longitude,
      mapLink: _val('mapLink'),
      primaryUnit: _controllers.containsKey('area') ? _areaUnit : AreaUnit.sqft,
      areaSqFtX100: _canonicalSqFtX100,
      builtUpSqFtX100: _val('sqft').isEmpty
          ? 0
          : AreaConverter.toCanonicalSqFtX100(
              double.tryParse(_val('sqft')) ?? 0,
              AreaUnit.sqft,
            ),
      carpetSqFtX100: _val('carpet').isEmpty
          ? 0
          : AreaConverter.toCanonicalSqFtX100(
              double.tryParse(_val('carpet')) ?? 0,
              AreaUnit.sqft,
            ),
      udsSqFtX100: _val('uds').isEmpty
          ? 0
          : AreaConverter.toCanonicalSqFtX100(
              double.tryParse(_val('uds')) ?? 0,
              AreaUnit.sqft,
            ),
      landAreaCents: double.tryParse(_val('land')) ?? 0,
      frontageFt: double.tryParse(_val('front')) ?? 0,
      dimensions: _val('dim'),
      facing: facing,
      roadWidthFt: _val('roadW'),
      roadAccess: _val('roadAcc'),
      landShape: _val('shape'),
      projectName: _val('proj'),
      plotNumber: _val('plotNo'),
      layoutName: _val('layout'),
      flatNumber: _val('flatNo'),
      builderName: _val('builder'),
      reraNumber: _val('rera'),
      leaseDuration: _val('lease'),
      bedrooms: _dropdownValues['bhk'] ?? _dropdownValues['bed'] ?? '',
      bathrooms: _dropdownValues['bath'] ?? '',
      floors: _category == PropertyCategoryType.houses ? _val('fl') : '',
      floor: _category != PropertyCategoryType.houses ? _val('fl') : '',
      totalFloors: _val('tf'),
      buildingAgeYears: _val('age'),
      parking: _dropdownValues['park'] ?? '',
      furnishing: _dropdownValues['furn'] ?? '',
      preferredTenant: _dropdownValues['ten'] ?? '',
      commercialType: _dropdownValues['type'] ?? '',
      askingPricePaise: askingPaise,
      negotiationPricePaise: negPaise,
      guidelineValuePaise:
          MoneyFormatter.parseRupeesToPaise(_val('guideline')) ?? 0,
      marketValuePaise:
          MoneyFormatter.parseRupeesToPaise(_val('market')) ?? 0,
      maintenancePaise:
          MoneyFormatter.parseRupeesToPaise(_val('maint')) ?? 0,
      securityDepositPaise:
          MoneyFormatter.parseRupeesToPaise(_val('dep')) ?? 0,
      expectedRentPaise:
          MoneyFormatter.parseRupeesToPaise(_val('rent')) ?? 0,
      advancePaise: MoneyFormatter.parseRupeesToPaise(_val('adv')) ?? 0,
      brokeragePercent: double.tryParse(_val('bp')) ?? 0,
      bankLoanAvailable: _boolValues['loan'] ?? false,
      bankName: _val('bankName'),
      loanNotes: _val('loanNotes'),
      facilities: _selectedFacilities.toList(),
      documents: Map<String, DocumentStatus>.from(_documentStatuses),
      customCategoryId: customCat?.id ?? base?.customCategoryId,
      customCategoryName: customCat?.name ?? base?.customCategoryName ?? '',
      customFieldValues: customFieldValues,
      ownerName: _val('oname'),
      ownerPhone: _normalizePhone(_val('ophone')),
      ownerAltPhone: _normalizePhone(_val('oalt')),
      internalRemarks: _val('rem'),
      isFavorite: base?.isFavorite ?? false,
      isShortlisted: base?.isShortlisted ?? false,
      isArchived: base?.isArchived ?? false,
      createdAtUtc: base?.createdAtUtc ?? now,
      updatedAtUtc: now,
      photoCount: base?.photoCount ?? 0,
      visits: base?.visits ?? const [],
      priceHistory: base?.priceHistory ?? const [],
      notes: base?.notes ?? const [],
    );

    await ref.read(savePropertyUseCaseProvider)(entity);
    try {
      await ref.read(propertyDraftStoreProvider).clearDraft(_draftKey);
    } catch (_) {}
    _dirty = false;
    if (mounted) {
      final msg = widget.isEdit ? l10n.formChangesSaved : l10n.galleryPropertySaved;
      context.pop();
      showAppSnackBar(
        context: context,
        message: msg,
        actionLabel: l10n.actionDismiss,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final customCat = _resolveCustomCategory();
    final sections = PropertyFormSchemas.forCategory(
      _category,
      customCategory: customCat,
    );

    final categoryTitle = customCat?.name.isNotEmpty == true
        ? customCat!.name.toLowerCase()
        : PropertyFormatters.categoryLabel(l10n, _category).toLowerCase();
    final title = widget.isEdit
        ? l10n.formEditTitle(categoryTitle)
        : l10n.formAddTitle(categoryTitle);
    final subtitle = _editingProperty?.code ?? l10n.formNewProperty;

    final statusText = _savingDraft
        ? l10n.saving
        : (_autoSavedTime != null
            ? l10n.autoSavedAt(_autoSavedTime!)
            : l10n.autoSaved);

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _handleClose();
      },
      child: Scaffold(
        backgroundColor: colors.bg,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(
                title: title,
                subtitle: subtitle,
                leadingIcon: AppIconType.close,
                leadingTooltip: l10n.actionClose,
                onLeadingPressed: _handleClose,
              ),
              if (_pendingDraft != null && _loaded)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenMargin,
                    AppSpacing.xs,
                    AppSpacing.screenMargin,
                    AppSpacing.xs,
                  ),
                  child: AppCard(
                    padding: const EdgeInsets.all(AppSpacing.cardGap),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.formDraftFoundTitle,
                          style: context.textStyles.bodyStrong,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          l10n.formDraftFoundBody(
                            DateFormat('dd MMM, HH:mm')
                                .format(_pendingDraft!.savedAtUtc.toLocal()),
                          ),
                          style: context.textStyles.caption,
                        ),
                        const SizedBox(height: AppSpacing.unit),
                        Row(
                          children: [
                            Expanded(
                              child: AppButton(
                                label: l10n.formStartFresh,
                                variant: AppButtonVariant.secondary,
                                minHeight: AppSpacing.filterChipMinHeight,
                                onPressed: _discardPendingDraft,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.unit),
                            Expanded(
                              child: AppButton(
                                label: l10n.formRestoreDraft,
                                minHeight: AppSpacing.filterChipMinHeight,
                                onPressed: _restorePendingDraft,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              Expanded(
                child: !_loaded
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.separated(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenMargin,
                          AppSpacing.unit,
                          AppSpacing.screenMargin,
                          AppSpacing.section,
                        ),
                        itemCount: sections.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.cardGap),
                        itemBuilder: (context, index) {
                          final sec = sections[index];
                          final expanded = _expandedSections[sec.id] ?? false;
                          final errCount = _sectionErrorCounts[sec.id] ?? 0;

                          return AppCollapsibleSection(
                            title: sec.title(l10n),
                            expanded: expanded,
                            errorCount: errCount,
                            onToggle: () => setState(
                              () => _expandedSections[sec.id] = !expanded,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: sec.fields.map((field) {
                                final key = _fieldKeys.putIfAbsent(
                                  field.key,
                                  GlobalKey.new,
                                );
                                return PropertyFormFieldBuilder(
                                  field: field,
                                  fieldKey: key,
                                  controllers: _controllers,
                                  dropdownValues: _dropdownValues,
                                  selectedFacilities: _selectedFacilities,
                                  documentStatuses: _documentStatuses,
                                  selectedAreaUnit: _areaUnit,
                                  canonicalSqFtX100: _canonicalSqFtX100,
                                  errors: _errors,
                                  boolValues: _boolValues,
                                  onTextChanged: (k) {
                                    _errors.remove(k);
                                    _touch();
                                  },
                                  onDropdownChanged: (k, v) {
                                    setState(() {
                                      _dropdownValues[k] = v;
                                      _errors.remove(k);
                                    });
                                    _touch();
                                  },
                                  onBoolChanged: (k, v) {
                                    setState(() {
                                      _boolValues[k] = v;
                                    });
                                    _touch();
                                  },
                                  onFacilityToggled: (name) {
                                    setState(() {
                                      if (!_selectedFacilities.remove(name)) {
                                        _selectedFacilities.add(name);
                                      }
                                    });
                                    _touch();
                                  },
                                  onDocumentChanged: (docKey, status) {
                                    setState(() {
                                      _documentStatuses[docKey] = status;
                                    });
                                    _touch();
                                  },
                                  onUnitChanged: (u) {
                                    final currentCanonical = _canonicalSqFtX100;
                                    setState(() {
                                      _areaUnit = u;
                                      if (currentCanonical > 0) {
                                        final converted = AreaConverter.fromCanonical(
                                          currentCanonical,
                                          u,
                                        );
                                        _setCtrl(
                                          'area',
                                          converted == converted.roundToDouble()
                                              ? converted.toInt().toString()
                                              : converted.toStringAsFixed(2),
                                        );
                                      }
                                    });
                                    _touch();
                                  },
                                  onCaptureGps: () async {
                                    final pos = await ref
                                        .read(locationGatewayProvider)
                                        .captureCurrentPosition();
                                    if (!context.mounted) return;
                                    if (pos == null) {
                                      showAppSnackBar(
                                        context: context,
                                        message: l10n.formGpsUnavailable,
                                        actionLabel: l10n.actionDismiss,
                                      );
                                      return;
                                    }
                                    _setCtrl('gps', pos.toFormattedString());
                                    _errors.remove('gps');
                                    _touch();
                                    showAppSnackBar(
                                      context: context,
                                      message: l10n.formLocationCaptured,
                                      actionLabel: l10n.actionDismiss,
                                    );
                                  },
                                  onOpenMediaTab: _editingProperty == null
                                      ? null
                                      : (tabIndex) => context.push(
                                            AppRoutes.propertyMedia(
                                              _editingProperty!.id,
                                              initialTab: tabIndex,
                                            ),
                                          ),
                                );
                              }).toList(),
                            ),
                          );
                        },
                      ),
              ),
              AppSaveBar(
                statusText: statusText,
                saveLabel: widget.isEdit
                    ? l10n.formSaveChanges
                    : l10n.actionSaveProperty,
                onSave: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
