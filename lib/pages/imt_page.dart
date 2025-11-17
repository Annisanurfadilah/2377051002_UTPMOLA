// Import library utama Flutter untuk membangun antarmuka (UI)
import 'package:flutter/material.dart';

// Import library matematika untuk menghitung sudut dan menggambar bentuk melengkung (π)
import 'dart:math' as math;

// Membuat halaman IMT (Indeks Massa Tubuh)
class ImtPage extends StatelessWidget {
  const ImtPage({super.key});

  // Data statis (contoh) untuk umur, tinggi, dan berat badan
  final int age = 19;
  final double height = 164.0; // tinggi badan dalam cm
  final double weight = 49.0;  // berat badan dalam kg

  // Fungsi menghitung BMI (Berat / (Tinggi^2))
  double _bmi(double w, double h) => w / ((h / 100) * (h / 100));

  // Fungsi untuk menentukan kategori berdasarkan nilai BMI
  String _category(double bmi) {
    if (bmi < 16) return 'Bobot Terlalu Rendah';
    if (bmi < 17) return 'Sangat Kurang Bobot';
    if (bmi < 18.5) return 'Kurang Bobot';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Kelebihan Bobot';
    if (bmi < 35) return 'Obesitas Kelas I';
    if (bmi < 40) return 'Obesitas Kelas II';
    return 'Obesitas Kelas III';
  }

  @override
  Widget build(BuildContext context) {
    //  Hitung nilai BMI dari data tinggi & berat
    final bmiValue = _bmi(weight, height);

    // Tentukan kategori (Normal, Kurang Bobot, Obesitas, dll.)
    final category = _category(bmiValue);

    return SingleChildScrollView( // Agar halaman bisa digulir jika panjang
      child: Column(
        children: [
          const SizedBox(height: 12),

          // Bagian atas: Umur - Tinggi - Berat
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // ignore: unnecessary_brace_in_string_interps
                _infoBlock('${age} Y'), // Umur
                _verticalDivider(),      // Garis pemisah
                _infoBlock('${height.toStringAsFixed(1)} cm'), // Tinggi
                _verticalDivider(),      // Garis pemisah
                _infoBlock('${weight.toStringAsFixed(1)} kg'), // Berat
              ],
            ),
          ),

          const SizedBox(height: 12),

          //  Bagian tengah: "Gauge" setengah lingkaran untuk indikator BMI
          _gaugeSection(bmiValue),

          const SizedBox(height: 8),

          //  Menampilkan kategori dan bobot yang disarankan
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Kategori hasil (misal: "Normal")
                Text(
                  category,
                  style: const TextStyle(fontSize: 20, color: Colors.lightBlue),
                ),
                // Estimasi perbedaan berat ideal (dummy data)
                Text(
                  '-0.8 kg',
                  style: const TextStyle(fontSize: 16, color: Colors.lightBlue),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),
          const Divider(), // Garis pemisah

          // Bagian legenda (penjelasan warna pada gauge)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8),
            child: Column(
              children: [
                _legendItem(Colors.blue.shade900, 'Bobot Terlalu Rendah', '< 16'),
                _legendItem(Colors.blue.shade700, 'Sangat Kurang Bobot', '16.0 - 16.9'),
                _legendItem(Colors.lightBlue, 'Kurang Bobot', '17.0 - 18.4'),
                _legendItem(Colors.green, 'Normal', '18.5 - 24.9'),
                _legendItem(Colors.amber, 'Kelebihan Bobot', '25.0 - 29.9'),
                _legendItem(Colors.orange, 'Obesitas Kelas I', '30.0 - 34.9'),
                _legendItem(Colors.red.shade400, 'Obesitas Kelas II', '35.0 - 39.9'),
                _legendItem(Colors.red.shade700, 'Obesitas Kelas III', '\u2265 40.0'),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Bobot normal berdasarkan tinggi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Bobot Normal', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('49.8 - 67.0 kg', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),

          // Spasi bawah agar tidak tertutup navigasi bawah (bottom nav)
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  // Widget kecil untuk menampilkan info (Umur, Tinggi, Berat)
  Widget _infoBlock(String text) => Column(
        children: [
          Text(
            text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      );

  // Garis vertikal pemisah antar info
  Widget _verticalDivider() =>
      Container(height: 30, width: 1, color: Colors.grey[400]);

  // Widget untuk menampilkan gauge (setengah lingkaran + jarum indikator)
  Widget _gaugeSection(double bmiValue) {
    // Hitung posisi jarum berdasarkan persentase BMI dari rentang 0–40
    final percent = (bmiValue / 40).clamp(0.0, 1.0);

    return Center(
      child: Column(
        children: [
          SizedBox(
            width: 200,
            height: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Latar belakang gauge (setengah lingkaran abu-abu)
                Positioned.fill(
                  child: Transform.rotate(
                    angle: -math.pi, // Putar 180 derajat agar tampil setengah lingkaran bawah
                    child: CustomPaint(
                      painter: _ArcPainter(), // Menggambar warna-warna kategori
                    ),
                  ),
                ),

                // Jarum indikator (menunjukkan posisi BMI pengguna)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 22,
                  child: Transform.rotate(
                    angle: -math.pi / 2 + percent * math.pi, // Hitung sudut jarum
                    child: Container(
                      width: 80,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ),

                // Menampilkan nilai BMI di bawah jarum
                Positioned(
                  bottom: 6,
                  child: Column(
                    children: [
                      Text(
                        bmiValue.toStringAsFixed(2),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Item untuk daftar legenda (warna + nama kategori + rentang BMI)
  Widget _legendItem(Color color, String title, String range) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Container(width: 14, height: 14, color: color), // Kotak warna
          const SizedBox(width: 8),
          Expanded(child: Text(title)), // Nama kategori
          Text(range), // Rentang angka BMI
        ],
      ),
    );
  }
}

// Class khusus untuk menggambar gauge setengah lingkaran
class _ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final stroke = 18.0; // Ketebalan garis gauge
    final rect = Rect.fromLTWH(0, 0, size.width, size.height * 2);

    // Sudut mulai dan total rentang (setengah lingkaran)
    final start = math.pi;
    final sweep = math.pi;

    // Latar belakang abu-abu
    final paintBg = Paint()
      ..color = Colors.grey.shade200
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawArc(rect, start, sweep, false, paintBg);

    // Daftar segmen berwarna untuk tiap kategori BMI
    final segments = [
      {'color': Colors.blue.shade800, 's': 0.0, 'e': 0.12},
      {'color': Colors.lightBlue, 's': 0.12, 'e': 0.26},
      {'color': Colors.green, 's': 0.26, 'e': 0.6},
      {'color': Colors.amber, 's': 0.6, 'e': 0.74},
      {'color': Colors.orange, 's': 0.74, 'e': 0.86},
      {'color': Colors.red.shade400, 's': 0.86, 'e': 1.0},
    ];

    // Gambar tiap segmen berwarna di atas latar belakang abu-abu
    for (var seg in segments) {
      final p = Paint()
        ..color = seg['color'] as Color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.butt;
      final s = start + (seg['s'] as double) * sweep;
      final e = (seg['e'] as double) - (seg['s'] as double);
      canvas.drawArc(rect, s, e * sweep, false, p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
