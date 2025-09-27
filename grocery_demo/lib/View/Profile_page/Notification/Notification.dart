import 'package:flutter/material.dart';
import 'package:grocery_demo/View/Profile_page/profile.dart';

class Notofication extends StatefulWidget {
  const Notofication({super.key});

  @override
  State<Notofication> createState() => _NotoficationState();
}

class _NotoficationState extends State<Notofication> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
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
                        "Notification",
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
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Notification_ItemList(
                        logo: "assets/images/popular_pack3.png",
                        title: "Offer",
                        content:
                            "dwjndjndscndsjcn"
                            "sdcscsdc",
                        date: "10-10-2025",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget Notification_ItemList({
    required logo,
    required title,
    required content,
    required date,
  }) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Center(
            child: CircleAvatar(
              backgroundColor: Colors.green,
              child: Image.asset(logo, height: 45),
              radius: 30,
            ),
          ),
          SizedBox(width: 30),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 5),
              Text(content),
              SizedBox(height: 5),
              Text(date),
            ],
          ),
        ],
      ),
    );
  }
}
