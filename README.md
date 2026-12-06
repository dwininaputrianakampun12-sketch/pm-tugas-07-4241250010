# PLANNER TUGAS KULIAH

## 1. Identitas Mahasiswa

| Keterangan | Identitas |
|---|---|
| Nama | Dwi Nina Putri Anakampun |
| NIM | 4241250010 |
| Program Studi | Ilmu Komputer |
| Fakultas | Matematika dan Ilmu Pengetahuan Alam |
| Universitas | Universitas Negeri Medan |
| Mata Kuliah | Pemrograman Mobile |
| Tugas | Tugas Rutin 7 |

---

## 2. Deskripsi Aplikasi

Planner Tugas Kuliah merupakan aplikasi berbasis Flutter yang dikembangkan untuk membantu mahasiswa mencatat, mengatur, dan memantau penyelesaian tugas perkuliahan. Aplikasi ini dirancang agar informasi tugas dapat dikelola dalam satu tempat sehingga pengguna lebih mudah mengetahui pekerjaan yang masih harus diselesaikan.

Pengembangan aplikasi menerapkan konsep state management dengan memanfaatkan `setState` dan Provider (`ChangeNotifier`). Penggunaan kedua pendekatan tersebut disesuaikan dengan kebutuhan masing-masing komponen, baik untuk perubahan tampilan lokal maupun pengelolaan data yang digunakan oleh beberapa halaman.

## 3. Fitur Aplikasi

Fitur yang tersedia dalam aplikasi meliputi:

1. **Daftar Tugas:** Menampilkan seluruh tugas yang telah ditambahkan beserta nama mata kuliah dan tenggat pengerjaan.
2. **Filter Tugas:** Menyaring tugas berdasarkan kategori Semua, Aktif, dan Selesai.
3. **Tambah Tugas:** Menambahkan tugas baru melalui formulir yang memuat judul, mata kuliah, dan tanggal tenggat.
4. **Status Penyelesaian:** Mengubah status tugas menjadi selesai atau aktif.
5. **Hapus Tugas:** Menghapus tugas yang tidak lagi diperlukan.
6. **Statistik Tugas:** Menampilkan jumlah keseluruhan tugas, tugas selesai, tugas aktif, dan persentase penyelesaian.
7. **Navigasi:** Berpindah antara halaman daftar tugas, tambah tugas, dan statistik menggunakan `go_router`.

## 4. Dokumentasi Tampilan Aplikasi

### 4.1 Halaman Daftar Tugas

![Halaman Daftar Tugas](assets/screenshots/01_daftar_tugas.png)

### 4.2 Halaman Tambah Tugas

![Halaman Tambah Tugas](assets/screenshots/02_form_tambah_tugas.png)

### 4.3 Halaman Statistik

![Halaman Statistik](assets/screenshots/03_halaman_statistik.png)

## 5. Rancangan State Management

Pengelolaan state dalam aplikasi dibagi menjadi dua bagian, yaitu ephemeral state dan app state.

### 5.1 Diagram Pembagian State

```text
             PLANNER TUGAS KULIAH
                      |
          +-----------+-----------+
          |                       |
     EPHEMERAL STATE           APP STATE
       (Lokal)                 (Bersama)
          |                       |
      setState()                Provider
          |                  ChangeNotifier
          |                       |
    +-----+------+          +-----+------+
    |            |          |            |
Filter tugas  Form input  Daftar tugas  Statistik
    |            |          |            |
Semua/Aktif/  Controller  Tambah tugas  Total tugas
Selesai       & tanggal   Tandai selesai Tugas aktif
                          Hapus tugas   Tugas selesai
                              |
                       notifyListeners()
                              |
                     Pembaruan tampilan
```

### 5.2 Penjelasan Pembagian State

**Ephemeral State (State Lokal)**

State lokal digunakan untuk mengelola perubahan yang hanya diperlukan pada bagian tertentu dari aplikasi. Contohnya adalah pemilihan filter tugas pada halaman daftar. Perubahan kategori filter dikelola menggunakan `setState()` karena tidak perlu diketahui oleh halaman lainnya.

**App State (State Bersama)**

State bersama dikelola menggunakan Provider dengan pendekatan `ChangeNotifier`. Data tugas disimpan dalam `TugasProvider`, yang menyediakan operasi untuk menambahkan, mengubah status penyelesaian, dan menghapus tugas. Setiap perubahan data disampaikan melalui `notifyListeners()` sehingga halaman yang menggunakan data tersebut dapat memperbarui tampilannya.

Pembagian ini dilakukan agar pengelolaan data tidak bercampur dengan pengaturan tampilan lokal setiap halaman.

## 6. Penerapan Lifecycle dan Pemilihan Provider

Pada pengembangan aplikasi Planner Tugas Kuliah, lifecycle `StatefulWidget` diterapkan untuk mengelola komponen yang membutuhkan pengaturan selama masa hidup widget. Salah satu penerapannya terdapat pada halaman tambah tugas yang menggunakan `TextEditingController` untuk mengelola masukan pengguna. Controller tersebut dibuat melalui `initState()` agar proses inisialisasi dilakukan ketika objek State pertama kali dibentuk. Setelah halaman tidak lagi digunakan, controller dibersihkan melalui `dispose()` untuk melepaskan sumber daya yang telah dipakai. Pengelolaan ini penting karena controller yang tidak dibuang dapat menyebabkan penggunaan sumber daya yang tidak diperlukan. Selain itu, perubahan filter pada halaman daftar tugas menggunakan `setState()` karena status tersebut hanya memengaruhi tampilan halaman terkait dan tidak perlu dibagikan kepada halaman lain.

Provider dipilih sebagai pendekatan state management karena aplikasi membutuhkan satu sumber data tugas yang dapat digunakan oleh beberapa halaman. Melalui `ChangeNotifier`, perubahan data dapat disampaikan kepada widget yang bergantung pada data tersebut menggunakan mekanisme notifikasi. Pendekatan ini membuat pengelolaan data lebih terpusat, mengurangi kebutuhan meneruskan data melalui banyak konstruktor, dan memudahkan pengujian logika aplikasi secara terpisah dari antarmuka.

## 7. Pengujian Aplikasi

Pengujian dilakukan untuk memastikan logika pengelolaan tugas berjalan sesuai dengan kebutuhan aplikasi.

Perintah yang digunakan:

```bash
flutter analyze
```

Hasil: No issues found.

```bash
flutter test
```

Hasil: All tests passed (4 tests).

Pengujian mencakup logika penambahan tugas, perubahan status penyelesaian, penghapusan tugas, dan pengujian widget aplikasi.

## 8. Pernyataan Penggunaan AI

Dalam pengerjaan aplikasi ini, AI digunakan sebagai alat bantu untuk memahami penerapan state management pada Flutter, mendiskusikan struktur kode, serta membantu mengidentifikasi dan memperbaiki kesalahan selama proses pengembangan. AI juga dimanfaatkan untuk membantu memahami penggunaan initState(), dispose(), dan Provider (ChangeNotifier). Setiap saran yang diperoleh disesuaikan kembali dengan kebutuhan aplikasi. Pengujian dan pemeriksaan dilakukan secara langsung menggunakan flutter analyze, flutter test, serta menjalankan aplikasi untuk memastikan fitur-fitur yang dibuat berfungsi dengan baik.