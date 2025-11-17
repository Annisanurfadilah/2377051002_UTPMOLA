// Import library utama Flutter untuk membuat antarmuka pengguna (UI)
import 'package:flutter/material.dart';

// Import library fl_chart untuk membuat grafik (chart) data
import 'package:fl_chart/fl_chart.dart';

// Import model WeightRecord, berisi struktur data (tanggal, berat, perubahan)
import '../models/weight_record.dart';

// Membuat halaman bernama DiagramPage untuk menampilkan grafik perubahan berat badan
class DiagramPage extends StatelessWidget {
  const DiagramPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data contoh (dummy data) berupa daftar berat badan di tanggal berbeda
    final data = [
      WeightRecord(date: DateTime(2025, 10, 15), weight: 49.0),
      WeightRecord(date: DateTime(2025, 10, 17), weight: 49.0),
      WeightRecord(date: DateTime(2025, 10, 21), weight: 49.0),
    ];

    // Mengubah list data menjadi list FlSpot (titik-titik grafik)
    // FlSpot(x, y) → x = urutan data, y = berat badan
    final spots = data.asMap().entries.map(
      (e) => FlSpot(e.key.toDouble(), e.value.weight),
    ).toList();

    // Tampilan utama halaman
    return Padding(
      padding: const EdgeInsets.all(16.0), // Jarak tepi ke konten
      child: Column(
        children: [
          const SizedBox(height: 8),

          // Baris tombol filter periode (2W, 1M, 3M, dst.)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Text(
                '2W',
                style: TextStyle(
                  color: Color(0xFF3CB371), // Warna hijau aktif
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text('1M'),
              Text('3M'),
              Text('6M'),
              Text('1Y'),
              Text('ALL'),
            ],
          ),

          const SizedBox(height: 12),

          // Area utama grafik (LineChart dari fl_chart)
          Expanded(
            child: LineChart(
              LineChartData(
                // Menampilkan garis grid horizontal (garis bantu)
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false, // Tidak menggambar garis vertikal
                  horizontalInterval: 0.25, // Jarak antar garis horizontal
                ),

                // Menentukan tampilan label sumbu (kiri dan bawah)
                titlesData: FlTitlesData(
                  // Label di sisi kiri (angka berat badan)
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40, // Lebar area teks di sisi kiri
                    ),
                  ),

                  // Label di sisi bawah (tanggal)
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (v, meta) {
                        // v adalah posisi x (index data)
                        final idx = v.toInt();
                        if (idx >= 0 && idx < data.length) {
                          // Menampilkan tanggal (misal: "15 Okt")
                          return Text(
                            '${data[idx].date.day} Okt',
                            style: const TextStyle(color: Colors.grey),
                          );
                        }
                        // Jika index di luar jangkauan, tampilkan teks kosong
                        return const Text('');
                      },
                    ),
                  ),
                ),

                // Data garis grafik
                lineBarsData: [
                  LineChartBarData(
                    spots: spots, // Titik-titik grafik (x, y)
                    isCurved: false, // Garis lurus antar titik
                    color: const Color(0xFF3CB371), // Warna garis (hijau)
                    dotData: FlDotData(show: false), // Titik tidak ditampilkan
                    barWidth: 2, // Ketebalan garis
                  ),
                ],

                // Rentang nilai sumbu Y (tinggi grafik)
                minY: 48,
                maxY: 50,

                // Menghilangkan border (bingkai luar)
                borderData: FlBorderData(show: false),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
