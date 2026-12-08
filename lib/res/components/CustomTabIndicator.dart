import 'package:flutter/cupertino.dart';

class CustomTabIndicator extends Decoration {
  final double height;
  final double width;
  final Color color;
  final BorderRadius borderRadius;

  CustomTabIndicator({
    required this.height,
    required this.width,
    required this.color,
    this.borderRadius = BorderRadius.zero,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _CustomPainter(
      height: height,
      width: width,
      color: color,
      borderRadius: borderRadius,
    );
  }
}

class _CustomPainter extends BoxPainter {
  final double height;
  final double width;
  final Color color;
  final BorderRadius borderRadius;

  _CustomPainter({
    required this.height,
    required this.width,
    required this.color,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration cfg) {
    final Paint paint = Paint()..color = color;
    final Rect rect = Rect.fromLTWH(
      offset.dx + (cfg.size!.width - width) / 2,
      offset.dy + cfg.size!.height - height - 6,
      width,
      height,
    );
    final RRect rRect = RRect.fromRectAndRadius(rect, borderRadius.topLeft);
    canvas.drawRRect(rRect, paint);
  }
}
