import 'cart_item.dart';

class Order {
  final List<CartItem> items;
  final double total;
  final String paymentMethod;
  final DateTime date;
  String status;

  Order({
    required this.items,
    required this.total,
    required this.paymentMethod,
    required this.date,
    this.status = 'En preparación',
  });
}