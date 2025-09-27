import 'package:flutter/material.dart';
import 'package:grocery_demo/View/LogIn_SignUp/LogIn/Login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:grocery_demo/View/Cart/Cart.dart';
import 'package:grocery_demo/View/Home/Home.dart';
import 'package:grocery_demo/View/Menu/Menu.dart';
import 'package:grocery_demo/View/Profile_page/profile.dart';

class Bottom_Tab extends StatefulWidget {
  const Bottom_Tab({super.key});

  @override
  State<Bottom_Tab> createState() => _Bottom_TabState();
}

class _Bottom_TabState extends State<Bottom_Tab> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const Center(child: Home()),
    const Center(child: Menu()),
    const Center(child: Profile()),
    const Center(child: Profile()),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LogIn()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Cart(cartItems: [])),
          );
        },
        shape: const CircleBorder(),
        child: const Icon(Icons.shopping_basket, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Bottom_Icons(Icons.home_filled, "Home", 0),
              Bottom_Icons(Icons.menu_book_sharp, "Menu", 1),
              SizedBox(width: 40),
              Bottom_Icons(Icons.bookmark, "Save", 2),
              GestureDetector(
                onLongPress: _logout, // Long press to logout
                child: Bottom_Icons(Icons.person_outline, "Profile", 3),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget Bottom_Icons(IconData icon, String label, int index) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isSelected ? Colors.green : Colors.grey),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? Colors.green : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
