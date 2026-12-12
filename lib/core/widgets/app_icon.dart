import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Icon set matching the 24px 1.75px rounded-stroke SVG symbols in `design/*.html`.
enum AppIconType {
  home,
  building,
  users,
  search,
  menu,
  plus,
  star,
  lock,
  check,
  close,
  chevronRight,
  alertCircle,
  refresh,
  sun,
  moon,
  pin,
  photoPlaceholder,
  land,
  key,
  shop,
  calendar,
  fingerprint,
  backspace,
  shieldCheck,
  document,
  back,
  moreDots,
  grid,
  list,
  sort,
  call,
  chat,
  share,
  edit,
  copy,
  archive,
  trash,
  gps,
  camera,
  video,
  play,
  pause,
  rewind,
  forward,
  chevronLeft,
  sliders,
  clock,
  download,
  print,
  rupee,
  database,
  gear,
  bell,
  info,
  globe,
  layers,
  upload,
  eye,
}

/// Custom-painted 24px-grid outline icon with rounded caps and optional fill.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.type, {
    super.key,
    this.size = AppSpacing.iconGrid,
    this.color,
    this.fillColor,
    this.strokeWidth = AppSpacing.iconStroke,
  });

  final AppIconType type;
  final double size;
  final Color? color;
  final Color? fillColor;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color ?? IconTheme.of(context).color ?? context.colors.text;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _AppIconPainter(
          type: type,
          color: resolvedColor,
          fillColor: fillColor,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

class _AppIconPainter extends CustomPainter {
  const _AppIconPainter({
    required this.type,
    required this.color,
    required this.fillColor,
    required this.strokeWidth,
  });

  final AppIconType type;
  final Color color;
  final Color? fillColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.save();
    canvas.scale(scale, scale);

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fill = fillColor == null
        ? null
        : (Paint()
          ..color = fillColor!
          ..style = PaintingStyle.fill);

    switch (type) {
      case AppIconType.home:
        final outer = Path()
          ..moveTo(5, 10)
          ..lineTo(12, 4.5)
          ..lineTo(19, 10)
          ..lineTo(19, 20)
          ..lineTo(5, 20)
          ..close();
        if (fill != null) canvas.drawPath(outer, fill);
        canvas.drawPath(
          Path()
            ..moveTo(3, 11)
            ..lineTo(12, 3)
            ..lineTo(21, 11)
            ..moveTo(5, 10)
            ..lineTo(5, 20)
            ..lineTo(19, 20)
            ..lineTo(19, 10)
            ..moveTo(10, 20)
            ..lineTo(10, 14)
            ..lineTo(14, 14)
            ..lineTo(14, 20),
          stroke,
        );
      case AppIconType.building:
        final shape = Path()
          ..moveTo(4, 21)
          ..lineTo(4, 5)
          ..lineTo(12, 3)
          ..lineTo(20, 5)
          ..lineTo(20, 21)
          ..close();
        if (fill != null) canvas.drawPath(shape, fill);
        canvas.drawPath(
          Path()
            ..moveTo(4, 21)
            ..lineTo(4, 5)
            ..lineTo(12, 3)
            ..lineTo(20, 5)
            ..lineTo(20, 21)
            ..moveTo(9, 8)
            ..lineTo(11, 8)
            ..moveTo(13, 8)
            ..lineTo(15, 8)
            ..moveTo(9, 12)
            ..lineTo(11, 12)
            ..moveTo(13, 12)
            ..lineTo(15, 12)
            ..moveTo(9, 21)
            ..lineTo(9, 16)
            ..lineTo(15, 16)
            ..lineTo(15, 21),
          stroke,
        );
      case AppIconType.users:
        if (fill != null) {
          canvas.drawCircle(const Offset(10, 7.5), 3.5, fill);
          canvas.drawPath(
            Path()
              ..moveTo(4, 20)
              ..lineTo(4, 18.5)
              ..arcToPoint(const Offset(7.5, 15), radius: const Radius.circular(3.5))
              ..lineTo(12.5, 15)
              ..arcToPoint(const Offset(16, 18.5), radius: const Radius.circular(3.5))
              ..lineTo(16, 20)
              ..close(),
            fill,
          );
        }
        canvas.drawCircle(const Offset(10, 7.5), 3.5, stroke);
        canvas.drawPath(
          Path()
            ..moveTo(16, 20)
            ..lineTo(16, 18.5)
            ..arcToPoint(
              const Offset(12.5, 15),
              radius: const Radius.circular(3.5),
              clockwise: false,
            )
            ..lineTo(7.5, 15)
            ..arcToPoint(
              const Offset(4, 18.5),
              radius: const Radius.circular(3.5),
              clockwise: false,
            )
            ..lineTo(4, 20)
            ..moveTo(20, 20)
            ..lineTo(20, 18.5)
            ..arcToPoint(
              const Offset(17.5, 15.2),
              radius: const Radius.circular(3.5),
              clockwise: false,
            )
            ..moveTo(15.5, 4.2)
            ..arcToPoint(
              const Offset(15.5, 10.8),
              radius: const Radius.circular(3.5),
            ),
          stroke,
        );
      case AppIconType.search:
        if (fill != null) canvas.drawCircle(const Offset(11, 11), 7, fill);
        canvas.drawCircle(const Offset(11, 11), 7, stroke);
        canvas.drawLine(const Offset(20, 20), const Offset(16, 16), stroke);
      case AppIconType.menu:
        if (fill != null) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(const Rect.fromLTWH(3, 5, 18, 14), const Radius.circular(3)),
            fill,
          );
        }
        canvas.drawPath(
          Path()
            ..moveTo(4, 7)
            ..lineTo(20, 7)
            ..moveTo(4, 12)
            ..lineTo(20, 12)
            ..moveTo(4, 17)
            ..lineTo(20, 17),
          stroke,
        );
      case AppIconType.plus:
        canvas.drawPath(
          Path()
            ..moveTo(12, 5)
            ..lineTo(12, 19)
            ..moveTo(5, 12)
            ..lineTo(19, 12),
          stroke,
        );
      case AppIconType.star:
        final star = Path()
          ..moveTo(12, 3)
          ..lineTo(14.7, 8.6)
          ..lineTo(20.8, 9.5)
          ..lineTo(16.4, 13.8)
          ..lineTo(17.4, 19.9)
          ..lineTo(12, 17)
          ..lineTo(6.6, 19.9)
          ..lineTo(7.6, 13.8)
          ..lineTo(3.2, 9.5)
          ..lineTo(9.3, 8.6)
          ..close();
        if (fill != null) canvas.drawPath(star, fill);
        canvas.drawPath(star, stroke);
      case AppIconType.lock:
        canvas.drawRRect(
          RRect.fromRectAndRadius(const Rect.fromLTWH(5, 11, 14, 9), const Radius.circular(2)),
          stroke,
        );
        canvas.drawPath(
          Path()
            ..moveTo(8, 11)
            ..lineTo(8, 8)
            ..arcToPoint(const Offset(16, 8), radius: const Radius.circular(4))
            ..lineTo(16, 11),
          stroke,
        );
      case AppIconType.check:
        canvas.drawPath(
          Path()
            ..moveTo(5, 12)
            ..lineTo(9.5, 16.5)
            ..lineTo(19, 7),
          stroke,
        );
      case AppIconType.close:
        canvas.drawPath(
          Path()
            ..moveTo(6, 6)
            ..lineTo(18, 18)
            ..moveTo(18, 6)
            ..lineTo(6, 18),
          stroke,
        );
      case AppIconType.chevronRight:
        canvas.drawPath(
          Path()
            ..moveTo(9, 6)
            ..lineTo(15, 12)
            ..lineTo(9, 18),
          stroke,
        );
      case AppIconType.alertCircle:
        canvas.drawCircle(const Offset(12, 12), 9, stroke);
        canvas.drawPath(
          Path()
            ..moveTo(12, 8)
            ..lineTo(12, 13)
            ..moveTo(12, 16.5)
            ..lineTo(12, 16.51),
          stroke,
        );
      case AppIconType.refresh:
        canvas.drawPath(
          Path()
            ..moveTo(20, 11)
            ..arcToPoint(
              const Offset(18, 17),
              radius: const Radius.circular(8),
              largeArc: true,
              clockwise: false,
            )
            ..moveTo(20, 4)
            ..lineTo(20, 11)
            ..lineTo(13, 11),
          stroke,
        );
      case AppIconType.sun:
        canvas.drawCircle(const Offset(12, 12), 4, stroke);
        canvas.drawPath(
          Path()
            ..moveTo(12, 2)
            ..lineTo(12, 4)
            ..moveTo(12, 20)
            ..lineTo(12, 22)
            ..moveTo(2, 12)
            ..lineTo(4, 12)
            ..moveTo(20, 12)
            ..lineTo(22, 12)
            ..moveTo(5, 5)
            ..lineTo(6.5, 6.5)
            ..moveTo(17.5, 17.5)
            ..lineTo(19, 19)
            ..moveTo(5, 19)
            ..lineTo(6.5, 17.5)
            ..moveTo(17.5, 6.5)
            ..lineTo(19, 5),
          stroke,
        );
      case AppIconType.moon:
        canvas.drawPath(
          Path()
            ..moveTo(20, 14.5)
            ..arcToPoint(const Offset(9.5, 4), radius: const Radius.circular(8))
            ..arcToPoint(const Offset(20, 14.5), radius: const Radius.circular(8), largeArc: true, clockwise: false),
          stroke,
        );
      case AppIconType.pin:
        canvas.drawPath(
          Path()
            ..moveTo(12, 21)
            ..cubicTo(19, 15, 19, 11, 19, 10)
            ..arcToPoint(const Offset(5, 10), radius: const Radius.circular(7), clockwise: false)
            ..cubicTo(5, 15, 12, 21, 12, 21),
          stroke,
        );
        canvas.drawCircle(const Offset(12, 10), 2.5, stroke);
      case AppIconType.photoPlaceholder:
        canvas.drawPath(
          Path()
            ..moveTo(3, 11)
            ..lineTo(12, 4)
            ..lineTo(21, 11)
            ..moveTo(5, 10)
            ..lineTo(5, 20)
            ..lineTo(19, 20)
            ..lineTo(19, 10)
            ..moveTo(10, 20)
            ..lineTo(10, 15)
            ..lineTo(14, 15)
            ..lineTo(14, 20),
          stroke,
        );
      case AppIconType.land:
        canvas.drawPath(
          Path()
            ..moveTo(3, 19)
            ..lineTo(9, 9)
            ..lineTo(13, 15)
            ..lineTo(16, 11)
            ..lineTo(21, 19)
            ..close(),
          stroke,
        );
      case AppIconType.key:
        canvas.drawCircle(const Offset(8, 15), 4, stroke);
        canvas.drawPath(
          Path()
            ..moveTo(11, 12)
            ..lineTo(20, 3)
            ..moveTo(16, 7)
            ..lineTo(19, 10),
          stroke,
        );
      case AppIconType.shop:
        canvas.drawPath(
          Path()
            ..moveTo(4, 9)
            ..lineTo(5, 4)
            ..lineTo(19, 4)
            ..lineTo(20, 9)
            ..moveTo(4, 9)
            ..lineTo(4, 20)
            ..lineTo(20, 20)
            ..lineTo(20, 9)
            ..moveTo(4, 9)
            ..arcToPoint(const Offset(9.3, 9), radius: const Radius.circular(2.7), clockwise: false)
            ..arcToPoint(const Offset(14.7, 9), radius: const Radius.circular(2.7), clockwise: false)
            ..arcToPoint(const Offset(20, 9), radius: const Radius.circular(2.7), clockwise: false),
          stroke,
        );
      case AppIconType.calendar:
        canvas.drawRRect(
          RRect.fromRectAndRadius(const Rect.fromLTWH(4, 5, 16, 16), const Radius.circular(2)),
          stroke,
        );
        canvas.drawPath(
          Path()
            ..moveTo(4, 10)
            ..lineTo(20, 10)
            ..moveTo(9, 3)
            ..lineTo(9, 7)
            ..moveTo(15, 3)
            ..lineTo(15, 7),
          stroke,
        );
      case AppIconType.fingerprint:
        canvas.drawPath(
          Path()
            ..moveTo(5, 12)
            ..arcToPoint(const Offset(19, 12), radius: const Radius.circular(7))
            ..quadraticBezierTo(19, 14.5, 18.5, 16.5)
            ..moveTo(8, 14)
            ..arcToPoint(const Offset(16, 14), radius: const Radius.circular(4))
            ..quadraticBezierTo(16, 16.5, 15, 19)
            ..moveTo(12, 11)
            ..lineTo(12, 14)
            ..quadraticBezierTo(12, 17, 10.5, 20),
          stroke,
        );
      case AppIconType.backspace:
        canvas.drawPath(
          Path()
            ..moveTo(21, 5)
            ..lineTo(9, 5)
            ..lineTo(3, 12)
            ..lineTo(9, 19)
            ..lineTo(21, 19)
            ..close()
            ..moveTo(13, 9.5)
            ..lineTo(18, 14.5)
            ..moveTo(18, 9.5)
            ..lineTo(13, 14.5),
          stroke,
        );
      case AppIconType.shieldCheck:
        canvas.drawPath(
          Path()
            ..moveTo(12, 3)
            ..lineTo(20, 6)
            ..lineTo(20, 12)
            ..quadraticBezierTo(20, 18, 12, 21)
            ..quadraticBezierTo(4, 18, 4, 12)
            ..lineTo(4, 6)
            ..close()
            ..moveTo(9, 12)
            ..lineTo(11.2, 14.2)
            ..lineTo(15.5, 10),
          stroke,
        );
      case AppIconType.document:
        canvas.drawPath(
          Path()
            ..moveTo(6, 3)
            ..lineTo(14, 3)
            ..lineTo(18, 7)
            ..lineTo(18, 21)
            ..lineTo(6, 21)
            ..close()
            ..moveTo(14, 3)
            ..lineTo(14, 7)
            ..lineTo(18, 7)
            ..moveTo(9, 12)
            ..lineTo(15, 12)
            ..moveTo(9, 16)
            ..lineTo(15, 16),
          stroke,
        );
      case AppIconType.back:
        canvas.drawPath(
          Path()
            ..moveTo(19, 12)
            ..lineTo(5, 12)
            ..moveTo(11, 6)
            ..lineTo(5, 12)
            ..lineTo(11, 18),
          stroke,
        );
      case AppIconType.moreDots:
        final dotPaint = Paint()
          ..color = color
          ..style = PaintingStyle.fill;
        canvas.drawCircle(const Offset(12, 5), 1.4, dotPaint);
        canvas.drawCircle(const Offset(12, 12), 1.4, dotPaint);
        canvas.drawCircle(const Offset(12, 19), 1.4, dotPaint);
      case AppIconType.grid:
        canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(4, 4, 7, 7), const Radius.circular(1.5)), stroke);
        canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(13, 4, 7, 7), const Radius.circular(1.5)), stroke);
        canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(4, 13, 7, 7), const Radius.circular(1.5)), stroke);
        canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(13, 13, 7, 7), const Radius.circular(1.5)), stroke);
      case AppIconType.list:
        canvas.drawPath(
          Path()
            ..moveTo(8, 6)
            ..lineTo(20, 6)
            ..moveTo(8, 12)
            ..lineTo(20, 12)
            ..moveTo(8, 18)
            ..lineTo(20, 18)
            ..moveTo(4, 6)
            ..lineTo(4.01, 6)
            ..moveTo(4, 12)
            ..lineTo(4.01, 12)
            ..moveTo(4, 18)
            ..lineTo(4.01, 18),
          stroke,
        );
      case AppIconType.sort:
        canvas.drawPath(
          Path()
            ..moveTo(7, 4)
            ..lineTo(7, 20)
            ..moveTo(4, 17)
            ..lineTo(7, 20)
            ..lineTo(10, 17)
            ..moveTo(17, 20)
            ..lineTo(17, 4)
            ..moveTo(14, 7)
            ..lineTo(17, 4)
            ..lineTo(20, 7),
          stroke,
        );
      case AppIconType.call:
        canvas.drawPath(
          Path()
            ..moveTo(5, 4)
            ..lineTo(9, 4)
            ..lineTo(11, 9)
            ..lineTo(8.5, 10.5)
            ..quadraticBezierTo(10.5, 13.5, 13.5, 15.5)
            ..lineTo(15, 13)
            ..lineTo(20, 15)
            ..lineTo(20, 19)
            ..arcToPoint(const Offset(18, 21), radius: const Radius.circular(2))
            ..arcToPoint(const Offset(3, 6), radius: const Radius.circular(16))
            ..arcToPoint(const Offset(5, 4), radius: const Radius.circular(2)),
          stroke,
        );
      case AppIconType.chat:
        canvas.drawPath(
          Path()
            ..moveTo(4, 5)
            ..lineTo(20, 5)
            ..lineTo(20, 16)
            ..lineTo(9, 16)
            ..lineTo(4, 20)
            ..close(),
          stroke,
        );
      case AppIconType.share:
        canvas.drawPath(
          Path()
            ..moveTo(12, 3)
            ..lineTo(12, 15)
            ..moveTo(8, 7)
            ..lineTo(12, 3)
            ..lineTo(16, 7)
            ..moveTo(5, 12)
            ..lineTo(5, 20)
            ..lineTo(19, 20)
            ..lineTo(19, 12),
          stroke,
        );
      case AppIconType.edit:
        canvas.drawPath(
          Path()
            ..moveTo(4, 20)
            ..lineTo(8, 20)
            ..lineTo(19, 9)
            ..lineTo(15, 5)
            ..lineTo(4, 16)
            ..close()
            ..moveTo(13, 7)
            ..lineTo(17, 11),
          stroke,
        );
      case AppIconType.copy:
        canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(9, 9, 11, 11), const Radius.circular(2)), stroke);
        canvas.drawPath(
          Path()
            ..moveTo(5, 15)
            ..lineTo(5, 5)
            ..arcToPoint(const Offset(6, 4), radius: const Radius.circular(1))
            ..lineTo(16, 4),
          stroke,
        );
      case AppIconType.archive:
        canvas.drawPath(
          Path()
            ..moveTo(3, 4)
            ..lineTo(21, 4)
            ..lineTo(21, 8)
            ..lineTo(3, 8)
            ..close()
            ..moveTo(5, 8)
            ..lineTo(5, 20)
            ..lineTo(19, 20)
            ..lineTo(19, 8)
            ..moveTo(10, 12)
            ..lineTo(14, 12),
          stroke,
        );
      case AppIconType.trash:
        canvas.drawPath(
          Path()
            ..moveTo(4, 7)
            ..lineTo(20, 7)
            ..moveTo(9, 7)
            ..lineTo(9, 4)
            ..lineTo(15, 4)
            ..lineTo(15, 7)
            ..moveTo(6, 7)
            ..lineTo(7, 20)
            ..lineTo(17, 20)
            ..lineTo(18, 7)
            ..moveTo(10, 11)
            ..lineTo(10, 17)
            ..moveTo(14, 11)
            ..lineTo(14, 17),
          stroke,
        );
      case AppIconType.gps:
        canvas.drawCircle(const Offset(12, 12), 6, stroke);
        canvas.drawCircle(const Offset(12, 12), 1.5, stroke);
        canvas.drawPath(
          Path()
            ..moveTo(12, 2)
            ..lineTo(12, 5)
            ..moveTo(12, 19)
            ..lineTo(12, 22)
            ..moveTo(2, 12)
            ..lineTo(5, 12)
            ..moveTo(19, 12)
            ..lineTo(22, 12),
          stroke,
        );
      case AppIconType.camera:
        canvas.drawPath(
          Path()
            ..moveTo(4, 8)
            ..lineTo(7, 8)
            ..lineTo(9, 5)
            ..lineTo(15, 5)
            ..lineTo(17, 8)
            ..lineTo(20, 8)
            ..lineTo(20, 19)
            ..lineTo(4, 19)
            ..close(),
          stroke,
        );
        canvas.drawCircle(const Offset(12, 13), 3.5, stroke);
      case AppIconType.video:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(3, 7, 13, 10),
            const Radius.circular(2),
          ),
          stroke,
        );
        canvas.drawPath(
          Path()
            ..moveTo(16, 11)
            ..lineTo(21, 8)
            ..lineTo(21, 16)
            ..lineTo(16, 13),
          stroke,
        );
      case AppIconType.play:
        canvas.drawPath(
          Path()
            ..moveTo(8, 5)
            ..lineTo(8, 19)
            ..lineTo(19, 12)
            ..close(),
          stroke,
        );
      case AppIconType.pause:
        canvas.drawPath(
          Path()
            ..moveTo(8, 5)
            ..lineTo(8, 19)
            ..moveTo(16, 5)
            ..lineTo(16, 19),
          stroke,
        );
      case AppIconType.rewind:
        canvas.drawPath(
          Path()
            ..moveTo(4, 12)
            ..arcToPoint(
              const Offset(12, 4),
              radius: const Radius.circular(8),
              largeArc: true,
              clockwise: false,
            )
            ..moveTo(4, 4)
            ..lineTo(4, 9)
            ..lineTo(9, 9),
          stroke,
        );
      case AppIconType.forward:
        canvas.drawPath(
          Path()
            ..moveTo(20, 12)
            ..arcToPoint(
              const Offset(12, 4),
              radius: const Radius.circular(8),
              largeArc: true,
              clockwise: true,
            )
            ..moveTo(20, 4)
            ..lineTo(20, 9)
            ..lineTo(15, 9),
          stroke,
        );
      case AppIconType.chevronLeft:
        canvas.drawPath(
          Path()
            ..moveTo(15, 6)
            ..lineTo(9, 12)
            ..lineTo(15, 18),
          stroke,
        );
      case AppIconType.sliders:
        canvas.drawPath(
          Path()
            ..moveTo(4, 8)
            ..lineTo(14, 8)
            ..moveTo(18, 8)
            ..lineTo(20, 8)
            ..moveTo(4, 16)
            ..lineTo(6, 16)
            ..moveTo(10, 16)
            ..lineTo(20, 16),
          stroke,
        );
        canvas.drawCircle(const Offset(16, 8), 2, stroke);
        canvas.drawCircle(const Offset(8, 16), 2, stroke);
      case AppIconType.clock:
        canvas.drawCircle(const Offset(12, 12), 9, stroke);
        canvas.drawPath(
          Path()
            ..moveTo(12, 7)
            ..lineTo(12, 12)
            ..lineTo(15, 14),
          stroke,
        );
      case AppIconType.download:
        canvas.drawPath(
          Path()
            ..moveTo(12, 4)
            ..lineTo(12, 15)
            ..moveTo(8, 11)
            ..lineTo(12, 15)
            ..lineTo(16, 11)
            ..moveTo(5, 20)
            ..lineTo(19, 20),
          stroke,
        );
      case AppIconType.print:
        canvas.drawPath(
          Path()
            ..moveTo(7, 9)
            ..lineTo(7, 4)
            ..lineTo(17, 4)
            ..lineTo(17, 9)
            ..moveTo(7, 17)
            ..lineTo(4, 17)
            ..lineTo(4, 10)
            ..lineTo(20, 10)
            ..lineTo(20, 17)
            ..lineTo(17, 17),
          stroke,
        );
        canvas.drawRect(const Rect.fromLTWH(7, 14, 10, 6), stroke);
      case AppIconType.rupee:
        canvas.drawPath(
          Path()
            ..moveTo(7, 5)
            ..lineTo(17, 5)
            ..moveTo(7, 9)
            ..lineTo(17, 9)
            ..moveTo(7, 5)
            ..cubicTo(13, 5, 13, 12, 7, 12)
            ..lineTo(6, 12)
            ..lineTo(14, 19),
          stroke,
        );
      case AppIconType.database:
        canvas.drawOval(const Rect.fromLTWH(5, 3, 14, 6), stroke);
        canvas.drawPath(
          Path()
            ..moveTo(5, 6)
            ..lineTo(5, 18)
            ..cubicTo(5, 19.7, 8.1, 21, 12, 21)
            ..cubicTo(15.9, 21, 19, 19.7, 19, 18)
            ..lineTo(19, 6)
            ..moveTo(5, 12)
            ..cubicTo(5, 13.7, 8.1, 15, 12, 15)
            ..cubicTo(15.9, 15, 19, 13.7, 19, 12),
          stroke,
        );
      case AppIconType.gear:
        canvas.drawCircle(const Offset(12, 12), 3, stroke);
        canvas.drawPath(
          Path()
            ..moveTo(12, 2)
            ..lineTo(12, 5)
            ..moveTo(12, 19)
            ..lineTo(12, 22)
            ..moveTo(2, 12)
            ..lineTo(5, 12)
            ..moveTo(19, 12)
            ..lineTo(22, 12)
            ..moveTo(5, 5)
            ..lineTo(7, 7)
            ..moveTo(17, 17)
            ..lineTo(19, 19)
            ..moveTo(5, 19)
            ..lineTo(7, 17)
            ..moveTo(17, 7)
            ..lineTo(19, 5),
          stroke,
        );
      case AppIconType.bell:
        canvas.drawPath(
          Path()
            ..moveTo(6, 17)
            ..lineTo(6, 11)
            ..arcToPoint(
              const Offset(18, 11),
              radius: const Radius.circular(6),
            )
            ..lineTo(18, 17)
            ..lineTo(20, 19)
            ..lineTo(4, 19)
            ..close()
            ..moveTo(10, 21)
            ..lineTo(14, 21),
          stroke,
        );
      case AppIconType.info:
        canvas.drawCircle(const Offset(12, 12), 9, stroke);
        canvas.drawPath(
          Path()
            ..moveTo(12, 11)
            ..lineTo(12, 16)
            ..moveTo(12, 8)
            ..lineTo(12, 8.01),
          stroke,
        );
      case AppIconType.globe:
        canvas.drawCircle(const Offset(12, 12), 9, stroke);
        canvas.drawPath(
          Path()
            ..moveTo(3, 12)
            ..lineTo(21, 12)
            ..moveTo(12, 3)
            ..cubicTo(15, 6, 15, 18, 12, 21)
            ..moveTo(12, 3)
            ..cubicTo(9, 6, 9, 18, 12, 21),
          stroke,
        );
      case AppIconType.layers:
        canvas.drawPath(
          Path()
            ..moveTo(12, 3)
            ..lineTo(21, 8)
            ..lineTo(12, 13)
            ..lineTo(3, 8)
            ..close()
            ..moveTo(3, 13)
            ..lineTo(12, 18)
            ..lineTo(21, 13),
          stroke,
        );
      case AppIconType.upload:
        canvas.drawPath(
          Path()
            ..moveTo(12, 16)
            ..lineTo(12, 4)
            ..moveTo(8, 8)
            ..lineTo(12, 4)
            ..lineTo(16, 8)
            ..moveTo(5, 20)
            ..lineTo(19, 20),
          stroke,
        );
      case AppIconType.eye:
        canvas.drawPath(
          Path()
            ..moveTo(2, 12)
            ..cubicTo(6, 5, 18, 5, 22, 12)
            ..cubicTo(18, 19, 6, 19, 2, 12),
          stroke,
        );
        canvas.drawCircle(const Offset(12, 12), 3, stroke);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AppIconPainter oldDelegate) {
    return oldDelegate.type != type ||
        oldDelegate.color != color ||
        oldDelegate.fillColor != fillColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
