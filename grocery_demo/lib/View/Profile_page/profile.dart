import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:grocery_demo/View/LogIn_SignUp/LogIn/Login.dart';
import 'package:grocery_demo/View/Profile_page/Address/Address.dart';
import 'package:grocery_demo/View/Profile_page/All_Orders/all_order.dart';
import 'package:grocery_demo/View/Profile_page/Edit_Profile/Edit_Profile.dart';
import 'package:grocery_demo/View/Profile_page/Notification/Notification.dart';
import 'package:grocery_demo/View/Profile_page/Vouchers/Vouchers.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Column(
        children: [
          // Top Green Header with avatar
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 230,
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 60, 16, 40),
                decoration: const BoxDecoration(
                  color: Color(0xFF4CAF50),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      radius: 35,
                      backgroundImage: AssetImage('assets/images/profile.jpg'),
                    ),
                    const SizedBox(width: 18),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Unni',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'ID: 1540580',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Quick Action Card
              Positioned(
                left: 16,
                right: 16,
                bottom: -40,
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => All_Order(),
                              ),
                            );
                          },
                          child: QuickAction(
                            icon: Icons.shopping_bag,
                            label: 'All Order',
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Vouchers(),
                              ),
                            );
                          },
                          child: const QuickAction(
                            icon: Icons.card_giftcard,
                            label: 'Voucher',
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Address(),
                              ),
                            );
                          },
                          child: QuickAction(
                            icon: Icons.home,
                            label: 'Address',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 60),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Edit_Profile()),
                    );
                  },
                  child: _MenuItem(
                    icon: Icons.person_outline,
                    title: 'Edit Profile',
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Notofication()),
                    );
                  },
                  child: const _MenuItem(
                    icon: Icons.notifications_none,
                    title: 'Notification',
                  ),
                ),
                const _MenuItem(icon: Icons.payment, title: 'Payment'),
                const _MenuItem(
                  icon: Icons.settings_outlined,
                  title: 'Setting',
                ),
                // ✅ Logout menu item
                _MenuItem(
                  icon: Icons.logout,
                  title: 'Logout',
                  color: Colors.red,
                  onTap: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool('isLoggedIn', false); // clear login

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const LogIn()),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Quick Action widget
class QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  const QuickAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: const Color(0xFF4CAF50),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

// Menu Item widget
class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback? onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    this.color = Colors.black,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(
          icon,
          color: color == Colors.black ? Colors.green : color,
        ),
        title: Text(title, style: TextStyle(fontSize: 15, color: color)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
