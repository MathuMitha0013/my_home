import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/area_converter.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/contact.dart';
import '../../domain/entities/property_enums.dart';
import '../properties/utils/property_formatters.dart';
import 'providers/contact_providers.dart';

/// Add / Edit form for Customer or Owner matching `#v-fm` in Batch 5 HTML.
class ContactFormScreen extends ConsumerStatefulWidget {
  const ContactFormScreen({
    super.key,
    required this.isOwner,
    this.contactId,
  });

  final bool isOwner;
  final String? contactId;

  bool get isEdit => contactId != null;

  @override
  ConsumerState<ContactFormScreen> createState() => _ContactFormScreenState();
}

class _ContactFormScreenState extends ConsumerState<ContactFormScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _altPhoneCtrl = TextEditingController();
  final _whatsappCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _placeCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _minBudgetCtrl = TextEditingController();
  final _maxBudgetCtrl = TextEditingController();
  final _minAreaCtrl = TextEditingController();
  final _maxAreaCtrl = TextEditingController();
  final _villagesCtrl = TextEditingController();
  final _extraReqCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  final Map<String, String> _errors = <String, String>{};
  final Map<String, GlobalKey> _fieldKeys = <String, GlobalKey>{};
  final Map<String, bool> _expanded = <String, bool>{
    'contact': true,
    'middle': true,
    'notes': true,
  };

  String? _district;
  CustomerLookFor _lookFor = CustomerLookFor.buy;
  PropertyCategoryType? _category;
  AreaUnit _areaUnit = AreaUnit.sqft;
  PropertyFacing? _preferredFacing;
  bool _bankLoanRequired = false;
  CustomerEntity? _existingCustomer;
  OwnerEntity? _existingOwner;

  bool _loaded = false;
  bool _dirty = false;
  bool _savingDraft = false;
  String? _autoSavedTime;
  Timer? _autoSaveTimer;

  static const List<String> _districts = <String>[
    'Coimbatore',
    'Erode',
    'Salem',
    'Tiruppur',
    'Madurai',
  ];

  @override
  void initState() {
    super.initState();
    _loadInitial();
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _altPhoneCtrl.dispose();
    _whatsappCtrl.dispose();
    _emailCtrl.dispose();
    _placeCtrl.dispose();
    _addressCtrl.dispose();
    _minBudgetCtrl.dispose();
    _maxBudgetCtrl.dispose();
    _minAreaCtrl.dispose();
    _maxAreaCtrl.dispose();
    _villagesCtrl.dispose();
    _extraReqCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadInitial() async {
    if (widget.contactId != null) {
      if (widget.isOwner) {
        final existing =
            await ref.read(getOwnerByIdUseCaseProvider)(widget.contactId!);
        if (existing != null && mounted) {
          _existingOwner = existing;
          _nameCtrl.text = existing.name;
          _phoneCtrl.text = existing.phone;
          _whatsappCtrl.text = existing.whatsapp;
          _altPhoneCtrl.text = existing.alternatePhone;
          _addressCtrl.text = existing.address;
          _placeCtrl.text = existing.villageOrArea;
          _district = existing.district;
          _notesCtrl.text = existing.notes;
        }
      } else {
        final existing =
            await ref.read(getCustomerByIdUseCaseProvider)(widget.contactId!);
        if (existing != null && mounted) {
          _existingCustomer = existing;
          _nameCtrl.text = existing.name;
          _phoneCtrl.text = existing.phone;
          _emailCtrl.text = existing.email;
          _placeCtrl.text = existing.place;
          _district = existing.district;
          _lookFor = existing.lookFor;
          _category = existing.preferredCategory;
          if (existing.minBudgetPaise > 0) {
            _minBudgetCtrl.text = (existing.minBudgetPaise ~/ 100).toString();
          }
          if (existing.maxBudgetPaise > 0) {
            _maxBudgetCtrl.text = (existing.maxBudgetPaise ~/ 100).toString();
          }
          if (existing.minAreaSqFtX100 > 0) {
            _minAreaCtrl.text =
                (existing.minAreaSqFtX100 / 100.0).round().toString();
          }
          if (existing.maxAreaSqFtX100 > 0) {
            _maxAreaCtrl.text =
                (existing.maxAreaSqFtX100 / 100.0).round().toString();
          }
          _preferredFacing = existing.preferredFacing;
          _bankLoanRequired = existing.bankLoanRequired;
          _extraReqCtrl.text = existing.additionalRequirements;
          _villagesCtrl.text = existing.preferredVillages.join(', ');
          _notesCtrl.text = existing.notes;
        }
      }
    }

    if (mounted) {
      setState(() => _loaded = true);
    }
  }

  void _touch() {
    setState(() {
      _dirty = true;
      _savingDraft = true;
    });
    _autoSaveTimer?.cancel();
    _autoSaveTimer = Timer(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      final hm = DateFormat('HH:mm').format(DateTime.now());
      setState(() {
        _savingDraft = false;
        _autoSavedTime = hm;
      });
    });
  }

  GlobalKey _keyFor(String k) => _fieldKeys.putIfAbsent(k, GlobalKey.new);

  Future<void> _handleClose() async {
    if (!_dirty) {
      if (mounted) context.pop();
      return;
    }
    final l10n = context.l10n;
    final name = _nameCtrl.text.trim().isNotEmpty
        ? _nameCtrl.text.trim()
        : (widget.isOwner
            ? l10n.contactsDefaultOwner
            : l10n.contactsDefaultCustomer);
    final discard = await showAppConfirmDialog(
      context: context,
      title: l10n.formDiscardTitle,
      message: l10n.formDiscardBody(name),
      cancelLabel: l10n.formKeepEditing,
      confirmLabel: l10n.formDiscardChanges,
      destructive: true,
    );
    if (discard && mounted) {
      context.pop();
    }
  }

  int _sectionErrors(List<String> keys) =>
      keys.where((k) => _errors.containsKey(k)).length;

  Future<void> _save() async {
    final l10n = context.l10n;
    final errs = <String, String>{};

    final name = _nameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final altPhone = _altPhoneCtrl.text.trim();
    final whatsapp = _whatsappCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final place = _placeCtrl.text.trim();

    if (name.isEmpty) {
      errs['name'] = l10n.formErrRequiredEnter(
        l10n.contactFieldFullName.toLowerCase(),
      );
    }
    if (phone.isEmpty) {
      errs['phone'] = l10n.formErrRequiredEnter(
        l10n.customerPhone.toLowerCase(),
      );
    } else if (!RegExp(r'^\d{10}$').hasMatch(phone)) {
      errs['phone'] = l10n.formErrPhoneDigits;
    }

    if (widget.isOwner) {
      if (altPhone.isNotEmpty && !RegExp(r'^\d{10}$').hasMatch(altPhone)) {
        errs['alt'] = l10n.formErrPhoneDigits;
      }
      if (whatsapp.isNotEmpty && !RegExp(r'^\d{10}$').hasMatch(whatsapp)) {
        errs['whatsapp'] = l10n.formErrPhoneDigits;
      }
      if (place.isEmpty) {
        errs['place'] = l10n.formErrRequiredEnter(
          l10n.formFieldVillage.toLowerCase(),
        );
      }
      if ((_district ?? '').isEmpty) {
        errs['district'] = l10n.formErrRequiredSelect(
          l10n.formFieldDistrict.toLowerCase(),
        );
      }
    } else {
      if (email.isNotEmpty &&
          !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
        errs['email'] = l10n.formErrEmailInvalid;
      }
      if ((_district ?? '').isEmpty) {
        errs['district'] = l10n.formErrRequiredSelect(
          l10n.formFieldDistrict.toLowerCase(),
        );
      }
      if (_category == null) {
        errs['category'] = l10n.formErrRequiredSelect(
          l10n.detailCategory.toLowerCase(),
        );
      }
      final minPaise =
          MoneyFormatter.parseRupeesToPaise(_minBudgetCtrl.text.trim()) ?? 0;
      final maxRaw = _maxBudgetCtrl.text.trim();
      final maxPaise = MoneyFormatter.parseRupeesToPaise(maxRaw) ?? 0;
      if (maxRaw.isNotEmpty && maxPaise < minPaise) {
        errs['max'] = l10n.contactErrMaxBudget;
      }
    }

    setState(() {
      _errors
        ..clear()
        ..addAll(errs);
    });

    if (errs.isNotEmpty) {
      final firstKey = _fieldKeys[errs.keys.first];
      if (firstKey?.currentContext != null) {
        Scrollable.ensureVisible(
          firstKey!.currentContext!,
          alignment: 0.35,
          duration: AppDurations.motion,
        );
      }
      showAppSnackBar(
        context: context,
        message: l10n.formFixFieldsToSave(errs.length),
        actionLabel: l10n.actionDismiss,
      );
      return;
    }

    final now = DateTime.now().toUtc();
    if (widget.isOwner) {
      final base = _existingOwner;
      final entity = OwnerEntity(
        id: base?.id ?? '',
        name: name,
        phone: phone,
        whatsapp: whatsapp,
        alternatePhone: altPhone,
        address: _addressCtrl.text.trim(),
        villageOrArea: place,
        district: _district ?? '',
        linkedPropertyCodes: base?.linkedPropertyCodes ?? const <String>[],
        notes: _notesCtrl.text.trim(),
        createdAtUtc: base?.createdAtUtc ?? now,
        updatedAtUtc: now,
      );
      await ref.read(saveOwnerUseCaseProvider)(entity);
    } else {
      final base = _existingCustomer;
      final minPaise =
          MoneyFormatter.parseRupeesToPaise(_minBudgetCtrl.text.trim()) ?? 0;
      final maxPaise =
          MoneyFormatter.parseRupeesToPaise(_maxBudgetCtrl.text.trim()) ?? 0;
      final minAreaVal = double.tryParse(_minAreaCtrl.text.trim()) ?? 0;
      final maxAreaVal = double.tryParse(_maxAreaCtrl.text.trim()) ?? 0;
      final minAreaSqFtX100 = minAreaVal > 0
          ? AreaConverter.toCanonicalSqFtX100(minAreaVal, _areaUnit)
          : (base?.minAreaSqFtX100 ?? 0);
      final maxAreaSqFtX100 = maxAreaVal > 0
          ? AreaConverter.toCanonicalSqFtX100(maxAreaVal, _areaUnit)
          : (base?.maxAreaSqFtX100 ?? 0);
      final villages = _villagesCtrl.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();

      final entity = CustomerEntity(
        id: base?.id ?? '',
        name: name,
        phone: phone,
        email: email,
        place: place.isEmpty ? (_district ?? '') : place,
        district: _district ?? '',
        lookFor: _lookFor,
        preferredCategory: _category ?? PropertyCategoryType.plots,
        minBudgetPaise: minPaise,
        maxBudgetPaise: maxPaise,
        preferredVillages: villages,
        minAreaSqFtX100: minAreaSqFtX100,
        maxAreaSqFtX100: maxAreaSqFtX100,
        preferredFacing: _preferredFacing,
        bankLoanRequired: _bankLoanRequired,
        additionalRequirements: _extraReqCtrl.text.trim(),
        lastContactLabel: base?.lastContactLabel ??
            DateFormat('dd MMM yyyy').format(now.toLocal()),
        notes: _notesCtrl.text.trim(),
        createdAtUtc: base?.createdAtUtc ?? now,
        updatedAtUtc: now,
      );
      await ref.read(saveCustomerUseCaseProvider)(entity);
    }

    _dirty = false;
    if (!mounted) return;
    context.pop();
    showAppSnackBar(
      context: context,
      message: widget.isEdit ? l10n.formChangesSaved : l10n.contactsSaved,
      actionLabel: l10n.actionDismiss,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;

    final title = widget.isOwner
        ? (widget.isEdit ? l10n.contactsEditOwner : l10n.contactsAddOwner)
        : (widget.isEdit
            ? l10n.contactsEditCustomer
            : l10n.contactsAddCustomer);
    final saveLabel = widget.isEdit
        ? l10n.formSaveChanges
        : (widget.isOwner ? l10n.contactsSaveOwner : l10n.contactsSaveCustomer);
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
                leadingIcon: AppIconType.close,
                leadingTooltip: l10n.actionClose,
                onLeadingPressed: _handleClose,
              ),
              Expanded(
                child: !_loaded
                    ? const Center(child: CircularProgressIndicator())
                    : ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenMargin,
                          AppSpacing.unit,
                          AppSpacing.screenMargin,
                          AppSpacing.section,
                        ),
                        children: [
                          _buildContactSection(l10n),
                          const SizedBox(height: AppSpacing.cardGap),
                          widget.isOwner
                              ? _buildOwnerAddressSection(l10n)
                              : _buildCustomerRequirementSection(l10n),
                          const SizedBox(height: AppSpacing.cardGap),
                          _buildNotesSection(l10n),
                        ],
                      ),
              ),
              AppSaveBar(
                statusText: statusText,
                saveLabel: saveLabel,
                onSave: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactSection(AppLocalizations l10n) {
    final keys = widget.isOwner
        ? const <String>['name', 'phone', 'alt', 'whatsapp']
        : const <String>['name', 'phone', 'district', 'email'];

    return AppCollapsibleSection(
      title: l10n.contactSecContact,
      expanded: _expanded['contact'] ?? true,
      errorCount: _sectionErrors(keys),
      onToggle: () => setState(
        () => _expanded['contact'] = !(_expanded['contact'] ?? true),
      ),
      child: Column(
        children: [
          KeyedSubtree(
            key: _keyFor('name'),
            child: AppTextField(
              controller: _nameCtrl,
              label: l10n.contactFieldFullName,
              requiredField: true,
              errorText: _errors['name'],
              onChanged: (_) {
                _errors.remove('name');
                _touch();
              },
            ),
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          KeyedSubtree(
            key: _keyFor('phone'),
            child: AppTextField(
              controller: _phoneCtrl,
              label: l10n.customerPhone,
              requiredField: true,
              prefixIcon: widget.isOwner ? AppIconType.lock : null,
              helperText: widget.isOwner
                  ? l10n.privacyNoteCustomerPdf
                  : l10n.contactFieldPhoneHelp,
              errorText: _errors['phone'],
              keyboardType: TextInputType.phone,
              maxLength: 10,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (_) {
                _errors.remove('phone');
                _touch();
              },
            ),
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          if (widget.isOwner) ...[
            KeyedSubtree(
              key: _keyFor('alt'),
              child: AppTextField(
                controller: _altPhoneCtrl,
                label: l10n.formFieldAlternatePhone,
                prefixIcon: AppIconType.lock,
                helperText: l10n.privacyNoteCustomerPdf,
                errorText: _errors['alt'],
                keyboardType: TextInputType.phone,
                maxLength: 10,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) {
                  _errors.remove('alt');
                  _touch();
                },
              ),
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            KeyedSubtree(
              key: _keyFor('whatsapp'),
              child: AppTextField(
                controller: _whatsappCtrl,
                label: l10n.ownerWhatsApp,
                prefixIcon: AppIconType.chat,
                errorText: _errors['whatsapp'],
                keyboardType: TextInputType.phone,
                maxLength: 10,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) {
                  _errors.remove('whatsapp');
                  _touch();
                },
              ),
            ),
          ] else ...[
            AppTextField(
              controller: _placeCtrl,
              label: l10n.customerPlace,
              onChanged: (_) => _touch(),
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            KeyedSubtree(
              key: _keyFor('district'),
              child: AppDropdownField<String>(
                label: l10n.formFieldDistrict,
                requiredField: true,
                value: _districts.contains(_district) ? _district : null,
                hintText: l10n.actionSelect,
                errorText: _errors['district'],
                items: _districts
                    .map(
                      (d) => DropdownMenuItem<String>(
                        value: d,
                        child: Text(_localizedDistrict(l10n, d)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  setState(() {
                    _district = v;
                    _errors.remove('district');
                  });
                  _touch();
                },
              ),
            ),
            const SizedBox(height: AppSpacing.screenMargin),
            KeyedSubtree(
              key: _keyFor('email'),
              child: AppTextField(
                controller: _emailCtrl,
                label: l10n.customerEmail,
                keyboardType: TextInputType.emailAddress,
                errorText: _errors['email'],
                onChanged: (_) {
                  _errors.remove('email');
                  _touch();
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOwnerAddressSection(AppLocalizations l10n) {
    return AppCollapsibleSection(
      title: l10n.contactSecAddress,
      expanded: _expanded['middle'] ?? true,
      errorCount: _sectionErrors(const <String>['place', 'district']),
      onToggle: () => setState(
        () => _expanded['middle'] = !(_expanded['middle'] ?? true),
      ),
      child: Column(
        children: [
          KeyedSubtree(
            key: _keyFor('place'),
            child: AppTextField(
              controller: _placeCtrl,
              label: l10n.formFieldVillage,
              requiredField: true,
              errorText: _errors['place'],
              onChanged: (_) {
                _errors.remove('place');
                _touch();
              },
            ),
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          KeyedSubtree(
            key: _keyFor('district'),
            child: AppDropdownField<String>(
              label: l10n.formFieldDistrict,
              requiredField: true,
              value: _districts.contains(_district) ? _district : null,
              hintText: l10n.actionSelect,
              errorText: _errors['district'],
              items: _districts
                  .map(
                    (d) => DropdownMenuItem<String>(
                      value: d,
                      child: Text(_localizedDistrict(l10n, d)),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                setState(() {
                  _district = v;
                  _errors.remove('district');
                });
                _touch();
              },
            ),
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          AppTextField(
            controller: _addressCtrl,
            label: l10n.ownerAddress,
            maxLines: 2,
            onChanged: (_) => _touch(),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerRequirementSection(AppLocalizations l10n) {
    const categories = <PropertyCategoryType>[
      PropertyCategoryType.land,
      PropertyCategoryType.plots,
      PropertyCategoryType.houses,
      PropertyCategoryType.apartments,
      PropertyCategoryType.rentals,
      PropertyCategoryType.commercial,
    ];

    return AppCollapsibleSection(
      title: l10n.contactSecRequirement,
      expanded: _expanded['middle'] ?? true,
      errorCount: _sectionErrors(const <String>['category', 'max']),
      onToggle: () => setState(
        () => _expanded['middle'] = !(_expanded['middle'] ?? true),
      ),
      child: Column(
        children: [
          AppDropdownField<CustomerLookFor>(
            label: l10n.customerLookingTo,
            value: _lookFor,
            items: <DropdownMenuItem<CustomerLookFor>>[
              DropdownMenuItem(
                value: CustomerLookFor.buy,
                child: Text(l10n.customerBuy),
              ),
              DropdownMenuItem(
                value: CustomerLookFor.rent,
                child: Text(l10n.customerRent),
              ),
            ],
            onChanged: (v) {
              if (v != null) {
                setState(() => _lookFor = v);
                _touch();
              }
            },
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          KeyedSubtree(
            key: _keyFor('category'),
            child: AppDropdownField<PropertyCategoryType>(
              label: l10n.detailCategory,
              requiredField: true,
              value: _category,
              hintText: l10n.actionSelect,
              errorText: _errors['category'],
              items: categories
                  .map(
                    (c) => DropdownMenuItem<PropertyCategoryType>(
                      value: c,
                      child: Text(PropertyFormatters.categoryLabel(l10n, c)),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                setState(() {
                  _category = v;
                  _errors.remove('category');
                });
                _touch();
              },
            ),
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          AppTextField(
            controller: _minBudgetCtrl,
            label: l10n.contactFieldMinBudget,
            prefixText: '₹',
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (_) => _touch(),
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          KeyedSubtree(
            key: _keyFor('max'),
            child: AppTextField(
              controller: _maxBudgetCtrl,
              label: l10n.contactFieldMaxBudget,
              prefixText: '₹',
              errorText: _errors['max'],
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (_) {
                _errors.remove('max');
                _touch();
              },
            ),
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          AppTextField(
            controller: _villagesCtrl,
            label: l10n.customerPreferredVillages,
            helperText: l10n.contactFieldVillagesHelp,
            onChanged: (_) => _touch(),
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: _minAreaCtrl,
                  label: l10n.customerRequiredMinArea,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (_) => _touch(),
                ),
              ),
              const SizedBox(width: AppSpacing.unit),
              Expanded(
                child: AppTextField(
                  controller: _maxAreaCtrl,
                  label: l10n.customerRequiredMaxArea,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (_) => _touch(),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          AppDropdownField<AreaUnit>(
            label: l10n.formPrimaryUnit,
            value: _areaUnit,
            items: AreaUnit.values
                .map(
                  (u) => DropdownMenuItem<AreaUnit>(
                    value: u,
                    child: Text(PropertyFormatters.unitLabel(l10n, u)),
                  ),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) {
                setState(() => _areaUnit = v);
                _touch();
              }
            },
          ),
          const SizedBox(height: AppSpacing.screenMargin),
          AppDropdownField<PropertyFacing?>(
            label: l10n.customerPreferredFacing,
            value: _preferredFacing,
            items: <DropdownMenuItem<PropertyFacing?>>[
              const DropdownMenuItem<PropertyFacing?>(
                value: null,
                child: Text('—'),
              ),
              ...PropertyFacing.values.map(
                (f) => DropdownMenuItem<PropertyFacing?>(
                  value: f,
                  child: Text(PropertyFormatters.facingLabel(l10n, f)),
                ),
              ),
            ],
            onChanged: (v) {
              setState(() => _preferredFacing = v);
              _touch();
            },
          ),
          const SizedBox(height: AppSpacing.unit),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.customerBankLoanRequired,
                  style: context.textStyles.body,
                ),
              ),
              Switch(
                value: _bankLoanRequired,
                onChanged: (v) {
                  setState(() => _bankLoanRequired = v);
                  _touch();
                },
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.unit),
          AppTextField(
            controller: _extraReqCtrl,
            label: l10n.customerAdditionalRequirements,
            maxLines: 2,
            onChanged: (_) => _touch(),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesSection(AppLocalizations l10n) {
    return AppCollapsibleSection(
      title: l10n.customerNotes,
      expanded: _expanded['notes'] ?? true,
      onToggle: () => setState(
        () => _expanded['notes'] = !(_expanded['notes'] ?? true),
      ),
      child: AppTextField(
        controller: _notesCtrl,
        label: l10n.customerNotes,
        maxLines: 3,
        helperText: l10n.detailInternalPdfNote,
        onChanged: (_) => _touch(),
      ),
    );
  }

  static String _localizedDistrict(AppLocalizations l10n, String raw) {
    return switch (raw) {
      'Coimbatore' => l10n.distCoimbatore,
      'Erode' => l10n.distErode,
      'Salem' => l10n.distSalem,
      'Tiruppur' => l10n.distTiruppur,
      'Madurai' => l10n.distMadurai,
      _ => raw,
    };
  }
}
