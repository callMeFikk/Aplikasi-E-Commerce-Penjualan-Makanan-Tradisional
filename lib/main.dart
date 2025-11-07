import 'package:app_ecomerce/services/auth_login.dart';
import 'package:app_ecomerce/services/auth_register.dart';
import 'package:flutter/material.dart';
import 'screen/splash_screen.dart';
import 'screen/home_screen.dart'; // pastikan file ini ada

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce Makanan',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.red),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/login': (context) => const AuthLogin(),
        '/register': (context) => const AuthRegister(),
      },
    );
  }
}
