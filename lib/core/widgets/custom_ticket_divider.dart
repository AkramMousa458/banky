import 'package:banky/core/utils/app_colors.dart';
import 'package:banky/core/utils/theme_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Perforated horizontal ticket divider with left/right semicircular notches and dashed line.
class CustomTicketDivider extends StatelessWidget {
  final Color? notchColor;
  final Color? dashColor;
  final double? notchRadius;

  const CustomTicketDivider({
    super.key,
    this.notchColor,
    this.dashColor,
    this.notchRadius,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeUtils.isDark(context);
    final effectiveNotchColor =
        notchColor ??
        (isDark ? AppColors.darkScaffold : AppColors.lightScaffold);
    final effectiveDashColor =
        dashColor ?? (isDark ? AppColors.darkInputFill : AppColors.lightBorder);
    final radius = notchRadius ?? 10.r;

    return SizedBox(
      height: radius * 2,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: radius + 4.w),
            child: CustomPaint(
              size: Size(double.infinity, 1.5.h),
              painter: _DashedLinePainter(color: effectiveDashColor),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: radius,
              height: radius * 2,
              decoration: BoxDecoration(
                color: effectiveNotchColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(radius),
                  bottomRight: Radius.circular(radius),
                ),
                border: Border(
                  top: BorderSide(color: effectiveDashColor),
                  right: BorderSide(color: effectiveDashColor),
                  bottom: BorderSide(color: effectiveDashColor),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              width: radius,
              height: radius * 2,
              decoration: BoxDecoration(
                color: effectiveNotchColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(radius),
                  bottomLeft: Radius.circular(radius),
                ),
                border: Border(
                  top: BorderSide(color: effectiveDashColor),
                  left: BorderSide(color: effectiveDashColor),
                  bottom: BorderSide(color: effectiveDashColor),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  const _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    const dashWidth = 6.0;
    const dashSpace = 5.0;
    double startX = 0;
    final y = size.height / 2;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, y),
        Offset((startX + dashWidth).clamp(0.0, size.width), y),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
