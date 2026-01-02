import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenD3_Short extends StatelessWidget {
  const ScreenD3_Short({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade200,
      appBar: AppBar(
        title: const Text('D3 - Proceso Corto'),
        backgroundColor: Colors.green.shade400,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.rocket_launch,
              size: 80,
              color: Colors.green.shade800,
            ),
            const SizedBox(height: 20),
            Text(
              'PASO 3 (EXPRESS)',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade800,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Pantalla D3 (Rama Corta)',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade700,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: /profile/short_start/step3',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.green.shade600,
                  ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                border: Border.all(color: Colors.green.shade400),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: Colors.green.shade700,
                    size: 30,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Listo para finalizar directamente sin validaciones',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => context.go('/profile/short_start/step3/finish'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade500,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                minimumSize: const Size(200, 50),
              ),
              icon: const Icon(Icons.check),
              label: const Text('Finalizar Proceso'),
            ),
          ],
        ),
      ),
    );
  }
}