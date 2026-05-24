import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/presentation/providers/schedule_provider.dart';
import 'package:calc_bro/presentation/screens/schedule/schedule_entry_dialog.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Scrollable weekly timetable grid inspired by Google Calendar.
// Time axis on the left, 7 day columns, coloured entry blocks,
// a red "now" indicator, and conflict detection on save.
class WeeklyScheduleScreen extends StatelessWidget {
  const WeeklyScheduleScreen({super.key});

  static const double _hourHeight = 64.0;
  static const int _startHour = 8;
  static const int _endHour = 20;
  static const double _dayColumnWidth = 120.0;
  static const double _timeColumnWidth = 52.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Consumer<ScheduleProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.info),
            );
          }

          return Column(
            children: [
              _buildHeader(context, provider),
              Expanded(
                child: _buildScheduleGrid(context, provider),
              ),
            ],
          );
        },
      ),
      floatingActionButton: Builder(
        builder: (context) {
          return FloatingActionButton(
            onPressed: () => _showAddEntryDialog(context),
            elevation: 8,
            shape: const CircleBorder(),
            child: const Icon(Icons.add, size: 28),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ScheduleProvider provider) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weekly Schedule',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Manage your weekly classes',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textTertiary,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),
            Builder(builder: (context) {
              return GestureDetector(
                onTap: () => _showAddEntryDialog(context),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.glassMedium,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.glassBorder,
                      width: 0.5,
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add, size: 16, color: Colors.white54),
                      SizedBox(width: 4),
                      Text(
                        'Add',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleGrid(
      BuildContext context, ScheduleProvider provider) {
    final totalHours = _endHour - _startHour;
    final gridHeight = totalHours * _hourHeight;
    final today = DateTime.now().weekday;

    return Column(
      children: [
        const SizedBox(height: 12),
        SizedBox(
          height: 36,
          child: Row(
            children: [
              const SizedBox(width: _timeColumnWidth),
              Expanded(
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  itemCount: 7,
                  separatorBuilder: (_, __) => const SizedBox(width: 2),
                  itemBuilder: (context, index) {
                    final day = index + 1;
                    final isToday = day == today;
                    return Container(
                      width: _dayColumnWidth,
                      decoration: BoxDecoration(
                        color: isToday
                            ? AppColors.info.withValues(alpha: 0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: isToday
                            ? Border.all(
                                color:
                                    AppColors.info.withValues(alpha: 0.2),
                                width: 0.5)
                            : null,
                      ),
                      child: Center(
                        child: Text(
                          ScheduleEntry.dayNames[index],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isToday
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isToday
                                ? AppColors.info
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: SizedBox(
              height: gridHeight + 8,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: _timeColumnWidth,
                    child: Column(
                      children: List.generate(totalHours + 1, (index) {
                        final hour = _startHour + index;
                        final displayHour =
                            hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
                        final ampm = hour >= 12 ? 'PM' : 'AM';
                        return SizedBox(
                          height: _hourHeight,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8, top: 0),
                            child: Text(
                              '$displayHour $ampm',
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppColors.textTertiary,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: 7 * (_dayColumnWidth + 2),
                        child: Stack(
                          children: [
                            _buildGridLines(totalHours),
                            ..._buildDaySeparators(),
                            ..._buildEntryBlocks(context, provider),
                            _buildNowIndicator(today),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGridLines(int totalHours) {
    return Column(
      children: List.generate(totalHours + 1, (index) {
        return Column(
          children: [
            Container(
              height: 0.5,
              color: AppColors.glassBorder.withValues(alpha: 0.3),
            ),
            SizedBox(height: _hourHeight - 0.5),
          ],
        );
      }),
    );
  }

  List<Widget> _buildDaySeparators() {
    return List.generate(6, (index) {
      final left = (index + 1) * (_dayColumnWidth + 2);
      return Positioned(
        left: left - 1,
        top: 0,
        bottom: 0,
        child: Container(
          width: 0.5,
          color: AppColors.glassBorder.withValues(alpha: 0.2),
        ),
      );
    });
  }

  List<Widget> _buildEntryBlocks(
      BuildContext context, ScheduleProvider provider) {
    final List<Widget> blocks = [];

    for (int day = 1; day <= 7; day++) {
      final dayEntries = provider.entriesForDay(day);
      final columnLeft = (day - 1) * (_dayColumnWidth + 2);

      for (final entry in dayEntries) {
        final startOffset =
            (entry.startMinutes - _startHour * 60) / 60.0 * _hourHeight;
        final durationOffset =
            entry.durationMinutes / 60.0 * _hourHeight;

        if (startOffset < 0 || entry.endMinutes <= _startHour * 60) continue;
        if (entry.startMinutes >= _endHour * 60) continue;

        final clampedStart = startOffset < 0 ? 0.0 : startOffset;
        final clampedHeight =
            (durationOffset - (clampedStart - startOffset))
                .clamp(20.0, double.infinity);

        final entryColor = Color(entry.color);

        blocks.add(
          Positioned(
            left: columnLeft + 4,
            top: clampedStart,
            width: _dayColumnWidth - 8,
            height: clampedHeight.clamp(20.0, 200.0),
            child: GestureDetector(
              onTap: () =>
                  _showEditEntryDialog(context, provider, entry),
              onLongPress: () =>
                  _confirmDelete(context, provider, entry),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 6, vertical: 4),
                decoration: BoxDecoration(
                  color: entryColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: entryColor.withValues(alpha: 0.4),
                    width: 0.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      entry.title,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: entryColor,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (clampedHeight > 30)
                      Text(
                        '${entry.startTimeFormatted}-${entry.endTimeFormatted}',
                        style: TextStyle(
                          fontSize: 8,
                          color: entryColor.withValues(alpha: 0.8),
                          height: 1.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    if (clampedHeight > 48 && entry.venue != null)
                      Text(
                        entry.venue!,
                        style: TextStyle(
                          fontSize: 8,
                          color: entryColor.withValues(alpha: 0.6),
                          height: 1.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    }

    return blocks;
  }

  Widget _buildNowIndicator(int today) {
    final now = DateTime.now();
    if (today < 1 || today > 7) return const SizedBox.shrink();

    final nowMinutes = now.hour * 60 + now.minute;
    if (nowMinutes < _startHour * 60 || nowMinutes > _endHour * 60) {
      return const SizedBox.shrink();
    }

    final top =
        (nowMinutes - _startHour * 60) / 60.0 * _hourHeight;

    return Positioned(
      left: (today - 1) * (_dayColumnWidth + 2) - 4,
      top: top - 3,
      width: _dayColumnWidth + 8,
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.destructive,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Container(
              height: 1.5,
              color: AppColors.destructive.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddEntryDialog(BuildContext context) {
    final provider = context.read<ScheduleProvider>();
    showDialog(
      context: context,
      builder: (context) => ScheduleEntryDialog(
        hasConflict: provider.hasConflict,
        onSave: (entry) => provider.addEntry(entry),
      ),
    );
  }

  void _showEditEntryDialog(
      BuildContext context, ScheduleProvider provider, ScheduleEntry entry) {
    showDialog(
      context: context,
      builder: (context) => ScheduleEntryDialog(
        entry: entry,
        hasConflict: provider.hasConflict,
        onSave: (entry) => provider.updateEntry(entry),
      ),
    );
  }

  void _confirmDelete(
      BuildContext context, ScheduleProvider provider, ScheduleEntry entry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title: const Text('Delete Entry'),
        content: Text('Remove "${entry.title}" from your schedule?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.destructive,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              provider.deleteEntry(entry.id);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
