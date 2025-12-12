import 'package:flutter/material.dart';
import 'login_page.dart' show kPrimaryGreen; 

// Define the Red color used for the Cart button
const Color kActionRed = Color(0xFFE53935);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Current index for the Bottom Navigation Bar (Home is 0)
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    if (index == 0) {
      // Home (already here)
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, '/feature');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/settings');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Home',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const SizedBox(height: 20),

            // --- 1. Search Bar ---
            _buildSearchBar(),
            const SizedBox(height: 40),

            // --- 2. Product Card (Example Item) ---
            _buildProductCard(
              name: 'Bonsay',
              size: 'Small size',
              price: 'P10,000',
              imagePath: 'assets/images/bonsai_small.png', 
            ),
            const SizedBox(height: 20),

            // --- 3. Action Buttons (Buy & Cart) ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                _buildActionButton(
                  text: 'Buy',
                  color: kPrimaryGreen,
                  onPressed: () { /* Buy Logic */ },
                ),
                _buildActionButton(
                  text: 'Cart',
                  color: kActionRed,
                  onPressed: () {
                    Navigator.pushNamed(context, '/feature');
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),
            
            // --- 4. "Show more" Divider ---
            const Text(
              'Show more',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 20),

            // --- 5. Placeholder for More Content ---
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Center(
                child: Text('', style: TextStyle(color: Colors.white70)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
      // --- 6. Bottom Navigation Bar ---
      bottomNavigationBar: _buildBottomNavBar(_currentIndex, _onItemTapped),
    );
  }

  // Helper to build the Bottom Navigation Bar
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

  // Helper function to build the Search Bar
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      decoration: BoxDecoration(
        color: Colors.grey[300], 
        borderRadius: BorderRadius.circular(15),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: TextStyle(color: Colors.black54),
          prefixIcon: Icon(Icons.search, color: Colors.black54),
          border: InputBorder.none, 
          contentPadding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  // Helper function to build the Product Card
  Widget _buildProductCard({required String name, required String size, required String price, required String imagePath}) {
    return Container(
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              // REMOVED: color: Colors.white, 
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(imagePath), 
                fit: BoxFit.cover,
              ),
            ),
            // REMOVED: child: const Center(child: Text('Image', style: TextStyle(color: Colors.black54))),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                name,
                style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                size,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 15),
              Text(
                price,
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper function to build action buttons
  Widget _buildActionButton({required String text, required Color color, required VoidCallback onPressed}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: SizedBox(
          height: 50,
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
        ),
      ),
    );
  }
}