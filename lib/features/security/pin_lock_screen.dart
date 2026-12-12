import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/widgets.dart';
import '../settings/providers/settings_providers.dart';

/// 4-digit PIN lock screen matching `#v-pin` in `MY HOME batch 1_ launch and home.html`.
class PinLockScreen extends ConsumerStatefulWidget {
  const PinLockScreen({super.key});

  @override
  ConsumerState<PinLockScreen> createState() => _PinLockScreenState();
}

class _PinLockScreenState extends ConsumerState<PinLockScreen> {
  String _pin = '';
  int _triesRemaining = 3;
  int _lockoutRound = 0;
  int _lockoutSeconds = 0;
  String? _errorText;
  Timer? _lockTimer;
  bool _verifying = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final lock = ref.read(settingsProvider).appLock;
      if (lock.enabled && lock.fingerprintEnabled) {
        unawaited(_tryAutoBiometric());
      }
    });
  }

  @override
  void dispose() {
    _lockTimer?.cancel();
    super.dispose();
  }

  Future<void> _tryAutoBiometric() async {
    final l10n = context.l10n;
    final ok = await ref
        .read(pinSecurityServiceProvider)
        .authenticateBiometric(l10n.pinTitle);
    if (!mounted || !ok) return;
    _lockoutRound = 0;
    context.go(AppRoutes.home);
  }

  void _startLockout() {
    _lockTimer?.cancel();
    final duration = 30 * (1 << _lockoutRound.clamp(0, 3));
    _lockoutRound += 1;
    setState(() => _lockoutSeconds = duration);
    _lockTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_lockoutSeconds <= 1) {
        timer.cancel();
        setState(() {
          _lockoutSeconds = 0;
          _triesRemaining = 3;
          _errorText = null;
        });
      } else {
        setState(() => _lockoutSeconds -= 1);
      }
    });
  }

  Future<void> _onDigit(String digit) async {
    final pinLength = ref.read(settingsProvider).appLock.pinLength.clamp(4, 6);
    if (_lockoutSeconds > 0 || _verifying || _pin.length >= pinLength) return;
    setState(() {
      _pin += digit;
      _errorText = null;
    });
    if (_pin.length == pinLength) {
      final candidate = _pin;
      final lock = ref.read(settingsProvider).appLock;
      final bool ok;
      if (!lock.enabled || (lock.pinHash != null && lock.pinHash!.isNotEmpty)) {
        ok = ref.read(settingsProvider.notifier).verifyCurrentPinSync(candidate);
      } else {
        _verifying = true;
        ok = await ref.read(settingsProvider.notifier).verifyCurrentPin(candidate);
        _verifying = false;
        if (!mounted) return;
      }

      if (ok) {
        _lockoutRound = 0;
        context.go(AppRoutes.home);
      } else {
        final nextTries = _triesRemaining - 1;
        if (nextTries <= 0) {
          final nextDuration = 30 * (1 << _lockoutRound.clamp(0, 3));
          setState(() {
            _triesRemaining = nextTries;
            _pin = '';
            _errorText = context.l10n.pinLockedOut(nextDuration);
          });
          _startLockout();
        } else {
          setState(() {
            _triesRemaining = nextTries;
            _pin = '';
            _errorText = context.l10n.pinIncorrect(nextTries);
          });
        }
      }
    }
  }

  void _onBackspace() {
    if (_lockoutSeconds > 0 || _pin.isEmpty) return;
    setState(() {
      _pin = _pin.substring(0, _pin.length - 1);
    });
  }

  Future<void> _onFingerprint() async {
    final l10n = context.l10n;
    final ok = await ref
        .read(pinSecurityServiceProvider)
        .authenticateBiometric(l10n.pinTitle);
    if (!mounted) return;
    if (ok) {
      context.go(AppRoutes.home);
      return;
    }
    showAppSnackBar(
      context: context,
      message: l10n.pinFingerprintUnavailable,
      actionLabel: l10n.actionDismiss,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final pinLength = ref.watch(settingsProvider).appLock.pinLength.clamp(4, 6);

    final errorMessage = _lockoutSeconds > 0
        ? l10n.pinLockedOut(_lockoutSeconds)
        : _errorText;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.section + AppSpacing.unit,
                AppSpacing.screenMargin,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: AppSpacing.touchTarget,
                    height: AppSpacing.touchTarget,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(AppRadii.logo),
                    ),
                    child: Center(
                      child: AppIcon(
                        AppIconType.lock,
                        size: AppSpacing.iconSmall,
                        color: colors.onPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.cardGap),
                  Text(l10n.pinTitle, style: styles.heading),
                  const SizedBox(height: AppSpacing.cardGap),
                  Text(
                    l10n.pinSubtitle,
                    style: styles.body.copyWith(color: colors.textSecondary),
                  ),
                  const SizedBox(height: AppSpacing.screenMargin),
                  Row(
                    children: List.generate(pinLength, (i) {
                      final filled = i < _pin.length;
                      return Container(
                        width: AppSpacing.screenMargin,
                        height: AppSpacing.screenMargin,
                        margin: EdgeInsets.only(
                          right: i < pinLength - 1
                              ? AppSpacing.screenMargin
                              : 0,
                        ),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: filled ? colors.primary : Colors.transparent,
                          border: Border.all(
                            color: filled ? colors.primary : colors.border,
                            width: AppSpacing.checkboxBorderWidth,
                          ),
                        ),
                      );
                    }),
                  ),
                  if (errorMessage != null) ...[
                    const SizedBox(height: AppSpacing.unit),
                    Text(
                      errorMessage,
                      style: styles.caption.copyWith(color: colors.error),
                    ),
                  ],
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenMargin),
              child: Column(
                children: [
                  _KeypadRow(children: [
                    _DigitKey(digit: '1', onTap: () => _onDigit('1')),
                    _DigitKey(digit: '2', onTap: () => _onDigit('2')),
                    _DigitKey(digit: '3', onTap: () => _onDigit('3')),
                  ]),
                  const SizedBox(height: AppSpacing.unit),
                  _KeypadRow(children: [
                    _DigitKey(digit: '4', onTap: () => _onDigit('4')),
                    _DigitKey(digit: '5', onTap: () => _onDigit('5')),
                    _DigitKey(digit: '6', onTap: () => _onDigit('6')),
                  ]),
                  const SizedBox(height: AppSpacing.unit),
                  _KeypadRow(children: [
                    _DigitKey(digit: '7', onTap: () => _onDigit('7')),
                    _DigitKey(digit: '8', onTap: () => _onDigit('8')),
                    _DigitKey(digit: '9', onTap: () => _onDigit('9')),
                  ]),
                  const SizedBox(height: AppSpacing.unit),
                  _KeypadRow(children: [
                    _UtilityKey(
                      icon: AppIconType.fingerprint,
                      tooltip: l10n.pinFingerprintTooltip,
                      onTap: _onFingerprint,
                    ),
                    _DigitKey(digit: '0', onTap: () => _onDigit('0')),
                    _UtilityKey(
                      icon: AppIconType.backspace,
                      tooltip: l10n.pinBackspaceTooltip,
                      onTap: _onBackspace,
                    ),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KeypadRow extends StatelessWidget {
  const _KeypadRow({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: children[0]),
        const SizedBox(width: AppSpacing.unit),
        Expanded(child: children[1]),
        const SizedBox(width: AppSpacing.unit),
        Expanded(child: children[2]),
      ],
    );
  }
}

class _DigitKey extends StatelessWidget {
  const _DigitKey({required this.digit, required this.onTap});

  final String digit;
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
        highlightColor: colors.primaryTint,
        child: Container(
          constraints: const BoxConstraints(minHeight: 64),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.card),
            border: Border.all(
              color: colors.border,
              width: AppSpacing.borderWidth,
            ),
          ),
          child: Center(
            child: Text(
              digit,
              style: styles.title.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ),
    );
  }
}

class _UtilityKey extends StatelessWidget {
  const _UtilityKey({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final AppIconType icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      button: true,
      label: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.card),
        highlightColor: colors.primaryTint,
        child: Container(
          constraints: const BoxConstraints(minHeight: 64),
          child: Center(
            child: AppIcon(
              icon,
              size: AppSpacing.iconGrid,
              color: colors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
