import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/contact.dart';
import '../../domain/entities/property.dart';
import '../../domain/entities/property_enums.dart';
import '../properties/providers/property_providers.dart';
import '../properties/utils/property_formatters.dart';
import 'providers/contact_providers.dart';
import 'widgets/contact_widgets.dart';
import 'widgets/matching_weights_sheet.dart';

/// Customer detail screen matching `#v-cd` in `MY HOME batch 5_ customers and owners.html`.
class CustomerDetailScreen extends ConsumerStatefulWidget {
  const CustomerDetailScreen({super.key, required this.customerId});

  final String customerId;

  @override
  ConsumerState<CustomerDetailScreen> createState() =>
      _CustomerDetailScreenState();
}

class _CustomerDetailScreenState extends ConsumerState<CustomerDetailScreen> {
  int _tabIndex = 0;
  bool _hidePartial = false;

  static String _formatPhoneSpaced(String phone) {
    final clean = phone.replaceAll(RegExp(r'\D'), '');
    if (clean.length == 10) {
      return '${clean.substring(0, 5)} ${clean.substring(5)}';
    }
    return phone;
  }

  static String _formatSizeRange(AppLocalizations l10n, CustomerEntity c) {
    if (c.maxAreaSqFtX100 <= 0) return '—';
    final minSqft = c.minAreaSqFtX100 / 100.0;
    final maxSqft = c.maxAreaSqFtX100 / 100.0;
    if (maxSqft > 20000) {
      final minAc = (minSqft / 43560.0).round().toString();
      final maxAc = (maxSqft / 43560.0).round().toString();
      return l10n.customerSizeAcresRange(minAc, maxAc);
    }
    final nf = NumberFormat('#,##0', 'en_IN');
    return l10n.customerSizeSqftRange(nf.format(minSqft.round()), nf.format(maxSqft.round()));
  }

  static String _reasonLabel(AppLocalizations l10n, MatchReasonKind kind) {
    return switch (kind) {
      MatchReasonKind.categoryMatch => l10n.matchReasonCategory,
      MatchReasonKind.categoryMismatch => l10n.matchReasonCategoryMismatch,
      MatchReasonKind.budgetExact => l10n.matchReasonBudgetExact,
      MatchReasonKind.budgetNear => l10n.matchReasonBudgetNear,
      MatchReasonKind.budgetMismatch => l10n.matchReasonBudgetMismatch,
      MatchReasonKind.preferredVillage => l10n.matchReasonVillage,
      MatchReasonKind.sameDistrict => l10n.matchReasonDistrict,
      MatchReasonKind.districtMismatch => l10n.matchReasonDistrictMismatch,
      MatchReasonKind.sizeExact => l10n.matchReasonSizeExact,
      MatchReasonKind.sizeDiffers => l10n.matchReasonSizeDiff,
      MatchReasonKind.facingMatch => l10n.matchReasonFacingMatch,
      MatchReasonKind.facingMismatch => l10n.matchReasonFacingMismatch,
      MatchReasonKind.loanMatch => l10n.matchReasonLoanMatch,
      MatchReasonKind.loanMismatch => l10n.matchReasonLoanMismatch,
      MatchReasonKind.additionalMatch => l10n.matchReasonAdditionalMatch,
      MatchReasonKind.additionalMismatch => l10n.matchReasonAdditionalMismatch,
    };
  }

  static String _interestLabel(
    AppLocalizations l10n,
    CustomerInterestStatus status,
  ) {
    return switch (status) {
      CustomerInterestStatus.interested => l10n.interestInterested,
      CustomerInterestStatus.shortlisted => l10n.interestShortlisted,
      CustomerInterestStatus.visited => l10n.interestVisited,
      CustomerInterestStatus.rejected => l10n.interestRejected,
    };
  }

