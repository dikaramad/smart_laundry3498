import 'package:flutter/material.dart';

import '../models/pelanggan.dart';
import '../widgets/customer_card.dart';
import 'customer_screen.dart';

class TransactionScreen extends StatefulWidget {
  final Pelanggan pelanggan;
  final List<Pelanggan> daftarPelanggan;

  const TransactionScreen({
    super.key,
    required this.pelanggan,
    required this.daftarPelanggan,
  });

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  late Pelanggan pelanggan;

  @override
  void initState() {
    super.initState();
    pelanggan = widget.pelanggan;
  }

  Future<void> ubahPelanggan() async {
    final hasil = await Navigator.push<Pelanggan>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CustomerScreen(daftarPelanggan: widget.daftarPelanggan),
      ),
    );
    if (!mounted || hasil == null) return;
    setState(() {
      pelanggan = hasil;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transaksi Baru')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomerCard(pelanggan: pelanggan, onTap: ubahPelanggan),
              const SizedBox(height: 24),
              const Text('Item Laundry',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const Card(
                child: SizedBox(
                  width: double.infinity,
                  height: 150,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.local_laundry_service,
                          color: Colors.blue, size: 48),
                      SizedBox(height: 12),
                      Text('Belum ada layanan'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('Fitur layanan dikembangkan pada Modul 10'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah Layanan'),
                ),
              ),
              const SizedBox(height: 24),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Subtotal'),
                      Text('Rp0',
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: null,
            child: Text('Lanjut Pembayaran'),
          ),
        ),
      ),
    );
  }
}
