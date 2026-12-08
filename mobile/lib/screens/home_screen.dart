import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool menuOpen = false;
  String destination = '';

  void showDestinationSearch() {
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (_) => _DestinationSheet(onSelect: (value) {
        setState(() => destination = value);
        Navigator.pop(context);
      }));
  }

  @override Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Stack(children: [
      Positioned.fill(child: CustomPaint(painter: _MapPainter())),
      Positioned(top: 18, left: 18, right: 18, child: Column(children: [
        Material(elevation: 3, borderRadius: BorderRadius.circular(18), child: InkWell(
          onTap: showDestinationSearch,
          borderRadius: BorderRadius.circular(18),
          child: Container(height: 58, padding: const EdgeInsets.symmetric(horizontal: 17),
            child: Row(children: [
              const Icon(Icons.search, color: AppTheme.muted),
              const SizedBox(width: 12),
              Expanded(child: Text(destination.isEmpty ? 'Where are you going?' : destination,
                style: TextStyle(color: destination.isEmpty ? AppTheme.muted : AppTheme.ink, fontSize: 16))),
              const Icon(Icons.mic_none, color: AppTheme.blue),
            ]),
          ),
        )),
        const SizedBox(height: 12),
        Align(alignment: Alignment.centerLeft, child: _pill(const Icon(Icons.groups, size: 17, color: AppTheme.blue), const Text('12 people nearby going similar direction'))),
      ])),
      Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        _pill(const SizedBox.shrink(), const Text('Pickup near you', style: TextStyle(fontSize: 16))),
        const SizedBox(height: 10),
        Container(width: 112, height: 112, decoration: const BoxDecoration(color: Color(0x5577A5F5), shape: BoxShape.circle),
          child: const Icon(Icons.location_pin, color: AppTheme.blue, size: 58)),
        const SizedBox(height: 10),
        _pill(const Icon(Icons.near_me_outlined, color: AppTheme.blue), const Text('Use my current location', style: TextStyle(color: AppTheme.blue, fontSize: 16))),
      ])),
      Positioned(left: 14, right: 14, bottom: 250, child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: [
        _pill(const SizedBox.shrink(), const Text('Next group forming  2/4')),
        const SizedBox(width: 8),
        _pill(const SizedBox.shrink(), const Text('Wait:  ~3 min')),
        const SizedBox(width: 8),
        _pill(const SizedBox.shrink(), const Text('Popular: Piassa — Meganagna')),
      ]))),
      Positioned(left: 14, right: 14, bottom: 116, child: Column(children: [
        Row(children: [
          Expanded(child: _rideButton('Join Pool', 'Split the fare • Save money', Icons.groups, true)),
          const SizedBox(width: 10),
          Expanded(child: _rideButton('Book Solo', 'Fast • Partner ride', Icons.local_taxi_outlined, false)),
        ]),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: OutlinedButton.icon(
          onPressed: () => _notice('Schedule your ride'),
          icon: const Icon(Icons.calendar_today_outlined), label: const Text('Schedule for later'),
          style: OutlinedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppTheme.ink,
            padding: const EdgeInsets.symmetric(vertical: 19), side: const BorderSide(color: AppTheme.line),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        )),
      ])),
      Positioned(right: 22, bottom: 24, child: FloatingActionButton(
        backgroundColor: Colors.white, foregroundColor: AppTheme.ink, elevation: 5,
        onPressed: () => setState(() => menuOpen = !menuOpen),
        child: Icon(menuOpen ? Icons.close : Icons.menu, size: 28),
      )),
      if (menuOpen) Positioned(right: 18, bottom: 90, child: Material(
        elevation: 8, borderRadius: BorderRadius.circular(22), child: SizedBox(width: 245,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            _menuItem(Icons.person_outline, 'Profile'),
            _menuItem(Icons.account_balance_wallet_outlined, 'Wallet'),
            _menuItem(Icons.history, 'Ride History'),
            _menuItem(Icons.help_outline, 'Help & Support'),
          ]),
        ),
      )),
    ])),
  );

  Widget _pill(Widget leading, Widget text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28),
      boxShadow: const [BoxShadow(color: Color(0x16000000), blurRadius: 12, offset: Offset(0, 3))]),
    child: Row(mainAxisSize: MainAxisSize.min, children: [leading, if (leading is! SizedBox) const SizedBox(width: 7), text]),
  );

  Widget _rideButton(String title, String subtitle, IconData icon, bool primary) => InkWell(
    onTap: () => _notice('$title selected'),
    borderRadius: BorderRadius.circular(20),
    child: Container(height: 116, padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: primary ? AppTheme.blue : Colors.white,
        borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Color(0x18000000), blurRadius: 10, offset: Offset(0, 3))]),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: primary ? Colors.white : AppTheme.ink), const SizedBox(width: 8),
          Text(title, style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: primary ? Colors.white : AppTheme.ink)),
        ]),
        const SizedBox(height: 8),
        Text(subtitle, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: primary ? Colors.white : AppTheme.muted)),
      ]),
    ),
  );

  Widget _menuItem(IconData icon, String title) => InkWell(
    onTap: () { setState(() => menuOpen = false); _notice(title); },
    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 17),
      child: Row(children: [Icon(icon, color: const Color(0xFF4D535D), size: 24), const SizedBox(width: 18),
        Text(title, style: const TextStyle(fontSize: 17))])),
  );

  void _notice(String message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class _DestinationSheet extends StatelessWidget {
  final ValueChanged<String> onSelect;
  const _DestinationSheet({required this.onSelect});
  @override Widget build(BuildContext context) => DraggableScrollableSheet(
    initialChildSize: .72, maxChildSize: .92, minChildSize: .45,
    builder: (_, controller) => Container(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 20),
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      child: ListView(controller: controller, children: [
        Center(child: Container(width: 42, height: 5, decoration: BoxDecoration(color: AppTheme.line, borderRadius: BorderRadius.circular(8)))),
        const SizedBox(height: 22),
        const Text('Choose destination', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700)),
        const SizedBox(height: 16),
        TextField(
          autofocus: true,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Where are you going?',
          ),
        ),
        const SizedBox(height: 22),
        const Text('Saved Places', style: TextStyle(fontWeight: FontWeight.w700)),
        _place(Icons.home_outlined, 'Home', 'Add your home address'),
        _place(Icons.work_outline, 'Work', 'Add your work address'),
        const SizedBox(height: 12),
        const Text('Recent', style: TextStyle(fontWeight: FontWeight.w700)),
        _place(Icons.flight, 'Bole Airport', 'Bole'),
        _place(Icons.apartment, 'Megenagna', 'Central'),
        _place(Icons.account_balance, 'Piassa', 'Old Town'),
        const SizedBox(height: 12),
        const Text('Popular Routes Right Now', style: TextStyle(fontWeight: FontWeight.w700)),
        _place(Icons.trending_up, 'Piassa — Megenagna', 'Popular shared route'),
      ]),
    ),
  );
  Widget _place(IconData icon, String title, String subtitle) => ListTile(
    contentPadding: EdgeInsets.zero, leading: CircleAvatar(backgroundColor: const Color(0xFFEAF2FF),
      child: Icon(icon, color: AppTheme.blue)), title: Text(title),
    subtitle: Text(subtitle), trailing: const Icon(Icons.add_circle_outline, size: 18),
    onTap: () => onSelect(title),
  );
}

