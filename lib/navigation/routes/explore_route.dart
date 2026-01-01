import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/explore/explore_page.dart';

class ExploreRoute extends GoRoute {
  ExploreRoute({
    super.name,
    super.routes,
  }) : super(
          path: fullPath,
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'Explore',
              child: const ExplorePage(),
            );
          },
        );

  static const fullPath = '/explore';
  static String get route => fullPath;

  static Future<void> open(BuildContext context) async {
    return context.go(fullPath);
  }
}