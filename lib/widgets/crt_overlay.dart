import 'package:flutter/material.dart';

/// CRT monitor overlay effect with scanlines and slight vignette
class CRTOverlay extends StatelessWidget {
  final Widget child;
  final double scanlineOpacity;
  final double vignetteIntensity;
  
  const CRTOverlay({
    super.key,
    required this.child,
    this.scanlineOpacity = 0.1,
    this.vignetteIntensity = 0.3,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        // Scanline effect
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: ScanlinePainter(opacity: scanlineOpacity),
            ),
          ),
        ),
        // Vignette effect
        Positioned.fill(
          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 1.0,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(vignetteIntensity),
                  ],
                  stops: const [0.6, 1.0],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ScanlinePainter extends CustomPainter {
  final double opacity;
  final double lineSpacing;

  ScanlinePainter({
    this.opacity = 0.1,
    this.lineSpacing = 4.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(opacity)
      ..strokeWidth = 1.0;

    for (double y = 0; y < size.height; y += lineSpacing) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(ScanlinePainter oldDelegate) {
    return oldDelegate.opacity != opacity ||
        oldDelegate.lineSpacing != lineSpacing;
  }
}
