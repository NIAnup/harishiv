import 'package:flutter/material.dart';

import '../../models/mantra.dart';
import '../../views/daily_log/daily_log_view.dart';
import '../../views/main_shell/main_shell_view.dart';
import '../../views/mantra_player/mantra_player_view.dart';
import '../theme/app_motion.dart';

/// Named route constants and smooth, meditative route transitions.
class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String mantraPlayer = '/mantra-player';
  static const String dailyLog = '/daily-log';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case mantraPlayer:
        final mantra = settings.arguments as Mantra?;
        return _gentleRoute(
          MantraPlayerView(initialMantra: mantra),
          settings,
        );
      case dailyLog:
        return _gentleRoute(const DailyLogView(), settings);
      case home:
      default:
        return _gentleRoute(const MainShellView(), settings);
    }
  }

  static PageRouteBuilder<T> _gentleRoute<T>(
    Widget child,
    RouteSettings settings,
  ) {
    return PageRouteBuilder<T>(
      settings: settings,
      transitionDuration: AppMotion.surfaceEnter,
      reverseTransitionDuration: AppMotion.surfaceEnter,
      pageBuilder: (_, __, ___) => child,
      transitionsBuilder: (_, animation, __, page) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: AppMotion.surfaceEnterCurve,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.03),
              end: Offset.zero,
            ).animate(curved),
            child: page,
          ),
        );
      },
    );
  }
}
