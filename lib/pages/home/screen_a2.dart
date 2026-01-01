import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../navigation/routes/plp_route.dart';

class ScreenA2 extends StatelessWidget {
  const ScreenA2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade100,
      appBar: AppBar(
        title: const Text('Screen A2'),
        backgroundColor: Colors.green.shade300,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'CATEGORÍAS',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade800,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: /home/categories',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.green.shade700,
                  ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => PlpRoute.open(context, categoryId: 'electronics'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade400,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: const Text('Ir a PLP (Electrónicos) →'),
            ),
          ],
        ),
      ),
    );
  }
}