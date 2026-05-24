import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:calc_bro/presentation/screens/semester_detail/semester_detail_screen.dart';
import 'package:calc_bro/presentation/screens/cgpa_chart/cgpa_chart_screen.dart';
import 'package:calc_bro/presentation/screens/splash/splash_screen.dart';
import 'package:calc_bro/presentation/screens/exam_routine/exam_routine_screen.dart';
import 'package:calc_bro/presentation/screens/exam_routine/exam_detail_screen.dart';
import 'package:calc_bro/presentation/screens/exam_routine/exam_type_manager_screen.dart';
import 'package:calc_bro/presentation/screens/settings/settings_screen.dart';
import 'package:calc_bro/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:calc_bro/presentation/screens/study/flashcard_deck_list_screen.dart';
import 'package:calc_bro/presentation/screens/study/flashcard_deck_detail_screen.dart';
import 'package:calc_bro/presentation/screens/study/flashcard_study_screen.dart';
import 'package:calc_bro/presentation/screens/study/timer_screen.dart';
import 'package:calc_bro/presentation/screens/study/study_stats_screen.dart';
import 'package:calc_bro/presentation/screens/study/timer_settings_screen.dart';
import 'package:calc_bro/presentation/screens/export/export_screen.dart';
import 'package:calc_bro/presentation/screens/tasks/task_list_screen.dart';
import 'package:calc_bro/presentation/screens/tasks/task_detail_screen.dart';
import 'package:calc_bro/presentation/screens/schedule/weekly_schedule_screen.dart';
import 'package:calc_bro/presentation/screens/notes/notes_list_screen.dart';
import 'package:calc_bro/presentation/screens/notes/note_editor_screen.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Default page transition: slides in from the right with a fade.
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

// Navigator keys: root for full-screen routes, branch keys for tab preservation.
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _studyNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'study');
final _gradesNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'grades');

