
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/tugas_provider.dart';

class TambahTugasPage extends StatefulWidget {
  const TambahTugasPage({super.key});

  @override
  State<TambahTugasPage> createState() => _TambahTugasPageState();
}

class _TambahTugasPageState extends State<TambahTugasPage> {
  late TextEditingController _judulController;
  late TextEditingController _mataKuliahController;

  DateTime? _tenggat;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _judulController = TextEditingController();
    _mataKuliahController = TextEditingController();
  }

  @override
  void dispose() {
    _judulController.dispose();
    _mataKuliahController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final sekarang = DateTime.now();

    final tanggal = await showDatePicker(
      context: context,
      initialDate: _tenggat ?? sekarang,
      firstDate: DateTime(sekarang.year, sekarang.month, sekarang.day),
      lastDate: DateTime(sekarang.year + 5),
    );

    if (tanggal != null && mounted) {
      setState(() {
        _tenggat = tanggal;
      });
    }
  }

  void _simpanTugas() {
    if (!_formKey.currentState!.validate()) return;

    if (_tenggat == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan pilih tenggat tugas.'),
        ),
      );
      return;
    }

    context.read<TugasProvider>().tambahTugas(
          judul: _judulController.text.trim(),
          mataKuliah: _mataKuliahController.text.trim(),
          tenggat: _tenggat!,
        );

    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Tugas',
                  hintText: 'Contoh: Membuat laporan praktikum',
                  prefixIcon: Icon(Icons.assignment_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tugas wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              TextFormField(
                controller: _mataKuliahController,
                decoration: const InputDecoration(
                  labelText: 'Mata Kuliah',
                  hintText: 'Contoh: Pemrograman Mobile',
                  prefixIcon: Icon(Icons.book_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Mata kuliah wajib diisi.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              OutlinedButton.icon(
                onPressed: _pilihTanggal,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  _tenggat == null
                      ? 'Pilih Tenggat'
                      : 'Tenggat: ${_tenggat!.day}/'
                        '${_tenggat!.month}/${_tenggat!.year}',
                ),
              ),
              const SizedBox(height: 28),
              FilledButton.icon(
                onPressed: _simpanTugas,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Simpan Tugas'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