  static AppChipTone _interestTone(CustomerInterestStatus status) {
    return switch (status) {
      CustomerInterestStatus.interested => AppChipTone.primary,
      CustomerInterestStatus.shortlisted => AppChipTone.success,
      CustomerInterestStatus.visited => AppChipTone.warning,
      CustomerInterestStatus.rejected => AppChipTone.error,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final customerAsync = ref.watch(customerDetailProvider(widget.customerId));

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: customerAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => Column(
            children: [
              AppTopBar(
                title: l10n.contactsCustomerSingular,
                leadingIcon: AppIconType.back,
                leadingTooltip: l10n.actionBack,
                onLeadingPressed: () => context.pop(),
              ),
              AppErrorState(
                message: l10n.contactsLoadCustomersError,
                retryLabel: l10n.actionRetry,
                onRetry: () =>
                    ref.invalidate(customerDetailProvider(widget.customerId)),
              ),
            ],
          ),
          data: (customer) {
            if (customer == null) {
              return Column(
                children: [
                  AppTopBar(
                    title: l10n.contactsCustomerSingular,
                    leadingIcon: AppIconType.back,
                    leadingTooltip: l10n.actionBack,
                    onLeadingPressed: () => context.pop(),
                  ),
                  AppEmptyState(
                    icon: AppIconType.users,
                    message: l10n.contactsEmptyCustomers,
                  ),
                ],
              );
            }

            final matches = ref.watch(customerMatchesProvider(customer));
            final weights =
                ref.watch(effectiveCustomerWeightsProvider(customer.id));

            return Column(
              children: [
                AppTopBar(
                  title: l10n.contactsCustomerSingular,
                  titleStyle: styles.bodyStrong,
                  leadingIcon: AppIconType.back,
                  leadingTooltip: l10n.actionBack,
                  onLeadingPressed: () => context.pop(),
                ),
                Expanded(
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: AppSpacing.section),
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenMargin,
                          AppSpacing.xs,
                          AppSpacing.screenMargin,
                          AppSpacing.cardGap,
                        ),
                        child: Row(
                          children: [
                            ContactAvatar(
                              initial: customer.initial,
                              size: AppSpacing.detailAvatarSize,
                            ),
                            const SizedBox(width: AppSpacing.cardGap),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(customer.name, style: styles.heading),
                                  Text(customer.place, style: styles.caption),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppTabs(
                        labels: <String>[
                          l10n.customerTabOverview,
                          l10n.customerTabRequirements,
                          l10n.customerTabMatches,
                        ],
                        selectedIndex: _tabIndex,
                        onChanged: (i) => setState(() => _tabIndex = i),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.screenMargin),
                        child: switch (_tabIndex) {
                          0 => _buildOverview(context, customer),
                          1 => _buildRequirements(context, customer),
                          _ => _buildMatches(
                              context,
                              customer,
                              matches,
                              weights,
                            ),
                        },
                      ),
                    ],
                  ),
                ),
                ContactBottomActionBar(
                  contactName: customer.name,
                  phone: customer.phone,
                  onEdit: () =>
                      context.push(AppRoutes.editCustomer(customer.id)),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildOverview(BuildContext context, CustomerEntity c) {
    final colors = context.colors;
    final l10n = context.l10n;
    final styles = context.textStyles;
    final links = ref.watch(customerLinksProvider(c.id)).asData?.value ??
        const <CustomerPropertyLink>[];
    final visits = ref.watch(customerVisitsProvider(c.id));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ContactKeyValueCard(
          rows: <(String, String)>[
            (l10n.customerPhone, _formatPhoneSpaced(c.phone)),
            if (c.email.trim().isNotEmpty) (l10n.customerEmail, c.email),
            (l10n.customerPlace, c.place),
            (
              l10n.customerLookingTo,
              c.lookFor == CustomerLookFor.rent
                  ? l10n.customerRentLong
                  : l10n.customerBuyLong,
            ),
            (l10n.customerLastContact, c.lastContactLabel),
          ],
        ),
        const SizedBox(height: AppSpacing.cardGap),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.customerNotes, style: styles.caption),
              const SizedBox(height: AppSpacing.xs),
              Text(c.notes.isEmpty ? '—' : c.notes, style: styles.body),
              const SizedBox(height: AppSpacing.unit),
              AppPrivacyLabel(
                text: l10n.detailInternalPdfNote,
                compact: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.cardGap),
        AppSectionHeader(
          title: l10n.customerLinkedProperties,
          actionLabel: l10n.customerLinkProperty,
          onActionTap: () => _openLinkPropertySheet(context, c),
        ),
        if (links.isEmpty)
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.building,
              message: l10n.customerNoLinkedProperties,
            ),
          )
        else
          AppCard(
            child: Column(
              children: List.generate(links.length, (i) {
                final link = links[i];
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenMargin,
                    vertical: AppSpacing.cardGap,
                  ),
                  decoration: i < links.length - 1
                      ? BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: colors.border,
                              width: AppSpacing.borderWidth,
                            ),
                          ),
                        )
                      : null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () => context.push(
                                AppRoutes.propertyDetail(link.propertyId),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(link.propertyName, style: styles.bodyStrong),
                                  Text(
                                    '${link.propertyCode} · ${MoneyFormatter.formatPaise(link.askingPricePaise)}',
                                    style: styles.caption,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          PopupMenuButton<String>(
                            tooltip: l10n.customerInterestStatus,
                            child: AppStatusChip(
                              label: _interestLabel(l10n, link.interest),
                              tone: _interestTone(link.interest),
                            ),
                            onSelected: (val) async {
                              if (val == 'remove') {
                                await ref.read(
                                  removeCustomerPropertyLinkUseCaseProvider,
                                )(c.id, link.propertyId);
                                return;
                              }
                              final next = CustomerInterestStatus.values
                                  .firstWhere((e) => e.name == val);
                              await ref.read(
                                saveCustomerPropertyLinkUseCaseProvider,
                              )(
                                customerId: c.id,
                                propertyId: link.propertyId,
                                interest: next,
                              );
                            },
                            itemBuilder: (_) => [
                              for (final st in CustomerInterestStatus.values)
                                PopupMenuItem<String>(
                                  value: st.name,
                                  child: Text(_interestLabel(l10n, st)),
                                ),
                              PopupMenuItem<String>(
                                value: 'remove',
                                child: Text(
                                  l10n.actionDelete,
                                  style: styles.body.copyWith(color: colors.error),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        const SizedBox(height: AppSpacing.cardGap),
        AppSectionHeader(title: l10n.customerVisitHistory),
        if (visits.isEmpty)
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.calendar,
              message: l10n.customerNoVisits,
            ),
          )
        else
          AppCard(
            child: Column(
              children: List.generate(visits.length, (i) {
                final v = visits[i];
                final ratingStr = v.rating > 0 ? ' ★${v.rating}/5' : '';
                final detailNote =
                    v.comments.isNotEmpty ? v.comments : v.notes;
                return AppListItem(
                  leadingIcon: AppIconType.calendar,
                  title: '${v.propertyCode} · ${v.visitTime}',
                  subtitle:
                      '${PropertyFormatters.formatDate(v.visitDate)}$ratingStr${detailNote.isNotEmpty ? ' · $detailNote' : ''}',
                  showChevron: false,
                  showBottomBorder: i < visits.length - 1,
                  onTap: v.propertyId == null
                      ? null
                      : () => context.push(
                            AppRoutes.propertyDetail(v.propertyId!),
                          ),
                );
              }),
            ),
          ),
      ],
    );
  }

  Future<void> _openLinkPropertySheet(
    BuildContext context,
    CustomerEntity customer,
  ) async {
    final l10n = context.l10n;
    final allProps = ref.read(propertiesListProvider).asData?.value ??
        const <PropertyEntity>[];
    final active = allProps.where((p) => !p.isArchived).toList();
    if (active.isEmpty) return;

    await showAppBottomSheet<void>(
      context: context,
      title: l10n.customerLinkProperty,
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(active.length, (i) {
          final p = active[i];
          return AppListItem(
            leadingIcon: AppIconType.building,
            title: p.name,
            subtitle:
                '${p.code} · ${MoneyFormatter.formatPaise(p.askingPricePaise)}',
            showBottomBorder: i < active.length - 1,
            onTap: () async {
              await ref.read(saveCustomerPropertyLinkUseCaseProvider)(
                customerId: customer.id,
                propertyId: p.id,
                interest: CustomerInterestStatus.interested,
              );
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
          );
        }),
      ),
    );
  }

  Widget _buildRequirements(BuildContext context, CustomerEntity c) {
    final l10n = context.l10n;
    final budgetText = c.maxBudgetPaise > 0
        ? l10n.customerBudgetRange(
            MoneyFormatter.formatFullPaise(c.minBudgetPaise),
            MoneyFormatter.formatFullPaise(c.maxBudgetPaise),
          )
        : '—';

    return ContactKeyValueCard(
      rows: <(String, String)>[
        (
          l10n.detailCategory,
          PropertyFormatters.categoryLabel(l10n, c.preferredCategory),
        ),
        (
          c.lookFor == CustomerLookFor.rent
              ? l10n.customerRentBudget
              : l10n.customerBudget,
          budgetText,
        ),
        (l10n.formFieldDistrict, c.district),
        (
          l10n.customerPreferredVillages,
          c.preferredVillages.isEmpty ? '—' : c.preferredVillages.join(', '),
        ),
        (l10n.customerSize, _formatSizeRange(l10n, c)),
        (
          l10n.customerPreferredFacing,
          c.preferredFacing != null
              ? PropertyFormatters.facingLabel(l10n, c.preferredFacing!)
              : '—',
        ),
        (
          l10n.customerBankLoanRequired,
          c.bankLoanRequired ? l10n.formYes : l10n.formNo,
        ),
        (
          l10n.customerAdditionalRequirements,
          c.additionalRequirements.trim().isEmpty
              ? '—'
              : c.additionalRequirements,
        ),
      ],
    );
  }

  Widget _buildMatches(
    BuildContext context,
    CustomerEntity customer,
    List<PropertyMatchResult> matches,
    MatchingWeights weights,
  ) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final visible = _hidePartial
        ? matches.where((m) => m.isFullMatch).toList(growable: false)
        : matches;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.customerMatchesBestFirst(visible.length),
                style: styles.caption,
              ),
            ),
            AppButton(
              label: l10n.weightsButton,
              leadingIcon: AppIconType.sliders,
              variant: AppButtonVariant.secondary,
              minHeight: AppSpacing.filterChipMinHeight,
              onPressed: () => showMatchingWeightsSheet(
                context,
                ref,
                weights,
                customerId: customer.id,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Align(
          alignment: Alignment.centerLeft,
          child: FilterChip(
            label: Text(l10n.matchHidePartial),
            selected: _hidePartial,
            onSelected: (v) => setState(() => _hidePartial = v),
          ),
        ),
        const SizedBox(height: AppSpacing.cardGap),
        if (visible.isEmpty)
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.building,
              message: l10n.customerNoMatches,
            ),
          )
        else
          ...List.generate(visible.length, (i) {
            final m = visible[i];
            final p = m.property;
            final priceBase = MoneyFormatter.formatPaise(p.askingPricePaise);
            final priceText = p.category == PropertyCategoryType.rentals
                ? l10n.contactRentPerMonth(priceBase)
                : priceBase;

            return Padding(
              padding: EdgeInsets.only(
                bottom: i < visible.length - 1 ? AppSpacing.cardGap : 0,
              ),
              child: AppCard(
                padding: const EdgeInsets.all(AppSpacing.cardGap),
                onTap: () => context.push(AppRoutes.propertyDetail(p.id)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MatchScoreRing(scorePercent: m.scorePercent),
                    const SizedBox(width: AppSpacing.cardGap),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.name, style: styles.bodyStrong),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            '${p.code} · ${p.locationDisplay}',
                            style: styles.caption,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(priceText, style: styles.bodyStrong),
                          const SizedBox(height: AppSpacing.xs),
                          Wrap(
                            spacing: AppSpacing.xs,
                            runSpacing: AppSpacing.xs,
                            children: [
                              AppStatusChip(
                                label: m.isFullMatch
                                    ? l10n.customerFullMatch
                                    : l10n.customerPartialMatch,
                                tone: m.isFullMatch
                                    ? AppChipTone.success
                                    : AppChipTone.warning,
                              ),
                              for (final reason in m.reasons)
                                Container(
                                  constraints: const BoxConstraints(
                                    minHeight: AppSpacing.chipMinHeight,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.unit,
                                    vertical: AppSpacing.xs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.neutralTint,
                                    borderRadius:
                                        BorderRadius.circular(AppRadii.chip),
                                  ),
                                  child: Text(
                                    _reasonLabel(l10n, reason.kind),
                                    style: styles.caption.copyWith(
                                      color: reason.isPositive
                                          ? colors.textSecondary
                                          : colors.warning,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}
