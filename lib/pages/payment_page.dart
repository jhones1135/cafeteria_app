import 'package:flutter/material.dart';
import 'order_status_page.dart';

class PaymentPage extends StatefulWidget {
  final double total;

  const PaymentPage({super.key, required this.total});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String selectedMethod = 'Efectivo';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Método de pago'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selecciona cómo deseas pagar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            RadioListTile(
              title: const Text('Efectivo'),
              value: 'Efectivo',
              groupValue: selectedMethod,
              onChanged: (value) {
                setState(() => selectedMethod = value!);
              },
            ),
            RadioListTile(
              title: const Text('Tarjeta'),
              value: 'Tarjeta',
              groupValue: selectedMethod,
              onChanged: (value) {
                setState(() => selectedMethod = value!);
              },
            ),
            RadioListTile(
              title: const Text('Transferencia'),
              value: 'Transferencia',
              groupValue: selectedMethod,
              onChanged: (value) {
                setState(() => selectedMethod = value!);
              },
            ),

            const Spacer(),

            Text(
              'Total a pagar: \$${widget.total.toStringAsFixed(0)} COP',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderStatusPage(total: widget.total),
                    ),
                  );
                },
                child: const Text('Confirmar pago'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}