import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  final List<CartItem> cartItems;

  const ProductDetailPage({
    super.key,
    required this.product,
    required this.cartItems,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(product.description),
            const SizedBox(height: 10),
            Text(
  '\$ ${product.price.toStringAsFixed(0)} COP',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.green,
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                final index = cartItems.indexWhere(
                  (item) => item.product.id == product.id,
                );

                if (index >= 0) {
                  cartItems[index].quantity++;
                } else {
                  cartItems.add(CartItem(product: product));
                }

                Navigator.pop(context);
              },
              child: const Text('Agregar al carrito'),
            ),
          ],
        ),
      ),
    );
  }
}