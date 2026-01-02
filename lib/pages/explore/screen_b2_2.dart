import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenB2P2 extends StatelessWidget {
  const ScreenB2P2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade100,
      appBar: AppBar(
        title: const Text('Camino Beta'),
        backgroundColor: Colors.orange.shade300,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.trending_down,
              size: 80,
              color: Colors.orange.shade700,
            ),
            const SizedBox(height: 20),
            Text(
              'CAMINO BETA',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade800,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: /b1/path2',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.orange.shade700,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Pantalla Intermedia B2_2',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.orange.shade600,
                  ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => context.go('/b1/path2/final'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade400,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                minimumSize: const Size(180, 50),
              ),
              icon: const Icon(Icons.check_circle),
              label: const Text('Finalizar'),
            ),
          ],
        ),
      ),
    );
  }
}