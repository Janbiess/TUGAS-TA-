import 'package:flutter/material.dart';
import 'package:vehicle_radar/components/button.dart';
import 'package:vehicle_radar/components/themes.dart';
import 'package:vehicle_radar/screens/login/login.dart';

void showDetailVehicleBottomSheet(
  BuildContext context,
  Map<String, dynamic> data, {
  bool? isMe,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return Container(
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isMe != null ? 'Kendaraan Saya' : 'Detail Kendaraan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Nama'),
                  Text(
                    data['detail']?['nama'] ?? '-',
                    style: Themes.subtitleStyle,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Plat Nomor'),
                  Text(
                    data['detail']?['plat_nomor'] ?? '-',
                    style: Themes.subtitleStyle,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Jenis Kendaraan'),
                  Text(
                    data['detail']?['jenis_kendaraan'] ?? '-',
                    style: Themes.subtitleStyle,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Merk'),
                  Text(
                    data['detail']?['merk'] ?? '-',
                    style: Themes.subtitleStyle,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Tipe'),
                  Text(
                    data['detail']?['tipe'] ?? '-',
                    style: Themes.subtitleStyle,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Warna'),
                  Text(
                    data['detail']?['warna'] ?? '-',
                    style: Themes.subtitleStyle,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
            isMe != null
                ? ButtonPrimary(
                  label: "Keluar",
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                )
                : const SizedBox(),
            const SizedBox(height: 50),
          ],
        ),
      );
    },
  );
}
