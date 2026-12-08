
import 'package:flutter/material.dart';
import 'otp_screen.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  void finish() => Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => const OtpScreen()),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(26, 24, 26, 22),
          child: Column(children: [
            const SizedBox(height: 8),

            // People and sun moved to the top.
            SizedBox(
              height: 260,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(Icons.people_alt_rounded, size: 145, color: const Color(0xFFB8C7D9)),
                  Positioned(
                    right: 42,
                    top: 22,
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFE8B8),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.wb_sunny_rounded, color: Color(0xFFF6B63D), size: 42),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: _buildSlide(),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildSlide() => Column(
    children: [
      const Spacer(flex: 2),

      // Logo image moved to the middle.
      Image.asset(
        'assets/images/a.png',
        width: 270,
        height: 155,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
      ),

      const Spacer(),
      const Text(
        'Waiting Is Stealing Our Lives',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color.fromARGB(255, 65, 76, 136)),
      ),
      const SizedBox(height: 20),
      const Text(
        'Long taxi lines. Hot sun. Lost time.\nEvery day, thousands wait for hours just to move.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 15, height: 1.65, color: Color(0xFF444851)),
      ),

      const SizedBox(height: 48),

      Center(
        child: ElevatedButton(
          onPressed: finish,
          style: _buttonStyle(context),
          child: const Text(
            'Get Started',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
          ),
        ),
      ),

      const Spacer(flex: 2),
    ],
  );

  ButtonStyle _buttonStyle(BuildContext context) => ElevatedButton.styleFrom(
    backgroundColor: AppTheme.blue,
    foregroundColor: Colors.white,
    minimumSize: Size(MediaQuery.of(context).size.width * 0.85, 50),
    padding: const EdgeInsets.symmetric(vertical: 25),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    elevation: 3,
  );
}
