import 'package:flutter/material.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  final List<Map<String, dynamic>> categories = [
    {"name": "Vegetables", "icon": Icons.eco},
    {"name": "Meat And Fish", "icon": Icons.set_meal},
    {"name": "Fruits", "icon": Icons.eco},
    {"name": "Others", "icon": Icons.more_horiz},
  ];

  int selectedIndex = 0; // Track selected category

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3 items per row
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            final isSelected = index == selectedIndex;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: isSelected
                        ? Colors.green
                        : Colors.grey.shade200,
                    child: Icon(
                      category["icon"],
                      color: isSelected ? Colors.white : Colors.black54,
                      size: 25,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    category["name"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
