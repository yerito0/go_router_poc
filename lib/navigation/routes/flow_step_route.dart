import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/favorites/screen_c2_generic.dart';

class FlowStepRoute extends GoRoute {
  FlowStepRoute({
    super.name,
    super.routes,
  }) : super(
          path: ':flowId',
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'FlowStep',
              child: const ScreenC2_Generic(),
            );
          },
        );

  static String get route => ':flowId';

  static Future<void> open(BuildContext context, {required String flowId}) async {
    return context.go('/favorites/$flowId');
  }
}