
import 'package:flutter_test/flutter_test.dart';
import 'package:planner_tugas_kuliah/providers/tugas_provider.dart';

void main() {
  late TugasProvider provider;

  setUp(() {
    provider = TugasProvider();
  });

  test('Menambahkan tugas baru', () {
    provider.tambahTugas(
      judul: 'Laporan Praktikum',
      mataKuliah: 'Pemrograman Mobile',
      tenggat: DateTime(2026, 12, 15),
    );

    expect(provider.jumlahTotal, 1);
    expect(provider.jumlahAktif, 1);
    expect(provider.jumlahSelesai, 0);
  });

  test('Menandai tugas sebagai selesai', () {
    provider.tambahTugas(
      judul: 'Membuat PPT',
      mataKuliah: 'Multimedia',
      tenggat: DateTime(2026, 12, 20),
    );

    provider.tandaiSelesai(1);

    expect(provider.jumlahSelesai, 1);
    expect(provider.jumlahAktif, 0);
    expect(provider.persentaseSelesai, 100);
  });

  test('Menghapus tugas', () {
    provider.tambahTugas(
      judul: 'Mengerjakan UAS',
      mataKuliah: 'Pemrograman Mobile',
      tenggat: DateTime(2026, 12, 25),
    );

    provider.hapusTugas(1);

    expect(provider.jumlahTotal, 0);
    expect(provider.jumlahAktif, 0);
  });
}
