import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Custom vector emblem for CivQuiz using the navy, white, saffron, and green palette.
class CivQuizLogo extends StatelessWidget {
  const CivQuizLogo({
    super.key,
    this.size = 112,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _CivQuizLogoPainter(),
        child: Center(
          child: Icon(
            Icons.account_balance,
            size: size * 0.44,
            color: AppColors.navyBlue,
          ),
        ),
      ),
    );
  }
}

class _CivQuizLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width / 2;

    // Outer tricolor arc ring.
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.065
      ..strokeCap = StrokeCap.butt;

    final ringRect = Rect.fromCircle(
      center: center,
      radius: outerRadius - ringPaint.strokeWidth / 2,
    );

    ringPaint.color = AppColors.saffron;
    canvas.drawArc(ringRect, -math.pi * 5 / 6, math.pi * 2 / 3, false, ringPaint);

    ringPaint.color = AppColors.white;
    canvas.drawArc(ringRect, -math.pi / 6, math.pi * 2 / 3, false, ringPaint);

    ringPaint.color = AppColors.green;
    canvas.drawArc(ringRect, math.pi / 2, math.pi * 2 / 3, false, ringPaint);

    // Inner white disc.
    final discPaint = Paint()..color = AppColors.white;
    canvas.drawCircle(center, outerRadius * 0.82, discPaint);

    // Subtle navy inner rim.
    final rimPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.025
      ..color = AppColors.navyBlue.withValues(alpha: 0.2);
    canvas.drawCircle(center, outerRadius * 0.74, rimPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
