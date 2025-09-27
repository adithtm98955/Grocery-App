import 'package:flutter/material.dart';
import 'package:grocery_demo/View/Profile_page/Address/Add_Address.dart';
import 'package:grocery_demo/View/Profile_page/profile.dart';

/// Simple data class to hold each address.
class AddressModel {
  final String houseName;
  final String city;
  final String pincode;
  final String phoneNumber;

  AddressModel({
    required this.houseName,
    required this.city,
    required this.pincode,
    required this.phoneNumber,
  });
}

class Address extends StatefulWidget {
  const Address({super.key});

  @override
  State<Address> createState() => _AddressState();
}

class _AddressState extends State<Address> {
  int _selectedIndex = 0;

  final List<AddressModel> _addresses = [
    AddressModel(
      houseName: "Maniyooth Meethal",
      city: "Vadakara",
      pincode: "673102",
      phoneNumber: "9895615988",
    ),
    AddressModel(
      houseName: "wqwww",
      city: "kjnjkhb",
      pincode: "5454545",
      phoneNumber: "7563172654726543",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            const SizedBox(height: 15),

            // Build the address list dynamically
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 80),
                itemCount: _addresses.length,
                itemBuilder: (context, i) {
                  final addr = _addresses[i];
                  return AddressList(
                    index: i,
                    selectedIndex: _selectedIndex,
                    onSelect: (i) => setState(() => _selectedIndex = i),
                    onDelete: () {
                      setState(() {
                        _addresses.removeAt(i);
                        // Adjust the selected index if needed
                        if (_addresses.isEmpty) {
                          _selectedIndex = 0;
                        } else if (_selectedIndex >= _addresses.length) {
                          _selectedIndex = _addresses.length - 1;
                        }
                      });
                    },
                    houseName: addr.houseName,
                    city: addr.city,
                    pincode: addr.pincode,
                    phoneNumber: addr.phoneNumber,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Add_Address()),
          );
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      height: 90,
      color: Colors.white,
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Profile()),
            ),
            icon: const Icon(Icons.arrow_back_ios_sharp, size: 19),
          ),
          const Expanded(
            child: Center(
              child: Text(
                "Offers",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}

class AddressList extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onDelete;
  final String houseName, city, pincode, phoneNumber;

  const AddressList({
    super.key,
    required this.index,
    required this.selectedIndex,
    required this.onSelect,
    required this.onDelete,
    required this.houseName,
    required this.city,
    required this.pincode,
    required this.phoneNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        child: Row(
          children: [
            Radio<int>(
              value: index,
              groupValue: selectedIndex,
              activeColor: Colors.green,
              onChanged: (_) => onSelect(index),
            ),
            const SizedBox(width: 25),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    houseName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(city),
                      const SizedBox(width: 10),
                      Text(pincode),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    phoneNumber,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  onPressed: () {
                    // Edit action
                  },
                  icon: const Icon(Icons.edit, size: 18),
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
