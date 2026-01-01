import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../navigation/routes/pdp_route.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(
        title: const Text('Screen B1 - Bifurcación'),
        backgroundColor: Colors.indigo.shade300,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'EXPLORE - BÚSQUEDA',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo.shade800,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: /explore',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.indigo.shade700,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              '🔄 Acceso directo al PDP reutilizable',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo.shade600,
                  ),
            ),
            const SizedBox(height: 40),

            // Botón directo al PDP reutilizable
            ElevatedButton.icon(
              onPressed: () => PdpRoute.open(context, sku: 'SEARCH123'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple.shade400,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                minimumSize: const Size(250, 50),
              ),
              icon: const Icon(Icons.shopping_bag),
              label: const Text('Ir a PDP desde Explore →'),
            ),

            const SizedBox(height: 20),

            Text(
              '(Demuestra reutilización de módulo PDP)',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.indigo.shade600,
                    fontStyle: FontStyle.italic,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
