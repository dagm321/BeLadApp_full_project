import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'profile_setup_screen.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});
  @override State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final phone = TextEditingController(text: '+251 912 345 678');
  final code = TextEditingController();
  bool loading = false;
  String? error;

  @override
  void initState() {
    super.initState();
    ApiService.requestOtp(phone.text).catchError((_) => <String, dynamic>{});
  }

  Future<void> verify() async {
    if (code.text.length != 6) { setState(() => error = 'Enter the 6-digit code'); return; }
    setState(() { loading = true; error = null; });
    try {
      final result = await ApiService.verifyOtp(phone.text, code.text);
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>
        ProfileSetupScreen(token: result['token'] as String?)));
    } catch (_) {
      // The screen remains usable offline for prototype review.
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ProfileSetupScreen()));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Padding(
      padding: const EdgeInsets.fromLTRB(30, 44, 30, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Verify Your Number', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700, color: AppTheme.ink)),
        const SizedBox(height: 18),
        Text('We sent a 6-digit code to ${phone.text}', style: const TextStyle(fontSize: 16, color: Color(0xFF454956))),
        const SizedBox(height: 78),
        TextField(
          controller: code, autofocus: true, textAlign: TextAlign.center,
          keyboardType: TextInputType.number, maxLength: 6,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: const TextStyle(fontSize: 26, letterSpacing: 18, fontWeight: FontWeight.w600),
          decoration: const InputDecoration(counterText: '', hintText: '• • • • • •'),
          onChanged: (v) { if (v.length == 6) verify(); },
        ),
        if (error != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(error!, style: const TextStyle(color: Colors.red))),
        const SizedBox(height: 28),
        const Center(child: Text('Resend code in 00:46', style: TextStyle(color: AppTheme.muted))),
        const SizedBox(height: 14),
        Center(child: TextButton(onPressed: () => setState(() => code.clear()), child: const Text('Edit phone number'))),
        const Spacer(),
        SizedBox(width: double.infinity, child: ElevatedButton(
          onPressed: loading ? null : verify,
          style: ElevatedButton.styleFrom(backgroundColor: AppTheme.blue, foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 17), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          child: Text(loading ? 'Verifying...' : 'Finish Setup'),
        )),
        Center(child: TextButton(onPressed: () => Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const ProfileSetupScreen())), child: const Text('Skip for now'))),
      ]),
    )),
  );
}
