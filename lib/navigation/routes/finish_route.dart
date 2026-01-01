import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/profile/screen_d5.dart';

class FinishRoute extends GoRoute {
  FinishRoute({
    super.name,
    super.routes,
  }) : super(
          path: 'finish',
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'Finish',
              child: const ScreenD5(),
            );
          },
        );

  static String get route => 'finish';

  static Future<void> openFromLongProcess(BuildContext context) async {
    return context.go('/profile/long_start/step3/validation/finish');
  }

  static Future<void> openFromShortProcess(BuildContext context) async {
    return context.go('/profile/short_start/step3/finish');
  }
}