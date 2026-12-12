import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import 'providers/settings_providers.dart';
import 'widgets/settings_components.dart';

/// PDF branding configuration screen matching `#brand` in Batch 9 HTML.
class PdfBrandingScreen extends ConsumerStatefulWidget {
  const PdfBrandingScreen({super.key});

  @override
  ConsumerState<PdfBrandingScreen> createState() => _PdfBrandingScreenState();
}

class _PdfBrandingScreenState extends ConsumerState<PdfBrandingScreen> {
  final _nameCtrl = TextEditingController();
  final _tagCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  String? _logoPath;
  bool _showMark = true;
  bool _dirty = false;
  String? _nameErr;
  String? _phoneErr;

  @override
  void initState() {
    super.initState();
    final b = ref.read(settingsProvider).branding;
    _nameCtrl.text = b.businessName;
    _tagCtrl.text = b.tagline;
    _phoneCtrl.text = b.phone.replaceAll(' ', '');
    _logoPath = b.logoPath;
    _showMark = b.showMyHomeMark;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _tagCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleBack() async {
    if (!_dirty) {
      if (mounted) Navigator.of(context).pop();
      return;
    }
    final l10n = context.l10n;
    final discard = await showAppConfirmDialog(
      context: context,
      title: l10n.formDiscardTitle,
      message: l10n.formDiscardBody(l10n.settingsPdfBranding.toLowerCase()),
      cancelLabel: l10n.formKeepEditing,
      confirmLabel: l10n.formDiscardChanges,
    );
    if (discard == true && mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _pickLogo() async {
    try {
      final file = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (file == null || !mounted) return;
      setState(() {
        _logoPath = file.path;
        _dirty = true;
      });
    } catch (_) {
      // Ignore picker unavailability in headless test environments.
    }
  }

  void _save() {
    final l10n = context.l10n;
    final name = _nameCtrl.text.trim();
    final rawPhone = _phoneCtrl.text.replaceAll(RegExp(r'\s+'), '');

    String? nextNameErr;
    String? nextPhoneErr;
    var errCount = 0;

    if (name.isEmpty) {
      nextNameErr = l10n.brandErrName;
      errCount++;
    }
    if (!RegExp(r'^\d{10}$').hasMatch(rawPhone)) {
      nextPhoneErr = l10n.brandErrPhone;
      errCount++;
    }

    if (errCount > 0) {
      setState(() {
        _nameErr = nextNameErr;
        _phoneErr = nextPhoneErr;
      });
      showAppSnackBar(
        context: context,
        message: l10n.formFixFieldsToSave(errCount),
      );
      return;
    }

    final formattedPhone =
        '${rawPhone.substring(0, 5)} ${rawPhone.substring(5)}';
    final current = ref.read(settingsProvider).branding;
    ref.read(settingsProvider.notifier).updateBranding(
          current.copyWith(
            businessName: name,
            tagline: _tagCtrl.text.trim(),
            phone: formattedPhone,
            logoPath: _logoPath,
            clearLogoPath: _logoPath == null,
            showMyHomeMark: _showMark,
          ),
        );
    Navigator.of(context).pop();
    showAppSnackBar(context: context, message: l10n.brandSavedToast);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _handleBack();
        }
      },
      child: Scaffold(
        backgroundColor: colors.bg,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(
                title: l10n.settingsPdfBranding,
                leadingIcon: AppIconType.back,
                leadingTooltip: l10n.actionBack,
                onLeadingPressed: _handleBack,
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenMargin,
                    0,
                    AppSpacing.screenMargin,
                    AppSpacing.section,
                  ),
                  children: [
                    Text(l10n.brandPreviewLabel, style: styles.caption),
                    const SizedBox(height: AppSpacing.unit),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.cardGap),
                      decoration: BoxDecoration(
                        color: AppPdfPaperColors.paper,
                        borderRadius: BorderRadius.circular(AppRadii.chip),
                        border: Border.all(
                          color: colors.border,
                          width: AppSpacing.borderWidth,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.only(bottom: AppSpacing.unit),
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: AppPdfPaperColors.brandBand,
                                  width: AppSpacing.brandPreviewLineWidth,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    _nameCtrl.text,
                                    style: styles.bodyStrong.copyWith(
                                      color: AppPdfPaperColors.ink,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Text(
                                  _phoneCtrl.text,
                                  style: styles.caption.copyWith(
                                    color: AppPdfPaperColors.inkSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (_tagCtrl.text.isNotEmpty) ...[
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              _tagCtrl.text,
                              style: styles.caption.copyWith(
                                color: AppPdfPaperColors.inkSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppTextField(
                      label: l10n.brandBusinessName,
                      controller: _nameCtrl,
                      requiredField: true,
                      helperText: l10n.brandBusinessNameHelp,
                      errorText: _nameErr,
                      onChanged: (_) {
                        setState(() {
                          _dirty = true;
                          _nameErr = null;
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppTextField(
                      label: l10n.brandTagline,
                      controller: _tagCtrl,
                      onChanged: (_) => setState(() => _dirty = true),
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppTextField(
                      label: l10n.brandPhone,
                      controller: _phoneCtrl,
                      requiredField: true,
                      maxLength: 10,
                      keyboardType: TextInputType.phone,
                      helperText: l10n.brandPhoneHelp,
                      errorText: _phoneErr,
                      onChanged: (_) {
                        setState(() {
                          _dirty = true;
                          _phoneErr = null;
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.screenMargin),
                    AppCard(
                      child: Column(
                        children: [
                          SettingsRow(
                            leadingIcon: AppIconType.document,
                            label: l10n.brandLogo,
                            valueText: _logoPath != null
                                ? l10n.brandLogoAdded
                                : l10n.brandLogoNotAdded,
                            onTap: _pickLogo,
                          ),
                          SettingsToggleRow(
                            label: l10n.brandShowMark,
                            value: _showMark,
                            showDivider: false,
                            onChanged: (v) {
                              setState(() {
                                _showMark = v;
                                _dirty = true;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenMargin,
                  vertical: AppSpacing.cardGap,
                ),
                decoration: BoxDecoration(
                  color: colors.surface,
                  border: Border(
                    top: BorderSide(
                      color: colors.border,
                      width: AppSpacing.borderWidth,
                    ),
                  ),
                ),
                child: AppButton(
                  label: l10n.brandSave,
                  expanded: true,
                  onPressed: _save,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
