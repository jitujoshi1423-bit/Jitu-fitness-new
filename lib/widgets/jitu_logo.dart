import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class JituLogo extends StatelessWidget {
  final double size;
  final bool showGlow;

  const JituLogo({super.key, this.size = 110, this.showGlow = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: showGlow
          ? BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.neonGreen.withOpacity(0.28),
                  blurRadius: 42,
                  spreadRadius: 6,
                ),
                BoxShadow(
                  color: AppColors.emerald.withOpacity(0.22),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            )
          : null,
      child: CustomPaint(
        painter: _JituLogoPainter(),
      ),
    );
  }
}

class _JituLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final bgPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF1A2420), Color(0xFF0A0D0C)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, bgPaint);

    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.045
      ..shader = const SweepGradient(
        colors: [
          AppColors.emerald,
          AppColors.neonGreen,
          AppColors.emerald,
          Color(0xFF064E3B),
          AppColors.emerald,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius * 0.9, ringPaint);

    final emblemPaint = Paint()
      ..color = AppColors.neonGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.085
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    path.moveTo(size.width * 0.43, size.height * 0.28);
    path.lineTo(size.width * 0.43, size.height * 0.62);
    path.quadraticBezierTo(
      size.width * 0.43,
      size.height * 0.74,
      size.width * 0.29,
      size.height * 0.68,
    );

    path.moveTo(size.width * 0.57, size.height * 0.72);
    path.lineTo(size.width * 0.57, size.height * 0.28);
    path.lineTo(size.width * 0.75, size.height * 0.28);
    path.moveTo(size.width * 0.57, size.height * 0.49);
    path.lineTo(size.width * 0.71, size.height * 0.49);

    canvas.drawPath(path, emblemPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
