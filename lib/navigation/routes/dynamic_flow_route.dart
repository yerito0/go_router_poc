import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/favorites/favorites_page.dart';

class DynamicFlowRoute extends GoRoute {
  DynamicFlowRoute({
    super.name,
    super.routes,
  }) : super(
          path: fullPath,
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'Favorites',
              child: const FavoritesPage(),
            );
          },
        );

  static const fullPath = '/favorites';
  static String get route => fullPath;

  static Future<void> open(BuildContext context) async {
    return context.go(fullPath);
  }
}