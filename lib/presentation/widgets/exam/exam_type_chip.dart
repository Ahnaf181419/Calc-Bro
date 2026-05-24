import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Small coloured chip showing the exam-type icon + name (or "Unknown").
class ExamTypeChip extends StatelessWidget {
  final ExamType? type;

  const ExamTypeChip({super.key, this.type});

  @override
  Widget build(BuildContext context) {
    if (type == null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.surfaceHigh,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Text(
          'Unknown',
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textTertiary),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: type!.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: type!.color.withValues(alpha: 0.25), width: 0.5),
      ),
      child: Text(
        '${type!.icon} ${type!.name}',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: type!.color,
        ),
      ),
    );
  }
}
