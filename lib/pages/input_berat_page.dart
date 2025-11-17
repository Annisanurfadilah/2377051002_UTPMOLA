import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// Halaman untuk input berat badan menggunakan picker
class InputBeratPage extends StatefulWidget {
  const InputBeratPage({super.key});

  @override
  State<InputBeratPage> createState() => _InputBeratPageState();
}

class _InputBeratPageState extends State<InputBeratPage> {
  // Menyimpan nilai berat badan yang dipilih pengguna
  int selectedKg = 49;        // bagian kilogram
  int selectedDecimal = 0;    // bagian desimal

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Bagian atas aplikasi dengan judul
      appBar: AppBar(
        title: const Text('Berat'),
      ),

      // Bagian utama tampilan halaman
      body: Column(
        children: [
          const SizedBox(height: 12),

          // Menampilkan tanggal pengukuran
          Text('21/10/2025', style: TextStyle(color: Colors.grey.shade600)),

          const SizedBox(height: 12),

          // Menampilkan berat yang sedang dipilih (misalnya 49.0 kg)
          Text(
            '${selectedKg.toString()}.${selectedDecimal.toString()} kg',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),
          const Divider(),

          // Bagian picker (roda pemilih angka)
          SizedBox(
            height: 180,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Picker untuk bagian kilogram
                SizedBox(
                  width: 120,
                  child: CupertinoPicker(
                    // Posisi awal picker menyesuaikan berat saat ini
                    scrollController:
                        FixedExtentScrollController(initialItem: selectedKg - 30),
                    itemExtent: 40, // tinggi setiap item dalam picker
                    onSelectedItemChanged: (i) =>
                        setState(() => selectedKg = 30 + i),
                    // Membuat daftar angka 30–129
                    children: List.generate(
                      100,
                      (i) => Center(
                        child: Text(
                          '${30 + i}',
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                ),

                // Tanda titik desimal di antara dua picker
                const Text(
                  '.',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),

                // Picker untuk bagian desimal (0–9)
                SizedBox(
                  width: 80,
                  child: CupertinoPicker(
                    scrollController:
                        FixedExtentScrollController(initialItem: selectedDecimal),
                    itemExtent: 40,
                    onSelectedItemChanged: (i) =>
                        setState(() => selectedDecimal = i),
                    children: List.generate(
                      10,
                      (i) => Center(
                        child: Text(
                          '$i',
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Label satuan berat
                const Text('kg', style: TextStyle(fontSize: 18)),
              ],
            ),
          ),

          // Mengisi ruang agar tombol berada di bawah layar
          const Spacer(),

          // Bagian tombol "Cancel" dan "OK"
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                // Tombol batal
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),

                // Tombol konfirmasi
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3CB371),
                    ),
                    onPressed: () {
                      // Aksi saat tombol OK ditekan (misalnya simpan data)
                      Navigator.of(context).pop();
                    },
                    child: const Text('OK'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
