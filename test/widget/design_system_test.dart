import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_home/core/l10n/l10n.dart';
import 'package:my_home/core/theme/app_theme.dart';
import 'package:my_home/core/widgets/widgets.dart';
import 'package:my_home/features/dev_gallery/dev_gallery_screen.dart';

Widget _wrap(
  Widget child, {
  ThemeData? theme,
  Locale locale = const Locale('en'),
  bool wrapInScaffold = true,
}) {
  return ProviderScope(
    child: MaterialApp(
      theme: theme ?? AppTheme.light,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      home: wrapInScaffold ? Scaffold(body: child) : child,
    ),
  );
}

void main() {
  group('Theme tokens', () {
    test('Light and Dark color tokens match design_tokens.json', () {
      expect(AppColors.light.bg, const Color(0xFFF5F7FA));
      expect(AppColors.light.primary, const Color(0xFF1B4DB1));
      expect(AppColors.light.text, const Color(0xFF0F2342));
      expect(AppColors.light.error, const Color(0xFFC53030));

      expect(AppColors.dark.bg, const Color(0xFF0E1013));
      expect(AppColors.dark.surface, const Color(0xFF171A1F));
      expect(AppColors.dark.primary, const Color(0xFF5B8DEF));
      expect(AppColors.dark.text, const Color(0xFFE9ECF1));
    });

    test('Typography scale uses exact sizes and weights', () {
      final styles = AppTextStyles.fromColors(AppColors.light);
      expect(styles.title.fontSize, 26);
      expect(styles.title.fontWeight, FontWeight.w600);
      expect(styles.heading.fontSize, 22);
      expect(styles.bodyStrong.fontSize, 17);
      expect(styles.bodyStrong.fontWeight, FontWeight.w600);
      expect(styles.body.fontSize, 15);
      expect(styles.caption.fontSize, 13);
    });
  });

  group('Reusable components', () {
    testWidgets('AppButton shows loading spinner and wraps long Tamil labels', (
      tester,
    ) async {
      var tapped = false;
      await tester.pumpWidget(
        _wrap(
          Column(
            children: [
              AppButton(
                label: 'வடிகட்டிகளை அழித்து மீண்டும் தொடங்கு',
                onPressed: () => tapped = true,
              ),
              AppButton(
                label: 'Saving',
                isLoading: true,
                onPressed: () {},
              ),
              const AppButton(
                label: 'Disabled',
                onPressed: null,
              ),
            ],
          ),
          locale: const Locale('ta'),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.text('வடிகட்டிகளை அழித்து மீண்டும் தொடங்கு'));
      expect(tapped, isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('AppTextField displays error instead of helper text', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const AppTextField(
            label: 'Pincode',
            initialValue: '6410',
            helperText: '6 digits',
            errorText: 'Pincode must have 6 digits',
          ),
        ),
      );

      expect(find.text('Pincode must have 6 digits'), findsOneWidget);
      expect(find.text('6 digits'), findsNothing);
    });

    testWidgets('AppPrivateField toggles masked and full phone values', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const AppPrivateField(
            label: 'Owner phone',
            maskedValue: '98••••••10',
            fullValue: '9843217610',
            helperText: 'Private. Not included in customer PDFs.',
          ),
        ),
      );

      expect(find.text('98••••••10'), findsOneWidget);
      expect(find.text('9843217610'), findsNothing);

      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();

      expect(find.text('9843217610'), findsOneWidget);
      expect(find.text('Hide'), findsOneWidget);
    });

    testWidgets('AppPropertyCard toggles favourite and supports grid layout', (
      tester,
    ) async {
      var fav = false;
      await tester.pumpWidget(
        _wrap(
          StatefulBuilder(
            builder: (context, setState) => AppPropertyCard(
              code: 'PL-0142',
              title: 'Corner plot near bypass',
              location: 'Sulur, Coimbatore',
              areaText: '4.5 cents · 1,960 sq.ft',
              priceText: '₹38,00,000',
              unitPriceText: '₹8,44,444 per cent',
              statusLabel: 'Available',
              statusTone: AppChipTone.success,
              isGrid: true,
              selectionMode: true,
              selected: true,
              isFavorite: fav,
              onFavoriteToggle: () => setState(() => fav = !fav),
            ),
          ),
          theme: AppTheme.dark,
        ),
      );

      expect(find.text('Corner plot near bypass'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Favourite'));
      await tester.pump();
      expect(fav, isTrue);
    });

    testWidgets('AppBottomNav triggers tab and Add property callbacks', (
      tester,
    ) async {
      var selected = 0;
      var added = false;
      await tester.pumpWidget(
        _wrap(
          AppBottomNav(
            currentIndex: selected,
            onTabSelected: (i) => selected = i,
            onAddPressed: () => added = true,
            useSafeArea: false,
          ),
        ),
      );

      await tester.tap(find.text('Properties'));
      expect(selected, 1);

      await tester.tap(find.bySemanticsLabel('Add property'));
      expect(added, isTrue);
    });

    testWidgets('DevGalleryScreen opens sheet, dialog, and snackbar', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(const DevGalleryScreen(), wrapInScaffold: false));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Open delete dialog'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Open delete dialog'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open delete dialog'));
      await tester.pumpAndSettle();

      expect(find.text('Delete PL-0142?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Delete PL-0142?'), findsNothing);

      await tester.ensureVisible(find.text('Show snackbar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Show snackbar'));
      await tester.pump();
      expect(find.text('Property saved'), findsOneWidget);
    });
  });
}
