import 'package:flutter/material.dart';
import '../models/order.dart';

class OrderHistoryPage extends StatelessWidget {
  final List<Order> orders;

  const OrderHistoryPage({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📦 Mis pedidos')),
      body: orders.isEmpty
          ? const Center(child: Text('No hay pedidos aún'))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(
                      'Total: \$${order.total.toStringAsFixed(0)} COP',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Método: ${order.paymentMethod}\nEstado: ${order.status}',
                    ),
                    trailing: Text(
                      '${order.date.day}/${order.date.month}/${order.date.year}',
                    ),
                  ),
                );
              },
            ),
    );
  }
}