import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/button.dart';
import 'package:my_grocery/route/app_route.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final cartController = Get.put(StaticCartController(), permanent: true);

  // Static user info
  String userName = "John Doe";
  String userPhone = "+855 123 456 789";

  // Static addresses
  List<Map<String, String>> addresses = [
    {
      "province": "Phnom Penh",
      "district": "Chamkarmon",
      "village": "Boeung Keng Kang I",
      "street": "Street 123"
    },
    {
      "province": "Siem Reap",
      "district": "Sangkat 1",
      "village": "Pub Street",
      "street": "Street 456"
    }
  ];

  int selectedAddressIndex = 0;

  bool validateCheckoutInfo() {
    if (userName.isEmpty || userPhone.isEmpty || addresses.isEmpty) {
      Get.snackbar(
        "Missing Information",
        "Please complete your profile and address before placing an order.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: GColor.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: const Text("Checkout", style: TextStyle(color: Colors.black)),
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Details",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Name
            _buildProfileTile(userName),
            const SizedBox(height: 10),

            // Phone
            _buildProfileTile(userPhone, isBottom: true),
            const SizedBox(height: 20),

            // Delivery Address
            const Text("Delivery Address",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              width: width,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: GColor.blackGray),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    const Icon(Icons.location_on),
                    const SizedBox(width: 10),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            "${addresses[selectedAddressIndex]['province']}, ${addresses[selectedAddressIndex]['district']}"),
                        Text(
                            "${addresses[selectedAddressIndex]['village']}, ${addresses[selectedAddressIndex]['street']}"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Order Summary
            Obx(() {
              final total = cartController.total;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Order Summary (${cartController.cartItems.length} items)",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: width,
                    decoration: BoxDecoration(
                      border: Border.all(width: 2, color: GColor.grey200),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          _buildFeeRow("Subtotal", total),
                          const Divider(),
                          _buildFeeRow("Total", total),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: GestureDetector(
          onTap: () {
            Get.toNamed(AppRoutes.confirmPayment);
          },
          child: Container(
            height: 50,
            width: width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: GColor.green,
            ),
            child: Center(
              child: Obx(() => Text(
                "Place Order (\$${cartController.total.toStringAsFixed(2)})",
                style: const TextStyle(color: Colors.white, fontSize: 16),
              )),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileTile(String text, {bool isBottom = false}) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(isBottom ? 0 : 12),
          topRight: Radius.circular(isBottom ? 0 : 12),
          bottomLeft: Radius.circular(isBottom ? 12 : 0),
          bottomRight: Radius.circular(isBottom ? 12 : 0),
        ),
        border: Border.all(color: Colors.grey),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            const Icon(Icons.person),
            const SizedBox(width: 10),
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
  }

  Widget _buildFeeRow(String title, double amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text("\$${amount.toStringAsFixed(2)}"),
        ],
      ),
    );
  }
}
