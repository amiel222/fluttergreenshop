import 'package:flutter/material.dart';
import 'login_page.dart' show kPrimaryGreen;
import 'home_page.dart' show kActionRed;

// Define the dark grey color used for the Settings/About buttons
const Color kDarkButtonColor = Color(0xFF424242);

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Current index for the Bottom Navigation Bar (Account is 2)
  int _currentIndex = 2;

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/home');
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, '/feature');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // --- 1. Profile Icon ---
            const Icon(
              Icons.person,
              size: 100,
              color: Colors.black,
            ),
            const SizedBox(height: 10),

            // --- 2. User Name ---
            const Text(
              'Amiel Manguera',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 60),

            // --- 3. Settings Button (Dark Grey) ---
            _buildProfileButton(
              text: 'Settings',
              color: kDarkButtonColor,
              onPressed: () { /* Settings Logic */ },
            ),
            const SizedBox(height: 20),

            // --- 4. About Button (Dark Grey) ---
            _buildProfileButton(
              text: 'About',
              color: kDarkButtonColor,
              onPressed: () { /* About Logic */ },
            ),
            const SizedBox(height: 20),

            // --- 5. Logout Button (Red) ---
            _buildProfileButton(
              text: 'Logout',
              color: kActionRed,
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
              },
            ),
          ],
        ),
      ),
      // --- 6. Bottom Navigation Bar ---
      bottomNavigationBar: _buildBottomNavBar(_currentIndex, _onItemTapped),
    );
  }

  // Helper function to build the action buttons
  Widget _buildProfileButton({required String text, required Color color, required VoidCallback onPressed}) {
    return SizedBox(
      height: 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Helper function to build the Bottom Navigation Bar
  Widget _buildBottomNavBar(int currentIndex, Function(int) onTap) {
    return BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        backgroundColor: Colors.grey[200],
        selectedItemColor: kPrimaryGreen,
        unselectedItemColor: Colors.black54,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Account'),
        ],
      );
  }
}