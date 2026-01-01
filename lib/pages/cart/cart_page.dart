import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../navigation/routes/pdp_route.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade100,
      appBar: AppBar(
        title: const Text('Carrito'),
        backgroundColor: Colors.orange.shade300,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Text(
                    'Tu Carrito de Compras',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange.shade800,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Builder(
                    builder: (context) {
                      try {
                        final currentPath = GoRouterState.of(context).uri.path;
                        return Text(
                          'Ruta actual: $currentPath',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.orange.shade700,
                              ),
                          textAlign: TextAlign.center,
                        );
                      } catch (e) {
                        return Text(
                          'Ruta actual: /cart',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.orange.shade700,
                              ),
                          textAlign: TextAlign.center,
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 30),

                  // Simulación de productos en el carrito
                  Card(
                    color: Colors.white,
                    child: ListTile(
                      leading: Container(
                        width: 50,
                        height: 50,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.image),
                      ),
                      title: const Text('Producto 1'),
                      subtitle: const Text('Precio: \$29.99'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {},
                          ),
                          const Text('2'),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    color: Colors.white,
                    child: ListTile(
                      leading: Container(
                        width: 50,
                        height: 50,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.image),
                      ),
                      title: const Text('Producto 2'),
                      subtitle: const Text('Precio: \$19.99'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {},
                          ),
                          const Text('1'),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Botón para navegar a PDP desde carrito
                  ElevatedButton(
                    onPressed: () => PdpRoute.open(context, sku: 'sample-product-123', usePush: true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange.shade500,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    ),
                    child: const Text('🛍️ Ver Detalles de Producto'),
                  ),
                ],
              ),
            ),

            // Botón de checkout en la parte inferior
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: ElevatedButton(
                onPressed: () {
                  // Simulación de checkout
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Funcionalidad de checkout no implementada')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Proceder al Pago - Total: \$79.97',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}