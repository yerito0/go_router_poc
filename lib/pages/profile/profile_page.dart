import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: const Text('Screen D1 - Navegación Asimétrica'),
        backgroundColor: Colors.purple.shade300,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'PANTALLA D1',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade800,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: /profile',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.purple.shade700,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Navegación Asimétrica',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade600,
                  ),
            ),
            const SizedBox(height: 40),

            // Botón Proceso Largo
            ElevatedButton.icon(
              onPressed: () => context.go('/profile/long_start'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade400,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                minimumSize: const Size(280, 60),
              ),
              icon: const Icon(Icons.security, size: 28),
              label: const Text(
                'Iniciar Proceso Largo\n(con Validación)',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 25),

            // Botón Proceso Corto
            ElevatedButton.icon(
              onPressed: () => context.go('/profile/short_start'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade400,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                minimumSize: const Size(280, 60),
              ),
              icon: const Icon(Icons.flash_on, size: 28),
              label: const Text(
                'Iniciar Proceso Corto\n(Express)',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              'Ambos procesos llegan al mismo destino\npero con diferente profundidad',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.purple.shade600,
                    fontStyle: FontStyle.italic,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
