import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/home/screen_a4.dart';

class PdpRoute extends GoRoute {
  PdpRoute({
    super.name,
    super.routes,
  }) : super(
          path: 'pdp/:sku',
          pageBuilder: (context, state) {
            // Detectar si viene desde carrito basándose en el path
            final currentPath = state.uri.path;
            final isFromCart = currentPath.startsWith('/cart/');

            return MaterialPage(
              name: name ?? 'PDP',
              child: ScreenA4(isFromCart: isFromCart),
            );
          },
        );

  static String get route => 'pdp';

  static Future<void> open(BuildContext context, {required String sku}) async {
    final currentPath = GoRouterState.of(context).uri.path;
    return context.go('$currentPath/pdp/$sku');
  }

  // Método específico para navegar desde carrito
  static Future<void> openFromCart(BuildContext context, {required String sku}) async {
    return context.go('/cart/pdp/$sku');
  }

}