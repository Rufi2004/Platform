import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<double> _scale;
  late Animation<double> _arrow;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    );

    _fade = Tween(begin: 0.0, end: 1.0).animate(_controller);
    _scale = Tween(begin: 0.85, end: 1.0).animate(_controller);
    _arrow = Tween(begin: 0.0, end: 1.0).animate(_controller);

    _controller.forward();

    // ✅ 4 sec delay after animation
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: ScaleTransition(
            scale: _scale,
            child: LayoutBuilder(
              builder: (context, c) {
                final center = Offset(c.maxWidth / 2, c.maxHeight / 2);
                const radius = 140.0;

                final angles = [
                  -math.pi / 2,
                  -math.pi / 6,
                  math.pi / 3,
                  2 * math.pi / 3,
                  math.pi,
                ];

                final points = angles
                    .map(
                      (a) => Offset(
                        center.dx + radius * math.cos(a),
                        center.dy + radius * math.sin(a),
                      ),
                    )
                    .toList();

                return Stack(
                  children: [
                    /// TOP BAR
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(3, (_) {
                              return Container(
                                margin: const EdgeInsets.symmetric(vertical: 3),
                                width: 26,
                                height: 3,
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              );
                            }),
                          ),
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Center(
                              child: Text(
                                "Lo\ngo",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// ARROWS
                    AnimatedBuilder(
                      animation: _arrow,
                      builder: (_, _) => CustomPaint(
                        size: Size.infinite,
                        painter: ArrowPainter(
                          center: center,
                          targets: points,
                          progress: _arrow.value,
                        ),
                      ),
                    ),

                    /// CENTER USER
                    Positioned(
                      left: center.dx - 40,
                      top: center.dy - 40,
                      child: const CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.grey,
                        child: Icon(
                          Icons.person,
                          size: 45,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    /// ✅ ONLY ICONS (NO BOX)
                    _icon(points[0], const Icon(Icons.accessibility, size: 40)),
                    _icon(points[1], const Icon(Icons.psychology, size: 40)),
                    _icon(points[2], const Icon(Icons.public, size: 40)),
                    _icon(points[3], CharityIcon()),
                    _icon(
                      points[4],
                      const Icon(Icons.account_balance, size: 40),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // ✅ UPDATED ICON METHOD (ONLY ICON)
  Widget _icon(Offset p, Widget child) {
    return Positioned(left: p.dx - 20, top: p.dy - 20, child: child);
  }
}

// ─────────────────────────────────────────────
// ARROW PAINTER
// ─────────────────────────────────────────────
class ArrowPainter extends CustomPainter {
  final Offset center;
  final List<Offset> targets;
  final double progress;

  ArrowPainter({
    required this.center,
    required this.targets,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;

    for (var t in targets) {
      final dx = t.dx - center.dx;
      final dy = t.dy - center.dy;
      final dist = math.sqrt(dx * dx + dy * dy);

      final ux = dx / dist;
      final uy = dy / dist;

      final start = Offset(center.dx + ux * 40, center.dy + uy * 40);
      final end = Offset(t.dx - ux * 50, t.dy - uy * 50);

      final current = Offset(
        start.dx + (end.dx - start.dx) * progress,
        start.dy + (end.dy - start.dy) * progress,
      );

      canvas.drawLine(start, current, paint);

      if (progress > 0.8) {
        final path = Path()
          ..moveTo(current.dx, current.dy)
          ..lineTo(current.dx - 10 * ux + 5 * uy, current.dy - 10 * uy - 5 * ux)
          ..lineTo(current.dx - 10 * ux - 5 * uy, current.dy - 10 * uy + 5 * ux)
          ..close();

        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ─────────────────────────────────────────────
// CHARITY ICON
// ─────────────────────────────────────────────
class CharityIcon extends StatelessWidget {
  const CharityIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: CharityPainter(), size: const Size(40, 40));
  }
}

class CharityPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final hand = Path()
      ..moveTo(w * 0.1, h * 0.7)
      ..quadraticBezierTo(w * 0.5, h * 0.5, w * 0.9, h * 0.7)
      ..lineTo(w * 0.9, h * 0.8)
      ..quadraticBezierTo(w * 0.5, h * 0.6, w * 0.1, h * 0.8)
      ..close();

    canvas.drawPath(hand, paint);

    canvas.drawCircle(Offset(w * 0.65, h * 0.35), 10, paint);

    final heart = Path()
      ..moveTo(w * 0.3, h * 0.35)
      ..cubicTo(w * 0.2, h * 0.2, w * 0.1, h * 0.4, w * 0.3, h * 0.5)
      ..cubicTo(w * 0.5, h * 0.4, w * 0.4, h * 0.2, w * 0.3, h * 0.35);

    canvas.drawPath(heart, Paint()..color = Colors.red);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}