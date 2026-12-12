import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/money_formatter.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/entities/property.dart';
import '../properties/providers/property_providers.dart';
import '../properties/utils/property_formatters.dart';
import 'providers/contact_providers.dart';
import 'widgets/contact_widgets.dart';

/// Owner detail screen matching `#v-od` in `MY HOME batch 5_ customers and owners.html`.
class OwnerDetailScreen extends ConsumerStatefulWidget {
  const OwnerDetailScreen({super.key, required this.ownerId});

  final String ownerId;

  @override
  ConsumerState<OwnerDetailScreen> createState() => _OwnerDetailScreenState();
}

class _OwnerDetailScreenState extends ConsumerState<OwnerDetailScreen> {
  bool _showPhone = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final ownerAsync = ref.watch(ownerDetailProvider(widget.ownerId));
    final allProps = ref.watch(propertiesListProvider).asData?.value ??
        const <PropertyEntity>[];

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: ownerAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => Column(
            children: [
              AppTopBar(
                title: l10n.contactsOwnerSingular,
                leadingIcon: AppIconType.back,
                leadingTooltip: l10n.actionBack,
                onLeadingPressed: () => context.pop(),
              ),
              AppErrorState(
                message: l10n.contactsLoadOwnersError,
                retryLabel: l10n.actionRetry,
                onRetry: () => ref.invalidate(ownerDetailProvider(widget.ownerId)),
              ),
            ],
          ),
          data: (owner) {
            if (owner == null) {
              return Column(
                children: [
                  AppTopBar(
                    title: l10n.contactsOwnerSingular,
                    leadingIcon: AppIconType.back,
                    leadingTooltip: l10n.actionBack,
                    onLeadingPressed: () => context.pop(),
                  ),
                  AppEmptyState(
                    icon: AppIconType.users,
                    message: l10n.contactsEmptyOwners,
                  ),
                ],
              );
            }

            final linkedProps = owner.linkedPropertyCodes
                .map((code) {
                  for (final p in allProps) {
                    if (p.code == code) return p;
                  }
                  return null;
                })
                .whereType<PropertyEntity>()
                .toList();

            final displayPhone = _showPhone
                ? owner.phone
                : PropertyFormatters.maskPhone(owner.phone);

            return Column(
              children: [
                AppTopBar(
                  title: l10n.contactsOwnerSingular,
                  titleStyle: styles.bodyStrong,
                  leadingIcon: AppIconType.back,
                  leadingTooltip: l10n.actionBack,
                  onLeadingPressed: () => context.pop(),
                ),
                Expanded(
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screenMargin,
                      AppSpacing.xs,
                      AppSpacing.screenMargin,
                      AppSpacing.section,
                    ),
                    children: [
                      Row(
                        children: [
                          ContactAvatar(
                            initial: owner.initial,
                            size: AppSpacing.detailAvatarSize,
                          ),
                          const SizedBox(width: AppSpacing.cardGap),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(owner.name, style: styles.heading),
                                Text(owner.placeDisplay, style: styles.caption),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.cardGap),
                      AppCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.screenMargin,
                          vertical: AppSpacing.cardGap,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l10n.customerPhone, style: styles.caption),
                            Row(
                              children: [
                                AppIcon(
                                  AppIconType.lock,
                                  size: AppSpacing.iconSmall,
                                  color: colors.textSecondary,
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                Expanded(
                                  child: Text(
                                    displayPhone,
                                    style: styles.bodyStrong,
                                  ),
                                ),
                                AppButton(
                                  label: _showPhone
                                      ? l10n.actionHide
                                      : l10n.actionShow,
                                  variant: AppButtonVariant.text,
                                  minHeight: AppSpacing.filterChipMinHeight,
                                  onPressed: () =>
                                      setState(() => _showPhone = !_showPhone),
                                ),
                              ],
                            ),
                            AppPrivacyLabel(
                              text: l10n.privacyNoteCustomerPdf,
                              compact: true,
                            ),
                            if (owner.alternatePhone.trim().isNotEmpty) ...[
                              const SizedBox(height: AppSpacing.unit),
                              Divider(
                                height: AppSpacing.borderWidth,
                                color: colors.border,
                              ),
                              const SizedBox(height: AppSpacing.cardGap),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    l10n.customerAlternate,
                                    style: styles.body.copyWith(
                                      color: colors.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    _showPhone
                                        ? owner.alternatePhone
                                        : PropertyFormatters.maskPhone(
                                            owner.alternatePhone,
                                          ),
                                    style: styles.body,
                                  ),
                                ],
                              ),
                            ],
                            if (owner.whatsapp.trim().isNotEmpty) ...[
                              const SizedBox(height: AppSpacing.unit),
                              Divider(
                                height: AppSpacing.borderWidth,
                                color: colors.border,
                              ),
                              const SizedBox(height: AppSpacing.cardGap),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    l10n.ownerWhatsApp,
                                    style: styles.body.copyWith(
                                      color: colors.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    _showPhone
                                        ? owner.whatsapp
                                        : PropertyFormatters.maskPhone(
                                            owner.whatsapp,
                                          ),
                                    style: styles.body,
                                  ),
                                ],
                              ),
                            ],
                            if (owner.address.trim().isNotEmpty) ...[
                              const SizedBox(height: AppSpacing.unit),
                              Divider(
                                height: AppSpacing.borderWidth,
                                color: colors.border,
                              ),
                              const SizedBox(height: AppSpacing.cardGap),
                              Text(l10n.ownerAddress, style: styles.caption),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(owner.address, style: styles.body),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.unit),
                      AppSectionHeader(
                        title: l10n.contactsOwnerPropertiesHeader(
                          linkedProps.isNotEmpty
                              ? linkedProps.length
                              : owner.linkedPropertyCodes.length,
                        ),
                      ),
                      if (linkedProps.isNotEmpty)
                        AppCard(
                          child: Column(
                            children: List.generate(linkedProps.length, (i) {
                              final p = linkedProps[i];
                              return AppListItem(
                                leadingIcon: AppIconType.building,
                                title: p.name,
                                subtitle:
                                    '${p.code} · ${MoneyFormatter.formatPaise(p.askingPricePaise)}',
                                showChevron: false,
                                showBottomBorder: i < linkedProps.length - 1,
                                trailing: AppStatusChip(
                                  label: PropertyFormatters.statusLabel(
                                    l10n,
                                    p.status,
                                  ),
                                  tone: PropertyFormatters.statusTone(p.status),
                                ),
                                onTap: () =>
                                    context.push(AppRoutes.propertyDetail(p.id)),
                              );
                            }),
                          ),
                        )
                      else
                        AppCard(
                          child: AppEmptyState(
                            icon: AppIconType.building,
                            message: l10n.emptyPropertiesMessage,
                          ),
                        ),
                      const SizedBox(height: AppSpacing.cardGap),
                      AppCard(
                        padding: const EdgeInsets.all(AppSpacing.screenMargin),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l10n.customerNotes, style: styles.caption),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              owner.notes.isEmpty ? '—' : owner.notes,
                              style: styles.body,
                            ),
                            const SizedBox(height: AppSpacing.unit),
                            AppPrivacyLabel(
                              text: l10n.detailInternalPdfNote,
                              compact: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                ContactBottomActionBar(
                  contactName: owner.name,
                  phone: owner.phone,
                  whatsappPhone:
                      owner.whatsapp.trim().isNotEmpty ? owner.whatsapp : null,
                  onEdit: () => context.push(AppRoutes.editOwner(owner.id)),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
