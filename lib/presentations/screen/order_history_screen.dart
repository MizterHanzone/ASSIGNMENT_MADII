import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/data/controller/order_controller/order_controller.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderController = Get.find<OrderController>();
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: GColor.white,
      appBar: AppBar(
        backgroundColor: GColor.white,
        elevation: 0,
        title: const Text(
          "Order History",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SizedBox(
            width: 60,
            height: 56,
            child: Center(
              child: Icon(Icons.arrow_back, size: width * 0.05),
            ),
          ),
        ),
      ),
      body: Obx(() {
        if (orderController.orders.isEmpty) {
          return const Center(child: Text("No orders yet"));
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          itemCount: orderController.orders.length,
          itemBuilder: (context, index) {
            final order = orderController.orders[index];

            return GestureDetector(
              onTap: () {
                // Navigate to order detail if you have a route
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: GColor.whiteGray,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: GColor.grey200, width: 1),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Order#: ${order['id']}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            order['date'],
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            order['status'],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: order['status'] == "Delivered"
                                  ? Colors.green
                                  : order['status'] == "Cancelled"
                                  ? Colors.red
                                  : Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Optional: placeholder for product image
                    CachedNetworkImage(
                      imageUrl: order['cartItems'] != null && order['cartItems'].isNotEmpty
                          ? order['cartItems'][0]['photo']
                          : "", // fallback
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.shopping_bag, size: 30),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.error),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
