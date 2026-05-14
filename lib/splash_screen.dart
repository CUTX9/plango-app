import 'package:flutter/material.dart';
import 'dart:math' as math;

// ─────────────────────────────────────────────
//  PLANGO Splash Screen
//  Matches the exact 4-frame Figma prototype:
//
//  Frame 1 – Black screen + small grid icon fades in
//  Frame 2 – Diamond logo expands with spring (motion blur feel)
//  Frame 3 – Black bg, logo + PLANGO text appear together
//  Frame 4 – Green gradient bg, full branding, then navigate
// ─────────────────────────────────────────────

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  // ── Frame 1: grid icon fade ──
  late AnimationController _frame1Ctrl;
  late Animation<double> _gridFade;

  // ── Frame 2: logo expand (spring pop) ──
  late AnimationController _frame2Ctrl;
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;

  // ── Frame 3: logo pop + wordmark slide up ──
  late AnimationController _frame3LogoCtrl;
  late AnimationController _frame3TextCtrl;
  late Animation<double> _f3LogoScale;
  late Animation<double> _f3LogoFade;
  late Animation<double> _f3TextFade;
  late Animation<double> _f3TextSlide;

  // ── Frame 4: green bg + branding ──
  late AnimationController _frame4Ctrl;
  late Animation<double> _bgFade;
  late Animation<double> _f4LogoScale;
  late Animation<double> _f4LogoFade;
  late Animation<double> _f4TextFade;
  late Animation<double> _f4TextSlide;
  late Animation<double> _f4TagFade;
  late Animation<double> _f4TagSlide;

  int _frame = 1; // current visible frame

  @override
  void initState() {
    super.initState();
    _buildControllers();
    _runSequence();
  }

  void _buildControllers() {
    // Frame 1
    _frame1Ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _gridFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _frame1Ctrl, curve: Curves.easeIn));

    // Frame 2 – spring expand
    _frame2Ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _logoScale = Tween<double>(begin: 0.15, end: 1.0).animate(
        CurvedAnimation(parent: _frame2Ctrl, curve: Curves.elasticOut));
    _logoFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: _frame2Ctrl,
            curve: const Interval(0.0, 0.35, curve: Curves.easeIn)));

    // Frame 3 – logo pop
    _frame3LogoCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _f3LogoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(
            parent: _frame3LogoCtrl,
            curve: Curves.elasticOut));
    _f3LogoFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: _frame3LogoCtrl,
            curve: const Interval(0.0, 0.4, curve: Curves.easeIn)));

    // Frame 3 – wordmark slides up
    _frame3TextCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 450));
    _f3TextFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _frame3TextCtrl, curve: Curves.easeOut));
    _f3TextSlide = Tween<double>(begin: 18, end: 0).animate(
        CurvedAnimation(parent: _frame3TextCtrl, curve: Curves.easeOut));

    // Frame 4 – full reveal
    _frame4Ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));

    _bgFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: _frame4Ctrl,
            curve: const Interval(0.0, 0.55, curve: Curves.easeIn)));

    _f4LogoScale = Tween<double>(begin: 0.7, end: 1.0).animate(
        CurvedAnimation(
            parent: _frame4Ctrl,
            curve: const Interval(0.1, 0.65, curve: Curves.easeOutCubic)));

    _f4LogoFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: _frame4Ctrl,
            curve: const Interval(0.0, 0.45, curve: Curves.easeIn)));

    _f4TextFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: _frame4Ctrl,
            curve: const Interval(0.35, 0.85, curve: Curves.easeOut)));

    _f4TextSlide = Tween<double>(begin: 18, end: 0).animate(
        CurvedAnimation(
            parent: _frame4Ctrl,
            curve: const Interval(0.35, 0.85, curve: Curves.easeOut)));

    _f4TagFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: _frame4Ctrl,
            curve: const Interval(0.55, 1.0, curve: Curves.easeOut)));

    _f4TagSlide = Tween<double>(begin: 14, end: 0).animate(
        CurvedAnimation(
            parent: _frame4Ctrl,
            curve: const Interval(0.55, 1.0, curve: Curves.easeOut)));
  }

  Future<void> _runSequence() async {
    // ── Frame 1: show grid icon ──
    await Future.delayed(const Duration(milliseconds: 350));
    await _frame1Ctrl.forward();
    await Future.delayed(const Duration(milliseconds: 500));

    // ── Frame 2: logo springs in ──
    if (mounted) setState(() => _frame = 2);
    await _frame2Ctrl.forward();
    await Future.delayed(const Duration(milliseconds: 300));

    // ── Frame 3: logo + wordmark on black ──
    if (mounted) setState(() => _frame = 3);
    _frame3LogoCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 280));
    await _frame3TextCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 500));

    // ── Frame 4: green bg + full branding ──
    if (mounted) setState(() => _frame = 4);
    await _frame4Ctrl.forward();

    // Hold 1.2s then navigate
    await Future.delayed(const Duration(milliseconds: 1200));

  }

  @override
  void dispose() {
    _frame1Ctrl.dispose();
    _frame2Ctrl.dispose();
    _frame3LogoCtrl.dispose();
    _frame3TextCtrl.dispose();
    _frame4Ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── Frame 4 green gradient (behind everything) ──
          if (_frame == 4)
            AnimatedBuilder(
              animation: _bgFade,
              builder: (_, __) => Opacity(
                opacity: _bgFade.value,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF0A3D25),
                        Color(0xFF0D5C34),
                        Color(0xFF1A7A46),
                        Color(0xFF0F4D2C),
                      ],
                      stops: [0.0, 0.35, 0.65, 1.0],
                    ),
                  ),
                ),
              ),
            ),

          // ── Frame 1: grid icon ──
          if (_frame == 1)
            Center(
              child: FadeTransition(
                opacity: _gridFade,
                child: const _GridIcon(),
              ),
            ),

          // ── Frame 2: logo springs in ──
          if (_frame == 2)
            Center(
              child: AnimatedBuilder(
                animation: _frame2Ctrl,
                builder: (_, __) => Opacity(
                  opacity: _logoFade.value,
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: const _PlangoLogo(size: 78, glowGreen: false),
                  ),
                ),
              ),
            ),

          // ── Frame 3: logo pop + wordmark ──
          if (_frame == 3)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _frame3LogoCtrl,
                    builder: (_, __) => Opacity(
                      opacity: _f3LogoFade.value,
                      child: Transform.scale(
                        scale: _f3LogoScale.value,
                        child: const _PlangoLogo(size: 78, glowGreen: false),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  AnimatedBuilder(
                    animation: _frame3TextCtrl,
                    builder: (_, __) => Opacity(
                      opacity: _f3TextFade.value,
                      child: Transform.translate(
                        offset: Offset(0, _f3TextSlide.value),
                        child: const _WordMark(showTagline: false),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // ── Frame 4: green bg + full branding ──
          if (_frame == 4)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _frame4Ctrl,
                    builder: (_, __) => Opacity(
                      opacity: _f4LogoFade.value,
                      child: Transform.scale(
                        scale: _f4LogoScale.value,
                        child: const _PlangoLogo(size: 88, glowGreen: true),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  AnimatedBuilder(
                    animation: _frame4Ctrl,
                    builder: (_, __) => Opacity(
                      opacity: _f4TextFade.value,
                      child: Transform.translate(
                        offset: Offset(0, _f4TextSlide.value),
                        child: const _WordMark(showTagline: false),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  AnimatedBuilder(
                    animation: _frame4Ctrl,
                    builder: (_, __) => Opacity(
                      opacity: _f4TagFade.value,
                      child: Transform.translate(
                        offset: Offset(0, _f4TagSlide.value),
                        child: Text(
                          'Plan · Go · Explore',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 13,
                            fontWeight: FontWeight.w300,
                            letterSpacing: 3.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────
//  Frame 1 – 3×3 Grid Icon
// ─────────────────────────────────────
class _GridIcon extends StatelessWidget {
  const _GridIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: 30,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 3,
          crossAxisSpacing: 3,
        ),
        itemCount: 9,
        itemBuilder: (_, i) {
          final isGreen = [1, 3, 5].contains(i);
          return Container(
            decoration: BoxDecoration(
              color: isGreen
                  ? const Color(0xFF2ECC71).withOpacity(0.85)
                  : Colors.white.withOpacity(0.28),
              borderRadius: BorderRadius.circular(1.5),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────
//  Diamond / Kite Logo
// ─────────────────────────────────────
class _PlangoLogo extends StatelessWidget {
  final double size;
  final bool glowGreen;
  const _PlangoLogo({required this.size, required this.glowGreen});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _LogoPainter(glowGreen: glowGreen),
    );
  }
}

class _LogoPainter extends CustomPainter {
  final bool glowGreen;
  const _LogoPainter({required this.glowGreen});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final cy = h / 2;

    // Diamond path
    final diamond = Path()
      ..moveTo(cx, 2)
      ..lineTo(w - 2, cy)
      ..lineTo(cx, h - 2)
      ..lineTo(2, cy)
      ..close();

    // Green fill tint
    canvas.drawPath(
      diamond,
      Paint()
        ..color = glowGreen
            ? const Color(0xFF1A7A46).withOpacity(0.35)
            : const Color(0xFF1A7A46).withOpacity(0.25)
        ..style = PaintingStyle.fill,
    );

    // Outer stroke
    canvas.drawPath(
      diamond,
      Paint()
        ..color = Colors.white.withOpacity(0.92)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.046
        ..strokeJoin = StrokeJoin.round,
    );

    // Inner dashed diamond
    _drawDashedDiamond(canvas, cx, cy, w * 0.43,
        Colors.white.withOpacity(0.32), w * 0.016);

    // Cross lines
    final lp = Paint()
      ..color = Colors.white.withOpacity(0.48)
      ..strokeWidth = w * 0.026
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(cx, 4), Offset(cx, h - 4), lp);
    canvas.drawLine(Offset(4, cy), Offset(w - 4, cy), lp);

    // Center ring
    canvas.drawCircle(
      Offset(cx, cy),
      w * 0.14,
      Paint()
        ..color = Colors.white.withOpacity(0.26)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.018,
    );

    // Center dot
    canvas.drawCircle(
        Offset(cx, cy), w * 0.075, Paint()..color = Colors.white);
  }

  void _drawDashedDiamond(Canvas canvas, double cx, double cy, double r,
      Color color, double sw) {
    final pts = [
      Offset(cx, cy - r),
      Offset(cx + r, cy),
      Offset(cx, cy + r),
      Offset(cx - r, cy),
    ];
    final p = Paint()
      ..color = color
      ..strokeWidth = sw
      ..style = PaintingStyle.stroke;
    for (int i = 0; i < 4; i++) {
      _dashedLine(canvas, pts[i], pts[(i + 1) % 4], p);
    }
  }

  void _dashedLine(Canvas canvas, Offset a, Offset b, Paint p) {
    const dash = 3.5, gap = 3.5;
    final dx = b.dx - a.dx, dy = b.dy - a.dy;
    final dist = math.sqrt(dx * dx + dy * dy);
    final nx = dx / dist, ny = dy / dist;
    double t = 0;
    bool on = true;
    while (t < dist) {
      final end = math.min(t + (on ? dash : gap), dist);
      if (on) {
        canvas.drawLine(Offset(a.dx + nx * t, a.dy + ny * t),
            Offset(a.dx + nx * end, a.dy + ny * end), p);
      }
      t = end;
      on = !on;
    }
  }

  @override
  bool shouldRepaint(_LogoPainter old) => old.glowGreen != glowGreen;
}

// ─────────────────────────────────────
//  PLANGO Wordmark
// ─────────────────────────────────────
class _WordMark extends StatelessWidget {
  final bool showTagline;
  const _WordMark({required this.showTagline});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'PLANGO',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.w700,
            letterSpacing: 7,
          ),
        ),
        if (showTagline) ...[
          const SizedBox(height: 8),
          Text(
            'Plan · Go · Explore',
            style: TextStyle(
              color: Colors.white.withOpacity(0.55),
              fontSize: 13,
              fontWeight: FontWeight.w300,
              letterSpacing: 3.5,
            ),
          ),
        ],
      ],
    );
  }
}