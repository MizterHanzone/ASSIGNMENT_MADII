import 'package:get/get.dart';
import 'package:my_grocery/data/model/product_model.dart';

class StaticCartController extends GetxController {
  var cartItems = <ProductModelWithQuantity>[].obs;

  void addToCart(ProductModel product) {
    final index = cartItems.indexWhere((p) => p.product.id == product.id);
    if (index == -1) {
      cartItems.add(ProductModelWithQuantity(product: product, quantity: 1));
    } else {
      cartItems[index].quantity += 1;
      cartItems.refresh();
    }
    Get.snackbar("Cart", "${product.name} added to cart");
  }

  void removeItem(int productId) {
    cartItems.removeWhere((p) => p.product.id == productId);
  }

  void increaseQuantity(int productId) {
    final index = cartItems.indexWhere((p) => p.product.id == productId);
    if (index != -1) {
      cartItems[index].quantity += 1;
      cartItems.refresh();
    }
  }

  void decreaseQuantity(int productId) {
    final index = cartItems.indexWhere((p) => p.product.id == productId);
    if (index != -1) {
      if (cartItems[index].quantity > 1) {
        cartItems[index].quantity -= 1;
      } else {
        removeItem(productId);
      }
      cartItems.refresh();
    }
  }

  double get total => cartItems.fold(
      0, (sum, item) => sum + (item.product.price * item.quantity));

  void clearCart() {
    cartItems.clear();
  }
}

class ProductModelWithQuantity {
  final ProductModel product;
  int quantity;

  ProductModelWithQuantity({required this.product, this.quantity = 1});
}