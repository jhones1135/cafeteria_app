import 'package:flutter/material.dart';

void main() {
  runApp(const CafeteriaApp());
}

class CafeteriaApp extends StatelessWidget {
  const CafeteriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cafetería',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
        useMaterial3: true,
      ),
      home: MenuPage(),
    );
  }
}

/* -------------------- MODELO -------------------- */
class Cafe {
  final String nombre;
  final int precio;
  final String descripcion;

  Cafe(this.nombre, this.precio, this.descripcion);
}

/* -------------------- CARRITO GLOBAL -------------------- */
List<Cafe> carrito = [];

/* -------------------- MENÚ -------------------- */
class MenuPage extends StatelessWidget {
 MenuPage({super.key});

  final List<Cafe> cafes = [
    Cafe('Café Americano', 5000, 'Café negro fuerte ☕'),
    Cafe('Cappuccino', 6500, 'Con espuma cremosa 🥛'),
    Cafe('Latte', 7000, 'Suave y balanceado ☕🥛'),
    Cafe('Chocolate Caliente', 6000, 'Dulce y espeso 🍫'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('☕ Menú Cafetería'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CarritoPage()),
              );
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: cafes.length,
        itemBuilder: (context, index) {
          final cafe = cafes[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.local_cafe),
              title: Text(cafe.nombre),
              subtitle: Text('\$${cafe.precio}'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetalleCafePage(cafe: cafe),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/* -------------------- DETALLE -------------------- */
class DetalleCafePage extends StatelessWidget {
  final Cafe cafe;

  const DetalleCafePage({super.key, required this.cafe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(cafe.nombre),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.local_cafe, size: 80, color: Colors.brown),
            const SizedBox(height: 20),
            Text(
              cafe.nombre,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              cafe.descripcion,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Text(
              'Precio: \$${cafe.precio}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${cafe.nombre} agregado ☕'),
                        ),
                      );
                    },
                    child: const Text('Agregar al carrito'),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Volver al menú'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/* -------------------- CARRITO -------------------- */
class CarritoPage extends StatelessWidget {
  const CarritoPage({super.key});

  @override
  Widget build(BuildContext context) {
    int total = carrito.fold(0, (suma, cafe) => suma + cafe.precio);

    return Scaffold(
      appBar: AppBar(title: const Text('🛒 Carrito')),
      body: carrito.isEmpty
          ? const Center(child: Text('Carrito vacío 😢'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: carrito.length,
                    itemBuilder: (context, index) {
                      final cafe = carrito[index];
                      return ListTile(
                        title: Text(cafe.nombre),
                        subtitle: Text('\$${cafe.precio}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            carrito.removeAt(index);
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CarritoPage(),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Total: \$${total}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
    );
  }
}
