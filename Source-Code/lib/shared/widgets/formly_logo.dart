import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/theme.dart';

/// Bespoke geometric Formly emblem rendered with a Blue -> Indigo gradient badge.
class FormlyLogo extends StatelessWidget {
  const FormlyLogo({
    this.size = 64,
    this.showShadow = true,
    super.key,
  });

  final double size;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(size * 0.28);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: radius,
        boxShadow: showShadow
            ? const [
                BoxShadow(
                  color: Color(0x332563EB),
                  blurRadius: 20,
                  offset: Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: CustomPaint(
        painter: _FormlyEmblemPainter(),
      ),
    );
  }
}

/// Brand lockup combining [FormlyLogo], wordmark, and optional tagline.
class FormlyBrandHeader extends StatelessWidget {
  const FormlyBrandHeader({
    this.logoSize = 68,
    this.tagline,
    this.centered = true,
    super.key,
  });

  final double logoSize;
  final String? tagline;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final align =
        centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: align,
      mainAxisSize: MainAxisSize.min,
      children: [
        FormlyLogo(size: logoSize),
        const SizedBox(height: AppSpacing.md),
        Text(
          AppConstants.appName,
          style: theme.textTheme.displaySmall,
          textAlign: textAlign,
        ),
        if (tagline != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            tagline!,
            style: theme.textTheme.bodyMedium,
            textAlign: textAlign,
          ),
        ],
      ],
    );
  }
}

class _FormlyEmblemPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.085
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    // Stylized "F" / structured form lines
    final topBar = Path()
      ..moveTo(w * 0.28, h * 0.31)
      ..lineTo(w * 0.72, h * 0.31);
    final midBar = Path()
      ..moveTo(w * 0.28, h * 0.50)
      ..lineTo(w * 0.56, h * 0.50);
    final spine = Path()
      ..moveTo(w * 0.28, h * 0.31)
      ..lineTo(w * 0.28, h * 0.70);

    // Crisp verification checkmark accent in lower-right
    final check = Path()
      ..moveTo(w * 0.48, h * 0.65)
      ..lineTo(w * 0.58, h * 0.74)
      ..lineTo(w * 0.75, h * 0.55);

    canvas.drawPath(topBar, stroke);
    canvas.drawPath(midBar, stroke);
    canvas.drawPath(spine, stroke);
    canvas.drawPath(check, stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
