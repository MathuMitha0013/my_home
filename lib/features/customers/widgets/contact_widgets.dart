import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';

/// Rounded initial-letter badge matching `.av` in `MY HOME batch 5_ customers and owners.html`.
class ContactAvatar extends StatelessWidget {
  const ContactAvatar({
    super.key,
    required this.initial,
    this.size = AppSpacing.listIconBoxSize,
  });

  final String initial;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.primaryTint,
        borderRadius: BorderRadius.circular(AppRadii.control),
      ),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: styles.bodyStrong.copyWith(color: colors.primary),
      ),
    );
  }
}

/// Circular match percentage ring matching `.ring` in Batch 5 HTML.
class MatchScoreRing extends StatelessWidget {
  const MatchScoreRing({
    super.key,
    required this.scorePercent,
  });

  final int scorePercent;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    final Color activeColor;
    if (scorePercent >= 80) {
      activeColor = colors.success;
    } else if (scorePercent >= 60) {
      activeColor = colors.warning;
    } else {
      activeColor = colors.textSecondary;
    }

    return SizedBox(
      width: AppSpacing.matchRingSize,
      height: AppSpacing.matchRingSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size.square(AppSpacing.matchRingSize),
            painter: _RingPainter(
              fraction: (scorePercent / 100.0).clamp(0.0, 1.0),
              trackColor: colors.border,
              activeColor: activeColor,
              strokeWidth: AppSpacing.matchRingStroke,
            ),
          ),
          Text(
            '$scorePercent%',
            style: styles.body.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.fraction,
    required this.trackColor,
    required this.activeColor,
    required this.strokeWidth,
  });

  final double fraction;
  final Color trackColor;
  final Color activeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    final activePaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * fraction,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.fraction != fraction ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.activeColor != activeColor;
}

/// Sticky 3-action bottom bar (Call, WhatsApp, Edit) matching `.act` in Batch 5 HTML.
class ContactBottomActionBar extends StatelessWidget {
  const ContactBottomActionBar({
    super.key,
    required this.contactName,
    required this.phone,
    this.whatsappPhone,
    required this.onEdit,
  });

  final String contactName;
  final String phone;
  final String? whatsappPhone;
  final VoidCallback onEdit;

  Future<void> _launchCall(BuildContext context) async {
    final l10n = context.l10n;
    final cleanPhone = phone.replaceAll(RegExp(r'\D'), '');
    if (cleanPhone.isNotEmpty) {
      final uri = Uri(scheme: 'tel', path: cleanPhone);
      try {
        if (await canLaunchUrl(uri) && await launchUrl(uri)) return;
      } catch (_) {}
    }
    if (!context.mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.callingCustomerNotice(contactName),
      actionLabel: l10n.actionDismiss,
    );
  }

  Future<void> _launchWhatsApp(BuildContext context) async {
    final l10n = context.l10n;
    final rawTarget =
        (whatsappPhone != null && whatsappPhone!.trim().isNotEmpty)
            ? whatsappPhone!
            : phone;
    final cleanPhone = rawTarget.replaceAll(RegExp(r'\D'), '');
    if (cleanPhone.isNotEmpty) {
      final number = cleanPhone.length == 10 ? '91$cleanPhone' : cleanPhone;
      final uri = Uri.parse('https://wa.me/$number');
      try {
        if (await canLaunchUrl(uri) &&
            await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          return;
        }
      } catch (_) {}
    }
    if (!context.mounted) return;
    showAppSnackBar(
      context: context,
      message: l10n.openingWhatsAppChatNotice(contactName),
      actionLabel: l10n.actionDismiss,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;

    return Container(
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
      child: Row(
        children: [
          Expanded(
            flex: 12,
            child: _CompactContactBtn(
              icon: AppIconType.call,
              label: l10n.actionCall,
              primary: true,
              onPressed: () => _launchCall(context),
            ),
          ),
          const SizedBox(width: AppSpacing.unit),
          Expanded(
            flex: 10,
            child: _CompactContactBtn(
              icon: AppIconType.chat,
              label: l10n.actionWhatsApp,
              onPressed: () => _launchWhatsApp(context),
            ),
          ),
          const SizedBox(width: AppSpacing.unit),
          Expanded(
            flex: 10,
            child: _CompactContactBtn(
              icon: AppIconType.edit,
              label: l10n.actionEdit,
              onPressed: onEdit,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactContactBtn extends StatelessWidget {
  const _CompactContactBtn({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.primary = false,
  });

  final AppIconType icon;
  final String label;
  final VoidCallback onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final fg = primary ? colors.onPrimary : colors.primary;

    return Material(
      color: primary ? colors.primary : colors.surface,
      borderRadius: BorderRadius.circular(AppRadii.control),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadii.control),
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.touchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: AppSpacing.unit,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.control),
            border: Border.all(
              color: primary ? Colors.transparent : colors.border,
              width: AppSpacing.borderWidth,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(icon, size: AppSpacing.iconSmall, color: fg),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: styles.caption.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Key-value row list inside an [AppCard] matching `.kv` in Batch 5 HTML.
class ContactKeyValueCard extends StatelessWidget {
  const ContactKeyValueCard({super.key, required this.rows});

  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
      child: Column(
        children: List.generate(rows.length, (i) {
          final r = rows[i];
          return Container(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.cardGap),
            decoration: i < rows.length - 1
                ? BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: colors.border,
                        width: AppSpacing.borderWidth,
                      ),
                    ),
                  )
                : null,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  r.$1,
                  style: styles.body.copyWith(color: colors.textSecondary),
                ),
                const SizedBox(width: AppSpacing.cardGap),
                Flexible(
                  child: Text(
                    r.$2.isEmpty ? '—' : r.$2,
                    textAlign: TextAlign.right,
                    style: styles.body.copyWith(fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
