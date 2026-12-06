import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/tugas_provider.dart';
import '../models/tugas_kuliah.dart';

enum FilterTugas { semua, aktif, selesai }

class DaftarTugasPage extends StatefulWidget {
  const DaftarTugasPage({super.key});

  @override
  State<DaftarTugasPage> createState() => _DaftarTugasPageState();
}

class _DaftarTugasPageState extends State<DaftarTugasPage> {
  // Ephemeral state: hanya mengatur filter halaman ini.
  FilterTugas _filter = FilterTugas.semua;

  List<TugasKuliah> _filterTugas(List<TugasKuliah> daftar) {
    switch (_filter) {
      case FilterTugas.aktif:
        return daftar.where((t) => !t.selesai).toList();
      case FilterTugas.selesai:
        return daftar.where((t) => t.selesai).toList();
      case FilterTugas.semua:
        return daftar;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TugasProvider>();
    final daftar = _filterTugas(provider.daftarTugas);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Planner Tugas Kuliah'),
        actions: [
          IconButton(
            tooltip: 'Statistik',
            icon: const Icon(Icons.bar_chart),
            onPressed: () => context.go('/statistik'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 8,
              children: [
                _chip('Semua', FilterTugas.semua),
                _chip('Aktif', FilterTugas.aktif),
                _chip('Selesai', FilterTugas.selesai),
              ],
            ),
          ),
          Expanded(
            child: daftar.isEmpty
                ? const Center(
                    child: Text('Belum ada tugas pada kategori ini.'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: daftar.length,
                    itemBuilder: (context, index) {
                      final tugas = daftar[index];
                      return _kartuTugas(tugas, provider);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/tambah'),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Tugas'),
      ),
    );
  }

  Widget _chip(String label, FilterTugas filter) {
    return FilterChip(
      label: Text(label),
      selected: _filter == filter,
      onSelected: (_) {
        setState(() {
          _filter = filter;
        });
      },
    );
  }

  Widget _kartuTugas(TugasKuliah tugas, TugasProvider provider) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Checkbox(
          value: tugas.selesai,
          onChanged: (_) => provider.tandaiSelesai(tugas.id),
        ),
        title: Text(
          tugas.judul,
          style: TextStyle(
            decoration: tugas.selesai
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        subtitle: Text(
          '${tugas.mataKuliah}\n'
          'Tenggat: ${tugas.tenggat.day}/'
          '${tugas.tenggat.month}/${tugas.tenggat.year}',
        ),
        isThreeLine: true,
        trailing: IconButton(
          tooltip: 'Hapus tugas',
          icon: const Icon(Icons.delete_outline),
          onPressed: () => provider.hapusTugas(tugas.id),
        ),
      ),
    );
  }
}
