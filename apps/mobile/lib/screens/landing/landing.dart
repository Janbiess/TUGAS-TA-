import 'package:flutter/material.dart';
import 'package:vehicle_radar/components/button.dart';
import 'package:vehicle_radar/screens/about/about.dart';
import 'package:vehicle_radar/screens/login/login.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(20.0),
              child: Image.asset(
                'assets/images/logo.png',
                width: 100,
                height: 100,
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  ButtonSecondary(
                    label: "About traffix Toll",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AboutScreen(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  ButtonPrimary(
                    label: "Isi data kendaraan",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
