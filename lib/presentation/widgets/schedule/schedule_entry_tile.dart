import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Reusable schedule entry row with colour-coded icon, time range,
// venue, and optional course-code badge. Supports compact mode.
class ScheduleEntryTile extends StatelessWidget {
  final ScheduleEntry entry;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool compact;

  const ScheduleEntryTile({
    super.key,
    required this.entry,
    this.onTap,
    this.onLongPress,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final entryColor = Color(entry.color);
    final icon = ScheduleEntry.iconForType(entry.type);

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        margin: compact
            ? const EdgeInsets.symmetric(horizontal: 12, vertical: 3)
            : const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: EdgeInsets.all(compact ? 10 : 14),
        decoration: BoxDecoration(
          color: entryColor.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(compact ? 10 : 14),
          border: Border.all(
            color: entryColor.withValues(alpha: 0.2),
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: compact ? 32 : 42,
              height: compact ? 32 : 42,
              decoration: BoxDecoration(
                color: entryColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(compact ? 8 : 10),
              ),
              child: Icon(icon, color: entryColor, size: compact ? 16 : 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: compact ? 13 : 15,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(Icons.access_time,
                          size: 12, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text(
                        entry.timeRangeFormatted,
                        style: TextStyle(
                          fontSize: compact ? 11 : 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      if (entry.venue != null && entry.venue!.isNotEmpty) ...[
                        const SizedBox(width: 10),
                        Icon(Icons.location_on_outlined,
                            size: 12, color: AppColors.textSecondary),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            entry.venue!,
                            style: TextStyle(
                              fontSize: compact ? 11 : 12,
                              color: AppColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            if (entry.courseCode != null && entry.courseCode!.isNotEmpty)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: entryColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  entry.courseCode!,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: entryColor,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
