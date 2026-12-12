import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/area_converter.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/property_enums.dart';
import '../properties/utils/property_formatters.dart';
import 'property_form_schema.dart';

/// Renders individual schema fields for [PropertyFormScreen].
class PropertyFormFieldBuilder extends StatelessWidget {
  const PropertyFormFieldBuilder({
    super.key,
    required this.field,
    required this.fieldKey,
    required this.controllers,
    required this.dropdownValues,
    required this.selectedFacilities,
    required this.documentStatuses,
    required this.selectedAreaUnit,
    required this.canonicalSqFtX100,
    required this.errors,
    required this.onTextChanged,
    required this.onDropdownChanged,
    required this.onFacilityToggled,
    required this.onDocumentChanged,
    required this.onUnitChanged,
    required this.onCaptureGps,
    this.boolValues = const <String, bool>{},
    this.onBoolChanged,
    this.onOpenMediaTab,
  });

  final FormFieldDef field;
  final GlobalKey fieldKey;
  final Map<String, TextEditingController> controllers;
  final Map<String, String?> dropdownValues;
  final Set<String> selectedFacilities;
  final Map<String, DocumentStatus> documentStatuses;
  final AreaUnit selectedAreaUnit;
  final int canonicalSqFtX100;
  final Map<String, String> errors;
  final ValueChanged<String> onTextChanged;
  final void Function(String key, String? value) onDropdownChanged;
  final ValueChanged<String> onFacilityToggled;
  final void Function(String docKey, DocumentStatus status) onDocumentChanged;
  final ValueChanged<AreaUnit> onUnitChanged;
  final VoidCallback onCaptureGps;
  final Map<String, bool> boolValues;
  final void Function(String key, bool value)? onBoolChanged;
  final ValueChanged<int>? onOpenMediaTab;

