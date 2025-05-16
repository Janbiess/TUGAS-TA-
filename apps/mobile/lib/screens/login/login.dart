import 'package:flutter/material.dart';
import 'package:vehicle_radar/components/button.dart';
import 'package:vehicle_radar/components/input_form.dart';
import 'package:vehicle_radar/components/themes.dart';
import 'package:vehicle_radar/screens/home/home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text('Isi Data Kendaraan', style: Themes.titleStyle.copyWith()),
            Text(
              'Data ini akan ditampilkan pada peta.',
              style: Themes.baseTextStyle.copyWith(
                fontSize: 16,
                color: Themes.grayColor,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(textLabel: "Nama"),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(textLabel: "Jenis Kendaraan"),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(
              textLabel: "Plat Nomor",
              placeholder: "cth: B 1234 AAA",
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(textLabel: "Merk", placeholder: "cth: Toyota"),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(textLabel: "Tipe", placeholder: "cth: Avanza"),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(textLabel: "Warna", placeholder: "cth: Merah"),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ButtonPrimary(
              label: "Lanjutkan",
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
