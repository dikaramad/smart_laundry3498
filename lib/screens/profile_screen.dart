import 'package:flutter/material.dart';
import 'welcome_screen.dart';

// Latihan 1 - Profile Screen (data masih dummy).
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.isOwner = false});

  final bool isOwner;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _blue = Color(0xFF0757D6);
  static const _ink = Color(0xFF081638);
  static const _muted = Color(0xFF3F4967);

  bool _notifikasi = true;
  int _tabIndex = 3;

  String get _nama => widget.isOwner ? 'Budi Santoso' : 'Siti Amelia';
  String get _role => widget.isOwner ? 'Owner' : 'Staff / Kasir';
  String get _email =>
      widget.isOwner ? 'budi@smartlaundry.id' : 'siti@smartlaundry.id';
  String get _wa => widget.isOwner ? '0811 2233 4455' : '0812 3456 7890';
  String get _avatar =>
      widget.isOwner ? 'lib/assets/owner.png' : 'lib/assets/staff.png';

  void _keluar() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF4FD),
      appBar: AppBar(
        backgroundColor: _blue,
        foregroundColor: Colors.white,
        title: Text(
          widget.isOwner ? 'Profil Owner' : 'Profil Staff',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            _headerCard(),
            const SizedBox(height: 12),
            _infoCard(),
            const SizedBox(height: 12),
            _settingCard(),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _keluar,
              icon: const Icon(Icons.logout),
              label: const Text('Keluar dari Akun',
                  style: TextStyle(fontWeight: FontWeight.w800)),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Beranda'),
          NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined), label: 'Transaksi'),
          NavigationDestination(
              icon: Icon(Icons.inventory_2_outlined), label: 'Stok'),
          NavigationDestination(
              icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }

  Widget _headerCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B63E5), Color(0xFF0757D6), Color(0xFF093A9F)],
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Image.asset(_avatar, width: 90, height: 90, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _nama,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFFDCE8FF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _role,
              style: const TextStyle(
                color: _blue,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.mail_outline, color: Colors.white, size: 18),
              const SizedBox(width: 6),
              Text(_email, style: const TextStyle(color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informasi Akun',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w900, color: _ink),
          ),
          const SizedBox(height: 6),
          _infoRow(Icons.person_outline, 'Nama Lengkap', _nama),
          const Divider(height: 1),
          _infoRow(Icons.chat_outlined, 'Nomor WhatsApp', _wa),
          const Divider(height: 1),
          _infoRow(Icons.storefront_outlined, 'Cabang', 'SmartLaundry Pusat'),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: const Text('Edit Profil',
                  style: TextStyle(fontWeight: FontWeight.w800)),
              style: OutlinedButton.styleFrom(
                foregroundColor: _blue,
                side: const BorderSide(color: _blue),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _settingCard() {
    return _card(
      child: Column(
        children: [
          ListTile(
            dense: true,
            leading: const Icon(Icons.lock_outline, color: _muted),
            title: const Text('Ubah Kata Sandi'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(height: 1),
          ListTile(
            dense: true,
            leading: const Icon(Icons.notifications_none, color: _muted),
            title: const Text('Notifikasi'),
            trailing: Switch(
              value: _notifikasi,
              activeTrackColor: _blue,
              activeThumbColor: Colors.white,
              onChanged: (v) => setState(() => _notifikasi = v),
            ),
          ),
          const Divider(height: 1),
          ListTile(
            dense: true,
            leading: const Icon(Icons.help_outline, color: _muted),
            title: const Text('Bantuan'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Icon(icon, color: _muted, size: 22),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(color: _ink)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
                color: _ink, fontWeight: FontWeight.w800, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }
}