  TextEditingController _ctrl(String key) =>
      controllers.putIfAbsent(key, TextEditingController.new);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    return KeyedSubtree(
      key: fieldKey,
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.screenMargin),
        child: switch (field.type) {
          FormFieldType.text => AppTextField(
              controller: _ctrl(field.key),
              label: field.resolveLabel(l10n),
              requiredField: field.required,
              helperText: field.helper?.call(l10n),
              errorText: errors[field.key],
              onChanged: (_) => onTextChanged(field.key),
            ),
          FormFieldType.number => AppTextField(
              controller: _ctrl(field.key),
              label: field.resolveLabel(l10n),
              requiredField: field.required,
              helperText: field.helper?.call(l10n),
              suffixText: field.suffix?.call(l10n),
              errorText: errors[field.key],
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (_) => onTextChanged(field.key),
            ),
          FormFieldType.decimal => AppTextField(
              controller: _ctrl(field.key),
              label: field.resolveLabel(l10n),
              requiredField: field.required,
              helperText: field.helper?.call(l10n),
              suffixText: field.suffix?.call(l10n),
              errorText: errors[field.key],
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (_) => onTextChanged(field.key),
            ),
          FormFieldType.money => _buildMoneyField(context, l10n),
          FormFieldType.phone => AppTextField(
              controller: _ctrl(field.key),
              label: field.resolveLabel(l10n),
              requiredField: field.required,
              prefixIcon: field.isPrivate ? AppIconType.lock : null,
              helperText: field.helper?.call(l10n),
              errorText: errors[field.key],
              maxLength: 13,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9+\s]')),
              ],
              onChanged: (_) => onTextChanged(field.key),
            ),
          FormFieldType.multiline => AppTextField(
              controller: _ctrl(field.key),
              label: field.resolveLabel(l10n),
              helperText: field.helper?.call(l10n),
              maxLines: 3,
              onChanged: (_) => onTextChanged(field.key),
            ),
          FormFieldType.dropdown => AppDropdownField<String>(
              label: field.resolveLabel(l10n),
              requiredField: field.required,
              value: dropdownValues[field.key],
              hintText: field.required ? l10n.actionSelect : null,
              errorText: errors[field.key],
              items: field.options
                  .map(
                    (o) => DropdownMenuItem<String>(
                      value: o.value,
                      child: Text(o.label(l10n)),
                    ),
                  )
                  .toList(),
              onChanged: (v) => onDropdownChanged(field.key, v),
            ),
          FormFieldType.date => AppTextField(
              controller: _ctrl(field.key),
              label: field.resolveLabel(l10n),
              requiredField: field.required,
              readOnly: true,
              errorText: errors[field.key],
              prefixIcon: AppIconType.calendar,
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  initialDate: now,
                  firstDate: DateTime(1950),
                  lastDate: DateTime(now.year + 25),
                );
                if (picked != null) {
                  final formatted =
                      '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
                  _ctrl(field.key).text = formatted;
                  onTextChanged(field.key);
                }
              },
            ),
          FormFieldType.yesNo => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  field.resolveLabel(l10n),
                  style: styles.body.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: AppSpacing.xs),
                AppSegmentedControl<String>(
                  selectedValue: dropdownValues[field.key] ?? 'unknown',
                  onChanged: (v) => onDropdownChanged(field.key, v),
                  options: [
                    AppSegmentOption(value: 'yes', label: l10n.formYes),
                    AppSegmentOption(value: 'no', label: l10n.formNo),
                    AppSegmentOption(value: 'unknown', label: l10n.formUnknown),
                  ],
                ),
              ],
            ),
          FormFieldType.checkbox => CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: boolValues[field.key] ?? false,
              title: Text(field.resolveLabel(l10n), style: styles.body),
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (v) => onBoolChanged?.call(field.key, v ?? false),
            ),
          FormFieldType.chips => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  field.resolveLabel(l10n),
                  style: styles.body.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: AppSpacing.unit),
                Wrap(
                  spacing: AppSpacing.unit,
                  runSpacing: AppSpacing.unit,
                  children: field.options
                      .map(
                        (o) => AppFilterChip(
                          label: o.label(l10n),
                          selected: selectedFacilities.contains(o.value),
                          onTap: () => onFacilityToggled(o.value),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          FormFieldType.autoCalculated => _buildAutoCalculated(context, l10n),
          FormFieldType.unitArea => _buildUnitArea(context, l10n, colors, styles),
          FormFieldType.gps => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: _ctrl(field.key),
                  label: field.resolveLabel(l10n),
                  hintText: l10n.formFieldGpsPlaceholder,
                  errorText: errors[field.key],
                  onChanged: (_) => onTextChanged(field.key),
                ),
                const SizedBox(height: AppSpacing.xs),
                AppButton(
                  label: l10n.formUseCurrentLocation,
                  variant: AppButtonVariant.secondary,
                  leadingIcon: AppIconType.gps,
                  onPressed: onCaptureGps,
                ),
              ],
            ),
          FormFieldType.documentRow => _buildDocRow(context, l10n, styles),
          FormFieldType.mediaPlaceholder => _buildMediaBlock(context, l10n, colors, styles),
        },
      ),
    );
  }

  Widget _buildMoneyField(BuildContext context, AppLocalizations l10n) {
    final raw = _ctrl(field.key).text.trim();
    final parsedPaise = MoneyFormatter.parseRupeesToPaise(raw);
    final helper = (parsedPaise != null && parsedPaise > 0)
        ? MoneyFormatter.formatPaise(parsedPaise)
        : field.helper?.call(l10n);

    return AppTextField(
      controller: _ctrl(field.key),
      label: field.label(l10n),
      requiredField: field.required,
      prefixText: '₹',
      prefixIcon: field.isPrivate ? AppIconType.lock : null,
      helperText: helper,
      errorText: errors[field.key],
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (_) => onTextChanged(field.key),
    );
  }

  Widget _buildAutoCalculated(BuildContext context, AppLocalizations l10n) {
    final pricePaise =
        MoneyFormatter.parseRupeesToPaise(_ctrl('price').text.trim()) ?? 0;
    final bp = double.tryParse(_ctrl('bp').text.trim()) ?? 0;

    final String valueText;
    if (field.key == 'brk') {
      if (pricePaise > 0 && bp > 0) {
        valueText = MoneyFormatter.formatFullPaise(((pricePaise * bp) / 100).round());
      } else {
        valueText = l10n.formEnterPriceAndBrokerage;
      }
    } else if (field.key == 'pc') {
      final cents = AreaConverter.fromCanonical(canonicalSqFtX100, AreaUnit.cents);
      if (pricePaise > 0 && cents > 0) {
        valueText = MoneyFormatter.formatFullPaise((pricePaise / cents).round());
      } else {
        valueText = l10n.formEnterPriceAndArea;
      }
    } else {
      final sqFt = AreaConverter.fromCanonical(canonicalSqFtX100, AreaUnit.sqft);
      if (pricePaise > 0 && sqFt > 0) {
        valueText = MoneyFormatter.formatFullPaise((pricePaise / sqFt).round());
      } else {
        valueText = l10n.formEnterPriceAndArea;
      }
    }

    return AppTextField(
      key: ValueKey('${field.key}:$valueText'),
      label: field.label(l10n),
      initialValue: valueText,
      enabled: false,
      helperText: l10n.formCalculatedReadOnly,
    );
  }

  Widget _buildUnitArea(
    BuildContext context,
    AppLocalizations l10n,
    AppColors colors,
    AppTextStyles styles,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.formPrimaryUnit,
          style: styles.body.copyWith(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: AppSpacing.xs),
        AppSegmentedControl<AreaUnit>(
          selectedValue: selectedAreaUnit,
          onChanged: onUnitChanged,
          options: field.units
              .map(
                (u) => AppSegmentOption(
                  value: u,
                  label: PropertyFormatters.unitLabel(l10n, u),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppTextField(
          controller: _ctrl('area'),
          label: field.label(l10n),
          requiredField: true,
          suffixText: PropertyFormatters.unitLabel(l10n, selectedAreaUnit)
              .toLowerCase(),
          helperText: l10n.formAreaHelp,
          errorText: errors['area'],
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => onTextChanged('area'),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        Text(l10n.formConvertedUnits, style: styles.caption),
        const SizedBox(height: AppSpacing.xs),
        Container(
          padding: const EdgeInsets.all(AppSpacing.cardGap),
          decoration: BoxDecoration(
            color: colors.neutralTint,
            borderRadius: BorderRadius.circular(AppRadii.control),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _DerivedUnitTile(
                      label: l10n.galleryUnitAcres,
                      value: AreaConverter.formatUnitValue(
                        canonicalSqFtX100,
                        AreaUnit.acres,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.unit),
                  Expanded(
                    child: _DerivedUnitTile(
                      label: l10n.galleryUnitCents,
                      value: AreaConverter.formatUnitValue(
                        canonicalSqFtX100,
                        AreaUnit.cents,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.unit),
              Row(
                children: [
                  Expanded(
                    child: _DerivedUnitTile(
                      label: l10n.galleryUnitSqft,
                      value: AreaConverter.formatUnitValue(
                        canonicalSqFtX100,
                        AreaUnit.sqft,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.unit),
                  Expanded(
                    child: _DerivedUnitTile(
                      label: l10n.galleryUnitGrounds,
                      value: AreaConverter.formatUnitValue(
                        canonicalSqFtX100,
                        AreaUnit.grounds,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.formConversionFormula, style: styles.caption),
      ],
    );
  }

  Widget _buildDocRow(
    BuildContext context,
    AppLocalizations l10n,
    AppTextStyles styles,
  ) {
    final docKey = field.key.substring(4);
    final current = documentStatuses[docKey] ?? DocumentStatus.notAvailable;
    const options = <DocumentStatus>[
      DocumentStatus.notAvailable,
      DocumentStatus.available,
      DocumentStatus.verified,
      DocumentStatus.pending,
    ];

    return Row(
      children: [
        Expanded(child: Text(field.label(l10n), style: styles.body)),
        const SizedBox(width: AppSpacing.cardGap),
        SizedBox(
          width: 150,
          child: AppDropdownField<DocumentStatus>(
            value: options.contains(current) ? current : DocumentStatus.notAvailable,
            items: options
                .map(
                  (s) => DropdownMenuItem<DocumentStatus>(
                    value: s,
                    child: Text(
                      switch (s) {
                        DocumentStatus.notAvailable => l10n.docNotAvailable,
                        DocumentStatus.available => l10n.docAvailable,
                        DocumentStatus.verified => l10n.docVerified,
                        DocumentStatus.pending => l10n.docPending,
                        DocumentStatus.missing => l10n.docMissing,
                      },
                    ),
                  ),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) onDocumentChanged(docKey, v);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMediaBlock(
    BuildContext context,
    AppLocalizations l10n,
    AppColors colors,
    AppTextStyles styles,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: AppCard(
                padding: const EdgeInsets.all(AppSpacing.cardGap),
                onTap: () {
                  if (onOpenMediaTab != null) {
                    onOpenMediaTab!(0);
                  } else {
                    showAppSnackBar(
                      context: context,
                      message: l10n.mediaSavePropertyFirst,
                      actionLabel: l10n.actionDismiss,
                    );
                  }
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppIcon(
                      AppIconType.camera,
                      size: 28,
                      color: colors.primary,
                    ),
                    const SizedBox(height: AppSpacing.unit),
                    Text(l10n.formAddPhotos, style: styles.body),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.unit),
            Expanded(
              child: AppCard(
                padding: const EdgeInsets.all(AppSpacing.cardGap),
                onTap: () {
                  if (onOpenMediaTab != null) {
                    onOpenMediaTab!(2);
                  } else {
                    showAppSnackBar(
                      context: context,
                      message: l10n.mediaSavePropertyFirst,
                      actionLabel: l10n.actionDismiss,
                    );
                  }
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppIcon(
                      AppIconType.document,
                      size: 28,
                      color: colors.primary,
                    ),
                    const SizedBox(height: AppSpacing.unit),
                    Text(l10n.formAddDocuments, style: styles.body),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.unit),
        Text(l10n.formMediaNote, style: styles.caption),
      ],
    );
  }
}

class _DerivedUnitTile extends StatelessWidget {
  const _DerivedUnitTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: styles.caption),
        Text(
          value,
          style: styles.bodyStrong.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
