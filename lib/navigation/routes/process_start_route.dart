import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/profile/screen_d2_long.dart';
import '../../pages/profile/screen_d2_short.dart';

class ProcessStartRoute extends GoRoute {
  final bool isLongProcess;

  ProcessStartRoute({
    required this.isLongProcess,
    super.name,
    super.routes,
  }) : super(
          path: isLongProcess ? 'long_start' : 'short_start',
          pageBuilder: (context, state) {
            return MaterialPage(
              name: name ?? (isLongProcess ? 'ProcessStartLong' : 'ProcessStartShort'),
              child: isLongProcess ? const ScreenD2Long() : const ScreenD2Short(),
            );
          },
        );

  static String get routeLong => 'long_start';
  static String get routeShort => 'short_start';

  static Future<void> openLong(BuildContext context) async {
    return context.go('/profile/long_start');
  }

  static Future<void> openShort(BuildContext context) async {
    return context.go('/profile/short_start');
  }
}