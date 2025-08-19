import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/core/theme/icon.dart';
import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';
import 'package:my_grocery/data/model/category_with_product_model.dart';
import 'package:my_grocery/data/storage.dart';
import 'package:my_grocery/presentations/widget/home_widgets/product_cart.dart';
import 'package:my_grocery/presentations/widget/home_widgets/see_all.dart';
import 'package:my_grocery/route/app_route.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final cartController = Get.put(StaticCartController());

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: SizedBox(
          width: 60,
          height: 56,
          child: Center(
            child: Image.asset(
              scooter,
              width: width * 0.07,
              fit: BoxFit.contain,
            ),
          ),
        ),
        title: Text(
          "61 Hopper Street",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Image.asset(
              search,
              width: width * 0.07,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Carousel
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: CarouselSlider.builder(
                  itemCount: StaticData.carouselImages.length,
                  itemBuilder: (context, index, realIdx) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                        imageUrl: StaticData.carouselImages[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    );
                  },
                  options: CarouselOptions(
                    autoPlay: true,
                    viewportFraction: 0.8,
                    aspectRatio: 16 / 8,
                    enlargeCenterPage: true,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Categories
              SizedBox(
                height: height * 0.15,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: StaticData.categories.length,
                  itemBuilder: (context, index) {
                    final category = StaticData.categories[index];

                    return GestureDetector(
                      onTap: () {
                        final section = StaticData.categoryList.firstWhere(
                              (c) => c.categoryName == category.name,
                          orElse: () => CategoryWithProducts(categoryName: category.name, products: []),
                        );

                        Get.toNamed(AppRoutes.productFilter, arguments: section);
                      },
                      child: Column(
                        children: [
                          Container(
                            width: width * 0.2,
                            height: width * 0.2,
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: GColor.whiteGray,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: CachedNetworkImage(
                                imageUrl: category.photo,
                                width: width * 0.15,
                                height: width * 0.15,
                              ),
                            ),
                          ),
                          Text(category.name),
                        ],
                      ),
                    );
                  },
                ),
              ),
              // Products by Category
              Column(
                children: StaticData.categoryList.map((section) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SeeAllRow(title: section.categoryName),
                      SizedBox(
                        height: height * 0.32,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: section.products.length,
                          itemBuilder: (_, index) {
                            final product = section.products[index];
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
                                  Get.toNamed(AppRoutes.productDetail, arguments: product);
                                },
                                onAdd: () {
                                  cartController.addToCart(product);
                                },
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
