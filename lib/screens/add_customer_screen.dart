import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/pelanggan.dart';

class AddCustomerScreen extends StatefulWidget {
  const AddCustomerScreen({super.key});

  @override
  State<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _whatsappController = TextEditingController();
  final _alamatController = TextEditingController();

  void simpanPelanggan() {
    if (!_formKey.currentState!.validate()) return;
    final alamat = _alamatController.text.trim();
    final pelangganBaru = Pelanggan(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      nama: _namaController.text.trim(),
      nomorWhatsApp: _whatsappController.text.trim(),
      alamat: alamat.isEmpty ? null : alamat,
    );
    Navigator.pop(context, pelangganBaru);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _whatsappController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  Widget label(String teks) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(teks, style: const TextStyle(fontWeight: FontWeight.bold)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Pelanggan')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                label('Nama pelanggan'),
                TextFormField(
                  controller: _namaController,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    hintText: 'Nama pelanggan',
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama wajib diisi';
                    }
                    if (value.trim().length < 3) {
                      return 'Nama minimal 3 karakter';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                label('Nomor WhatsApp'),
                TextFormField(
                  controller: _whatsappController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(15),
                  ],
                  decoration: const InputDecoration(
                    hintText: '081234567890',
                    prefixIcon: Icon(Icons.phone),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nomor WhatsApp wajib diisi';
                    }
                    if (!RegExp(r'^\d{10,15}$').hasMatch(value)) {
                      return 'Nomor harus 10–15 digit';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                label('Alamat (Opsional)'),
                TextFormField(
                  controller: _alamatController,
                  keyboardType: TextInputType.multiline,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Masukkan alamat pelanggan',
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                            'Data pelanggan akan digunakan untuk transaksi laundry.'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: simpanPelanggan,
                    child: const Text('Gunakan Pelanggan'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
