import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../navigation/routes/home_route.dart';
import '../../navigation/routes/categories_route.dart';
import '../../navigation/routes/cart_route.dart';

class ScreenA4 extends StatelessWidget {
  final bool isFromCart;

  const ScreenA4({super.key, this.isFromCart = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade100,
      appBar: AppBar(
        title: const Text('Screen A4'),
        backgroundColor: Colors.purple.shade300,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'PDP - MÓDULO REUTILIZABLE',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.purple.shade800,
                    ),
              ),
              const SizedBox(height: 20),
              Builder(
                builder: (context) {
                  try {
                    final currentPath = GoRouterState.of(context).uri.path;
                    return Text(
                      'Ruta actual: $currentPath',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.purple.shade700,
                          ),
                    );
                  } catch (e) {
                    return Text(
                      'Ruta actual: No disponible',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.purple.shade700,
                          ),
                    );
                  }
                },
              ),
              const SizedBox(height: 20),
              Text(
                isFromCart
                  ? '🛒 NAVEGANDO DESDE CARRITO'
                  : '🔄 ESTE MÓDULO SE USA EN MÚLTIPLES FLUJOS',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isFromCart ? Colors.orange.shade600 : Colors.purple.shade600,
                    ),
              ),
              const SizedBox(height: 40),

              // BOTÓN 1: Pop normal hacia pantalla anterior
              ElevatedButton(
                onPressed: () => context.pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple.shade400,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
                child: const Text('🔙 Volver'),
              ),

              const SizedBox(height: 16),

              // BOTÓN 2: Ir a Categorías (solo si no viene desde carrito)
              if (!isFromCart) ...[
                ElevatedButton(
                  onPressed: () => CategoriesRoute.open(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple.shade500,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: const Text('🔄 Ir a Categorías'),
                ),
                const SizedBox(height: 16),
              ],

              // BOTÓN 3: Ir al Home (solo si no viene desde carrito)
              if (!isFromCart) ...[
                ElevatedButton(
                  onPressed: () => HomeRoute.open(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: const Text('🏠 Ir a Home'),
                ),
                const SizedBox(height: 16),
              ],

              // BOTÓN ESPECÍFICO: Volver al AppLayout (solo si viene desde carrito)
              if (isFromCart) ...[
                ElevatedButton(
                  onPressed: () {
                    // Usar popUntil para hacer pop hasta llegar al AppLayout (StatefulShellRoute)
                    // Esto debería conservar exactamente el estado donde estaba
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: const Text('🏠 Volver al AppLayout'),
                ),
                const SizedBox(height: 16),
              ],

              // BOTÓN ADICIONAL: Ir a Carrito si no viene desde carrito
              if (!isFromCart) ...[
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => CartRoute.open(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade400,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: const Text('🛒 Ir a Carrito'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}