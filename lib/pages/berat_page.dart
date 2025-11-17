//  Import library bawaan Flutter untuk membangun UI
import 'package:flutter/material.dart';

// Import model WeightRecord dari folder models
// Model ini digunakan untuk menyimpan data berat badan (tanggal, berat, perubahan)
import '../models/weight_record.dart';

//  Import package intl (internationalization) untuk memformat angka/tanggal
// ignore digunakan agar tidak muncul peringatan dependensi eksternal
import 'package:intl/intl.dart';

//  Membuat halaman bernama BeratPage (StatelessWidget → tidak menyimpan state)
class BeratPage extends StatelessWidget {
  const BeratPage({super.key});

  @override
  Widget build(BuildContext context) {
    //  Data contoh (dummy) untuk ditampilkan di halaman berat badan
    final List<WeightRecord> records = [
      WeightRecord(date: DateTime(2025, 10, 21), weight: 49.0),
      WeightRecord(date: DateTime(2025, 10, 17), weight: 49.0),
      WeightRecord(date: DateTime(2025, 10, 15), weight: 49.0),
      WeightRecord(date: DateTime(2025, 7, 12), weight: 49.0),
    ];

    // Mengambil berat terbaru dari data paling atas (index pertama)
    // Jika list kosong, maka akan bernilai 0.0
    final latest = records.isNotEmpty ? records.first.weight : 0.0;

    //  Membuat format angka satu desimal, misal 49.0 → "49.0"
    final df = NumberFormat('#0.0');

    // UI utama menggunakan Column (menyusun widget secara vertikal)
    return Column(
      children: [
        const SizedBox(height: 12), // Spasi atas

        // Bagian atas: informasi berat (Mulai, Target, Selisih, BMI, dsb.)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Bagi 3 kolom kiri-tengah-kanan
            children: [
              //  Kolom kiri: info Mulai, Target, Selisih
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Mulai', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 6),
                  Text('49.0 kg', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),

                  Text('Target', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 6),
                  Text('- kg', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),

                  Text('Selisih', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 6),
                  Text('- kg', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),

              // Kolom tengah: menampilkan berat terkini dalam lingkaran
              Column(
                children: [
                  Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle, // Membuat bentuk lingkaran
                      border: Border.all(color: Colors.grey.shade300, width: 8), // Garis tepi lingkaran
                    ),
                    child: Center(
                      child: Text(
                        // Menampilkan berat terbaru dalam format 1 desimal
                        '${df.format(latest)}\nkg',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),

              // Kolom kanan: info BMI, Rata-rata, Perubahan
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('BMI', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 6),
                  Text('18.22', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),

                  Text('Rata-rata', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 6),
                  Text('49.00 kg', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),

                  Text('Perubahan', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 6),
                  Text('0.0 kg', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ),

        // Garis pemisah antar bagian
        const Divider(),

        // Bagian tab periode (2W, 1M, 3M, dst)
        SizedBox(
          height: 48,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround, // Menyebarkan tombol rata
            children: const [
              // Tombol 2W aktif (warna hijau dan tebal)
              Text('2W', style: TextStyle(color: Color(0xFF3CB371), fontWeight: FontWeight.bold)),
              Text('1M'),
              Text('3M'),
              Text('6M'),
              Text('1Y'),
              Text('ALL'),
            ],
          ),
        ),

        //  Area untuk grafik berat (sementara hanya teks placeholder)
        Expanded(
          child: Center(
            child: Text(
              'Grafik berat (preview)', // Placeholder
              style: TextStyle(color: Colors.grey.shade500),
            ),
          ),
        ),
      ],
    );
  }
}
