import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenD3_Long extends StatelessWidget {
  const ScreenD3_Long({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade200,
      appBar: AppBar(
        title: const Text('D3 - Proceso Largo'),
        backgroundColor: Colors.orange.shade400,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.build,
              size: 80,
              color: Colors.orange.shade800,
            ),
            const SizedBox(height: 20),
            Text(
              'PASO 3 (LARGO)',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade800,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Pantalla D3 (Rama Larga)',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade700,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: /profile/long_start/step3',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.orange.shade600,
                  ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                border: Border.all(color: Colors.orange.shade400),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.warning,
                    color: Colors.orange.shade700,
                    size: 30,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Siguiente paso: Validación de seguridad requerida',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.orange.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => context.go('/profile/long_start/step3/validation'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade500,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                minimumSize: const Size(200, 50),
              ),
              icon: const Icon(Icons.security),
              label: const Text('Ir a Validación'),
            ),
          ],
        ),
      ),
    );
  }
}