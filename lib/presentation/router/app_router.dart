import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/screens/home/home_screen.dart';
import 'package:calc_bro/presentation/screens/semester_detail/semester_detail_screen.dart';
import 'package:calc_bro/presentation/screens/cgpa_chart/cgpa_chart_screen.dart';
import 'package:calc_bro/presentation/screens/splash/splash_screen.dart';

CustomTransitionPage<T> _buildPageTransition<T>({
  required Widget child,
  required GoRouterState state,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final tween = Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
          .chain(CurveTween(curve: Curves.easeOutCubic));
      final fadeTween =
          Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeOut));

      return SlideTransition(
        position: animation.drive(tween),
        child: FadeTransition(
          opacity: animation.drive(fadeTween),
          child: child,
        ),
      );
    },
    transitionDuration: const Duration(milliseconds: 350),
  );
}

final appRouter = GoRouter(
  initialLocation: '/',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            child,
        transitionDuration: Duration.zero,
      ),
    ),
    GoRoute(
      path: '/home',
      pageBuilder: (context, state) =>
          _buildPageTransition(child: const HomeScreen(), state: state),
    ),
    GoRoute(
      path: '/semester/:id',
      pageBuilder: (context, state) {
        final semesterId = state.pathParameters['id']!;
        return _buildPageTransition(
          child: SemesterDetailScreen(semesterId: semesterId),
          state: state,
        );
      },
    ),
    GoRoute(
      path: '/chart',
      pageBuilder: (context, state) =>
          _buildPageTransition(child: const CgpaChartScreen(), state: state),
    ),
  ],
);
