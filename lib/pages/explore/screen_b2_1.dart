import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenB2_1 extends StatelessWidget {
  const ScreenB2_1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade100,
      appBar: AppBar(
        title: const Text('Camino Alpha'),
        backgroundColor: Colors.indigo.shade300,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.trending_up,
              size: 80,
              color: Colors.indigo.shade700,
            ),
            const SizedBox(height: 20),
            Text(
              'CAMINO ALPHA',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo.shade800,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: /b1/path1',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.indigo.shade700,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Pantalla Intermedia B2_1',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.indigo.shade600,
                  ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => context.go('/b1/path1/final'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo.shade400,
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