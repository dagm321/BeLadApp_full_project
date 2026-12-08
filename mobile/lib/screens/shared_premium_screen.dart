
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'home_screen.dart';
import 'profile_setup_screen.dart';
import 'onboarding_screen.dart';

class SharedPremiumScreen extends StatefulWidget {
  final VoidCallback onSkip;

  const SharedPremiumScreen({
    super.key,
    required this.onSkip,
  });

  @override
  State<SharedPremiumScreen> createState() => _SharedPremiumScreenState();
}

class _SharedPremiumScreenState extends State<SharedPremiumScreen>
    with TickerProviderStateMixin {
  static const Color appBlue = Color(0xFF2463EB);
  static const Color darkNavy = Color(0xFF142746);

  late final AnimationController _controller;
  late final AnimationController _driveController;

  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Intro animation.
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    _controller.forward();

    // Continuous car + road animation.
    _driveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    _driveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBFF),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                // Top-right background glow.
                Positioned(
                  top: -130,
                  right: -100,
                  child: Container(
                    width: 320,
                    height: 320,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: appBlue.withOpacity(0.07),
                      boxShadow: [
                        BoxShadow(
                          color: appBlue.withOpacity(0.09),
                          blurRadius: 100,
                          spreadRadius: 35,
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom-left background glow.
                Positioned(
                  bottom: 100,
                  left: -140,
                  child: Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF8AB4FF).withOpacity(0.08),
                      boxShadow: [
                        BoxShadow(
                          color: appBlue.withOpacity(0.07),
                          blurRadius: 90,
                          spreadRadius: 30,
                        ),
                      ],
                    ),
                  ),
                ),

                // Main content.
                Column(
                  children: [
                    // Brand logo at the top.
                    // Padding(
                    //   padding: const EdgeInsets.only(top: 12),
                    //   child: Image.asset(
                    //     'assets/images/a.png',
                    //     width: 230,
                    //     height: 115,
                    //     fit: BoxFit.contain,
                    //     filterQuality: FilterQuality.high,
                    //   ),
                    // ),

                    Expanded(
                      child: Center(
                        child: FadeTransition(
                          opacity: _fadeAnimation,
                          child: SlideTransition(
                            position: _slideAnimation,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 1),

                                // Lottie animation - plays only once.
                                SizedBox(
                                  width: constraints.maxWidth * 1,
                                  height: constraints.maxHeight * 0.4,
                                  child: Lottie.asset(
                                    'assets/images/Man waiting car.json',
                                    fit: BoxFit.contain,
                                    repeat: true,
                                    animate: true,
                                  ),
                                ),

                                const SizedBox(height: 2),

                                // Professional app title.
                                const Text(
                                  'Shared Premium Rides',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 27,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.4,
                                    color: Color(0xFF142746),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                // Professional tagline.
                                const Text(
                                  'Move together. Arrive better.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.5,
                                    color: Color(0xFF718096),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                // Decorative accent.
                                Container(
                                  width: 34,
                                  height: 3,
                                  decoration: BoxDecoration(
                                    color: appBlue,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Bottom navigation.
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 0, 30, 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 25),

                          // Premium Next button.
                          SizedBox(
                            width: double.infinity,
                            height: 60,
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF4B87FF),
                                    Color(0xFF2463EB),
                                    Color(0xFF174BC5),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: appBlue.withOpacity(0.25),
                                    blurRadius: 22,
                                    offset: const Offset(0, 9),
                                  ),
                                  BoxShadow(
                                    color: appBlue.withOpacity(0.08),
                                    blurRadius: 5,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => OnboardingScreen(),
                                      ),
                                    );
                                  },
                                  borderRadius: BorderRadius.circular(18),
                                  splashColor: Colors.white.withOpacity(0.18),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Next',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        color: Colors.white,
                                        size: 21,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 15),

                          // Skip option.
                          // TextButton(
                          //   onPressed: widget.onSkip,
                          //   style: TextButton.styleFrom(
                          //     foregroundColor: const Color(0xFF8793A5),
                          //     padding: const EdgeInsets.symmetric(
                          //       horizontal: 20,
                          //       vertical: 8,
                          //     ),
                          //   ),
                          //   child: const Text(
                          //     'Skip',
                          //     style: TextStyle(
                          //       fontSize: 14,
                          //       fontWeight: FontWeight.w500,
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // Car moves from right to left continuously, with subtle suspension.
  Widget _buildDrivingAnimation() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double sceneWidth = constraints.maxWidth;
        final double carWidth = math.min(sceneWidth * 0.76, 340.0);
        final double carHeight = constraints.maxHeight * 0.78;

        return ClipRect(
          child: AnimatedBuilder(
            animation: _driveController,
            builder: (context, child) {
              final double progress = _driveController.value;

              final double carPosition =
                  sceneWidth +
                  carWidth -
                  (sceneWidth + carWidth * 2) * progress;

              final double suspension =
                  math.sin(progress * math.pi * 6) * 1.2;

              return Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  // Animated road underneath the car.
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 5,
                    height: 22,
                    child: CustomPaint(
                      painter: _AnimatedRoadPainter(progress),
                    ),
                  ),

                  // Driving car.
                  Positioned(
                    left: carPosition,
                    bottom: 17 - suspension,
                    child: Image.asset(
                      'assets/images/nladapp_logo.png',
                      width: carWidth,
                      height: carHeight,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          width: 100,
                          child: Center(
                            child: Text(
                              'CAR LOGO NOT FOUND',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}

// Draws the road and continuously moving lane markings.
class _AnimatedRoadPainter extends CustomPainter {
  final double progress;

  const _AnimatedRoadPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final lanePaint = Paint()
      ..color = const Color(0xFF94A3B8)
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final double roadY = size.height * 0.72;

    // Main road line.
    canvas.drawLine(
      Offset(0, roadY),
      Offset(size.width, roadY),
      roadPaint,
    );

    // Moving dashed lane markings.
    const double dashWidth = 22;
    const double gap = 24;
    const double cycle = dashWidth + gap;
    final double offset = progress * cycle;

    for (double x = -cycle - offset;
        x < size.width + cycle;
        x += cycle) {
      canvas.drawLine(
        Offset(x, roadY - 5),
        Offset(x + dashWidth, roadY - 5),
        lanePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AnimatedRoadPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
