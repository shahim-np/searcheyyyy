import 'package:flutter/material.dart';
import 'dart:math' as math;

class FuturisticBackground extends StatefulWidget {
  final Widget child;
  final bool showAnimation;

  const FuturisticBackground({
    Key? key,
    required this.child,
    this.showAnimation = true,
  }) : super(key: key);

  @override
  _FuturisticBackgroundState createState() => _FuturisticBackgroundState();
}

class _FuturisticBackgroundState extends State<FuturisticBackground>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    if (widget.showAnimation) {
      _animationController = AnimationController(
        duration: const Duration(seconds: 20),
        vsync: this,
      )..repeat();
      _animation = Tween<double>(begin: 0, end: 2 * math.pi).animate(_animationController);
      
      _pulseController = AnimationController(
        duration: const Duration(seconds: 4),
        vsync: this,
      )..repeat(reverse: true);
      _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(_pulseController);
    }
  }

  @override
  void dispose() {
    if (widget.showAnimation) {
      _animationController.dispose();
      _pulseController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0F172A), // Dark blue
            const Color(0xFF1E293B), // Slate
            const Color(0xFF334155), // Slate 600
            const Color(0xFF475569), // Slate 500
          ],
          stops: const [0.0, 0.3, 0.7, 1.0],
        ),
      ),
      child: Stack(
        children: [
          if (widget.showAnimation)
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return CustomPaint(
                  painter: ProfessionalPainter(_animation.value, _pulseAnimation.value),
                  size: Size.infinite,
                );
              },
            ),
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.05),
            ),
            child: widget.child,
          ),
        ],
      ),
    );
  }
}

class ProfessionalPainter extends CustomPainter {
  final double animationValue;
  final double pulseValue;

  ProfessionalPainter(this.animationValue, this.pulseValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();
    
    // Create elegant geometric patterns
    for (int i = 0; i < 8; i++) {
      final x = size.width * (0.1 + 0.8 * math.sin(animationValue + i * 0.3));
      final y = size.height * (0.1 + 0.8 * math.cos(animationValue + i * 0.2));
      
      // Create hexagonal patterns
      final radius = 30 * pulseValue;
      for (int j = 0; j < 6; j++) {
        final angle = j * math.pi / 3 + animationValue;
        final pointX = x + radius * math.cos(angle);
        final pointY = y + radius * math.sin(angle);
        
        if (j == 0) {
          path.moveTo(pointX, pointY);
        } else {
          path.lineTo(pointX, pointY);
        }
      }
      path.close();
    }
    
    canvas.drawPath(path, paint);
    
    // Add subtle dots
    final dotPaint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;
    
    for (int i = 0; i < 15; i++) {
      final x = size.width * (0.05 + 0.9 * math.sin(animationValue * 0.5 + i * 0.8));
      final y = size.height * (0.05 + 0.9 * math.cos(animationValue * 0.3 + i * 0.6));
      canvas.drawCircle(Offset(x, y), 2 * pulseValue, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
