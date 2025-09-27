import 'package:flutter/material.dart';
import 'package:grocery_demo/View/Profile_page/profile.dart';

class All_Order extends StatefulWidget {
  const All_Order({super.key});

  @override
  State<All_Order> createState() => _All_OrderState();
}

class _All_OrderState extends State<All_Order> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.green.shade100,
      body: SafeArea(
        child: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              // ---------- Header ----------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Profile(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.arrow_back_ios_sharp, size: 20),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          "My Orders",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // space to balance back button
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // ---------- Tabs ----------
              const TabBar(
                indicatorColor: Colors.green,
                labelColor: Colors.green,
                unselectedLabelColor: Colors.black54,
                labelStyle: TextStyle(fontWeight: FontWeight.bold),
                tabs: [
                  Tab(text: "All (58)"),
                  Tab(text: "Running (14)"),
                  Tab(text: "Previous (44)"),
                ],
              ),

              // ---------- Tab Views ----------
              Expanded(
                child: TabBarView(
                  children: [
                    ListView(
                      padding: const EdgeInsets.all(8),
                      children: const [
                        Order_TimeLine(
                          productImage: "https://picsum.photos/150",
                          productName: "Fruits",
                          orderDate: "2025-09-13",
                          currentStep: 2,
                        ),
                        Order_TimeLine(
                          productImage: "https://picsum.photos/150",
                          productName: "Vegetables",
                          orderDate: "2025-09-12",
                          currentStep: 3,
                        ),
                        Order_TimeLine(
                          productImage: "https://picsum.photos/150",
                          productName: "Spices",
                          orderDate: "2025-09-11",
                          currentStep: 1,
                        ),
                      ],
                    ),
                    const Center(child: Text("Running Orders content")),
                    const Center(child: Text("Previous Orders content")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Order_TimeLine extends StatelessWidget {
  final String productImage;
  final String productName;
  final String orderDate;
  final int currentStep;

  const Order_TimeLine({
    super.key,
    required this.productImage,
    required this.productName,
    required this.orderDate,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    const steps = ["Confirmed", "Processing", "Shipping", "Delivered"];
    const colors = [Colors.green, Colors.green, Colors.green, Colors.green];

    final inactiveDot = Colors.grey.shade400;
    final inactiveLine = Colors.grey.shade300;
    const double dotSize = 7;

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---- Product info ----
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    productImage,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Ordered on $orderDate",
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // ---- Timeline ----
            LayoutBuilder(
              builder: (context, constraints) {
                final totalWidth = constraints.maxWidth;
                // distance between centers of each dot
                final segmentWidth =
                    (totalWidth - dotSize) / (steps.length - 1);

                return Column(
                  children: [
                    Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        // grey base line: spans full width
                        Positioned(
                          top: dotSize / 2 - 1.5,
                          child: Container(
                            width: totalWidth,
                            height: 3,
                            color: inactiveLine,
                          ),
                        ),
                        // colored line: spans from start to current step
                        Positioned(
                          top: dotSize / 2 - 1.5,
                          child: Container(
                            width: segmentWidth * currentStep,
                            height: 3,
                            color: colors[currentStep],
                          ),
                        ),
                        // dots
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(steps.length, (i) {
                            final active = i <= currentStep;
                            return Container(
                              width: dotSize,
                              height: dotSize,
                              decoration: BoxDecoration(
                                color: active ? colors[i] : inactiveDot,
                                shape: BoxShape.circle,
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // labels under each dot
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(steps.length, (i) {
                        final active = i <= currentStep;
                        return Text(
                          steps[i],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: active
                                ? FontWeight.w600
                                : FontWeight.normal,
                            color: active ? colors[i] : Colors.black54,
                          ),
                        );
                      }),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
