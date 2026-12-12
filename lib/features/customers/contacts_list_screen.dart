import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/contact.dart';
import '../properties/utils/property_formatters.dart';
import 'providers/contact_providers.dart';
import 'widgets/contact_widgets.dart';

/// Contacts tab (`#v-lst`) displaying Customers and Owners segments.
class ContactsListScreen extends ConsumerStatefulWidget {
  const ContactsListScreen({super.key, this.initialShowOwners = false});

  final bool initialShowOwners;

  @override
  ConsumerState<ContactsListScreen> createState() => _ContactsListScreenState();
}

class _ContactsListScreenState extends ConsumerState<ContactsListScreen> {
  late bool _showOwners;

  @override
  void initState() {
    super.initState();
    _showOwners = widget.initialShowOwners;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final customersAsync = ref.watch(customersListProvider);
    final ownersAsync = ref.watch(ownersListProvider);

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTopBar(title: l10n.contactsTitle),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                0,
                AppSpacing.screenMargin,
                AppSpacing.unit,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: AppSegmentedControl<bool>(
                  selectedValue: _showOwners,
                  onChanged: (v) => setState(() => _showOwners = v),
                  options: <AppSegmentOption<bool>>[
                    AppSegmentOption(value: false, label: l10n.navCustomers),
                    AppSegmentOption(
                      value: true,
                      label: l10n.contactsOwnersTab,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: _showOwners
                  ? _buildOwnersBody(context, ownersAsync)
                  : _buildCustomersBody(context, customersAsync),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenMargin,
                vertical: AppSpacing.cardGap,
              ),
              decoration: BoxDecoration(
                color: colors.bg,
                border: Border(
                  top: BorderSide(
                    color: colors.border,
                    width: AppSpacing.borderWidth,
                  ),
                ),
              ),
              child: AppButton(
                label: _showOwners
                    ? l10n.contactsAddOwner
                    : l10n.contactsAddCustomer,
                expanded: true,
                onPressed: () => context.push(
                  _showOwners ? AppRoutes.addOwner : AppRoutes.addCustomer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingCard() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.unit,
        AppSpacing.screenMargin,
        AppSpacing.screenMargin,
      ),
      children: const [
        AppCard(
          child: Column(
            children: [
              AppListItemSkeleton(),
              AppListItemSkeleton(),
              AppListItemSkeleton(),
              AppListItemSkeleton(showBottomBorder: false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCustomersBody(
    BuildContext context,
    AsyncValue<List<CustomerEntity>> customersAsync,
  ) {
    final l10n = context.l10n;

    return customersAsync.when(
      loading: _buildLoadingCard,
      error: (_, _) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        children: [
          AppCard(
            child: AppErrorState(
              message: l10n.contactsLoadCustomersError,
              retryLabel: l10n.actionRetry,
              onRetry: () => ref.invalidate(customersListProvider),
            ),
          ),
        ],
      ),
      data: (customers) {
        if (customers.isEmpty) {
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.screenMargin),
            children: [
              AppCard(
                child: AppEmptyState(
                  icon: AppIconType.users,
                  message: l10n.contactsEmptyCustomers,
                  actionLabel: l10n.contactsAddCustomer,
                  onAction: () => context.push(AppRoutes.addCustomer),
                ),
              ),
            ],
          );
        }

        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenMargin,
            AppSpacing.unit,
            AppSpacing.screenMargin,
            AppSpacing.screenMargin,
          ),
          children: [
            AppCard(
              child: Column(
                children: List.generate(customers.length, (i) {
                  final c = customers[i];
                  final matchCount =
                      ref.watch(customerMatchesProvider(c)).length;
                  final lookForText = c.lookFor == CustomerLookFor.rent
                      ? l10n.customerRent
                      : l10n.customerBuy;
                  final catText = PropertyFormatters.categoryLabel(
                    l10n,
                    c.preferredCategory,
                  );

                  return AppListItem(
                    leadingWidget: ContactAvatar(initial: c.initial),
                    title: c.name,
                    subtitle: '$lookForText · $catText · ${c.district}',
                    showChevron: false,
                    showBottomBorder: i < customers.length - 1,
                    trailing: matchCount > 0
                        ? AppStatusChip(
                            label: l10n.contactsMatchesCountChip(matchCount),
                            tone: AppChipTone.primary,
                          )
                        : null,
                    onTap: () => context.push(AppRoutes.customerDetail(c.id)),
                  );
                }),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildOwnersBody(
    BuildContext context,
    AsyncValue<List<OwnerEntity>> ownersAsync,
  ) {
    final l10n = context.l10n;

    return ownersAsync.when(
      loading: _buildLoadingCard,
      error: (_, _) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.screenMargin),
        children: [
          AppCard(
            child: AppErrorState(
              message: l10n.contactsLoadOwnersError,
              retryLabel: l10n.actionRetry,
              onRetry: () => ref.invalidate(ownersListProvider),
            ),
          ),
        ],
      ),
      data: (owners) {
        if (owners.isEmpty) {
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.screenMargin),
            children: [
              AppCard(
                child: AppEmptyState(
                  icon: AppIconType.users,
                  message: l10n.contactsEmptyOwners,
                  actionLabel: l10n.contactsAddOwner,
                  onAction: () => context.push(AppRoutes.addOwner),
                ),
              ),
            ],
          );
        }

        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenMargin,
            AppSpacing.unit,
            AppSpacing.screenMargin,
            AppSpacing.screenMargin,
          ),
          children: [
            AppCard(
              child: Column(
                children: List.generate(owners.length, (i) {
                  final o = owners[i];
                  return AppListItem(
                    leadingWidget: ContactAvatar(initial: o.initial),
                    title: o.name,
                    subtitle:
                        '${o.placeDisplay} · ${PropertyFormatters.maskPhone(o.phone)}',
                    showChevron: false,
                    showBottomBorder: i < owners.length - 1,
                    trailing: AppStatusChip(
                      label: l10n.contactsOwnerPropsChip(
                        o.linkedPropertyCodes.length,
                      ),
                      tone: AppChipTone.neutral,
                    ),
                    onTap: () => context.push(AppRoutes.ownerDetail(o.id)),
                  );
                }),
              ),
            ),
          ],
        );
      },
    );
  }
}
