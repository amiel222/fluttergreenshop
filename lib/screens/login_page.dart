import 'package:flutter/material.dart';

// --- Color Constants based on the design ---
const Color kBackgroundColor = Color(0xFF333333);
const Color kPrimaryGreen = Color(0xFF4CAF50);
const Color kTextFieldFill = Color(0xFFE0E0E0);
const Color kLabelTextColor = Colors.white;

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: kBackgroundColor,
        body: CustomScrollView(
          slivers: <Widget>[
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // --- 1. Logo Section (Image + Text) ---
                    Image.asset(
                      'assets/images/grass_logo.png', // Ensure this asset is available
                      height: 120, 
                      fit: BoxFit.contain,
                    ),
                    const Text(
                      'GreenShop',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: kPrimaryGreen,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 80), 

                    // --- 2. Email Field ---
                    const Text(
                      'Email',
                      style: TextStyle(color: kLabelTextColor, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    _buildTextField(hintText: ''),
                    const SizedBox(height: 20),

                    // --- 3. Password Field ---
                    const Text(
                      'Password',
                      style: TextStyle(color: kLabelTextColor, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    _buildTextField(hintText: '', isPassword: true),
                    const SizedBox(height: 40),

                    // --- 4. Login Button ---
                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/home');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryGreen,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper function to build the TextFields
  Widget _buildTextField({required String hintText, bool isPassword = false}) {
    return Container(
      decoration: BoxDecoration(
        color: kTextFieldFill,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        obscureText: isPassword,
        style: const TextStyle(color: Colors.black),
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
          hintText: '',
          border: InputBorder.none,
        ),
      ),
    );
  }
}