// ┌─ Route Configuration ───────────────────────────────
// Structure:
//   /   -> SplashScreen
//   StatefulShellRoute (3 tabs): /home, /study, /grades
//   /exams, /onboarding, /export, /schedule, /settings, /notes, /tasks (full-screen)
//
// Child routes (e.g., /home/semester/:id) use parentNavigatorKey: _rootNavigatorKey
// so they push as full-screen overlays rather than replacing the tab.
final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  debugLogDiagnostics: kDebugMode,
  routes: [
    // ── Splash (no transition) ─────────────────────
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

    // ── Main Shell with Bottom Nav (3 tabs) ─────────
    StatefulShellRoute.indexedStack(
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavBar(navigationShell: navigationShell);
      },
      branches: [
        // Tab 1: Home / Dashboard
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: '/home',
              pageBuilder: (context, state) => _buildPageTransition(
                child: const DashboardScreen(),
                state: state,
              ),
              routes: [
                GoRoute(
                  path: 'semester/:id',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) {
                    final semesterId = state.pathParameters['id'];
                    if (semesterId == null) {
                      return _buildPageTransition(
                        child: const DashboardScreen(),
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
        // Tab 2: Study Tools (timer, flashcards, stats, settings)
        StatefulShellBranch(
          navigatorKey: _studyNavigatorKey,
          routes: [
            GoRoute(
              path: '/study',
              pageBuilder: (context, state) => _buildPageTransition(
                child: const _StudyHubScreen(),
                state: state,
              ),
              routes: [
                GoRoute(
                  path: 'timer',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) => _buildPageTransition(
                    child: const TimerScreen(),
                    state: state,
                  ),
                ),
                GoRoute(
                  path: 'stats',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) => _buildPageTransition(
                    child: const StudyStatsScreen(),
                    state: state,
                  ),
                ),
                GoRoute(
                  path: 'settings',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) => _buildPageTransition(
                    child: const TimerSettingsScreen(),
                    state: state,
                  ),
                ),
                GoRoute(
                  path: 'flashcards',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) => _buildPageTransition(
                    child: const FlashcardDeckListScreen(),
                    state: state,
                  ),
                ),
                GoRoute(
                  path: 'flashcards/:deckId',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) {
                    final deckId = state.pathParameters['deckId'];
                    if (deckId == null) {
                      return _buildPageTransition(
                        child: const _StudyHubScreen(),
                        state: state,
                      );
                    }
                    return _buildPageTransition(
                      child: FlashcardDeckDetailScreen(deckId: deckId),
                      state: state,
                    );
                  },
                  routes: [
                    GoRoute(
                      path: 'study',
                      parentNavigatorKey: _rootNavigatorKey,
                      pageBuilder: (context, state) {
                        final deckId = state.pathParameters['deckId'];
                        if (deckId == null) {
                          return _buildPageTransition(
                            child: const _StudyHubScreen(),
                            state: state,
                          );
                        }
                        return _buildPageTransition(
                          child: FlashcardStudyScreen(deckId: deckId),
                          state: state,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        // Tab 3: Grades / CGPA Charts
        StatefulShellBranch(
          navigatorKey: _gradesNavigatorKey,
          routes: [
            GoRoute(
              path: '/grades',
              pageBuilder: (context, state) => _buildPageTransition(
                child: const CgpaChartScreen(),
                state: state,
              ),
              routes: [
                GoRoute(
                  path: 'semester/:id',
                  parentNavigatorKey: _rootNavigatorKey,
                  pageBuilder: (context, state) {
                    final semesterId = state.pathParameters['id'];
                    if (semesterId == null) {
                      return _buildPageTransition(
                        child: const CgpaChartScreen(),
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
      ],
    ),

    // ── Full-screen routes (outside shell) ──────────
    GoRoute(
      path: '/exams',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _buildPageTransition(
        child: const ExamRoutineScreen(),
        state: state,
      ),
      routes: [
        GoRoute(
          path: 'types',
          pageBuilder: (context, state) => _buildPageTransition(
            child: const ExamTypeManagerScreen(),
            state: state,
          ),
        ),
        GoRoute(
          path: ':id',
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
    GoRoute(
      path: '/onboarding',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _buildPageTransition(
        child: OnboardingScreen(
          onComplete: () => context.go('/home'),
        ),
        state: state,
      ),
    ),
    GoRoute(
      path: '/export',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _buildPageTransition(
        child: const ExportScreen(),
        state: state,
      ),
    ),
    GoRoute(
      path: '/schedule',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _buildPageTransition(
        child: const WeeklyScheduleScreen(),
        state: state,
      ),
    ),
    GoRoute(
      path: '/settings',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _buildPageTransition(
        child: const SettingsScreen(),
        state: state,
      ),
    ),
    GoRoute(
      path: '/notes',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _buildPageTransition(
        child: const NotesListScreen(),
        state: state,
      ),
      routes: [
        GoRoute(
          path: 'new',
          pageBuilder: (context, state) => _buildPageTransition(
            child: const NoteEditorScreen(),
            state: state,
          ),
        ),
        GoRoute(
          path: ':id',
          pageBuilder: (context, state) {
            final noteId = state.pathParameters['id'];
            if (noteId == null) {
              return _buildPageTransition(
                child: const NotesListScreen(),
                state: state,
              );
            }
            return _buildPageTransition(
              child: NoteEditorScreen(noteId: noteId),
              state: state,
            );
          },
        ),
      ],
    ),
    GoRoute(
      path: '/tasks',
      parentNavigatorKey: _rootNavigatorKey,
      pageBuilder: (context, state) => _buildPageTransition(
        child: const TaskListScreen(),
        state: state,
      ),
      routes: [
        GoRoute(
          path: ':id',
          pageBuilder: (context, state) {
            final taskId = state.pathParameters['id'];
            if (taskId == null) {
              return _buildPageTransition(
                child: const TaskListScreen(),
                state: state,
              );
            }
            return _buildPageTransition(
              child: TaskDetailScreen(taskId: taskId),
              state: state,
            );
          },
        ),
      ],
    ),
  ],
);

// Hub screen shown in the Study tab of the bottom nav.
// Displays a hero card for "Start Focus Session" and a list of tool entries.
class _StudyHubScreen extends StatelessWidget {
  const _StudyHubScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Study Tools')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GestureDetector(
              onTap: () => context.go('/study/timer'),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF1A1A2E),
                      Color(0xFF16213E),
                      Color(0xFF0F3460),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: AppColors.glassBorder, width: 0.5),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.timer_outlined,
                        size: 48, color: AppColors.info),
                    SizedBox(height: 12),
                    Text(
                      'Start Focus Session',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Pomodoro timer to boost productivity',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Text(
              'Tools',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          _StudyToolCard(
            icon: Icons.timer_outlined,
            title: 'Timer',
            subtitle: 'Focus with Pomodoro technique',
            color: AppColors.info,
            onTap: () => context.go('/study/timer'),
          ),
          _StudyToolCard(
            icon: Icons.style_outlined,
            title: 'Flashcards',
            subtitle: 'Spaced repetition study cards',
            color: AppColors.orange,
            onTap: () => context.go('/study/flashcards'),
          ),
          _StudyToolCard(
            icon: Icons.bar_chart_rounded,
            title: 'Statistics',
            subtitle: 'Track your study progress',
            color: AppColors.success,
            onTap: () => context.go('/study/stats'),
          ),
          _StudyToolCard(
            icon: Icons.settings_outlined,
            title: 'Timer Settings',
            subtitle: 'Customize focus and break durations',
            color: AppColors.warning,
            onTap: () => context.go('/study/settings'),
          ),
        ],
      ),
    );
  }
}

// Reusable card widget for each study tool entry in the study hub.
class _StudyToolCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _StudyToolCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right,
                    color: AppColors.textTertiary, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Main scaffold wrapper with a 3-tab bottom navigation bar.
// Used by StatefulShellRoute to preserve each tab's navigation stack.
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
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.school_outlined),
                  selectedIcon: Icon(Icons.school),
                  label: 'Study',
                ),
                NavigationDestination(
                  icon: Icon(Icons.assessment_outlined),
                  selectedIcon: Icon(Icons.assessment),
                  label: 'Grades',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
