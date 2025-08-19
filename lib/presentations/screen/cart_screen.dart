import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/core/theme/icon.dart';
import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';
import 'package:my_grocery/route/app_route.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final cartController = Get.put(StaticCartController());

    return Scaffold(
      backgroundColor: GColor.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Cart", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Obx(() {

        if (cartController.cartItems.isEmpty) {
          return const Center(child: Text("Your cart is empty."));
        }

        return ListView.builder(
          itemCount: cartController.cartItems.length,
          itemBuilder: (context, index) {
            final item = cartController.cartItems[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: GColor.whiteGray,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        ),
                        color: GColor.grey200,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CachedNetworkImage(
                          imageUrl: item.product.photo,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    SizedBox(
                      width: width * 0.4,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.product.name,
                              maxLines: 2, overflow: TextOverflow.ellipsis),
                          Text("\$${item.product.price.toStringAsFixed(2)}"),
                          Text(
                              "Total: \$${(item.product.price * item.quantity).toStringAsFixed(2)}"),
                        ],
                      ),
                    ),
                    Container(
                      width: 100,
                      height: 30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: GColor.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () =>
                                cartController.decreaseQuantity(item.product.id),
                            child: Image.asset(minus, width: 12),
                          ),
                          const SizedBox(width: 10),
                          Text("${item.quantity}"),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () =>
                                cartController.increaseQuantity(item.product.id),
                            child: Image.asset(plus, width: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      bottomNavigationBar: Obx(() => Container(
          height: height * 0.08,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total: \$${cartController.total.toStringAsFixed(2)}",
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ),
              GestureDetector(
                onTap: () {
                  if (cartController.cartItems.isEmpty) {
                    Get.snackbar("Error", "Add product first!");
                    return;
                  }
                  Get.toNamed(AppRoutes.checkout);
                },
                child: Container(
                  width: width * 0.4,
                  height: height * 0.05,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: GColor.green),
                  child: const Center(
                      child: Text("Checkout",
                          style: TextStyle(color: Colors.white, fontSize: 16))),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
