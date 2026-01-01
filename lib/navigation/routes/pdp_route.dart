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

  static Future<void> open(BuildContext context, {required String sku, bool usePush = false}) async {
    if (usePush) {
      final currentPath = GoRouterState.of(context).uri.path;
       context.push('$currentPath/pdp/$sku');
    } else {
      final currentPath = GoRouterState.of(context).uri.path;
      context.go('$currentPath/pdp/$sku');
    }
  }

}