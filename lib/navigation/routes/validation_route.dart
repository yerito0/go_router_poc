import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/profile/screen_d4.dart';

class ValidationRoute extends GoRoute {
  ValidationRoute({
    super.name,
    super.routes,
  }) : super(
          path: 'validation',
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'Validation',
              child: const ScreenD4(),
            );
          },
        );

  static String get route => 'validation';

  static Future<void> open(BuildContext context) async {
    return context.go('/profile/long_start/step3/validation');
  }
}