import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/area_converter.dart';
import '../../../core/utils/money_formatter.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/property.dart';
import '../../../domain/entities/property_enums.dart';
import '../../../domain/services/property_search_service.dart';
import '../../properties/utils/property_formatters.dart';

/// Shows the multi-criteria Search Filters bottom sheet (`filterSheet` in Batch 6 HTML).
Future<PropertyFilterCriteria?> showSearchFiltersSheet(
  BuildContext context, {
  required PropertyFilterCriteria initial,
  required List<PropertyEntity> allProperties,
  required String currentQuery,
  required PropertySortOrder sortOrder,
  required PropertySearchService service,
}) {
  final l10n = context.l10n;
  var draft = initial;
  final minCtrl = TextEditingController(
    text: initial.minPricePaise != null && initial.minPricePaise! > 0
        ? (initial.minPricePaise! ~/ 100).toString()
        : '',
  );
  final maxCtrl = TextEditingController(
    text: initial.maxPricePaise != null && initial.maxPricePaise! > 0
        ? (initial.maxPricePaise! ~/ 100).toString()
        : '',
  );
  final locCtrl = TextEditingController(text: initial.locationQuery);
  final minAreaCtrl = TextEditingController(
    text: initial.minAreaSqFtX100 != null && initial.minAreaSqFtX100! > 0
        ? AreaConverter.fromCanonical(
            initial.minAreaSqFtX100!,
            initial.areaUnit,
          ).round().toString()
        : '',
  );
  final maxAreaCtrl = TextEditingController(
    text: initial.maxAreaSqFtX100 != null && initial.maxAreaSqFtX100! > 0
        ? AreaConverter.fromCanonical(
            initial.maxAreaSqFtX100!,
            initial.areaUnit,
          ).round().toString()
        : '',
  );

  int? selectedDateDays;
  if (initial.addedFromUtc != null) {
    final diff = DateTime.now().toUtc().difference(initial.addedFromUtc!).inDays;
    if (diff <= 8) {
      selectedDateDays = 7;
    } else if (diff <= 32) {
      selectedDateDays = 30;
    } else {
      selectedDateDays = 90;
    }
  }

  const categories = <PropertyCategoryType>[
    PropertyCategoryType.land,
    PropertyCategoryType.plots,
    PropertyCategoryType.houses,
    PropertyCategoryType.apartments,
    PropertyCategoryType.rentals,
    PropertyCategoryType.commercial,
  ];
  const districts = <String>[
    'Coimbatore',
    'Erode',
    'Salem',
    'Tiruppur',
    'Madurai',
  ];
  const statuses = <PropertyStatus>[
    PropertyStatus.available,
    PropertyStatus.reserved,
    PropertyStatus.sold,
    PropertyStatus.rented,
    PropertyStatus.onHold,
  ];

  return showModalBottomSheet<PropertyFilterCriteria>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.colors.surface,
    barrierColor: context.colors.scrim,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.sheet)),
    ),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheetState) {
        final colors = ctx.colors;
        final styles = ctx.textStyles;
        final matchCount = service
            .search(
              properties: allProperties,
              query: currentQuery,
              filters: draft,
              sortOrder: sortOrder,
            )
            .length;

        final minP = draft.minPricePaise;
        final maxP = draft.maxPricePaise;
        final priceSummary =
            (minP != null && minP > 0) || (maxP != null && maxP > 0)
                ? '${minP != null && minP > 0 ? MoneyFormatter.formatPaise(minP) : l10n.filterAny} ${l10n.customerBudgetRange('', '').trim()} ${maxP != null && maxP > 0 ? MoneyFormatter.formatPaise(maxP) : l10n.filterAny}'
                : l10n.filterPriceHelperEmpty;

        return SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(ctx).height * 0.85,
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.unit,
                AppSpacing.screenMargin,
                AppSpacing.screenMargin +
                    MediaQuery.viewInsetsOf(ctx).bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      width: AppSpacing.grabHandleWidth,
                      height: AppSpacing.grabHandleHeight,
                      margin: const EdgeInsets.only(bottom: AppSpacing.cardGap),
                      decoration: BoxDecoration(
                        color: colors.border,
                        borderRadius:
                            BorderRadius.circular(AppRadii.grabHandle),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.searchFilters, style: styles.heading),
                      AppButton(
                        label: l10n.filterReset,
                        variant: AppButtonVariant.text,
                        minHeight: AppSpacing.filterChipMinHeight,
                        onPressed: () {
                          minCtrl.clear();
                          maxCtrl.clear();
                          locCtrl.clear();
                          minAreaCtrl.clear();
                          maxAreaCtrl.clear();
                          selectedDateDays = null;
                          setSheetState(() {
                            draft = PropertyFilterCriteria.empty;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.unit),
                  Text(l10n.detailCategory, style: styles.bodyStrong),
                  const SizedBox(height: AppSpacing.unit),
                  Wrap(
                    spacing: AppSpacing.unit,
                    runSpacing: AppSpacing.unit,
                    children: categories.map((cat) {
                      final selected = draft.categories.contains(cat);
                      return AppFilterChip(
                        label: PropertyFormatters.categoryLabel(l10n, cat),
                        selected: selected,
                        onTap: () => setSheetState(() {
                          final next = selected
                              ? draft.categories.where((c) => c != cat).toList()
                              : <PropertyCategoryType>[...draft.categories, cat];
                          draft = draft.copyWith(categories: next);
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Text(l10n.filterDistrict, style: styles.bodyStrong),
                  const SizedBox(height: AppSpacing.unit),
                  Wrap(
                    spacing: AppSpacing.unit,
                    runSpacing: AppSpacing.unit,
                    children: districts.map((d) {
                      final selected = draft.districts.contains(d);
                      return AppFilterChip(
                        label: _localizedDistrict(l10n, d),
                        selected: selected,
                        onTap: () => setSheetState(() {
                          final next = selected
                              ? draft.districts.where((x) => x != d).toList()
                              : <String>[...draft.districts, d];
                          draft = draft.copyWith(districts: next);
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Text(l10n.detailStatus, style: styles.bodyStrong),
                  const SizedBox(height: AppSpacing.unit),
                  Wrap(
                    spacing: AppSpacing.unit,
                    runSpacing: AppSpacing.unit,
                    children: statuses.map((s) {
                      final selected = draft.statuses.contains(s);
                      return AppFilterChip(
                        label: PropertyFormatters.statusLabel(l10n, s),
                        selected: selected,
                        onTap: () => setSheetState(() {
                          final next = selected
                              ? draft.statuses.where((x) => x != s).toList()
                              : <PropertyStatus>[...draft.statuses, s];
                          draft = draft.copyWith(statuses: next);
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Text(l10n.filterPriceRange, style: styles.bodyStrong),
                  const SizedBox(height: AppSpacing.unit),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: minCtrl,
                          hintText: l10n.filterMinHint,
                          prefixText: '₹',
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (v) {
                            final parsed = MoneyFormatter.parseRupeesToPaise(v);
                            setSheetState(() {
                              draft = draft.copyWith(
                                minPricePaise: () => parsed,
                              );
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: AppSpacing.unit),
                      Expanded(
                        child: AppTextField(
                          controller: maxCtrl,
                          hintText: l10n.filterMaxHint,
                          prefixText: '₹',
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (v) {
                            final parsed = MoneyFormatter.parseRupeesToPaise(v);
                            setSheetState(() {
                              draft = draft.copyWith(
                                maxPricePaise: () => parsed,
                              );
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(priceSummary, style: styles.caption),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Text(l10n.compareRowLocation, style: styles.bodyStrong),
                  const SizedBox(height: AppSpacing.unit),
                  AppTextField(
                    controller: locCtrl,
                    hintText: l10n.filterLocationHint,
                    onChanged: (v) => setSheetState(
                      () => draft = draft.copyWith(locationQuery: v),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Text(l10n.filterAreaRange, style: styles.bodyStrong),
                  const SizedBox(height: AppSpacing.unit),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: AreaUnit.values.map((u) {
                      return AppFilterChip(
                        label: PropertyFormatters.unitLabel(l10n, u),
                        selected: draft.areaUnit == u,
                        onTap: () => setSheetState(() {
                          final minVal = double.tryParse(minAreaCtrl.text.trim());
                          final maxVal = double.tryParse(maxAreaCtrl.text.trim());
                          draft = draft.copyWith(
                            areaUnit: u,
                            minAreaSqFtX100: () => minVal != null && minVal > 0
                                ? AreaConverter.toCanonicalSqFtX100(minVal, u)
                                : null,
                            maxAreaSqFtX100: () => maxVal != null && maxVal > 0
                                ? AreaConverter.toCanonicalSqFtX100(maxVal, u)
                                : null,
                          );
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.unit),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: minAreaCtrl,
                          hintText: l10n.filterMinHint,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (v) {
                            final val = double.tryParse(v.trim());
                            setSheetState(() {
                              draft = draft.copyWith(
                                minAreaSqFtX100: () => val != null && val > 0
                                    ? AreaConverter.toCanonicalSqFtX100(
                                        val,
                                        draft.areaUnit,
                                      )
                                    : null,
                              );
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: AppSpacing.unit),
                      Expanded(
                        child: AppTextField(
                          controller: maxAreaCtrl,
                          hintText: l10n.filterMaxHint,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (v) {
                            final val = double.tryParse(v.trim());
                            setSheetState(() {
                              draft = draft.copyWith(
                                maxAreaSqFtX100: () => val != null && val > 0
                                    ? AreaConverter.toCanonicalSqFtX100(
                                        val,
                                        draft.areaUnit,
                                      )
                                    : null,
                              );
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Text(l10n.compareRowFacing, style: styles.bodyStrong),
                  const SizedBox(height: AppSpacing.unit),
                  Wrap(
                    spacing: AppSpacing.unit,
                    runSpacing: AppSpacing.unit,
                    children: PropertyFacing.values.map((f) {
                      final selected = draft.facings.contains(f);
                      return AppFilterChip(
                        label: PropertyFormatters.facingLabel(l10n, f),
                        selected: selected,
                        onTap: () => setSheetState(() {
                          final next = selected
                              ? draft.facings.where((x) => x != f).toList()
                              : <PropertyFacing>[...draft.facings, f];
                          draft = draft.copyWith(facings: next);
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Wrap(
                    spacing: AppSpacing.unit,
                    runSpacing: AppSpacing.unit,
                    children: [
                      AppFilterChip(
                        label: l10n.filterBankLoanOnly,
                        selected: draft.bankLoanOnly,
                        onTap: () => setSheetState(() {
                          draft = draft.copyWith(
                            bankLoanOnly: !draft.bankLoanOnly,
                          );
                        }),
                      ),
                      AppFilterChip(
                        label: l10n.filterLegalDocsOnly,
                        selected: draft.legalDocsAvailableOnly,
                        onTap: () => setSheetState(() {
                          draft = draft.copyWith(
                            legalDocsAvailableOnly:
                                !draft.legalDocsAvailableOnly,
                          );
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Text(l10n.filterAddedDate, style: styles.bodyStrong),
                  const SizedBox(height: AppSpacing.unit),
                  Wrap(
                    spacing: AppSpacing.unit,
                    runSpacing: AppSpacing.unit,
                    children: [
                      AppFilterChip(
                        label: l10n.filterAny,
                        selected: selectedDateDays == null,
                        onTap: () => setSheetState(() {
                          selectedDateDays = null;
                          draft = draft.copyWith(
                            addedFromUtc: () => null,
                            addedToUtc: () => null,
                          );
                        }),
                      ),
                      for (final days in const <int>[7, 30, 90])
                        AppFilterChip(
                          label: switch (days) {
                            7 => l10n.filterLast7Days,
                            30 => l10n.filterLast30Days,
                            _ => l10n.filterLast90Days,
                          },
                          selected: selectedDateDays == days,
                          onTap: () => setSheetState(() {
                            selectedDateDays = days;
                            final now = DateTime.now().toUtc();
                            draft = draft.copyWith(
                              addedFromUtc: () =>
                                  now.subtract(Duration(days: days)),
                              addedToUtc: () => null,
                            );
                          }),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  AppButton(
                    label: l10n.filterShowResults(matchCount),
                    expanded: true,
                    onPressed: () => Navigator.of(ctx).pop(draft),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  ).whenComplete(() {
    minCtrl.dispose();
    maxCtrl.dispose();
    locCtrl.dispose();
    minAreaCtrl.dispose();
    maxAreaCtrl.dispose();
  });
}

String _localizedDistrict(AppLocalizations l10n, String raw) {
  return switch (raw) {
    'Coimbatore' => l10n.distCoimbatore,
    'Erode' => l10n.distErode,
    'Salem' => l10n.distSalem,
    'Tiruppur' => l10n.distTiruppur,
    'Madurai' => l10n.distMadurai,
    _ => raw,
  };
}
