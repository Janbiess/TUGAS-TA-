import 'package:flutter/material.dart';
import 'package:vehicle_radar/components/button.dart';
import 'package:vehicle_radar/components/input_form.dart';
import 'package:vehicle_radar/components/snackbar.dart';
import 'package:vehicle_radar/components/themes.dart';
import 'package:vehicle_radar/screens/home/home.dart';
import 'package:vehicle_radar/screens/login/login_service.dart';
import 'package:vehicle_radar/services/api.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _platNomorController = TextEditingController();
  final TextEditingController _merkController = TextEditingController();
  final TextEditingController _tipeController = TextEditingController();
  final TextEditingController _warnaController = TextEditingController();

  bool isLoading = false;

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
            child: InputForm(textLabel: "Nama", controller: _nameController),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(
              textLabel: "Plat Nomor",
              placeholder: "cth: B 1234 AAA",
              controller: _platNomorController,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(
              textLabel: "Merk",
              placeholder: "cth: Toyota",
              controller: _merkController,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(
              textLabel: "Tipe",
              placeholder: "cth: Avanza",
              controller: _tipeController,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InputForm(
              textLabel: "Warna",
              placeholder: "cth: Merah",
              controller: _warnaController,
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ButtonPrimary(
              label: "Lanjutkan",
              loading: isLoading,
              onPressed: () {
                onLogin();
              },
            ),
          ),
        ],
      ),
    );
  }

  onLogin() async {
    final name = _nameController.text;
    final platNomor = _platNomorController.text;
    final merk = _merkController.text;
    final tipe = _tipeController.text;
    final warna = _warnaController.text;

    if (name.isEmpty ||
        platNomor.isEmpty ||
        merk.isEmpty ||
        tipe.isEmpty ||
        warna.isEmpty) {
      showSnackbar(context, "Semua field harus diisi");

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final result = await login(
        name: name,
        platNomor: platNomor,
        merk: merk,
        tipe: tipe,
        warna: warna,
      );
      await setAuthToStorage(result);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } catch (e) {
      if (!mounted) return;
      showSnackbar(context, e.toString());
    }

    setState(() {
      isLoading = false;
    });
  }
}
