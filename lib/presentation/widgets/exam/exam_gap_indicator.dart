import 'package:flutter/material.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Visual indicator between timeline exams showing the gap duration
// ("< 1 day gap — Back-to-back!", "3 days gap — Comfortable", etc.).
class ExamGapIndicator extends StatelessWidget {
  final int gapDays;

  const ExamGapIndicator({super.key, required this.gapDays});

  Color get _color {
    if (gapDays < 1) return AppColors.destructive;
    if (gapDays <= 2) return AppColors.warning;
    if (gapDays <= 5) return AppColors.success;
    return Colors.white24;
  }

  String get _label {
    if (gapDays < 1) return 'Back-to-back!';
    if (gapDays <= 2) return 'Tight schedule';
    if (gapDays <= 5) return 'Comfortable';
    return 'Relaxed';
  }

  String get _gapText {
    if (gapDays < 1) return '< 1 day';
    return '$gapDays ${gapDays == 1 ? 'day' : 'days'}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Container(height: 1, color: AppColors.glassBorder)),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _color.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _color.withValues(alpha: 0.2), width: 0.5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.schedule, size: 14, color: _color),
                const SizedBox(width: 6),
                Text(
                  '$_gapText gap',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _color,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: _color.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Container(height: 1, color: AppColors.glassBorder)),
        ],
      ),
    );
  }
}
