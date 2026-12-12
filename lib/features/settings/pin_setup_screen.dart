import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import 'providers/settings_providers.dart';

/// Two-step 4-digit PIN create & confirm screen matching `#pin` in Batch 9 HTML.
class PinSetupScreen extends ConsumerStatefulWidget {
  const PinSetupScreen({super.key});

  @override
  ConsumerState<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends ConsumerState<PinSetupScreen> {
  int _step = 0; // 0 = Create, 1 = Confirm
  int _pinLength = 4;
  String _firstPin = '';
  String _confirmPin = '';
  String? _errorText;
  bool _saving = false;

  String get _activePin => _step == 0 ? _firstPin : _confirmPin;

  Future<void> _onDigit(String digit) async {
    if (_saving || _activePin.length >= _pinLength) return;
    setState(() {
      _errorText = null;
      if (_step == 0) {
        _firstPin += digit;
      } else {
        _confirmPin += digit;
      }
    });

    if (_step == 0 && _firstPin.length == _pinLength) {
      await Future<void>.delayed(const Duration(milliseconds: 120));
      if (!mounted) return;
      setState(() => _step = 1);
      return;
    }

    if (_step == 1 && _confirmPin.length == _pinLength) {
      if (_confirmPin == _firstPin) {
        setState(() => _saving = true);
        await ref.read(settingsProvider.notifier).enableAppLockWithPin(_firstPin);
        if (!mounted) return;
        Navigator.of(context).pop(true);
      } else {
        setState(() {
          _confirmPin = '';
          _errorText = context.l10n.pinMismatchError;
        });
      }
    }
  }

  void _onBackspace() {
    if (_saving || _activePin.isEmpty) return;
    setState(() {
      if (_step == 0) {
        _firstPin = _firstPin.substring(0, _firstPin.length - 1);
      } else {
        _confirmPin = _confirmPin.substring(0, _confirmPin.length - 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final styles = context.textStyles;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: _step == 0 ? l10n.pinCreateTitle : l10n.pinConfirmTitle,
              leadingIcon: AppIconType.back,
              leadingTooltip: l10n.actionBack,
              onLeadingPressed: () => Navigator.of(context).pop(),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenMargin,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _step == 0
                          ? l10n.pinCreatePromptCount(_pinLength)
                          : l10n.pinConfirmPrompt,
                      style: styles.body.copyWith(color: colors.textSecondary),
                    ),
                    if (_step == 0 && _firstPin.isEmpty) ...[
                      const SizedBox(height: AppSpacing.unit),
                      Row(
                        children: [
                          AppFilterChip(
                            label: l10n.pinLengthFour,
                            selected: _pinLength == 4,
                            onTap: () => setState(() => _pinLength = 4),
                          ),
                          const SizedBox(width: AppSpacing.unit),
                          AppFilterChip(
                            label: l10n.pinLengthSix,
                            selected: _pinLength == 6,
                            onTap: () => setState(() => _pinLength = 6),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: AppSpacing.screenMargin),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pinLength, (i) {
                        final filled = i < _activePin.length;
                        return Container(
                          width: AppSpacing.pinDotSize,
                          height: AppSpacing.pinDotSize,
                          margin: EdgeInsets.only(
                            right: i < _pinLength - 1 ? AppSpacing.pinDotGap : 0,
                          ),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: filled ? colors.primary : null,
                            border: Border.all(
                              color: filled ? colors.primary : colors.border,
                              width: AppSpacing.checkboxBorderWidth,
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: AppSpacing.unit),
                    SizedBox(
                      height: AppSpacing.section,
                      child: _errorText != null
                          ? Center(
                              child: Text(
                                _errorText!,
                                style: styles.caption.copyWith(
                                  color: colors.error,
                                ),
                              ),
                            )
                          : null,
                    ),
                    const Spacer(),
                    for (final row in const [
                      ['1', '2', '3'],
                      ['4', '5', '6'],
                      ['7', '8', '9'],
                    ]) ...[
                      Row(
                        children: [
                          for (var i = 0; i < row.length; i++) ...[
                            Expanded(
                              child: _PinSetupKey(
                                label: row[i],
                                onTap: () => _onDigit(row[i]),
                              ),
                            ),
                            if (i < 2) const SizedBox(width: AppSpacing.unit),
                          ],
                        ],
                      ),
                      const SizedBox(height: AppSpacing.unit),
                    ],
                    Row(
                      children: [
                        const Expanded(child: SizedBox()),
                        const SizedBox(width: AppSpacing.unit),
                        Expanded(
                          child: _PinSetupKey(
                            label: '0',
                            onTap: () => _onDigit('0'),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.unit),
                        Expanded(
                          child: Semantics(
                            button: true,
                            label: l10n.pinBackspaceLabel,
                            child: _PinSetupKey(
                              icon: AppIconType.close,
                              onTap: _onBackspace,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.section),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PinSetupKey extends StatelessWidget {
  const _PinSetupKey({
    this.label,
    this.icon,
    required this.onTap,
  });

  final String? label;
  final AppIconType? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.card),
        child: Container(
          constraints: const BoxConstraints(
            minHeight: AppSpacing.pinPadKeyMinHeight,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.card),
            border: Border.all(
              color: colors.border,
              width: AppSpacing.borderWidth,
            ),
          ),
          alignment: Alignment.center,
          child: label != null
              ? Text(
                  label!,
                  style: styles.title.copyWith(fontWeight: FontWeight.w500),
                )
              : AppIcon(
                  icon!,
                  size: AppSpacing.iconGrid,
                  color: colors.text,
                ),
        ),
      ),
    );
  }
}
