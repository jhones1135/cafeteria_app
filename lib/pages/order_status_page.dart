import 'package:flutter/material.dart';
import '../models/order.dart';

class OrderStatusPage extends StatelessWidget {
  final Order order;

  const OrderStatusPage({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📦 Seguimiento del pedido'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '¡Pedido confirmado!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Total: COP \$${order.total.toStringAsFixed(0)}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              'Método de pago: ${order.paymentMethod}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              'Estado: ${order.status}',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.orange,
              ),
            ),
          ],
        ),
      ),
    );
  }
}