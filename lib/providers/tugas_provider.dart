
import 'package:flutter/foundation.dart';
import '../models/tugas_kuliah.dart';

class TugasProvider extends ChangeNotifier {
  final List<TugasKuliah> _daftarTugas = [];
  int _idBerikutnya = 1;

  List<TugasKuliah> get daftarTugas =>
      List.unmodifiable(_daftarTugas);

  int get jumlahTotal => _daftarTugas.length;

  int get jumlahSelesai =>
      _daftarTugas.where((t) => t.selesai).length;

  int get jumlahAktif =>
      _daftarTugas.where((t) => !t.selesai).length;

  double get persentaseSelesai =>
      jumlahTotal == 0 ? 0 : jumlahSelesai / jumlahTotal * 100;

  void tambahTugas({
    required String judul,
    required String mataKuliah,
    required DateTime tenggat,
  }) {
    _daftarTugas.add(
      TugasKuliah(
        id: _idBerikutnya++,
        judul: judul,
        mataKuliah: mataKuliah,
        tenggat: tenggat,
      ),
    );
    notifyListeners();
  }

  void tandaiSelesai(int id) {
    final index = _daftarTugas.indexWhere((t) => t.id == id);
    if (index == -1) return;

    _daftarTugas[index] = _daftarTugas[index].copyWith(
      selesai: !_daftarTugas[index].selesai,
    );
    notifyListeners();
  }

  void hapusTugas(int id) {
    _daftarTugas.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
