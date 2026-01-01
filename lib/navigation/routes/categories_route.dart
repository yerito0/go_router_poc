import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/home/screen_a2.dart';

class CategoriesRoute extends GoRoute {
  CategoriesRoute({
    super.name,
    super.routes,
  }) : super(
          path: 'categories',
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'Categories',
              child: const ScreenA2(),
            );
          },
        );

  static const fullPath = '/home/categories';
  static String get route => 'categories';

  static Future<void> open(BuildContext context) async {
    return context.go(fullPath);
  }
}