class _MapPainter extends CustomPainter {
  @override void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFFF9FAFC);
    canvas.drawRect(Offset.zero & size, bg);
    final road = Paint()..color = const Color(0xFFEFF1F5)..strokeWidth = 13..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final thin = Paint()..color = Colors.white..strokeWidth = 5..style = PaintingStyle.stroke;
    final paths = [
      Path()..moveTo(-20, size.height*.25)..cubicTo(size.width*.3, size.height*.2, size.width*.5, size.height*.38, size.width+30, size.height*.28),
      Path()..moveTo(size.width*.1, -20)..cubicTo(size.width*.3, size.height*.3, size.width*.15, size.height*.65, size.width*.45, size.height+20),
      Path()..moveTo(size.width*.8, -10)..cubicTo(size.width*.65, size.height*.3, size.width*.9, size.height*.6, size.width*.65, size.height+20),
    ];
    for (final p in paths) { canvas.drawPath(p, road); canvas.drawPath(p, thin); }
    final dot = Paint()..color = const Color(0x332B70F0);
    final core = Paint()..color = AppTheme.blue;
    for (final point in [Offset(size.width*.18,size.height*.28), Offset(size.width*.72,size.height*.18), Offset(size.width*.8,size.height*.52), Offset(size.width*.32,size.height*.65)]) {
      canvas.drawCircle(point, 28, dot); canvas.drawCircle(point, 5, core);
    }
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
