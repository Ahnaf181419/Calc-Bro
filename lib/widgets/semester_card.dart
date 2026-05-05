import 'package:flutter/material.dart';
import '../models/semester.dart';
import '../theme/app_theme.dart';

class SemesterCard extends StatelessWidget {
  final Semester semester;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const SemesterCard({
    super.key,
    required this.semester,
    this.onTap,
    this.onDelete,
  });

  Color _getGpaColor(double gpa) {
    if (semester.isEmpty) return Colors.grey;
    if (gpa >= 3.75) return AppTheme.primaryGreen;
    if (gpa >= 3.25) return AppTheme.lightGreen;
    if (gpa >= 2.75) return AppTheme.gold;
    if (gpa >= 2.00) return AppTheme.darkGold;
    return AppTheme.errorRed;
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(semester.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete Semester'),
            content: Text('Are you sure you want to delete "${semester.name}"? This will remove all courses in this semester.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: TextButton.styleFrom(foregroundColor: AppTheme.errorRed),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
      },
      onDismissed: (direction) => onDelete?.call(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppTheme.errorRed,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: _getGpaColor(semester.gpa).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      semester.isEmpty ? '-' : semester.gpa.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: _getGpaColor(semester.gpa),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        semester.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        semester.isEmpty
                            ? 'No courses added'
                            : '${semester.courses.length} course${semester.courses.length != 1 ? 's' : ''} • ${semester.totalCredits.toStringAsFixed(1)} credits',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
