// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:my_grocery/core/theme/color.dart';
// import 'package:my_grocery/data/controller/order_controller/order_controller.dart';
// import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';
// import 'package:my_grocery/data/model/order_model.dart';
//
// class OrderDetailScreen extends StatelessWidget {
//   const OrderDetailScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final orderController = Get.find<OrderController>();
//     final String orderId = Get.arguments; // Get order ID from previous screen
//
//     Find the order by ID
//
//     if (order == null) {
//       return Scaffold(
//         appBar: AppBar(
//           title: const Text("Order Detail"),
//           backgroundColor: GColor.white,
//           elevation: 1,
//         ),
//         body: const Center(child: Text("Order not found")),
//       );
//     }
//
//     final List<ProductModelWithQuantity> cartItems = order.cartItems;
//
//     return Scaffold(
//       backgroundColor: GColor.white,
//       appBar: AppBar(
//         title: const Text("Order Detail"),
//         backgroundColor: GColor.white,
//         elevation: 1,
//         leading: GestureDetector(
//           onTap: () => Get.back(),
//           child: const Icon(Icons.arrow_back, color: Colors.black),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "Order#: ${order.id}",
//               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               "Status: ${order.status}",
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: order.status == "Delivered"
//                     ? Colors.green
//                     : order.status == "Cancelled"
//                     ? Colors.red
//                     : Colors.orange,
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               "Date: ${order.date.toString().split(' ')[0]}",
//               style: TextStyle(color: Colors.grey[600]),
//             ),
//             const Divider(height: 30),
//
//             // List of products in the order
//             Expanded(
//               child: ListView.builder(
//                 itemCount: cartItems.length,
//                 itemBuilder: (context, index) {
//                   final item = cartItems[index];
//                   final product = item.product;
//
//                   return Container(
//                     margin: const EdgeInsets.symmetric(vertical: 6),
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: GColor.whiteGray,
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(color: GColor.grey200),
//                     ),
//                     child: Row(
//                       children: [
//                         CachedNetworkImage(
//                           imageUrl: product.photo,
//                           width: 70,
//                           height: 70,
//                           fit: BoxFit.cover,
//                           placeholder: (context, url) => Container(
//                             color: Colors.grey[300],
//                             child: const Icon(Icons.shopping_bag, size: 30),
//                           ),
//                           errorWidget: (context, url, error) => Container(
//                             color: Colors.grey[300],
//                             child: const Icon(Icons.error),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 product.name,
//                                 style: const TextStyle(
//                                     fontWeight: FontWeight.bold, fontSize: 16),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 "Quantity: ${item.quantity}",
//                                 style: const TextStyle(fontSize: 14),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 "Price: \$${(product.price * item.quantity).toStringAsFixed(2)}",
//                                 style: const TextStyle(
//                                     fontSize: 14, fontWeight: FontWeight.bold),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//
//             const Divider(height: 20),
//             Text(
//               "Total: \$${order.total.toStringAsFixed(2)}",
//               style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
