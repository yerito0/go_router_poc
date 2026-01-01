import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/favorites/screen_c3_generic.dart';

class FlowDetailsRoute extends GoRoute {
  FlowDetailsRoute({
    super.name,
    super.routes,
  }) : super(
          path: 'details',
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'FlowDetails',
              child: const ScreenC3_Generic(),
            );
          },
        );

  static String get route => 'details';

  static Future<void> open(BuildContext context, {required String flowId}) async {
    return context.go('/favorites/$flowId/details');
  }
}