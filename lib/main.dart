import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'screens/home_page.dart';
import 'screens/profile_page.dart';
import 'screens/cart_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GreenShop App',
      theme: ThemeData(
        primarySwatch: Colors.green, 
        scaffoldBackgroundColor: Colors.white,
      ),
      // Define the named routes
      initialRoute: '/', 
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/settings': (context) => const SettingsPage(), // Route to ProfilePage
        '/feature': (context) => const FeaturePage(),  // Route to CartPage
      },
    );
  }
}