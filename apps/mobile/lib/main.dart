import 'package:flutter/material.dart';
import 'package:vehicle_radar/components/themes.dart';
import 'package:vehicle_radar/screens/login/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: Themes.textTheme,
      ),
      home: const LoginScreen(),
      // home: const HomeScreen(),
    );
  }
}
