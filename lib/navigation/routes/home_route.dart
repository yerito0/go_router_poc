import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/home/home_screen.dart';

class HomeRoute extends GoRoute {
  HomeRoute({
    super.name,
    super.routes,
  }) : super(
          path: fullPath,
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'Home',
              child: const HomeScreen(),
            );
          },
        );

  static const fullPath = '/home';
  static String get route => fullPath;

  static Future<void> open(BuildContext context) async {
    return context.go(fullPath);
  }
}