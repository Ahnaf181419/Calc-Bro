import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/models/campus_plan_preferences.dart';
import 'package:calc_bro/data/services/campus_planner.dart';
import 'package:calc_bro/presentation/providers/schedule_provider.dart';
import 'package:calc_bro/theme/app_theme.dart';

/// Date-aware preview derived from the real weekly timetable.
/// System alarms are intentionally not scheduled by this card.
class CampusPlanCard extends StatefulWidget {
  const CampusPlanCard({super.key});

  @override
  State<CampusPlanCard> createState() => _CampusPlanCardState();
}

class _CampusPlanCardState extends State<CampusPlanCard>
    with WidgetsBindingObserver {
  final _planner = const CampusPlanner();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  String _dateTime(DateTime date) =>
      DateFormat('EEE, d MMM · h:mm a').format(date);

  @override
  Widget build(BuildContext context) {
    final schedule = context.watch<ScheduleProvider>();
    if (schedule.isLoading) return const SizedBox.shrink();
    final now = DateTime.now();
    final next = _planner.nextClass(schedule.entries, now);
    final morning = _planner.nextMorning(
      schedule.entries,
      now,
      schedule.campusPlanPreferences,
    );
    if (next == null || morning == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.school_outlined, color: AppColors.info),
                  const SizedBox(width: 8),
                  const Expanded(child: Text('Next class or lab')),
                  Text(
                    _until(next.startsAt.difference(now)),
                    style: const TextStyle(color: AppColors.info),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                next.entry.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(_dateTime(next.startsAt)),
              if (next.entry.venue?.trim().isNotEmpty ?? false)
                Text(next.entry.venue!),
              const Divider(height: 28),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Morning plan',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _editPreferences(schedule),
                    child: const Text('Adjust timing'),
                  ),
                ],
              ),
              Text(
                '${morning.firstClass.entry.title} · '
                '${_dateTime(morning.firstClass.startsAt)}',
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 10),
              _planRow(
                Icons.alarm_outlined,
                morning.wakeAt.isBefore(now) ? 'Wake up (passed)' : 'Wake up',
                morning.wakeAt,
              ),
              _planRow(Icons.directions_walk, 'Leave home', morning.leaveAt),
              _planRow(Icons.place_outlined, 'Arrive', morning.arriveAt),
              const SizedBox(height: 8),
              const Text(
                'Suggested times only. No alarm is set.',
                style: TextStyle(fontSize: 12, color: AppColors.textTertiary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _until(Duration duration) {
    if (duration.inDays > 0) return '${duration.inDays}d ${duration.inHours % 24}h';
    if (duration.inHours > 0) return '${duration.inHours}h ${duration.inMinutes % 60}m';
    return 'In ${duration.inMinutes < 1 ? 1 : duration.inMinutes}m';
  }

  Widget _planRow(IconData icon, String label, DateTime date) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          Expanded(child: Text(label)),
          Flexible(
            child: Text(_dateTime(date), textAlign: TextAlign.end),
          ),
        ],
      ),
    );
  }

  Future<void> _editPreferences(ScheduleProvider schedule) async {
    final current = schedule.campusPlanPreferences;
    var commute = current.commuteMinutes;
    var preparation = current.preparationMinutes;
    var buffer = current.arrivalBufferMinutes;
    final result = await showDialog<CampusPlanPreferences>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Morning timing'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Commute: $commute minutes'),
                Slider(
                  value: commute.toDouble(),
                  max: 240,
                  divisions: 240,
                  label: '$commute',
                  onChanged: (v) => setDialogState(() => commute = v.round()),
                ),
                Text('Get ready: $preparation minutes'),
                Slider(
                  value: preparation.toDouble(),
                  max: 180,
                  divisions: 180,
                  label: '$preparation',
                  onChanged: (v) => setDialogState(() => preparation = v.round()),
                ),
                Text('Arrival buffer: $buffer minutes'),
                Slider(
                  value: buffer.toDouble(),
                  max: 120,
                  divisions: 120,
                  label: '$buffer',
                  onChanged: (v) => setDialogState(() => buffer = v.round()),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(
                CampusPlanPreferences(
                  commuteMinutes: commute,
                  preparationMinutes: preparation,
                  arrivalBufferMinutes: buffer,
                ),
              ),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (result == null || !mounted) return;
    final saved = await schedule.updateCampusPlanPreferences(result);
    if (!saved && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save campus timing. Try again.')),
      );
    }
  }
}
