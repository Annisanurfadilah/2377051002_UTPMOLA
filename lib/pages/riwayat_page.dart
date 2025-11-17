import 'package:flutter/material.dart';
import '../models/weight_record.dart';
import 'package:intl/intl.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data contoh berisi daftar catatan berat badan
    // Setiap data memiliki tanggal, berat, dan perubahan berat
    final data = [
      WeightRecord(date: DateTime(2025, 10, 21), weight: 49.0, change: 0.0),
      WeightRecord(date: DateTime(2025, 10, 17), weight: 49.0, change: 0.0),
      WeightRecord(date: DateTime(2025, 10, 15), weight: 49.0, change: 0.0),
      WeightRecord(date: DateTime(2025, 7, 12), weight: 49.0, change: -1.0),
      WeightRecord(date: DateTime(2025, 5, 25), weight: 50.0, change: 2.0),
      WeightRecord(date: DateTime(2023, 6, 6), weight: 48.0, change: -1.0),
      WeightRecord(date: DateTime(2023, 6, 5), weight: 49.0, change: 0.0),
    ];

    // Membuat format tampilan tanggal menjadi dd/MM/yyyy
    final formatter = DateFormat('dd/MM/yyyy');

    // Menampilkan daftar catatan berat badan menggunakan ListView.separated
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 80), // Memberikan jarak di bawah
      itemBuilder: (context, i) {
        // Mengambil satu record dari daftar data berdasarkan index
        final r = data[i];

        // Menentukan teks perubahan berat, misalnya +0.5 kg atau -1.0 kg
        final changeText = r.change == null
            ? ''
            : (r.change! >= 0
                ? '+ ${r.change!.toStringAsFixed(1)} kg'
                : '${r.change!.toStringAsFixed(1)} kg');

        // Menentukan warna teks perubahan berat
        // Merah jika naik, hijau jika turun
        final changeColor = (r.change ?? 0) >= 0 ? Colors.red : Colors.green;

        // Setiap data ditampilkan dalam bentuk ListTile
        return ListTile(
          title: Text(formatter.format(r.date)), // Menampilkan tanggal
          leading: null, // Tidak menggunakan ikon di depan
          subtitle: Text(
            '${r.weight.toStringAsFixed(1)} kg', // Menampilkan berat badan
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          trailing: Text(
            changeText, // Menampilkan perubahan berat
            style: TextStyle(color: changeColor, fontWeight: FontWeight.bold),
          ),
          onTap: () {
            // Fungsi saat item ditekan (bisa dikembangkan nanti)
          },
        );
      },
      separatorBuilder: (_, __) => const Divider(), // Garis pemisah antar item
      itemCount: data.length, // Jumlah total data yang akan ditampilkan
    );
  }
}
