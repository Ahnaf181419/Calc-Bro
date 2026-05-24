import 'package:flutter/material.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Full-width countdown banner: "TODAY", "1 DAY LEFT", "5 DAYS
// LEFT", or "COMPLETED" / "PAST" with urgency colour coding.
class ExamCountdownWidget extends StatelessWidget {
  final int daysLeft;
  final bool isCompleted;

  const ExamCountdownWidget({
    super.key,
    required this.daysLeft,
    this.isCompleted = false,
  });

  Color get _color {
    if (isCompleted) return Colors.white10;
    if (daysLeft < 2) return AppColors.destructive;
    if (daysLeft <= 4) return AppColors.warning;
    if (daysLeft <= 7) return AppColors.success;
    return Colors.white24;
  }

  String get _label {
    if (isCompleted) return 'COMPLETED';
    if (daysLeft < 0) return 'PAST';
    if (daysLeft == 0) return 'TODAY';
    if (daysLeft == 1) return '1 DAY LEFT';
    return '$daysLeft DAYS LEFT';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _color.withValues(alpha: 0.2), width: 0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!isCompleted && daysLeft >= 0) ...[
            Icon(Icons.timer_outlined, color: _color, size: 24),
            const SizedBox(width: 12),
          ],
          Text(
            _label,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: _color,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
