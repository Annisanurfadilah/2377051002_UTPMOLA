import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // Drawer adalah panel samping yang muncul dari sisi kiri layar
    // berisi daftar menu navigasi dan informasi tambahan
    return Drawer(
      child: SafeArea(
        // SafeArea memastikan konten tidak tertutup oleh area sistem
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian judul utama Drawer
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Catatan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            // Menu pertama: Indeks Massa Tubuh
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Indeks Massa Tubuh'),
              onTap: () => Navigator.pop(context), // Menutup drawer
            ),

            // Menu kedua: BMI Calculator Pro
            ListTile(
              leading: const Icon(Icons.apps),
              title: const Text('BMI Calculator Pro(No ads)'),
              onTap: () => Navigator.pop(context),
            ),

            // Garis pemisah antara kategori menu
            const Divider(),

            // Label kategori Kalkulator
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Kalkulator', style: TextStyle(color: Colors.grey)),
            ),

            // Menu Indeks Massa Tubuh (ulang untuk kategori kalkulator)
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Indeks Massa Tubuh'),
              onTap: () => Navigator.pop(context),
            ),

            // Menu Rasio Pinggang terhadap Tinggi Badan
            ListTile(
              leading: const Icon(Icons.straighten),
              title: const Text('Rasio Pinggang-terhadap-Tinggi Badan'),
              onTap: () => Navigator.pop(context),
            ),

            // Menu Persentase Lemak Tubuh
            ListTile(
              leading: const Icon(Icons.percent),
              title: const Text('Persentase Lemak Tubuh'),
              onTap: () => Navigator.pop(context),
            ),

            // Menu Tingkat Metabolisme Basal
            ListTile(
              leading: const Icon(Icons.restaurant),
              title: const Text('Tingkat Metabolisme Basal'),
              onTap: () => Navigator.pop(context),
            ),

            // Garis pemisah sebelum bagian pengaturan
            const Divider(),

            // Label kategori Pengaturan
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Pengaturan', style: TextStyle(color: Colors.grey)),
            ),

            // Menu Bantuan & Masukan
            ListTile(
              leading: const Icon(Icons.help_outline),
              title: const Text('Bantuan & Masukan'),
              onTap: () => Navigator.pop(context),
            ),

            // Menu Bagikan aplikasi
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Bagikan aplikasi ini'),
              onTap: () => Navigator.pop(context),
            ),

            // Menu Aplikasi Lainnya
            ListTile(
              leading: const Icon(Icons.open_in_new),
              title: const Text('Aplikasi Lainnya'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
