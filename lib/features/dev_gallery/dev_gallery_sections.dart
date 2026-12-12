import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';

/// Gallery sections for Colour tokens, Type scale, Icons, Buttons, and Inputs.
class GalleryTokensSection extends StatelessWidget {
  const GalleryTokensSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;

    final swatches = [
      (l10n.galleryColorBg, colors.bg),
      (l10n.galleryColorSurface, colors.surface),
      (l10n.galleryColorBorder, colors.border),
      (l10n.galleryColorPrimary, colors.primary),
      (l10n.galleryColorPrimaryPressed, colors.primaryPressed),
      (l10n.galleryColorPrimaryTint, colors.primaryTint),
      (l10n.galleryColorText, colors.text),
      (l10n.galleryColorTextSecondary, colors.textSecondary),
      (l10n.galleryColorDisabled, colors.disabled),
      (l10n.galleryColorSuccess, colors.success),
      (l10n.galleryColorSuccessTint, colors.successTint),
      (l10n.galleryColorWarning, colors.warning),
      (l10n.galleryColorWarningTint, colors.warningTint),
      (l10n.galleryColorError, colors.error),
      (l10n.galleryColorErrorTint, colors.errorTint),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.galleryColorTokens, style: styles.heading),
              const SizedBox(height: AppSpacing.screenMargin),
              Wrap(
                spacing: AppSpacing.cardGap,
                runSpacing: AppSpacing.unit,
                children: swatches.map((item) {
                  final hex = '#${item.$2.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
                  return SizedBox(
                    width: 152,
                    child: Row(
                      children: [
                        Container(
                          width: AppSpacing.iconEmpty,
                          height: AppSpacing.iconEmpty,
                          decoration: BoxDecoration(
                            color: item.$2,
                            borderRadius: BorderRadius.circular(AppRadii.chip),
                            border: Border.all(
                              color: colors.border,
                              width: AppSpacing.borderWidth,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.unit),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.$1,
                                style: styles.caption.copyWith(
                                  color: colors.text,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(hex, style: styles.caption),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.galleryTypeScale, style: styles.heading),
              const SizedBox(height: AppSpacing.screenMargin),
              Text(l10n.gallerySampleTitle, style: styles.title),
              Text(l10n.gallerySampleTitleMeta, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              Text(l10n.gallerySampleHeading, style: styles.heading),
              Text(l10n.gallerySampleHeadingMeta, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              Text(l10n.gallerySampleBodyStrong, style: styles.bodyStrong),
              Text(l10n.gallerySampleBodyStrongMeta, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              Text(l10n.gallerySampleBody, style: styles.body),
              Text(l10n.gallerySampleBodyMeta, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              Text(l10n.gallerySampleCaption, style: styles.caption),
              const SizedBox(height: AppSpacing.cardGap),
              Text(l10n.galleryTypeNote1, style: styles.caption),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.galleryTypeNote2, style: styles.caption),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.galleryIcons, style: styles.heading),
              const SizedBox(height: AppSpacing.screenMargin),
              Wrap(
                spacing: AppSpacing.screenMargin,
                runSpacing: AppSpacing.cardGap,
                children: const [
                  AppIcon(AppIconType.home),
                  AppIcon(AppIconType.building),
                  AppIcon(AppIconType.users),
                  AppIcon(AppIconType.search),
                  AppIcon(AppIconType.menu),
                  AppIcon(AppIconType.plus),
                  AppIcon(AppIconType.star),
                  AppIcon(AppIconType.lock),
                  AppIcon(AppIconType.check),
                  AppIcon(AppIconType.close),
                  AppIcon(AppIconType.chevronRight),
                  AppIcon(AppIconType.alertCircle),
                  AppIcon(AppIconType.refresh),
                  AppIcon(AppIconType.pin),
                  AppIcon(AppIconType.land),
                  AppIcon(AppIconType.key),
                  AppIcon(AppIconType.shop),
                  AppIcon(AppIconType.calendar),
                  AppIcon(AppIconType.document),
                  AppIcon(AppIconType.gps),
                  AppIcon(AppIconType.camera),
                ],
              ),
              const SizedBox(height: AppSpacing.cardGap),
              Text(l10n.galleryIconsCaption, style: styles.caption),
            ],
          ),
        ),
      ],
    );
  }
}

/// Gallery section for Buttons and Inputs.
class GalleryButtonsAndInputsSection extends StatefulWidget {
  const GalleryButtonsAndInputsSection({super.key});

  @override
  State<GalleryButtonsAndInputsSection> createState() =>
      _GalleryButtonsAndInputsSectionState();
}

class _GalleryButtonsAndInputsSectionState
    extends State<GalleryButtonsAndInputsSection> {
  bool _isLoadingDemo = false;
  bool _demoSaved = false;
  bool _priceError = false;
  String? _selectedCategory;
  final TextEditingController _priceController = TextEditingController();

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _runLoadingDemo() async {
    setState(() {
      _isLoadingDemo = true;
      _demoSaved = false;
    });
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    setState(() {
      _isLoadingDemo = false;
      _demoSaved = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.galleryButtons, style: styles.heading),
              const SizedBox(height: AppSpacing.cardGap),
              Text(l10n.galleryButtonsVariants, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              Wrap(
                spacing: AppSpacing.unit,
                runSpacing: AppSpacing.unit,
                children: [
                  AppButton(label: l10n.actionAddProperty, onPressed: () {}),
                  AppButton(
                    label: l10n.actionShareReport,
                    variant: AppButtonVariant.secondary,
                    onPressed: () {},
                  ),
                  AppButton(
                    label: l10n.actionClearFilters,
                    variant: AppButtonVariant.text,
                    onPressed: () {},
                  ),
                  AppButton(
                    label: l10n.actionDeleteProperty,
                    variant: AppButtonVariant.destructive,
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              Text(l10n.galleryButtonsPressed, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              Wrap(
                spacing: AppSpacing.unit,
                runSpacing: AppSpacing.unit,
                children: [
                  AppButton(
                    label: l10n.actionAddProperty,
                    forcePressed: true,
                    onPressed: () {},
                  ),
                  AppButton(
                    label: l10n.actionShareReport,
                    variant: AppButtonVariant.secondary,
                    forcePressed: true,
                    onPressed: () {},
                  ),
                  AppButton(
                    label: l10n.actionClearFilters,
                    variant: AppButtonVariant.text,
                    forcePressed: true,
                    onPressed: () {},
                  ),
                  AppButton(
                    label: l10n.actionDeleteProperty,
                    variant: AppButtonVariant.destructive,
                    forcePressed: true,
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              Text(l10n.galleryButtonsDisabledLoading, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              Wrap(
                spacing: AppSpacing.unit,
                runSpacing: AppSpacing.unit,
                children: [
                  AppButton(label: l10n.actionAddProperty, onPressed: null),
                  AppButton(
                    label: l10n.actionShareReport,
                    variant: AppButtonVariant.secondary,
                    onPressed: null,
                  ),
                  AppButton(
                    label: _demoSaved ? l10n.saved : l10n.saving,
                    isLoading: _isLoadingDemo || !_demoSaved,
                    onPressed: () {},
                  ),
                  AppButton(
                    label: l10n.galleryRunLoadingDemo,
                    variant: AppButtonVariant.secondary,
                    onPressed: _runLoadingDemo,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.cardGap),
              Text(l10n.galleryButtonsWrapNote, style: styles.caption),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.screenMargin),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.screenMargin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.galleryInputs, style: styles.heading),
              const SizedBox(height: AppSpacing.screenMargin),
              AppTextField(
                label: l10n.galleryFieldVillage,
                initialValue: 'Sulur',
                helperText: l10n.galleryFieldVillageHelp,
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              AppTextField(
                label: l10n.galleryFieldArea,
                initialValue: '4.5',
                suffixText: l10n.galleryUnitCents.toLowerCase(),
                helperText: l10n.galleryFieldAreaHelp,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              AppTextField(
                controller: _priceController,
                label: l10n.galleryFieldAskingPrice,
                requiredField: true,
                prefixText: '₹',
                hintText: l10n.galleryFieldAskingPriceHint,
                helperText: l10n.galleryFieldAskingPriceHelp,
                errorText: _priceError ? l10n.galleryFieldAskingPriceError : null,
                keyboardType: TextInputType.number,
                onChanged: (_) {
                  if (_priceError) setState(() => _priceError = false);
                },
              ),
              const SizedBox(height: AppSpacing.unit),
              AppButton(
                label: l10n.galleryValidatePrice,
                variant: AppButtonVariant.secondary,
                onPressed: () {
                  final value = double.tryParse(_priceController.text.trim()) ?? 0;
                  setState(() => _priceError = value <= 0);
                },
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              AppDropdownField<String>(
                label: l10n.categoryPlots,
                value: _selectedCategory,
                hintText: l10n.actionSelect,
                items: [
                  DropdownMenuItem(value: 'land', child: Text(l10n.categoryLand)),
                  DropdownMenuItem(value: 'plots', child: Text(l10n.categoryPlots)),
                  DropdownMenuItem(value: 'houses', child: Text(l10n.categoryHouses)),
                ],
                onChanged: (v) => setState(() => _selectedCategory = v),
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              Text(l10n.galleryInputsStates, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              AppTextField(
                label: l10n.galleryFieldSurveyNumber,
                initialValue: '214/3B',
                forceFocused: true,
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              AppTextField(
                label: l10n.galleryFieldPincode,
                initialValue: '6410',
                helperText: l10n.galleryFieldPincodeHelp,
                errorText: l10n.galleryFieldPincodeError,
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              AppTextField(
                label: l10n.galleryFieldPropertyCode,
                initialValue: 'PL-0142',
                enabled: false,
                helperText: l10n.galleryFieldPropertyCodeHelp,
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              Text(l10n.galleryInputsPrivate, style: styles.caption),
              const SizedBox(height: AppSpacing.unit),
              AppPrivateField(
                label: l10n.galleryFieldOwnerPhone,
                maskedValue: '98••••••10',
                fullValue: '9843217610',
                helperText: l10n.privacyNoteCustomerPdf,
              ),
              const SizedBox(height: AppSpacing.screenMargin),
              AppCard(
                withShadow: false,
                child: AppSaveBar(
                  statusText: l10n.autoSavedAt('10:42'),
                  saveLabel: l10n.actionSaveProperty,
                  onSave: () {},
                ),
              ),
              const SizedBox(height: AppSpacing.unit),
              Text(l10n.gallerySaveBarNote, style: styles.caption),
            ],
          ),
        ),
      ],
    );
  }
}
