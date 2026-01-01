import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/home/screen_a3.dart';

class PlpRoute extends GoRoute {
  PlpRoute({
    super.name,
    super.routes,
  }) : super(
          path: 'plp/:categoryId',
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'PLP',
              child: const ScreenA3(),
            );
          },
        );

  static const fullPath = '/home/categories/plp';
  static String get route => 'plp/:categoryId';

  static Future<void> open(BuildContext context, {required String categoryId}) async {
    return context.go('/home/categories/plp/$categoryId');
  }
}