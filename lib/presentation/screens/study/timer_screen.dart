import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/data/models/study_session.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/presentation/providers/timer_provider.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';
import 'package:calc_bro/presentation/widgets/study/timer_display.dart';
import 'package:calc_bro/presentation/widgets/study/session_controls.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Pomodoro-style focus timer. Shows the circular countdown,
// session progress dots, today's stats (minutes/sessions/streak),
// and a course-code selector to tag sessions.
class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Focus Timer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart_rounded),
            onPressed: () => context.go('/study/stats'),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.go('/study/settings'),
          ),
        ],
      ),
      body: Consumer<TimerProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    children: [
                      if (provider.isRunning)
                        _buildSessionInfo(provider)
                      else
                        const SizedBox(height: 20),
                      const SizedBox(height: 24),
                      TimerDisplay(
                        remainingSeconds: provider.remainingSeconds,
                        totalSeconds: provider.isRunning
                            ? provider.remainingSeconds +
                                (provider.settings.focusDuration * 60 *
                                        (1 - provider.progress))
                                    .round()
                            : provider.settings.focusDuration * 60,
                        sessionType: _getVisualType(provider.currentSessionType),
                        isRunning: provider.isRunning && !provider.isPaused,
                      ),
                      const SizedBox(height: 32),
                      if (provider.isRunning)
                        SessionControls(
                          isRunning: provider.isRunning,
                          isPaused: provider.isPaused,
                          onPlayPause: () {
                            if (provider.isPaused) {
                              provider.resumeSession();
                            } else {
                              provider.pauseSession();
                            }
                          },
                          onStop: () => provider.stopSession(),
                          onSkip: () => provider.skipToNext(),
                        )
                      else
                        _buildStartButton(context, provider),
                      const SizedBox(height: 32),
                      _buildTodayStats(provider),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSessionInfo(TimerProvider provider) {
    final sessionsInCycle = provider.sessionsInCycle;
    final totalSessions = provider.settings.sessionsBeforeLongBreak;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Text(
            'Session ${(sessionsInCycle == 0 ? totalSessions : sessionsInCycle)} of $totalSessions',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(totalSessions, (index) {
              final isCompleted = index < (provider.completedSessions % totalSessions);
              final isCurrent = index == (provider.completedSessions % totalSessions) &&
                  provider.currentSessionType == SessionType.focus;
              return Container(
                width: 32,
                height: 4,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: isCompleted
                      ? AppColors.info
                      : isCurrent
                          ? AppColors.info.withValues(alpha: 0.5)
                          : AppColors.surfaceHigh,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildStartButton(BuildContext context, TimerProvider provider) {
    return Column(
      children: [
        if (provider.currentCourseCode != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              provider.currentCourseCode!,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        _CourseSelector(
          onSelected: (code) => provider.setCourseCode(code),
          selectedCode: provider.currentCourseCode,
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () => provider.startSession(
            courseCode: provider.currentCourseCode,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.info,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: AppColors.info.withValues(alpha: 0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.play_arrow_rounded, color: Colors.white, size: 24),
                SizedBox(width: 8),
                Text(
                  'Start Focus Session',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTodayStats(TimerProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: _StatBox(
              icon: Icons.schedule_outlined,
              value: '${provider.todayStudyMinutes}m',
              label: 'Today',
              color: AppColors.info,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatBox(
              icon: Icons.check_circle_outline,
              value: '${provider.todaySessionCount}',
              label: 'Sessions',
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatBox(
              icon: Icons.local_fire_department,
              value: '${provider.currentStreak}',
              label: 'Streak',
              color: AppColors.orange,
            ),
          ),
        ],
      ),
    );
  }

  SessionVisualType _getVisualType(SessionType type) {
    switch (type) {
      case SessionType.focus:
        return SessionVisualType.focus;
      case SessionType.shortBreak:
        return SessionVisualType.shortBreak;
      case SessionType.longBreak:
        return SessionVisualType.longBreak;
    }
  }
}

class _CourseSelector extends StatelessWidget {
  final ValueChanged<String?> onSelected;
  final String? selectedCode;

  const _CourseSelector({
    required this.onSelected,
    this.selectedCode,
  });

  @override
  Widget build(BuildContext context) {
    final cgpaProvider = context.watch<CgpaProvider>();
    final allCourses = <Course>[];
    for (final semester in cgpaProvider.semesters) {
      allCourses.addAll(semester.courses);
    }
    final uniqueCodes = allCourses
        .where((c) => c.code.isNotEmpty)
        .map((c) => c.code)
        .toSet()
        .toList();

    if (uniqueCodes.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedCodesContain(uniqueCodes, selectedCode)
              ? selectedCode
              : null,
          hint: const Text(
            'Tag a course (optional)',
            style: TextStyle(color: AppColors.textTertiary, fontSize: 14),
          ),
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.textSecondary),
          dropdownColor: AppColors.surfaceElevated,
          items: [
            const DropdownMenuItem<String>(
              value: null,
              child: Text(
                'No course',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
            ...uniqueCodes.map((code) => DropdownMenuItem<String>(
                  value: code,
                  child: Text(
                    code,
                    style: const TextStyle(color: Colors.white),
                  ),
                )),
          ],
          onChanged: (value) => onSelected(value),
        ),
      ),
    );
  }

  bool selectedCodesContain(List<String> codes, String? selected) {
    if (selected == null) return false;
    return codes.contains(selected);
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatBox({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: color.withValues(alpha: 0.15),
          width: 0.5,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: color.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}
