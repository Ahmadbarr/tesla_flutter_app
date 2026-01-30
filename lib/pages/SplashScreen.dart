import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import 'OnboardingScreen.dart';
import 'HomePage.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tesla Covoiturage',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF6C2BD9),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C2BD9),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _pulseController;
  late AnimationController _rotationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    )..repeat();

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.8, curve: Curves.elasticOut),
      ),
    );

    _glowAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _mainController.forward();

    Timer(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => OnboardingScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      }
    });
  }
  @override
  void dispose() {
    _mainController.dispose();
    _pulseController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1a0033),
              Color(0xFF2d1b4e),
              Color(0xFF6C2BD9),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Particules en arrière-plan
            ...List.generate(20, (index) => _buildParticle(index)),

            // Contenu principal
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: _buildTeslaLogo(),
                    ),
                  ),
                  const SizedBox(height: 50),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Colors.white, Color(0xFFE0E7FF)],
                          ).createShader(bounds),
                          child: const Text(
                            'TESLA',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 8,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.2),
                                Colors.white.withOpacity(0.1),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: const Text(
                            '« Voyageons Ensemble • Conduisons Intelligemment »',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 80),
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: _buildLoadingIndicator(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParticle(int index) {
    final random = math.Random(index);
    final size = 2.0 + random.nextDouble() * 4;
    final left = random.nextDouble() * 400;
    final top = random.nextDouble() * 800;
    final duration = 2000 + random.nextInt(3000);

    return Positioned(
      left: left,
      top: top,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: Duration(milliseconds: duration),
        builder: (context, value, child) {
          return Opacity(
            opacity: (math.sin(value * math.pi * 2) + 1) / 2,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.8),
                    Colors.white.withOpacity(0.0),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTeslaLogo() {
    return AnimatedBuilder(
      animation: _glowAnimation,
      builder: (context, child) {
        return Container(
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C2BD9).withOpacity(0.6 * _glowAnimation.value),
                blurRadius: 40 * _glowAnimation.value,
                spreadRadius: 10 * _glowAnimation.value,
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.3 * _glowAnimation.value),
                blurRadius: 60 * _glowAnimation.value,
                spreadRadius: 5 * _glowAnimation.value,
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Colors.white,
                  const Color(0xFFF8F9FF),
                  const Color(0xFFE8EBFF),
                ],
                stops: const [0.0, 0.7, 1.0],
              ),
              border: Border.all(
                color: Colors.white,
                width: 4,
              ),
            ),
            child: Stack(
              children: [
                // Cercles rotatifs en arrière-plan
                AnimatedBuilder(
                  animation: _rotationController,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: _rotationController.value * 2 * math.pi,
                      child: CustomPaint(
                        size: const Size(220, 220),
                        painter: OrbitRingsPainter(),
                      ),
                    );
                  },
                ),
                // Logo principal
                Center(
                  child: CustomPaint(
                    size: const Size(160, 160),
                    painter: TeslaLogoPainter(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadingIndicator() {
    return SizedBox(
      width: 200,
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Colors.white.withOpacity(0.3 * _glowAnimation.value),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 25),
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Opacity(
                opacity: 0.5 + (_glowAnimation.value * 0.5),
                child: const Text(
                  'Voyagez partout en toute sécurité...',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class TeslaLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final centerY = size.height / 2;

    // Dessiner la voiture en arrière-plan
    _drawCar(canvas, size, centerX, centerY);

    // Dessiner le T en Roboto (simplifié géométriquement)
    _drawRobotoT(canvas, size, centerX, centerY);

    // Lignes de vitesse
    final accentPaint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

    for (int i = 0; i < 3; i++) {
      final y = centerY - 20 + (i * 15);
      canvas.drawLine(
        Offset(centerX + 20, y),
        Offset(centerX + 50, y - 5),
        accentPaint,
      );
    }

    // Point de lumière en haut
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.8),
          Colors.white.withOpacity(0.0),
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(centerX, centerY - 45),
        radius: 15,
      ));

    canvas.drawCircle(Offset(centerX, centerY - 45), 15, glowPaint);
  }

  void _drawCar(Canvas canvas, Size size, double centerX, double centerY) {
    final carPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFF6C2BD9).withOpacity(0.15);

    final carPath = Path();

    // Corps de la voiture (simplifié, vue de côté)
    final carLeft = centerX - 50;
    final carTop = centerY + 10;
    final carWidth = 100.0;
    final carHeight = 35.0;

    // Carrosserie principale
    carPath.moveTo(carLeft + 10, carTop + carHeight);
    carPath.lineTo(carLeft + 10, carTop + 15);
    carPath.quadraticBezierTo(carLeft + 20, carTop + 5, carLeft + 30, carTop + 5);
    carPath.lineTo(carLeft + 50, carTop + 5);
    carPath.quadraticBezierTo(carLeft + 60, carTop + 5, carLeft + 70, carTop + 10);
    carPath.lineTo(carLeft + carWidth - 10, carTop + 10);
    carPath.lineTo(carLeft + carWidth - 10, carTop + carHeight);
    carPath.close();

    canvas.drawPath(carPath, carPaint);

    // Fenêtres
    final windowPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFF6C2BD9).withOpacity(0.25);

    final windowPath = Path();
    windowPath.moveTo(carLeft + 25, carTop + 10);
    windowPath.lineTo(carLeft + 25, carTop + 18);
    windowPath.lineTo(carLeft + 40, carTop + 18);
    windowPath.lineTo(carLeft + 45, carTop + 10);
    windowPath.close();

    canvas.drawPath(windowPath, windowPaint);

    // Roues
    final wheelPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFF6C2BD9).withOpacity(0.3);

    canvas.drawCircle(
      Offset(carLeft + 25, carTop + carHeight + 3),
      8,
      wheelPaint,
    );
    canvas.drawCircle(
      Offset(carLeft + 75, carTop + carHeight + 3),
      8,
      wheelPaint,
    );

    // Contour des roues
    final wheelStrokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = const Color(0xFF6C2BD9).withOpacity(0.4);

    canvas.drawCircle(
      Offset(carLeft + 25, carTop + carHeight + 3),
      8,
      wheelStrokePaint,
    );
    canvas.drawCircle(
      Offset(carLeft + 75, carTop + carHeight + 3),
      8,
      wheelStrokePaint,
    );
  }

  void _drawRobotoT(Canvas canvas, Size size, double centerX, double centerY) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          const Color(0xFF6C2BD9),
          const Color(0xFF8B5CF6),
          const Color(0xFFA78BFA),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();

    // T en style Roboto (géométrique, moderne, propre)
    // Barre horizontale - plus fine et élégante comme Roboto
    final topBarHeight = 12.0;
    final stemWidth = 22.0;

    path.moveTo(centerX - 42, centerY - 50);
    path.lineTo(centerX - 42, centerY - 50 + topBarHeight);
    path.lineTo(centerX - stemWidth/2, centerY - 50 + topBarHeight);
    path.lineTo(centerX - stemWidth/2, centerY + 45);
    path.lineTo(centerX + stemWidth/2, centerY + 45);
    path.lineTo(centerX + stemWidth/2, centerY - 50 + topBarHeight);
    path.lineTo(centerX + 42, centerY - 50 + topBarHeight);
    path.lineTo(centerX + 42, centerY - 50);
    path.close();

    // Effet 3D - ombre
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.save();
    canvas.translate(2, 2);
    canvas.drawPath(path, shadowPaint);
    canvas.restore();

    // Dessin principal
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class OrbitRingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Anneaux orbitaux
    for (int i = 0; i < 3; i++) {
      final radius = 60.0 + (i * 20);
      paint.shader = SweepGradient(
        colors: [
          const Color(0xFF6C2BD9).withOpacity(0.0),
          const Color(0xFF6C2BD9).withOpacity(0.4),
          const Color(0xFF6C2BD9).withOpacity(0.0),
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
