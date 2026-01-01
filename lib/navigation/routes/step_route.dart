import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/profile/screen_d3_long.dart';
import '../../pages/profile/screen_d3_short.dart';

class StepRoute extends GoRoute {
  final bool isLongProcess;

  StepRoute({
    required this.isLongProcess,
    super.name,
    super.routes,
  }) : super(
          path: 'step3',
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? (isLongProcess ? 'StepLong' : 'StepShort'),
              child: isLongProcess ? const ScreenD3_Long() : const ScreenD3_Short(),
            );
          },
        );

  static String get route => 'step3';

  static Future<void> openLong(BuildContext context) async {
    return context.go('/profile/long_start/step3');
  }

  static Future<void> openShort(BuildContext context) async {
    return context.go('/profile/short_start/step3');
  }
}