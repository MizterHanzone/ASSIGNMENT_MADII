import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_grocery/core/theme/color.dart';
import 'package:my_grocery/data/controller/cart_controller/cart_controller.dart';
import 'package:my_grocery/data/controller/order_controller/order_controller.dart';
import 'package:my_grocery/presentations/widget/auth_widgets/button.dart';
import 'package:my_grocery/presentations/widget/confirm_payment_widgets/custom_key_number.dart';

class ConfirmPaymentScreen extends StatefulWidget {
  const ConfirmPaymentScreen({super.key});

  @override
  State<ConfirmPaymentScreen> createState() => _ConfirmPaymentScreenState();
}

class _ConfirmPaymentScreenState extends State<ConfirmPaymentScreen> {
  final cartController = Get.find<StaticCartController>();

  int? selectedMethodIndex;
  String activeField = 'card';
  String cardRaw = '';
  String expiryRaw = '';
  String cvvRaw = '';

  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  void onDigitPress(String digit) {
    setState(() {
      if (activeField == 'card' && cardRaw.length < 16) {
        cardRaw += digit;
        _cardNumberController.text = formatCardNumber(cardRaw);
      } else if (activeField == 'expiry' && expiryRaw.length < 4) {
        expiryRaw += digit;
        _expiryController.text = formatExpiry(expiryRaw);
      } else if (activeField == 'cvv' && cvvRaw.length < 3) {
        cvvRaw += digit;
        _cvvController.text = cvvRaw;
      }
    });
  }

  void onBackspace() {
    setState(() {
      if (activeField == 'card' && cardRaw.isNotEmpty) {
        cardRaw = cardRaw.substring(0, cardRaw.length - 1);
        _cardNumberController.text = formatCardNumber(cardRaw);
      } else if (activeField == 'expiry' && expiryRaw.isNotEmpty) {
        expiryRaw = expiryRaw.substring(0, expiryRaw.length - 1);
        _expiryController.text = formatExpiry(expiryRaw);
      } else if (activeField == 'cvv' && cvvRaw.isNotEmpty) {
        cvvRaw = cvvRaw.substring(0, cvvRaw.length - 1);
        _cvvController.text = cvvRaw;
      }
    });
  }

  String formatCardNumber(String input) {
    final digits = input.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      buffer.write(digits[i]);
      if ((i + 1) % 4 == 0 && i + 1 != digits.length) buffer.write(' ');
    }
    return buffer.toString();
  }

  String formatExpiry(String input) {
    if (input.length <= 2) return input;
    return '${input.substring(0, 2)}/${input.substring(2)}';
  }

  TextEditingController getActiveController() {
    switch (activeField) {
      case 'expiry':
        return _expiryController;
      case 'cvv':
        return _cvvController;
      default:
        return _cardNumberController;
    }
  }

  // void handleConfirm() {
  //   // Clear cart
  //   cartController.clearCart();
  //
  //   // Show snack bar first
  //   Get.snackbar(
  //     "Success",
  //     "Payment successful!",
  //     backgroundColor: Colors.green,
  //     colorText: Colors.white,
  //     duration: const Duration(seconds: 2), // show for 2 seconds
  //   );
  //
  //   // Navigate back to home after delay
  //   Future.delayed(const Duration(seconds: 2), () {
  //     Get.offAllNamed('/navigate'); // replace '/home' with your home route
  //   });
  // }

  void handleConfirm() {
    final orderController = Get.put(OrderController());

    if (cartController.cartItems.isEmpty) {
      Get.snackbar("Error", "Your cart is empty");
      return;
    }

    // Generate unique order ID
    final orderId = DateTime.now().millisecondsSinceEpoch.toString();

    // Add order to history
    // orderController.addOrder(
    //   id: orderId,
    //   total: cartController.total,
    //   status: "Pending",
    //   date: DateTime.now(),
    //   cartItems: cartController.cartItems.toList(),
    // );
    orderController.addOrder(
      id: orderId,
      total: cartController.total,
      status: "Pending",
      date: DateTime.now(),
      cartItems: cartController.cartItems.toList(), // correct type
    );

    // Clear cart
    cartController.clearCart();

    // Show snack bar
    Get.snackbar(
      "Success",
      "Payment successful!",
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );

    // Navigate to order history after delay
    Future.delayed(const Duration(seconds: 2), () {
      Get.offAllNamed('/navigate');
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GColor.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: const Text("Confirm Payment", style: TextStyle(color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Payment methods (static)
            ...['Cash', 'Card'].asMap().entries.map((entry) {
              int idx = entry.key;
              String method = entry.value;
              return InkWell(
                onTap: () => setState(() => selectedMethodIndex = idx),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: selectedMethodIndex == idx ? GColor.green.withOpacity(0.15) : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: selectedMethodIndex == idx ? GColor.green : GColor.grey200,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(method),
                      selectedMethodIndex == idx
                          ? const Icon(Icons.check_circle, color: GColor.green)
                          : const Icon(Icons.radio_button_off, color: GColor.grey400),
                    ],
                  ),
                ),
              );
            }),

            if (selectedMethodIndex == 1) ...[
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text("Card Number"),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1, color: GColor.grey200),
                  ),
                  child: TextField(
                    controller: _cardNumberController,
                    readOnly: true,
                    onTap: () => setState(() => activeField = 'card'),
                    decoration: const InputDecoration(border: InputBorder.none),
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 60,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(width: 1, color: GColor.grey200),
                        ),
                        child: TextField(
                          controller: _expiryController,
                          readOnly: true,
                          onTap: () => setState(() => activeField = 'expiry'),
                          decoration: const InputDecoration(border: InputBorder.none),
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 60,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(width: 1, color: GColor.grey200),
                        ),
                        child: TextField(
                          controller: _cvvController,
                          readOnly: true,
                          obscureText: true,
                          onTap: () => setState(() => activeField = 'cvv'),
                          decoration: const InputDecoration(border: InputBorder.none),
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomButton(
                text: "Confirm Pay (\$${cartController.total.toStringAsFixed(2)})",
                onPressed: handleConfirm,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: selectedMethodIndex == 1 ? SizedBox(
        height: 320,
        child: CustomKeyNumber(
          controller: getActiveController(),
          onDigitPressed: onDigitPress,
          onBackspace: onBackspace,
        ),
      )
          : const SizedBox.shrink(),
    );
  }
}
