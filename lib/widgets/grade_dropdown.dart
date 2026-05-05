import 'package:flutter/material.dart';
import '../models/grade.dart';
import '../theme/app_theme.dart';

class GradeDropdown extends StatelessWidget {
  final Grade? value;
  final ValueChanged<Grade?> onChanged;
  final bool enabledClearance;
  final bool clearanceMode;

  const GradeDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabledClearance = false,
    this.clearanceMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<Grade>(
          value: value,
          decoration: InputDecoration(
            labelText: 'Grade',
            prefixIcon: value != null
                ? Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getGradeColor(value!).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      value!.label,
                      style: TextStyle(
                        color: _getGradeColor(value!),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  )
                : null,
          ),
          items: Grade.allGrades.map((grade) {
            return DropdownMenuItem(
              value: grade,
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _getGradeColor(grade),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(grade.label),
                  const Spacer(),
                  Text(
                    grade.points.toStringAsFixed(2),
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: onChanged,
          selectedItemBuilder: (context) {
            return Grade.allGrades.map((grade) {
              return Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  grade.label,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              );
            }).toList();
          },
        ),
        if (enabledClearance) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Checkbox(
                value: clearanceMode,
                onChanged: null,
                activeColor: AppTheme.darkGold,
              ),
              const Text(
                'Clearance Mode (Max Grade: B)',
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.darkGold,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Color _getGradeColor(Grade grade) {
    switch (grade) {
      case Grade.aPlus:
      case Grade.a:
      case Grade.aMinus:
        return AppTheme.primaryGreen;
      case Grade.bPlus:
      case Grade.b:
      case Grade.bMinus:
        return AppTheme.lightGreen;
      case Grade.cPlus:
      case Grade.c:
        return AppTheme.gold;
      case Grade.d:
        return AppTheme.darkGold;
      case Grade.f:
        return AppTheme.errorRed;
    }
  }
}
