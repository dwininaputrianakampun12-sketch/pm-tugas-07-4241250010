
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/tugas_provider.dart';

class StatistikPage extends StatelessWidget {
  const StatistikPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TugasProvider>();

    final total = provider.jumlahTotal;
    final selesai = provider.jumlahSelesai;
    final aktif = provider.jumlahAktif;
    final persentase = provider.persentaseSelesai;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistik Tugas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Ringkasan Tugas Kuliah',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            _kartuStatistik(
              context,
              'Total Tugas',
              total.toString(),
              Icons.assignment_outlined,
            ),
            _kartuStatistik(
              context,
              'Tugas Selesai',
              selesai.toString(),
              Icons.check_circle_outline,
            ),
            _kartuStatistik(
              context,
              'Tugas Aktif',
              aktif.toString(),
              Icons.pending_actions,
            ),
            const SizedBox(height: 24),
            Text(
              'Progres Penyelesaian',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: persentase / 100,
              minHeight: 12,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 10),
            Text(
              '${persentase.toStringAsFixed(1)}% selesai',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _kartuStatistik(
    BuildContext context,
    String judul,
    String nilai,
    IconData ikon,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(ikon, size: 32),
        title: Text(judul),
        trailing: Text(
          nilai,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
    );
  }
}
