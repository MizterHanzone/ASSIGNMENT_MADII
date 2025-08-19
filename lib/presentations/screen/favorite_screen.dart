import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';
import 'package:my_grocery/data/controller/favorite_controller/favorite_controller.dart';
import 'package:my_grocery/route/app_route.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final favoriteController = Get.put(FavoriteController());
    final cartController = Get.put(StaticCartController());

    return Scaffold(
      backgroundColor: GColor.white,
      appBar: AppBar(
        backgroundColor: GColor.white,
        title: const Text("Favorites", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Obx(() {
        if (favoriteController.favoriteItems.isEmpty) {
          return const Center(
            child: Text("No favorite products yet"),
          );
        }

        return ListView.builder(
          itemCount: favoriteController.favoriteItems.length,
          itemBuilder: (context, index) {
            final favorite = favoriteController.favoriteItems[index];

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: GestureDetector(
                onTap: () {
                  // Navigate to Product Detail screen
                  Get.toNamed(AppRoutes.productDetail, arguments: favorite);
                },
                child: Container(
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: GColor.whiteGray,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        // Product image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: CachedNetworkImage(
                            imageUrl: favorite.photo,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 15),
                        // Product details
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                favorite.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 5),
                              Text("\$${favorite.price.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                      fontSize: 16, color: Colors.green)),
                            ],
                          ),
                        ),
                        // Add to cart button
                        GestureDetector(
                          onTap: () {
                            cartController.addToCart(favorite);
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: GColor.green,
                            ),
                            child: const Center(
                              child: Icon(Icons.add, color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Remove from favorites
                        GestureDetector(
                          onTap: () {
                            favoriteController.removeFromFavorites(favorite);
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.redAccent,
                            ),
                            child: const Center(
                              child: Icon(Icons.delete, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
