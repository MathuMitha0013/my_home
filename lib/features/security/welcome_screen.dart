import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';

/// Three-slide onboarding screen matching `#v-welcome` in `MY HOME batch 1_ launch and home.html`.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController();
  int _pageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _next(int total) {
    if (_pageIndex < total - 1) {
      _pageController.animateToPage(
        _pageIndex + 1,
        duration: AppDurations.motion,
        curve: Curves.easeOut,
      );
    } else {
      context.go(AppRoutes.pin);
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
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.unit),
                child: AppButton(
                  label: l10n.welcomeSkip,
                  variant: AppButtonVariant.text,
                  onPressed: () => context.go(AppRoutes.pin),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: slides.length,
                onPageChanged: (i) => setState(() => _pageIndex = i),
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenMargin,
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
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenMargin),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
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
