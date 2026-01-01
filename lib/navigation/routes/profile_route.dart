import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/profile/profile_page.dart';

class ProfileRoute extends GoRoute {
  ProfileRoute({
    super.name,
    super.routes,
  }) : super(
          path: fullPath,
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? 'Profile',
              child: const ProfilePage(),
            );
          },
        );

  static const fullPath = '/profile';
  static String get route => fullPath;

  static Future<void> open(BuildContext context) async {
    return context.go(fullPath);
  }
}