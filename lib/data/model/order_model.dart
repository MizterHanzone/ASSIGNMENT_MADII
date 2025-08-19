class OrderResponse {
  final bool success;
  final String? message;
  final String orderId;
  final double totalAmount;
  final String paymentMethod;

  OrderResponse({
    required this.success,
    this.message,
    required this.orderId,
    required this.totalAmount,
    required this.paymentMethod,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) => OrderResponse(
    success: json['success'],
    message: json['message'],
    orderId: json['order_id'],
    totalAmount: (json['total_amount'] as num).toDouble(),
    paymentMethod: json['payment_method'],
  );
}
