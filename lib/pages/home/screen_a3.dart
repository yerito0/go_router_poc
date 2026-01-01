import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../navigation/routes/pdp_route.dart';

class ScreenA3 extends StatelessWidget {
  const ScreenA3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade100,
      appBar: AppBar(
        title: const Text('Screen A3'),
        backgroundColor: Colors.orange.shade300,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'PLP - LISTA DE PRODUCTOS',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade800,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ruta: /home/categories/plp/electronics',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.orange.shade700,
                  ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => PdpRoute.open(context, sku: 'PHONE123'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade400,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: const Text('Ir a PDP (Teléfono) →'),
            ),
          ],
        ),
      ),
    );
  }
}