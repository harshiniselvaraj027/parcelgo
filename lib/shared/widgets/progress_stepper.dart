import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Dotted orange tracker used on Home, Orders and Tracking.
/// Steps before [current] are done, [current] shows the truck,
/// the rest are grey. Pass current == steps for "all delivered".
class ProgressStepper extends StatelessWidget {
  const ProgressStepper({super.key, this.steps = 4, this.current = 1});

  final int steps;
  final int current;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (var i = 0; i < steps; i++) {
      children.add(_node(i));
      if (i < steps - 1) {
        children.add(
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: CustomPaint(
                size: const Size(double.infinity, 2),
                painter: _DashedLinePainter(
                  i < current ? AppColors.primary : AppColors.border,
                ),
              ),
            ),
          ),
        );
      }
    }
    return Row(children: children);
  }

  Widget _node(int i) {
    const size = 22.0;
    if (i < current) {
      return Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check, size: 13, color: Colors.white),
      );
    }
    final isCurrent = i == current;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(
          color: isCurrent ? AppColors.primary : AppColors.border,
          width: 1.5,
        ),
      ),
      child: Icon(
        isCurrent ? Icons.local_shipping : Icons.check,
        size: 12,
        color: isCurrent ? AppColors.primary : AppColors.border,
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  _DashedLinePainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    const dash = 2.0;
    const gap = 4.0;
    var x = 0.0;
    while (x < size.width) {
      canvas.drawLine(
        Offset(x, size.height / 2),
        Offset(x + dash, size.height / 2),
        paint,
      );
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter old) => old.color != color;
}