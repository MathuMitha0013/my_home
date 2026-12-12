import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../domain/entities/schedule.dart';
import '../utils/schedule_formatters.dart';

/// Swipeable and accessible reminder row matching `.sw` in `MY HOME batch 8`.
///
/// Swipe right (>= 70px) toggles completion; swipe left (<= -60px) reveals
/// `Snooze` and `Delete` action buttons. Also exposes a 40x40 check button.
class SwipeableReminderRow extends StatefulWidget {
  const SwipeableReminderRow({
    super.key,
    required this.reminder,
    required this.today,
    required this.showDatePrefix,
    required this.onToggleDone,
    required this.onSnooze,
    required this.onDelete,
    this.onTap,
  });

  final ReminderEntity reminder;
  final DateTime today;
  final bool showDatePrefix;
  final VoidCallback onToggleDone;
  final VoidCallback onSnooze;
  final VoidCallback onDelete;
  final VoidCallback? onTap;

  @override
  State<SwipeableReminderRow> createState() => _SwipeableReminderRowState();
}

class _SwipeableReminderRowState extends State<SwipeableReminderRow> {
  static const double _maxLeftOffset = -(AppSpacing.swipeActionWidth * 2);
  static const double _maxRightOffset = 110;

  double _offset = 0;
  bool _dragging = false;

  void _handleDragUpdate(DragUpdateDetails details) {
    setState(() {
      _dragging = true;
      _offset = (_offset + details.delta.dx).clamp(
        _maxLeftOffset,
        _maxRightOffset,
      );
    });
  }

  void _handleDragEnd(DragEndDetails details) {
    final current = _offset;
    setState(() {
      _dragging = false;
      if (current >= 70) {
        _offset = 0;
      } else if (current <= -60) {
        _offset = _maxLeftOffset;
      } else {
        _offset = 0;
      }
    });

    if (current >= 70) {
      widget.onToggleDone();
    }
  }

  void _closeActions() {
    if (_offset != 0) {
      setState(() => _offset = 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    final l10n = context.l10n;
    final r = widget.reminder;
    final isOverdue = r.isOverdueOn(widget.today);
    final timeText =
        ScheduleFormatters.formatTime12h(r.dueTime) ?? l10n.scheduleAllDay;

    final subtitleParts = <String>[
      if (widget.showDatePrefix) ScheduleFormatters.formatDay(r.dueDate),
      timeText,
      if (r.propertyCode != null && r.propertyCode!.isNotEmpty) r.propertyCode!,
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: Stack(
        children: [
          Positioned.fill(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    color: colors.success,
                    padding: const EdgeInsets.only(left: AppSpacing.screenMargin),
                    alignment: Alignment.centerLeft,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppIcon(
                          AppIconType.check,
                          size: AppSpacing.iconSmall,
                          color: colors.onPrimary,
                        ),
                        const SizedBox(width: AppSpacing.unit),
                        Text(
                          l10n.scheduleDone,
                          style: styles.body.copyWith(
                            color: colors.onPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _SwipeActionTile(
                      width: AppSpacing.swipeActionWidth,
                      background: colors.warning,
                      foreground: colors.onPrimary,
                      icon: AppIconType.clock,
                      label: l10n.scheduleSnooze,
                      onTap: () {
                        _closeActions();
                        widget.onSnooze();
                      },
                    ),
                    _SwipeActionTile(
                      width: AppSpacing.swipeActionWidth,
                      background: colors.error,
                      foreground: colors.onError,
                      icon: AppIconType.trash,
                      label: l10n.scheduleDelete,
                      onTap: () {
                        _closeActions();
                        widget.onDelete();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(end: _offset),
            duration: _dragging ? Duration.zero : AppDurations.motion,
            builder: (context, dx, child) => Transform.translate(
              offset: Offset(dx, 0),
              child: child,
            ),
            child: GestureDetector(
              onHorizontalDragUpdate: _handleDragUpdate,
              onHorizontalDragEnd: _handleDragEnd,
              onTap: _offset < 0 ? _closeActions : widget.onTap,
              child: Container(
                constraints: const BoxConstraints(
                  minHeight: AppSpacing.reminderRowMinHeight,
                ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.cardGap,
                vertical: AppSpacing.unit,
              ),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppRadii.card),
                border: Border.all(
                  color: colors.border,
                  width: AppSpacing.borderWidth,
                ),
              ),
              child: Row(
                children: [
                  Semantics(
                    container: true,
                    excludeSemantics: true,
                    button: true,
                    checked: r.isDone,
                    label: r.isDone
                        ? l10n.scheduleMarkNotDoneLabel
                        : l10n.scheduleMarkDoneLabel,
                    onTap: () {
                      _closeActions();
                      widget.onToggleDone();
                    },
                    child: InkWell(
                      onTap: () {
                        _closeActions();
                        widget.onToggleDone();
                      },
                      borderRadius: BorderRadius.circular(AppRadii.control),
                      child: SizedBox(
                        width: AppSpacing.listIconBoxSize,
                        height: AppSpacing.listIconBoxSize,
                        child: Center(
                          child: Container(
                            width: AppSpacing.reminderCheckCircle,
                            height: AppSpacing.reminderCheckCircle,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: r.isDone ? colors.success : null,
                              border: Border.all(
                                color: r.isDone ? colors.success : colors.border,
                                width: AppSpacing.iconStroke,
                              ),
                            ),
                            child: r.isDone
                                ? Center(
                                    child: AppIcon(
                                      AppIconType.check,
                                      size: AppSpacing.iconInline,
                                      strokeWidth: AppSpacing.checkboxStroke,
                                      color: colors.onPrimary,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Container(
                    width: AppSpacing.listIconBoxSize,
                    height: AppSpacing.listIconBoxSize,
                    decoration: BoxDecoration(
                      color: colors.neutralTint,
                      borderRadius: BorderRadius.circular(AppRadii.control),
                    ),
                    child: Center(
                      child: AppIcon(
                        ScheduleFormatters.reminderIcon(r.type),
                        size: AppSpacing.iconGrid,
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.cardGap),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          r.title,
                          style: styles.bodyStrong.copyWith(
                            decoration: r.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: r.isDone ? colors.textSecondary : colors.text,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text.rich(
                          TextSpan(
                            style: styles.caption,
                            children: [
                              TextSpan(text: subtitleParts.join(' · ')),
                              if (isOverdue) ...[
                                const TextSpan(text: ' · '),
                                TextSpan(
                                  text: l10n.scheduleOverdue,
                                  style: styles.caption.copyWith(
                                    color: colors.error,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (widget.onTap != null) ...[
                    const SizedBox(width: AppSpacing.xs),
                    Semantics(
                      button: true,
                      label: l10n.actionEdit,
                      child: InkWell(
                        onTap: () {
                          _closeActions();
                          widget.onTap?.call();
                        },
                        borderRadius: BorderRadius.circular(AppRadii.control),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.xs),
                          child: AppIcon(
                            AppIconType.edit,
                            size: AppSpacing.iconSmall,
                            color: colors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SwipeActionTile extends StatelessWidget {
  const _SwipeActionTile({
    required this.width,
    required this.background,
    required this.foreground,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final double width;
  final Color background;
  final Color foreground;
  final AppIconType icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final styles = context.textStyles;
    return SizedBox(
      width: width,
      height: double.infinity,
      child: Material(
        color: background,
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(
                icon,
                size: AppSpacing.iconSmall,
                color: foreground,
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                label,
                style: styles.caption.copyWith(
                  color: foreground,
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
