import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/animation.dart';

import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _bgCtrl;
  late final AnimationController _mainCtrl;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoRotate;
  late final Animation<double> _logoFade;
  late final Animation<double> _subtitleFade;

  late final List<Offset> _stars;

  @override
  void initState() {
    super.initState();

    _bgCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _mainCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..forward();

    _logoScale = CurvedAnimation(
      parent: _mainCtrl,
      curve: const Interval(0.05, 0.55, curve: Curves.elasticOut),
    );

    _logoRotate = Tween<double>(begin: -0.08, end: 0.0).animate(
      CurvedAnimation(parent: _mainCtrl, curve: const Interval(0.10, 0.55, curve: Curves.easeOutCubic)),
    );

    _logoFade = CurvedAnimation(
      parent: _mainCtrl,
      curve: const Interval(0.00, 0.25, curve: Curves.easeOut),
    );

    _subtitleFade = CurvedAnimation(
      parent: _mainCtrl,
      curve: const Interval(0.65, 1.00, curve: Curves.easeOut),
    );

    _stars = _generateStars(70);

    // انتقال تلقائي بعد اكتمال التجربة البصرية
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(_fadeRoute(MainScreen()));
    });
  }

  List<Offset> _generateStars(int count) {
    final rnd = Random(42); // ثابت لضمان شكل متناسق دائمًا
    return List.generate(count, (_) => Offset(rnd.nextDouble(), rnd.nextDouble()));
  }

  PageRouteBuilder _fadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, anim, __, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 450),
    );
  }

  @override
  void dispose() {
    _bgCtrl.dispose();
    _mainCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([_bgCtrl, _mainCtrl]),
        builder: (context, _) {
          final t = _bgCtrl.value;

          // تحريك بسيط لمحاذاة الـGradient لإحساس “Living Background”
          final begin = Alignment(-1.0 + (t * 2.0), -1.0);
          final end = Alignment(1.0 - (t * 2.0), 1.0);

          return Stack(
            fit: StackFit.expand,
            children: [
              // خلفية متدرجة متحركة
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: begin,
                    end: end,
                    colors: const [
                      Color(0xFF050A1A),
                      Color(0xFF0B1B3A),
                      Color(0xFF112B5E),
                    ],
                  ),
                ),
              ),

              // نجوم/نقاط خفيفة (Premium look)
              CustomPaint(
                painter: _StarsPainter(
                  stars: _stars,
                  progress: t,
                ),
                size: size,
              ),

              // المحتوى
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // شعار/أيقونة TV تدخل بحركة
                    FadeTransition(
                      opacity: _logoFade,
                      child: RotationTransition(
                        turns: _logoRotate,
                        child: ScaleTransition(
                          scale: _logoScale,
                          child: _TvMark(),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // اسم التطبيق يظهر حرفاً حرفاً
                    AnimatedLetters(
                      text: 'APP TV',
                      controller: _mainCtrl,
                      textStyle: const TextStyle(
                        fontSize: 46,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.5,
                        height: 1.0,
                        shadows: [
                          Shadow(blurRadius: 20, color: Color(0x884AA3FF), offset: Offset(0, 0)),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    FadeTransition(
                      opacity: _subtitleFade,
                      child: Text(
                        'Live Channels Experience',
                        style: TextStyle(
                          fontSize: 14,
                          letterSpacing: 1.2,
                          color: Colors.white.withOpacity(0.75),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TvMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 98,
      height: 98,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF4AA3FF),
            Color(0xFF2D6BFF),
            Color(0xFF1A2FFF),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x664AA3FF),
            blurRadius: 28,
            spreadRadius: 2,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: const Icon(Icons.live_tv_rounded, size: 52, color: Colors.white),
    );
  }
}

/// ظهور حرف بحرف مع Fade + Slide + Bounce
class AnimatedLetters extends StatelessWidget {
  final String text;
  final AnimationController controller;
  final TextStyle textStyle;

  const AnimatedLetters({
    super.key,
    required this.text,
    required this.controller,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final chars = text.split('');
    final total = chars.length;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(total, (i) {
        // توزيع الحركة على الحروف مع تداخل بسيط
        final start = 0.30 + (i * (0.45 / max(1, total - 1)));
        final end = min(1.0, start + 0.35);

        final anim = CurvedAnimation(
          parent: controller,
          curve: Interval(start, end, curve: Curves.easeOutBack),
        );

        final opacity = Tween<double>(begin: 0, end: 1).animate(anim);
        final offset = Tween<Offset>(begin: const Offset(0, 0.35), end: Offset.zero).animate(anim);

        // فراغات النص لا تُحرّك بقوة (حتى لا تتقطع)
        final isSpace = chars[i].trim().isEmpty;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1.0),
          child: isSpace
              ? Text(' ', style: textStyle)
              : FadeTransition(
            opacity: opacity,
            child: SlideTransition(
              position: offset,
              child: _GlowText(
                chars[i],
                style: textStyle,
                pulse: controller,
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _GlowText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Animation<double> pulse;

  const _GlowText(this.text, {required this.style, required this.pulse});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulse,
      builder: (context, _) {
        final p = (sin(pulse.value * pi * 2) + 1) / 2; // 0..1
        final glow = 10 + (p * 10);
        return Text(
          text,
          style: style.copyWith(
            shadows: [
              Shadow(blurRadius: glow, color: const Color(0xAA4AA3FF), offset: const Offset(0, 0)),
              Shadow(blurRadius: glow * 0.6, color: const Color(0x66FFFFFF), offset: const Offset(0, 0)),
            ],
          ),
        );
      },
    );
  }
}

class _StarsPainter extends CustomPainter {
  final List<Offset> stars; // normalized 0..1
  final double progress; // 0..1

  _StarsPainter({required this.stars, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.18);

    // حركة خفيفة لأسفل/يمين
    final dx = (progress * 40);
    final dy = (progress * 18);

    for (final s in stars) {
      final x = (s.dx * size.width + dx) % size.width;
      final y = (s.dy * size.height + dy) % size.height;

      // حجم عشوائي ثابت بصرياً (مشتق من الإحداثيات)
      final r = 0.6 + ((s.dx * 7 + s.dy * 11) % 1.0) * 1.6;
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StarsPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.stars != stars;
}