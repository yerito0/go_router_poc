import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenC3Generic extends StatelessWidget {
  const ScreenC3Generic({super.key});

  @override
  Widget build(BuildContext context) {
    // Extraer el parámetro flowId de la URL
    final flowId = GoRouterState.of(context).pathParameters['flowId'] ?? 'unknown';
    final currentLocation = GoRouterState.of(context).uri.toString();

    // Lógica visual según el flowId
    final isRedFlow = flowId == 'red';
    final isBlueFlow = flowId == 'blue';

    // Definir colores dinámicamente (un poco más intensos que C2)
    final backgroundColor = isRedFlow
        ? Colors.red.shade200
        : isBlueFlow
            ? Colors.blue.shade200
            : Colors.grey.shade200;

    final appBarColor = isRedFlow
        ? Colors.red.shade400
        : isBlueFlow
            ? Colors.blue.shade400
            : Colors.grey.shade400;

    final primaryColor = isRedFlow
        ? Colors.red.shade900
        : isBlueFlow
            ? Colors.blue.shade900
            : Colors.grey.shade900;

    final buttonColor = isRedFlow
        ? Colors.red.shade500
        : isBlueFlow
            ? Colors.blue.shade500
            : Colors.grey.shade500;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text('Screen C3 - Detalles $flowId'),
        backgroundColor: appBarColor,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isRedFlow ? Icons.favorite : isBlueFlow ? Icons.star : Icons.help,
              size: 80,
              color: primaryColor,
            ),
            const SizedBox(height: 20),
            Text(
              'PANTALLA C3 GENÉRICA',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Detalles del flujo: $flowId',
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

            // Información del contexto mantenido
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: backgroundColor.withValues(alpha:0.5),
                border: Border.all(color: primaryColor.withValues(alpha:0.3)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    'Contexto Aislado Mantenido:',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isRedFlow ? Icons.water_drop : Icons.waves,
                        color: primaryColor.withValues(alpha:0.7),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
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
                  const SizedBox(height: 8),
                  Text(
                    'Nivel 3 del flujo ${isRedFlow ? "Rojo" : isBlueFlow ? "Azul" : "Desconocido"}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: primaryColor.withValues(alpha:0.7),
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton.icon(
              onPressed: () => context.go('/favorites/$flowId/details/summary'),
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                minimumSize: const Size(200, 50),
              ),
              icon: const Icon(Icons.summarize),
              label: const Text('Ver Resumen Final'),
            ),
          ],
        ),
      ),
    );
  }
}