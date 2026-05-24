import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/models/study_session.dart';
import 'package:calc_bro/presentation/providers/timer_provider.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Study statistics with a date-range toggle (Week / Month / All Time),
// a daily bar chart, summary cards (total, avg/day, best day, streak),
// and a per-course breakdown.
class StudyStatsScreen extends StatefulWidget {
  const StudyStatsScreen({super.key});

  @override
  State<StudyStatsScreen> createState() => _StudyStatsScreenState();
}

enum _DateRange { thisWeek, thisMonth, allTime }

class _StudyStatsScreenState extends State<StudyStatsScreen> {
  _DateRange _selectedRange = _DateRange.thisWeek;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Study Statistics')),
      body: Consumer<TimerProvider>(
        builder: (context, provider, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRangeSelector(),
                const SizedBox(height: 20),
                _buildWeeklyChart(provider),
                const SizedBox(height: 24),
                _buildSummaryCards(provider),
                const SizedBox(height: 24),
                _buildCourseBreakdown(provider),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildRangeSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: _DateRange.values.map((range) {
          final isSelected = range == _selectedRange;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedRange = range),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white
                      : AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  switch (range) {
                    _DateRange.thisWeek => 'Week',
                    _DateRange.thisMonth => 'Month',
                    _DateRange.allTime => 'All Time',
                  },
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.black : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  List<StudySession> _getSessions(TimerProvider provider) {
    final now = DateTime.now();
    switch (_selectedRange) {
      case _DateRange.thisWeek:
        final weekStart =
            now.subtract(Duration(days: now.weekday - 1));
        return provider.repository.getSessionsForWeek(weekStart);
      case _DateRange.thisMonth:
        final monthStart = DateTime(now.year, now.month, 1);
        return provider.repository
            .getSessionsForDateRange(monthStart, now);
      case _DateRange.allTime:
        return provider.repository.getAllSessions();
    }
  }

  Widget _buildWeeklyChart(TimerProvider provider) {
    final sessions = _getSessions(provider)
        .where((s) => s.type == SessionType.focus)
        .toList();

    final dailyMinutes = List<double>.filled(7, 0);
    for (final session in sessions) {
      final dayIndex = session.startTime.weekday - 1;
      if (dayIndex >= 0 && dayIndex < 7) {
        dailyMinutes[dayIndex] += session.durationMinutes;
      }
    }

    final maxMinutes = dailyMinutes.fold(0.0, (a, b) => a > b ? a : b);
    if (maxMinutes == 0) {
      return _buildEmptyChart();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.glassMedium,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.glassBorder, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Daily Study Time',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 180,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: maxMinutes * 1.2,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = [
                            'Mon',
                            'Tue',
                            'Wed',
                            'Thu',
                            'Fri',
                            'Sat',
                            'Sun'
                          ];
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              days[value.toInt()],
                              style: const TextStyle(
                                color: AppColors.textTertiary,
                                fontSize: 11,
                              ),
                            ),
                          );
                        },
                        reservedSize: 24,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            '${value.toInt()}m',
                            style: const TextStyle(
                              color: AppColors.textTertiary,
                              fontSize: 10,
                            ),
                          );
                        },
                        reservedSize: 36,
                        interval: maxMinutes > 60 ? 30 : 15,
                      ),
                    ),
                    topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: maxMinutes > 60 ? 30 : 15,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: AppColors.glassBorder,
                      strokeWidth: 0.5,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: dailyMinutes.asMap().entries.map((e) {
                    return BarChartGroupData(
                      x: e.key,
                      barRods: [
                        BarChartRodData(
                          toY: e.value,
                          color: AppColors.info,
                          width: 20,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4),
                            topRight: Radius.circular(4),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyChart() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: AppColors.glassMedium,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.glassBorder, width: 0.5),
        ),
        child: Column(
          children: [
            Icon(Icons.bar_chart_rounded,
                size: 48, color: AppColors.textTertiary),
            const SizedBox(height: 12),
            const Text(
              'No study data yet',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Complete a focus session to see your stats',
              style: TextStyle(fontSize: 13, color: AppColors.textTertiary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards(TimerProvider provider) {
    final focusSessions =
        _getSessions(provider).where((s) => s.type == SessionType.focus).toList();
    final totalMinutes =
        focusSessions.fold(0, (sum, s) => sum + s.durationMinutes);
    final totalHours = totalMinutes / 60.0;

    int daysInRange = 7;
    if (_selectedRange == _DateRange.thisMonth) {
      daysInRange = DateTime.now().day;
    } else if (_selectedRange == _DateRange.allTime) {
      if (focusSessions.isNotEmpty) {
        final earliest = focusSessions.map((s) => s.startTime).reduce(
            (a, b) => a.isBefore(b) ? a : b);
        daysInRange =
            DateTime.now().difference(earliest).inDays + 1;
      } else {
        daysInRange = 1;
      }
    }
    final avgDaily = totalMinutes / daysInRange;

    int bestDayMinutes = 0;
    if (focusSessions.isNotEmpty) {
      final byDay = <DateTime, int>{};
      for (final s in focusSessions) {
        final day = DateTime(
            s.startTime.year, s.startTime.month, s.startTime.day);
        byDay[day] = (byDay[day] ?? 0) + s.durationMinutes;
      }
      bestDayMinutes = byDay.values.fold(0, (a, b) => a > b ? a : b);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _SummaryCard(
              value: totalHours.toStringAsFixed(1),
              unit: 'hrs',
              label: 'Total',
              color: AppColors.info,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _SummaryCard(
              value: avgDaily.toStringAsFixed(0),
              unit: 'min',
              label: 'Avg/Day',
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _SummaryCard(
              value: '$bestDayMinutes',
              unit: 'min',
              label: 'Best Day',
              color: AppColors.orange,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _SummaryCard(
              value: '${provider.currentStreak}',
              unit: 'days',
              label: 'Streak',
              color: AppColors.warning,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseBreakdown(TimerProvider provider) {
    final focusSessions =
        _getSessions(provider).where((s) => s.type == SessionType.focus).toList();

    final courseMinutes = <String, int>{};
    for (final s in focusSessions) {
      final key = s.courseCode ?? 'Untagged';
      courseMinutes[key] = (courseMinutes[key] ?? 0) + s.durationMinutes;
    }

    if (courseMinutes.isEmpty) return const SizedBox.shrink();

    final sortedEntries = courseMinutes.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final maxMinutes = sortedEntries.first.value;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.glassMedium,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.glassBorder, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Course Breakdown',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            ...sortedEntries.map((entry) {
              final percentage = maxMinutes > 0 ? entry.value / maxMinutes : 0.0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          entry.key,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '${entry.value}m',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceHigh,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: percentage.clamp(0.0, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.info,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String value;
  final String unit;
  final String label;
  final Color color;

  const _SummaryCard({
    required this.value,
    required this.unit,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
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
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                TextSpan(
                  text: ' $unit',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: color.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: color.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
