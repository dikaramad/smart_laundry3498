import 'package:flutter/material.dart';

import '../models/pelanggan.dart';
import 'customer_screen.dart';
import 'transaction_screen.dart';
import 'owner_dashboard.dart';
import 'staff_dashboard.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String role;

  const DashboardScreen({
    super.key,
    required this.role,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;

  final List<Pelanggan> daftarPelanggan = [
    const Pelanggan(
      id: 'P001',
      nama: 'Nadia Putri',
      nomorWhatsApp: '081200001234',
    ),
    const Pelanggan(
      id: 'P002',
      nama: 'Budi Santoso',
      nomorWhatsApp: '081322224567',
    ),
    const Pelanggan(
      id: 'P003',
      nama: 'Siti Amelia',
      nomorWhatsApp: '081377778888',
    ),
    const Pelanggan(
      id: 'UMUM',
      nama: 'Pelanggan Umum',
      nomorWhatsApp: '',
    ),
  ];

  Future<void> transaksiBaru() async {
    final pelanggan = await Navigator.push<Pelanggan>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CustomerScreen(daftarPelanggan: daftarPelanggan),
      ),
    );
    if (!mounted || pelanggan == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TransactionScreen(
          pelanggan: pelanggan,
          daftarPelanggan: daftarPelanggan,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isOwner = widget.role == 'Owner';

    final List<Widget> pages = [
      isOwner
          ? OwnerDashboard(onTransaksiBaru: transaksiBaru)
          : StaffDashboard(onTransaksiBaru: transaksiBaru),
      Center(
        child: ElevatedButton.icon(
          onPressed: transaksiBaru,
          icon: const Icon(Icons.add),
          label: const Text('Transaksi Baru'),
        ),
      ),
      const Center(
        child: Text('Halaman Stok'),
      ),
      isOwner
          ? const Center(
              child: Text('Halaman Keuangan'),
            )
          : const ProfileScreen(),
    ];

    return Scaffold(
      body: SafeArea(
        child: pages[selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          const NavigationDestination(
            icon: Icon(Icons.receipt_long),
            label: 'Transaksi',
          ),
          const NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Stok',
          ),
          NavigationDestination(
            icon: Icon(
              isOwner ? Icons.bar_chart : Icons.person_outline,
            ),
            label: isOwner ? 'Keuangan' : 'Profil',
          ),
        ],
      ),
    );
  }
}
