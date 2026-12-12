import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../router/app_routes.dart';
import '../theme/app_theme.dart';
import 'app_button.dart';
import 'app_card.dart';
import 'app_icon.dart';

/// Placeholder screen for routes whose visual design arrives in later batches (Rule 10).
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({
    super.key,
    required this.title,
    this.showGalleryShortcut = false,
  });

  final String title;
  final bool showGalleryShortcut;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.unit,
                  bottom: AppSpacing.screenMargin,
                ),
                child: Text(title, style: styles.heading),
              ),
              AppCard(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.section,
                  horizontal: AppSpacing.screenMargin,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppIcon(
                      AppIconType.building,
                      size: AppSpacing.iconEmpty,
                      color: colors.disabled,
                    ),
                    const SizedBox(height: AppSpacing.cardGap),
                    Text(
                      l10n.placeholderScreenBody(title),
                      style: styles.body.copyWith(color: colors.textSecondary),
                    ),
                    const SizedBox(height: AppSpacing.cardGap),
                    Wrap(
                      spacing: AppSpacing.unit,
                      runSpacing: AppSpacing.unit,
                      children: [
                        AppButton(
                          label: l10n.backToHome,
                          variant: AppButtonVariant.secondary,
                          onPressed: () => context.go(AppRoutes.home),
                        ),
                        if (showGalleryShortcut && kDebugMode)
                          AppButton(
                            label: l10n.stage1OpenGallery,
                            variant: AppButtonVariant.text,
                            onPressed: () => context.push(AppRoutes.devGallery),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
