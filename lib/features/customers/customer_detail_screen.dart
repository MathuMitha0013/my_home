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
import '../../domain/entities/property_enums.dart';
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
      MatchReasonKind.budgetExact => l10n.matchReasonBudgetExact,
      MatchReasonKind.budgetNear => l10n.matchReasonBudgetNear,
      MatchReasonKind.preferredVillage => l10n.matchReasonVillage,
      MatchReasonKind.sameDistrict => l10n.matchReasonDistrict,
      MatchReasonKind.sizeExact => l10n.matchReasonSizeExact,
      MatchReasonKind.sizeDiffers => l10n.matchReasonSizeDiff,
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
            final weights = ref.watch(matchingWeightsProvider).asData?.value ??
                MatchingWeights.defaults;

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
    final l10n = context.l10n;
    final styles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ContactKeyValueCard(
          rows: <(String, String)>[
            (l10n.customerPhone, _formatPhoneSpaced(c.phone)),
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
      ],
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
      ],
    );
  }

  Widget _buildMatches(
    BuildContext context,
    List<PropertyMatchResult> matches,
    MatchingWeights weights,
  ) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.customerMatchesBestFirst(matches.length),
              style: styles.caption,
            ),
            AppButton(
              label: l10n.weightsButton,
              leadingIcon: AppIconType.sliders,
              variant: AppButtonVariant.secondary,
              minHeight: AppSpacing.filterChipMinHeight,
              onPressed: () => showMatchingWeightsSheet(context, ref, weights),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.cardGap),
        if (matches.isEmpty)
          AppCard(
            child: AppEmptyState(
              icon: AppIconType.building,
              message: l10n.customerNoMatches,
            ),
          )
        else
          ...List.generate(matches.length, (i) {
            final m = matches[i];
            final p = m.property;
            final priceBase = MoneyFormatter.formatPaise(p.askingPricePaise);
            final priceText = p.category == PropertyCategoryType.rentals
                ? l10n.contactRentPerMonth(priceBase)
                : priceBase;

            return Padding(
              padding: EdgeInsets.only(
                bottom: i < matches.length - 1 ? AppSpacing.cardGap : 0,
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
