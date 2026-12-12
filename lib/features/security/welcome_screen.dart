import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../settings/providers/settings_providers.dart';

/// Three-slide onboarding screen asking agent name and routing straight to dashboard.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  final PageController _pageController = PageController();
  final TextEditingController _nameController = TextEditingController();
  int _pageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    final name = _nameController.text.trim();
    await ref.read(settingsProvider.notifier).completeOnboarding(name: name);
    if (!mounted) return;
    context.go(AppRoutes.home);
  }

  void _next(int total) {
    if (_pageIndex < total - 1) {
      _pageController.animateToPage(
        _pageIndex + 1,
        duration: AppDurations.motion,
        curve: Curves.easeOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    final slides = [
      (
        icon: AppIconType.building,
        title: l10n.welcomeSlide1Title,
        body: l10n.welcomeSlide1Body,
      ),
      (
        icon: AppIconType.shieldCheck,
        title: l10n.welcomeSlide2Title,
        body: l10n.welcomeSlide2Body,
      ),
      (
        icon: AppIconType.document,
        title: l10n.welcomeSlide3Title,
        body: l10n.welcomeSlide3Body,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenMargin,
                vertical: AppSpacing.unit,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const MyHomeHorizontalLogo(height: 32),
                  AppButton(
                    label: l10n.welcomeSkip,
                    variant: AppButtonVariant.text,
                    onPressed: _finishOnboarding,
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: slides.length,
                onPageChanged: (i) => setState(() => _pageIndex = i),
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenMargin,
                        vertical: AppSpacing.unit,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: colors.primaryTint,
                              borderRadius: BorderRadius.circular(AppRadii.card),
                            ),
                            child: Center(
                              child: AppIcon(
                                slide.icon,
                                size: AppSpacing.iconEmpty,
                                color: colors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.cardGap),
                          Text(slide.title, style: styles.heading),
                          const SizedBox(height: AppSpacing.cardGap),
                          Text(
                            slide.body,
                            style: styles.body.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenMargin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(
                    label: l10n.welcomeNameLabel,
                    hintText: l10n.welcomeNameHint,
                    controller: _nameController,
                    textInputAction: TextInputAction.done,
                  ),
                  const SizedBox(height: AppSpacing.cardGap),
                  Row(
                    children: List.generate(slides.length, (i) {
                      final active = i == _pageIndex;
                      return AnimatedContainer(
                        duration: AppDurations.motion,
                        margin: const EdgeInsets.only(right: AppSpacing.unit),
                        width: active ? AppSpacing.section : AppSpacing.unit,
                        height: AppSpacing.unit,
                        decoration: BoxDecoration(
                          color: active ? colors.primary : colors.border,
                          borderRadius: BorderRadius.circular(AppSpacing.xs),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: AppSpacing.cardGap),
                  AppButton(
                    label: _pageIndex == slides.length - 1
                        ? l10n.welcomeGetStarted
                        : l10n.welcomeNext,
                    expanded: true,
                    onPressed: () => _next(slides.length),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
