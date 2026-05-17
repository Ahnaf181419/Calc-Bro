import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/screens/home/home_screen.dart';
import 'package:calc_bro/presentation/screens/semester_detail/semester_detail_screen.dart';
import 'package:calc_bro/presentation/screens/cgpa_chart/cgpa_chart_screen.dart';
import 'package:calc_bro/presentation/screens/splash/splash_screen.dart';
import 'package:calc_bro/presentation/screens/exam_routine/exam_routine_screen.dart';
import 'package:calc_bro/presentation/screens/exam_routine/exam_detail_screen.dart';
import 'package:calc_bro/presentation/screens/exam_routine/exam_type_manager_screen.dart';
import 'package:calc_bro/theme/app_theme.dart';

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

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _examsNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'exams');
final _chartNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'chart');

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  debugLogDiagnostics: kDebugMode,
  routes: [
    GoRoute(
      path: '/',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            child,
        transitionDuration: Duration.zero,
      ),
    ),
    StatefulShellRoute.indexedStack(
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavBar(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: '/home',
              pageBuilder: (context, state) =>
                  _buildPageTransition(child: const HomeScreen(), state: state),
              routes: [
                GoRoute(
                  path: 'semester/:id',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) {
                    final semesterId = state.pathParameters['id'];
                    if (semesterId == null) {
                      return _buildPageTransition(
                        child: const HomeScreen(),
                        state: state,
                      );
                    }
                    return _buildPageTransition(
                      child: SemesterDetailScreen(semesterId: semesterId),
                      state: state,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _examsNavigatorKey,
          routes: [
            GoRoute(
              path: '/exams',
              pageBuilder: (context, state) => _buildPageTransition(
                child: const ExamRoutineScreen(),
                state: state,
              ),
              routes: [
                GoRoute(
                  path: 'types',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) => _buildPageTransition(
                    child: const ExamTypeManagerScreen(),
                    state: state,
                  ),
                ),
                GoRoute(
                  path: ':id',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) {
                    final examId = state.pathParameters['id'];
                    if (examId == null) {
                      return _buildPageTransition(
                        child: const ExamRoutineScreen(),
                        state: state,
                      );
                    }
                    return _buildPageTransition(
                      child: ExamDetailScreen(examId: examId),
                      state: state,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _chartNavigatorKey,
          routes: [
            GoRoute(
              path: '/chart',
              pageBuilder: (context, state) => _buildPageTransition(
                child: const CgpaChartScreen(),
                state: state,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

class ScaffoldWithNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      extendBody: true,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface.withValues(alpha: 0.95),
          border: Border(
            top: BorderSide(
              color: AppColors.glassBorder,
              width: 0.5,
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: NavigationBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              indicatorColor: Colors.white.withValues(alpha: 0.08),
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: (index) {
                navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                );
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.school_outlined),
                  selectedIcon: Icon(Icons.school),
                  label: 'GPA',
                ),
                NavigationDestination(
                  icon: Icon(Icons.calendar_today_outlined),
                  selectedIcon: Icon(Icons.calendar_today),
                  label: 'Exams',
                ),
                NavigationDestination(
                  icon: Icon(Icons.show_chart),
                  selectedIcon: Icon(Icons.show_chart),
                  label: 'Trend',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
