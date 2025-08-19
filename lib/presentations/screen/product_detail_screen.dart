import 'package:badges/badges.dart' as badges;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/core/theme/icon.dart';
import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';
import 'package:my_grocery/data/controller/favorite_controller/favorite_controller.dart';
import 'package:my_grocery/data/model/product_model.dart';
import 'package:my_grocery/presentations/widget/home_widgets/product_cart.dart';
import 'package:my_grocery/presentations/widget/home_widgets/see_all.dart';
import 'package:my_grocery/data/storage.dart';
import 'package:my_grocery/route/app_route.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final ProductModel product = Get.arguments;
    final cartController = Get.put(StaticCartController());
    final favoriteController = Get.put(FavoriteController());

    // Get related products
    final String productCategory = StaticData.categoryList
        .firstWhere((c) => c.products.any((p) => p.id == product.id))
        .categoryName;

    final List<ProductModel> allProducts =
    StaticData.categoryList.expand((c) => c.products).toList();

    final List<ProductModel> relatedProducts = allProducts
        .where((p) =>
    StaticData.categoryList
        .firstWhere((c) => c.products.contains(p))
        .categoryName ==
        productCategory &&
        p.id != product.id)
        .take(5)
        .toList();

    return Scaffold(
      backgroundColor: GColor.white,
      appBar: AppBar(
        backgroundColor: GColor.white,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: SizedBox(
            width: 60,
            height: 56,
            child: Center(
              child: Image.asset(
                arrowLeft,
                width: width * 0.05,
              ),
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              favoriteController.toggleFavorite(product);
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Image.asset(
                heart,
                width: width * 0.06,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.cart);
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Obx(() {
                return badges.Badge(
                  position: badges.BadgePosition.topEnd(top: -5, end: -5),
                  badgeStyle: badges.BadgeStyle(
                    badgeColor: Colors.red,
                    shape: badges.BadgeShape.circle,
                    padding: const EdgeInsets.all(5),
                  ),
                  badgeContent: Text(
                    "${cartController.cartItems.length}",
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                  child: Image.asset(cart, width: width * 0.06),
                );
              }),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Product Image
            Container(
              width: width,
              height: height * 0.3,
              decoration: BoxDecoration(color: GColor.whiteGray),
              child: Center(
                child: SizedBox(
                  width: width * 0.5,
                  child: Hero(
                    tag: "product-${product.id}",
                    child: CachedNetworkImage(
                      imageUrl: product.photo,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  Text("\$${product.price} / ${product.uom}",
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green)),
                  const SizedBox(height: 20),
                  if (relatedProducts.isNotEmpty) ...[
                    const SeeAllRow(title: "Related Products"),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: height * 0.32,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: relatedProducts.length,
                        itemBuilder: (_, index) {
                          final related = relatedProducts[index];
                          return Padding(
                            padding: const EdgeInsets.all(5),
                            child: ProductCart(
                              imagePath: related.photo,
                              name: related.name,
                              price: "\$${related.price}",
                              rating: related.rating,
                              reviewCount: related.favoriteCount,
                              onTap: () {
                                Get.to(() => const ProductDetailScreen(),
                                    arguments: related);
                              },
                              onAdd: () {
                                cartController.addToCart(related);
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        width: width,
        height: height * 0.08,
        decoration: BoxDecoration(
          color: GColor.white,
          boxShadow: const [
            BoxShadow(
              color: GColor.whiteGray,
              offset: Offset(0, -1),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("\$${product.price}",
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green)),
            GestureDetector(
              onTap: () {
                cartController.addToCart(product);
              },
              child: Container(
                width: width * 0.4,
                height: height * 0.05,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: GColor.green),
                child: const Center(
                  child: Text(
                    "Add Cart",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

