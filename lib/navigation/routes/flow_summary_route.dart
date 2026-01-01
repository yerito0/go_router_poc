import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/favorites/screen_c4.dart';

class FlowSummaryRoute extends GoRoute {
  FlowSummaryRoute({
    super.name,
    super.routes,
  }) : super(
          path: 'summary',
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'FlowSummary',
              child: const ScreenC4(),
            );
          },
        );

  static String get route => 'summary';

  static Future<void> open(BuildContext context, {required String flowId}) async {
    return context.go('/favorites/$flowId/details/summary');
  }
}