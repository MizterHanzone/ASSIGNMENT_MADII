import 'package:get/get.dart';
import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';

class OrderController extends GetxController {
  // List of orders
  var orders = <Map<String, dynamic>>[].obs;

  // Add new order
  void addOrder({
    required String id,
    required double total,
    required String status,
    required DateTime date,
    required List<ProductModelWithQuantity> cartItems, // new
  }) {
    orders.insert(0, {
      "id": id,
      "total": total,
      "status": status,
      "date": date.toString().split(' ')[0],
      "cartItems": cartItems.map((e) => {
        "id": e.product.id,
        "name": e.product.name,
        "price": e.product.price,
        "photo": e.product.photo,
        "quantity": e.quantity,
      }).toList(),
    });
  }


  void clearOrders() {
    orders.clear();
  }
}
