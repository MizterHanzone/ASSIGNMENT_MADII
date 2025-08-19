import 'package:get/get.dart';
import 'package:my_grocery/data/model/product_model.dart';

class FavoriteController extends GetxController {
  // Reactive list of favorite products
  var favoriteItems = <ProductModel>[].obs;

  // Add product to favorites
  void addToFavorites(ProductModel product) {
    if (!favoriteItems.contains(product)) {
      favoriteItems.add(product);
      Get.snackbar("Favorite", "${product.name} added to favorites");
    }
  }

  // Remove product from favorites
  void removeFromFavorites(ProductModel product) {
    favoriteItems.remove(product);
    Get.snackbar("Favorite", "${product.name} removed from favorites");
  }

  // Toggle favorite status
  void toggleFavorite(ProductModel product) {
    if (favoriteItems.contains(product)) {
      removeFromFavorites(product);
    } else {
      addToFavorites(product);
    }
  }

  // Check if product is favorite
  bool isFavorite(ProductModel product) {
    return favoriteItems.contains(product);
  }
}
