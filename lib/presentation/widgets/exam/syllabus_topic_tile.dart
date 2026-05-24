import 'package:flutter/material.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Single syllabus topic row with a studied check-circle, title,
// star priority toggle, and swipe-to-delete with confirmation.
class SyllabusTopicTile extends StatelessWidget {
  final String topicId;
  final String title;
  final bool isStudied;
  final bool isPriority;
  final VoidCallback? onToggleStudied;
  final VoidCallback? onTogglePriority;
  final VoidCallback? onDelete;

  const SyllabusTopicTile({
    super.key,
    required this.topicId,
    required this.title,
    this.isStudied = false,
    this.isPriority = false,
    this.onToggleStudied,
    this.onTogglePriority,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(topicId),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: const Color(0xFF1C1C1E),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.white.withValues(alpha: 0.1), width: 0.5),
            ),
            title: const Text('Delete Topic', style: TextStyle(color: Colors.white)),
            content: Text(
              'Remove "$title" from syllabus?',
              style: const TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) => onDelete?.call(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: AppColors.destructive.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete_outline, color: AppColors.destructive, size: 20),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isStudied
              ? AppColors.success.withValues(alpha: 0.04)
              : AppColors.glassMedium,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isStudied
                ? AppColors.success.withValues(alpha: 0.15)
                : AppColors.glassBorder,
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            Semantics(
              label: isStudied ? 'Mark $title as not studied' : 'Mark $title as studied',
              button: true,
              child: GestureDetector(
                onTap: onToggleStudied,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isStudied ? AppColors.success : Colors.transparent,
                    border: Border.all(
                      color: isStudied ? AppColors.success : AppColors.textTertiary,
                      width: 1.5,
                    ),
                  ),
                  child: isStudied
                      ? const Icon(Icons.check, size: 14, color: Colors.black)
                      : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isStudied ? AppColors.textSecondary : Colors.white,
                  decoration: isStudied ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            if (isPriority)
              Semantics(
                label: 'Remove priority from $title',
                button: true,
                child: GestureDetector(
                  onTap: onTogglePriority,
                  child: const Icon(Icons.star, size: 18, color: AppColors.warning),
                ),
              )
            else
              Semantics(
                label: 'Mark $title as priority',
                button: true,
                child: GestureDetector(
                  onTap: onTogglePriority,
                  child: Icon(Icons.star_border,
                      size: 18, color: AppColors.textTertiary.withValues(alpha: 0.4)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
