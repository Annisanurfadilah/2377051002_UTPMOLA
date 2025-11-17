import 'package:flutter/material.dart';
import 'pages/imt_page.dart';
import 'pages/berat_page.dart';
import 'pages/diagram_page.dart';
import 'pages/riwayat_page.dart';
import 'pages/input_berat_page.dart';
import 'widgets/app_drawer.dart';

// Fungsi utama aplikasi yang pertama kali dijalankan saat program dimulai
void main() {
  runApp(const BmiApp());
}

// Kelas utama aplikasi yang menggunakan StatelessWidget karena tidak memiliki state yang berubah
class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp digunakan sebagai kerangka utama aplikasi Flutter berbasis Material Design
    return MaterialApp(
      title: 'Indeks Massa Tubuh', // Judul aplikasi
      debugShowCheckedModeBanner: false, // Menonaktifkan label debug di pojok kanan atas
      theme: ThemeData(
        primaryColor: const Color(0xFF3CB371), // Warna utama aplikasi (hijau)
        scaffoldBackgroundColor: Colors.white, // Warna latar belakang halaman
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3CB371), // Warna AppBar
          centerTitle: true, // Menempatkan judul AppBar di tengah
          elevation: 0, // Menghilangkan bayangan AppBar
        ),
      ),
      home: const MainShell(), // Menentukan halaman utama aplikasi
    );
  }
}

// MainShell adalah halaman utama yang memiliki beberapa tab navigasi
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

// State dari MainShell yang menyimpan indeks tab aktif dan mengatur tampilan berdasarkan pilihan pengguna
class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0; // Menyimpan indeks halaman yang sedang aktif

  // Daftar halaman utama yang akan ditampilkan pada body
  static const List<Widget> _pages = <Widget>[
    ImtPage(), // Halaman untuk menghitung dan menampilkan IMT
    BeratPage(), // Halaman untuk menampilkan data berat badan
    DiagramPage(), // Halaman berisi diagram atau grafik perubahan berat
    RiwayatPage(), // Halaman yang menampilkan riwayat data berat
  ];

  // Fungsi untuk menampilkan judul AppBar sesuai halaman yang sedang aktif
  String _titleForIndex(int i) {
    switch (i) {
      case 0:
        return 'Indeks Massa Tubuh';
      case 1:
        return 'Berat';
      case 2:
        return 'Diagram';
      case 3:
        return 'Riwayat';
      default:
        return 'BMI';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold digunakan sebagai struktur dasar halaman yang memiliki AppBar, Drawer, Body, dan BottomNavigationBar
    return Scaffold(
      appBar: AppBar(
        title: Text(_titleForIndex(_selectedIndex)), // Menampilkan judul sesuai tab yang aktif
      ),
      drawer: const AppDrawer(), // Drawer berisi menu tambahan yang bisa dibuka dari sisi kiri
      body: _pages[_selectedIndex], // Menampilkan konten sesuai halaman yang dipilih
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked, // Menempatkan tombol di tengah bawah
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF3CB371), // Warna tombol tambah
        onPressed: () async {
          // Saat tombol ditekan, navigasi ke halaman InputBeratPage untuk menambah data berat
          await Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const InputBeratPage()),
          );
          setState(() {}); // Setelah kembali dari halaman input, tampilan diperbarui
        },
        child: const Icon(Icons.add), // Ikon tambah pada tombol
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(), // Memberi ruang untuk tombol tambah di tengah
        notchMargin: 6, // Jarak antara tombol dan BottomAppBar
        child: SizedBox(
          height: 60, // Tinggi area navigasi bawah
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Membagi posisi tombol kiri dan kanan
            children: [
              // Bagian kiri menampilkan tab IMT dan Berat
              Row(
                children: [
                  MaterialButton(
                    minWidth: 60,
                    onPressed: () => setState(() => _selectedIndex = 0), // Ganti halaman ke IMT
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person,
                            color: _selectedIndex == 0
                                ? const Color(0xFF3CB371)
                                : Colors.grey), // Warna hijau saat aktif
                        const SizedBox(height: 4),
                        const Text('IMT', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                  MaterialButton(
                    minWidth: 60,
                    onPressed: () => setState(() => _selectedIndex = 1), // Ganti halaman ke Berat
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.monitor_weight,
                            color: _selectedIndex == 1
                                ? const Color(0xFF3CB371)
                                : Colors.grey),
                        const SizedBox(height: 4),
                        const Text('Berat', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),

              // Bagian kanan menampilkan tab Diagram dan Riwayat
              Row(
                children: [
                  MaterialButton(
                    minWidth: 60,
                    onPressed: () => setState(() => _selectedIndex = 2), // Ganti halaman ke Diagram
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.show_chart,
                            color: _selectedIndex == 2
                                ? const Color(0xFF3CB371)
                                : Colors.grey),
                        const SizedBox(height: 4),
                        const Text('Diagram', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                  MaterialButton(
                    minWidth: 60,
                    onPressed: () => setState(() => _selectedIndex = 3), // Ganti halaman ke Riwayat
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.list,
                            color: _selectedIndex == 3
                                ? const Color(0xFF3CB371)
                                : Colors.grey),
                        const SizedBox(height: 4),
                        const Text('Riwayat', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
