import 'package:banky/core/utils/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// QR display for e-tickets. Prefers a network PNG from the bookings API when
/// [imageUrl] is provided; otherwise paints a local preview matrix from [data].
class CustomQrCodeView extends StatelessWidget {
  final String data;
  final String? imageUrl;
  final double? size;
  final Color moduleColor;
  final Color backgroundColor;

  const CustomQrCodeView({
    super.key,
    required this.data,
    this.imageUrl,
    this.size,
    this.moduleColor = AppColors.navy,
    this.backgroundColor = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveSize = size ?? 132.w;
    final networkUrl = imageUrl?.trim();

    return Container(
      width: effectiveSize,
      height: effectiveSize,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.lightBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.navy.withValues(alpha: 0.05),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: networkUrl != null && networkUrl.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: CachedNetworkImage(
                imageUrl: networkUrl,
                fit: BoxFit.contain,
                placeholder: (context, url) => Center(
                  child: SizedBox(
                    width: 28.w,
                    height: 28.w,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (context, url, error) => CustomPaint(
                  painter: _QrMatrixPainter(
                    data: data,
                    moduleColor: moduleColor,
                  ),
                ),
              ),
            )
          : CustomPaint(
              painter: _QrMatrixPainter(
                data: data,
                moduleColor: moduleColor,
              ),
            ),
    );
  }
}

class _QrMatrixPainter extends CustomPainter {
  final String data;
  final Color moduleColor;

  const _QrMatrixPainter({required this.data, required this.moduleColor});

  static const int _gridSize = 21;

  @override
  void paint(Canvas canvas, Size size) {
    final cellSize = size.width / _gridSize;
    final paint = Paint()
      ..color = moduleColor
      ..style = PaintingStyle.fill;

    int seed = 0;
    for (final unit in data.codeUnits) {
      seed = (seed * 31 + unit) & 0x7fffffff;
    }

    for (int row = 0; row < _gridSize; row++) {
      for (int col = 0; col < _gridSize; col++) {
        if (_isFinderModule(row, col)) {
          _drawCell(canvas, row, col, cellSize, paint);
        } else if (_isFinderArea(row, col)) {
          continue;
        } else {
          final hash = ((row * 37 + col * 17 + seed) ^ (row * col * 13)) & 0xff;
          if (hash % 2 == 0 ||
              (row == 6 && col % 2 == 0) ||
              (col == 6 && row % 2 == 0)) {
            _drawCell(canvas, row, col, cellSize, paint);
          }
        }
      }
    }
  }

  bool _isFinderArea(int row, int col) {
    final topLeft = row < 8 && col < 8;
    final topRight = row < 8 && col >= _gridSize - 8;
    final bottomLeft = row >= _gridSize - 8 && col < 8;
    return topLeft || topRight || bottomLeft;
  }

  bool _isFinderModule(int row, int col) {
    return _checkFinder(row, col, 0, 0) ||
        _checkFinder(row, col, 0, _gridSize - 7) ||
        _checkFinder(row, col, _gridSize - 7, 0);
  }

  bool _checkFinder(int row, int col, int startRow, int startCol) {
    final r = row - startRow;
    final c = col - startCol;
    if (r < 0 || r >= 7 || c < 0 || c >= 7) return false;
    final isOuterBorder = r == 0 || r == 6 || c == 0 || c == 6;
    final isInnerBox = r >= 2 && r <= 4 && c >= 2 && c <= 4;
    return isOuterBorder || isInnerBox;
  }

  void _drawCell(
    Canvas canvas,
    int row,
    int col,
    double cellSize,
    Paint paint,
  ) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        col * cellSize + 0.3,
        row * cellSize + 0.3,
        cellSize - 0.6,
        cellSize - 0.6,
      ),
      const Radius.circular(1.2),
    );
    canvas.drawRRect(rect, paint);
  }

  @override
  bool shouldRepaint(covariant _QrMatrixPainter oldDelegate) =>
      oldDelegate.data != data || oldDelegate.moduleColor != moduleColor;
}
