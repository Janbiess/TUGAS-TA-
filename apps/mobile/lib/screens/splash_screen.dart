import 'package:flutter/material.dart';
import 'package:vehicle_radar/screens/home/home.dart';
import 'package:vehicle_radar/screens/landing/landing.dart';
import 'package:vehicle_radar/services/api.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    check();
  }

  check() async {
    await Future.delayed(const Duration(seconds: 2));

    final auth = await getAuthFromStorage();
    if (!mounted) return;

    if (auth != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LandingScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
