import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenC2Generic extends StatelessWidget {
  const ScreenC2Generic({super.key});

  @override
  Widget build(BuildContext context) {
    // Extraer el parámetro flowId de la URL
    final flowId = GoRouterState.of(context).pathParameters['flowId'] ?? 'unknown';
    final currentLocation = GoRouterState.of(context).uri.toString();

    // Lógica visual según el flowId
    final isRedFlow = flowId == 'red';
    final isBlueFlow = flowId == 'blue';

    // Definir colores dinámicamente
    final backgroundColor = isRedFlow
        ? Colors.red.shade100
        : isBlueFlow
            ? Colors.blue.shade100
            : Colors.grey.shade100;

    final appBarColor = isRedFlow
        ? Colors.red.shade300
        : isBlueFlow
            ? Colors.blue.shade300
            : Colors.grey.shade300;

    final primaryColor = isRedFlow
        ? Colors.red.shade800
        : isBlueFlow
            ? Colors.blue.shade800
            : Colors.grey.shade800;

    final buttonColor = isRedFlow
        ? Colors.red.shade400
        : isBlueFlow
            ? Colors.blue.shade400
            : Colors.grey.shade400;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text('Screen C2 - Flujo $flowId'),
        backgroundColor: appBarColor,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isRedFlow ? Icons.water_drop : isBlueFlow ? Icons.waves : Icons.help,
              size: 80,
              color: primaryColor,
            ),
            const SizedBox(height: 20),
            Text(
              'PANTALLA C2 GENÉRICA',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Estás en el flujo: $flowId',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: primaryColor.withValues(alpha:0.8),
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: $currentLocation',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: primaryColor.withValues(alpha:0.7),
                  ),
            ),
            const SizedBox(height: 30),

            // Información del parámetro
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: backgroundColor.withValues(alpha:0.3),
                border: Border.all(color: primaryColor.withValues(alpha:0.3)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    'Path Parameter extraído:',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'flowId = "$flowId"',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontFamily: 'monospace',
                          color: primaryColor.withValues(alpha:0.8),
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton.icon(
              onPressed: () => context.go('/favorites/$flowId/details'),
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                minimumSize: const Size(180, 50),
              ),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Siguiente'),
            ),
          ],
        ),
      ),
    );
  }
}