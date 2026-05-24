import 'package:flutter/material.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Syllabus study progress bar with percentage label and topic
// count (e.g., "3 of 10 topics"). Colour shifts green ≥80 %.
class StudyProgressBar extends StatelessWidget {
  final double progress;
  final int studiedTopics;
  final int totalTopics;

  const StudyProgressBar({
    super.key,
    required this.progress,
    required this.studiedTopics,
    required this.totalTopics,
  });

  Color get _progressColor {
    if (progress >= 80) return AppColors.success;
    if (progress >= 50) return AppColors.warning;
    return AppColors.info;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress / 100,
                  backgroundColor: AppColors.surfaceHigh,
                  valueColor: AlwaysStoppedAnimation<Color>(_progressColor),
                  minHeight: 4,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '${progress.round()}%',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: _progressColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '$studiedTopics of $totalTopics topics',
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textTertiary,
          ),
        ),
      ],
    );
  }
}
