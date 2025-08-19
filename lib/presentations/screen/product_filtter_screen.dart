import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/core/theme/icon.dart';
import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';
import 'package:my_grocery/data/model/category_with_product_model.dart';
import 'package:my_grocery/data/model/product_model.dart';
import 'package:my_grocery/presentations/widget/home_widgets/product_cart.dart';
import 'package:my_grocery/presentations/widget/search_input.dart';
import 'package:my_grocery/route/app_route.dart';

class ProductFilterScreen extends StatefulWidget {
  final CategoryWithProducts category;
  const ProductFilterScreen({super.key, required this.category});

  @override
  State<ProductFilterScreen> createState() => _ProductFilterScreenState();
}

class _ProductFilterScreenState extends State<ProductFilterScreen> {
  late List<ProductModel> filteredProducts;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredProducts = widget.category.products; // ✅ start with all products
  }

  void searchProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredProducts = widget.category.products;
      } else {
        filteredProducts = widget.category.products
            .where((p) =>
            p.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    final cartController = Get.put(StaticCartController());

    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: GColor.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: SizedBox(
            width: 60,
            height: 56,
            child: Center(
              child: Image.asset(
                arrowLeft,
                width: width * 0.06,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        actions: [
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
        title: Text(widget.category.categoryName),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            const SizedBox(height: 10),
            SearchInput(
              controller: searchController,
              hintText: "Search your grocery",
              onChanged: searchProducts,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: filteredProducts.isEmpty ? const Center(child: Text("No products found")) : GridView.builder(
                itemCount: filteredProducts.length,
                padding: const EdgeInsets.only(bottom: 20),
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.70,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ProductCart(
                      imagePath: product.photo,
                      name: product.name,
                      price:
                      "\$${product.price.toStringAsFixed(2)}",
                      rating: product.rating,
                      reviewCount: product.favoriteCount,
                      onTap: () {
                        // Open product detail
                      },
                      onAdd: () {
                        cartController.addToCart(product);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
