import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'About Traffix Toll',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Aplikasi display posisi kendaraan ini dirancang untuk memantau lokasi kendaraan secara real-time menggunakan teknologi GPS dan Google Maps API.\n\nFitur utama aplikasi meliputi:",
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 18, child: Text("1.")),
                Expanded(child: Text("Pelacakan Posisi Kendaraan Real-Time")),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 18, child: Text("2.")),
                Expanded(
                  child: Text(
                    "Menampilkan posisi kendaraan pada peta interaktif secara akurat dan diperbarui secara berkala.",
                  ),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 18, child: Text("3.")),
                Expanded(child: Text("Form Input Data Kendaraan")),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 18, child: Text("4.")),
                Expanded(
                  child: Text(
                    "Memungkinkan pengguna mendaftarkan informasi kendaraan seperti nama, plat nomor, merk, tipe, dan warna.",
                  ),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 18, child: Text("5.")),
                Expanded(child: Text("Notifikasi Peringatan Jarak Aman")),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 18, child: Text("6.")),
                Expanded(
                  child: Text(
                    "Memberikan peringatan jika ada kendaraan lain dalam radius tertentu untuk mendukung keselamatan berkendara.",
                  ),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 18, child: Text("7.")),
                Expanded(child: Text("Antarmuka Ramah Pengguna")),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 18, child: Text("8.")),
                Expanded(
                  child: Text(
                    "Tampilan aplikasi sederhana, intuitif, dan mudah digunakan oleh semua kalangan.",
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              "Aplikasi ini membantu pengemudi memantau kondisi posisi kendaraan lain di sekitar secara praktis, sekaligus meningkatkan keamanan dan kenyamanan berkendara.",
            ),
          ],
        ),
      ),
    );
  }
}
