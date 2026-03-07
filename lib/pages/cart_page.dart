import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../data/orders_data.dart';
import '../pages/order_status_page.dart';

class CartPage extends StatefulWidget {
  final List<CartItem> cartItems;

  const CartPage({super.key, required this.cartItems});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  double get total {
    return widget.cartItems.fold(
      0,
      (sum, item) => sum + item.totalPrice,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🛒 Carrito'),
      ),
      body: widget.cartItems.isEmpty
          ? const Center(child: Text('El carrito está vacío'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = widget.cartItems[index];

                      return ListTile(
                        title: Text(item.product.name),
                        subtitle: Text(
                          'COP \$${item.product.price.toStringAsFixed(0)} x ${item.quantity}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () {
                                setState(() {
                                  if (item.quantity > 1) {
                                    item.quantity--;
                                  } else {
                                    widget.cartItems.removeAt(index);
                                  }
                                });
                              },
                            ),
                            Text(item.quantity.toString()),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                setState(() {
                                  item.quantity++;
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Total: COP \$${total.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          _confirmOrder(context);
                        },
                        child: const Text('Confirmar pedido'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  void _confirmOrder(BuildContext context) {
  showModalBottomSheet(
    context: context,
    builder: (_) {
      String selectedPayment = 'Contra entrega';

      return StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Selecciona método de pago',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                RadioListTile(
                  title: const Text('Contra entrega'),
                  value: 'Contra entrega',
                  groupValue: selectedPayment,
                  onChanged: (value) {
                    setModalState(() {
                      selectedPayment = value!;
                    });
                  },
                ),
                RadioListTile(
                  title: const Text('Pago digital'),
                  value: 'Pago digital',
                  groupValue: selectedPayment,
                  onChanged: (value) {
                    setModalState(() {
                      selectedPayment = value!;
                    });
                  },
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    final order = Order(
                      items: List.from(widget.cartItems),
                      total: total,
                      paymentMethod: selectedPayment,
                      date: DateTime.now(),
                    );

                    orders.add(order);
                    widget.cartItems.clear();

                    Navigator.pop(context);

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OrderStatusPage(order: order),
                      ),
                    );
                  },
                  child: const Text('Confirmar pedido'),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
}
