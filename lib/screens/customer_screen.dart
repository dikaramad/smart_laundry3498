import 'package:flutter/material.dart';

import '../models/pelanggan.dart';
import '../widgets/customer_card.dart';
import 'add_customer_screen.dart';

class CustomerScreen extends StatefulWidget {
  final List<Pelanggan> daftarPelanggan;

  const CustomerScreen({super.key, required this.daftarPelanggan});

  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}

class _CustomerScreenState extends State<CustomerScreen> {
  String keyword = '';

  List<Pelanggan> get hasilPencarian {
    final pencarian = keyword.trim().toLowerCase();
    return widget.daftarPelanggan.where((item) {
      return item.nama.toLowerCase().contains(pencarian) ||
          item.nomorWhatsApp.contains(pencarian);
    }).toList();
  }

  Future<void> tambahPelanggan() async {
    final pelangganBaru = await Navigator.push<Pelanggan>(
      context,
      MaterialPageRoute(builder: (context) => const AddCustomerScreen()),
    );
    if (!mounted || pelangganBaru == null) return;
    setState(() {
      widget.daftarPelanggan.add(pelangganBaru);
    });
    Navigator.pop(context, pelangganBaru);
  }

  void pilihPelanggan(Pelanggan pelanggan) {
    Navigator.pop(context, pelanggan);
  }

  @override
  Widget build(BuildContext context) {
    final daftar = hasilPencarian;
    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Pelanggan')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Pilih Pelanggan',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(
                  hintText: 'Cari nama atau nomor WhatsApp',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (value) {
                  setState(() {
                    keyword = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              if (daftar.isEmpty)
                const Expanded(
                  child: Center(child: Text('Pelanggan tidak ditemukan')),
                )
              else
                Expanded(
                  child: ListView.separated(
                    itemCount: daftar.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final pelanggan = daftar[index];
                      return CustomerCard(
                        pelanggan: pelanggan,
                        onTap: () => pilihPelanggan(pelanggan),
                      );
                    },
                  ),
                ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: tambahPelanggan,
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah Pelanggan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
