import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/api_service.dart';
import 'home_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  final String? token;
  const ProfileSetupScreen({super.key, this.token});
  @override State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final name = TextEditingController();
  final home = TextEditingController();
  final work = TextEditingController();
  String payment = 'Cash';

  Future<void> finishSetup() async {
    if (widget.token != null) {
      try {
        await ApiService.saveProfile(
          token: widget.token!,
          name: name.text.trim(),
          paymentMethod: payment,
          home: home.text.trim().isEmpty ? null : home.text.trim(),
          work: work.text.trim().isEmpty ? null : work.text.trim(),
        );
      } catch (_) {
        // Continue to the local UI if the API is not running yet.
      }
    }
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
  }

  @override Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      Expanded(child: ListView(padding: const EdgeInsets.fromLTRB(30, 38, 30, 20), children: [
        const Center(child: Text('Set Up Your Profile', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700))),
        const SizedBox(height: 10),
        // const Text('This helps us make your rides smoother. You can skip optional steps.',
        //   style: TextStyle(color: AppTheme.muted, height: 1.5)),
        const SizedBox(height: 26),
        Center(child: Column(children: [
          Container(width: 85, height: 85, decoration: BoxDecoration(shape: BoxShape.circle,
            color: const Color(0xFFF4F5F6), border: Border.all(color: AppTheme.line, width: 2)),
            child: const Icon(Icons.camera_alt_outlined, size: 27, color: AppTheme.muted)),
          const SizedBox(height: 10),
          const Text('Add a photo (optional)', style: TextStyle(color: AppTheme.muted, fontSize: 12)),
        ])),
        const SizedBox(height: 34),
        const Text('Full Name', style: TextStyle(fontWeight: FontWeight.w500)), 
        const SizedBox(height: 9),
        TextField(controller: name, decoration: const InputDecoration(hintText: 'e.g. Dagim Teshome', hintStyle: TextStyle(fontSize: 14))),
        const SizedBox(height: 32),
        const Text('How do you want to pay?', style: TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 12),
        Row(children: ['Cash', 'Mobile Money', 'Card'].map((item) => Expanded(child: Padding(
          padding: const EdgeInsets.only(right: 8),
          child: InkWell(onTap: () => setState(() => payment = item),
            borderRadius: BorderRadius.circular(14),
            child: Container(height: 88, decoration: BoxDecoration(
              color: payment == item ? const Color(0xFFEAF2FF) : Colors.white,
              border: Border.all(color: payment == item ? AppTheme.blue : AppTheme.line, width: payment == item ? 2 : 1),
              borderRadius: BorderRadius.circular(14)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(item == 'Cash' ? Icons.payments_outlined : item == 'Card' ? Icons.credit_card : Icons.account_balance_wallet_outlined,
                  color: payment == item ? AppTheme.blue : AppTheme.ink),
                const SizedBox(height: 7), Text(item, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
              ]),
            )),
        ))).toList()),
        const SizedBox(height: 32),
        const Text('Quick places (optional)', style: TextStyle(fontWeight: FontWeight.w500)),
        const SizedBox(height: 12),
        TextField(controller: home, decoration: const InputDecoration(prefixIcon: Icon(Icons.home_outlined), hintText: 'Add home location')),
        const SizedBox(height: 14),
        TextField(controller: work, decoration: const InputDecoration(prefixIcon: Icon(Icons.work_outline), hintText: 'Add work location')),
      ])),
      Container(padding: const EdgeInsets.fromLTRB(30, 18, 30, 18), decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFE9EAED)))),
        child: Column(children: [
          SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: finishSetup,
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.blue, foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 23), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
            child: const Text('Finish Setup', style: TextStyle(fontSize: 15)),
          )),
          TextButton(onPressed: finishSetup,
            child: const Text('Skip for now')),
        ]),
      ),
    ])),
  );
}
