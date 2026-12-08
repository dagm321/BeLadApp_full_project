
import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';
import 'theme/app_theme.dart';
import 'screens/shared_premium_screen.dart';

void main() => runApp(const NLadApp());

class NLadApp extends StatelessWidget {
  const NLadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'nLadApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,

      home: SharedPremiumScreen(
        onSkip: () {
          // We'll connect this to the onboarding screen later.
        },
      ),
    );
  }
}
