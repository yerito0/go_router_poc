import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenD4 extends StatelessWidget {
  const ScreenD4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade100,
      appBar: AppBar(
        title: const Text('D4 - Validación'),
        backgroundColor: Colors.red.shade400,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.verified_user,
              size: 80,
              color: Colors.red.shade700,
            ),
            const SizedBox(height: 20),
            Text(
              'VALIDACIÓN DE SEGURIDAD',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade800,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Pantalla D4 (Solo Proceso Largo)',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade700,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: /profile/long_start/step3/validation',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.red.shade600,
                  ),
            ),
            const SizedBox(height: 30),

            // Información de la validación
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                border: Border.all(color: Colors.red.shade300, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.shield,
                    color: Colors.red.shade700,
                    size: 40,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'PASO EXCLUSIVO DEL PROCESO LARGO',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade800,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Esta pantalla solo existe en la ruta larga y representa una validación de seguridad adicional antes de finalizar.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.red.shade700,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'El proceso corto omite esta validación.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.red.shade600,
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton.icon(
              onPressed: () => context.go('/profile/long_start/step3/validation/finish'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade500,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                minimumSize: const Size(240, 60),
              ),
              icon: const Icon(Icons.check_circle, size: 24),
              label: const Text(
                'Validar y Terminar',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}