import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/cart/cart_page.dart';
import 'pdp_route.dart';

class CartRoute extends GoRoute {
  CartRoute({
    super.name,
    super.routes,
  }) : super(
          path: '/cart',
          pageBuilder: (context, state) {
            return const MaterialPage(
              name: 'Cart',
              child: CartPage(),
            );
          },
        );

  static String get route => '/cart';

  static void open(BuildContext context) async {
     context.push('/cart');
  }
}