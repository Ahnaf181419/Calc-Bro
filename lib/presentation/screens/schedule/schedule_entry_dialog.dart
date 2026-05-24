import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Create/edit dialog for a schedule entry. Checks for time-slot
// conflicts before saving and shows a warning banner if one exists.
class ScheduleEntryDialog extends StatefulWidget {
  final ScheduleEntry? entry;
  final bool Function(ScheduleEntry) hasConflict;
  final Function(ScheduleEntry) onSave;

  const ScheduleEntryDialog({
    super.key,
    this.entry,
    required this.hasConflict,
    required this.onSave,
  });

  @override
  State<ScheduleEntryDialog> createState() => _ScheduleEntryDialogState();
}

class _ScheduleEntryDialogState extends State<ScheduleEntryDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _venueController;
  late TextEditingController _courseCodeController;
  late int _selectedDay;
  late int _startMinutes;
  late int _endMinutes;
  late ScheduleEntryType _selectedType;
  late int _selectedColor;
  bool _conflictWarning = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.entry?.title ?? '');
    _venueController = TextEditingController(text: widget.entry?.venue ?? '');
    _courseCodeController =
        TextEditingController(text: widget.entry?.courseCode ?? '');
    _selectedDay = widget.entry?.dayOfWeek ?? DateTime.now().weekday;
    _startMinutes = widget.entry?.startMinutes ?? (8 * 60);
    _endMinutes =
        widget.entry?.endMinutes ?? (widget.entry?.startMinutes ?? (8 * 60)) + 60;
    _selectedType = widget.entry?.type ?? ScheduleEntryType.class_;
    _selectedColor =
        widget.entry?.color ?? ScheduleEntry.defaultColorForType(_selectedType);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _venueController.dispose();
    _courseCodeController.dispose();
    super.dispose();
  }

  // Builds a temporary entry and asks the provider if it overlaps an existing one.
  void _checkConflict() {
    final tempEntry = ScheduleEntry(
      id: widget.entry?.id,
      title: _titleController.text.trim(),
      dayOfWeek: _selectedDay,
      startMinutes: _startMinutes,
      endMinutes: _endMinutes,
      type: _selectedType,
      color: _selectedColor,
    );
    setState(() {
      _conflictWarning = widget.hasConflict(tempEntry);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.entry != null;

    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Text(
                      isEditing ? 'Edit Entry' : 'Add Entry',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceHigh,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.close,
                            size: 18, color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _titleController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Title',
                    hintText: 'e.g., Data Structures',
                    prefixIcon: Icon(Icons.edit_outlined,
                        color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<int>(
                  initialValue: _selectedDay,
                  style: const TextStyle(color: Colors.white),
                  dropdownColor: AppColors.surfaceElevated,
                  decoration: const InputDecoration(
                    labelText: 'Day',
                    prefixIcon: Icon(Icons.calendar_today_outlined,
                        color: AppColors.textTertiary),
                  ),
                  items: List.generate(7, (i) {
                    return DropdownMenuItem(
                      value: i + 1,
                      child: Text(
                        ScheduleEntry.dayNames[i],
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedDay = value);
                      _checkConflict();
                    }
                  },
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _pickTime(true),
                        child: AbsorbPointer(
                          child: TextFormField(
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: 'Start Time',
                              prefixIcon: const Icon(Icons.access_time,
                                  color: AppColors.textTertiary),
                              hintText: ScheduleEntry.formatMinutes(
                                  _startMinutes),
                              hintStyle: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _pickTime(false),
                        child: AbsorbPointer(
                          child: TextFormField(
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: 'End Time',
                              prefixIcon: const Icon(Icons.access_time,
                                  color: AppColors.textTertiary),
                              hintText: ScheduleEntry.formatMinutes(
                                  _endMinutes),
                              hintStyle: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<ScheduleEntryType>(
                  initialValue: _selectedType,
                  style: const TextStyle(color: Colors.white),
                  dropdownColor: AppColors.surfaceElevated,
                  decoration: const InputDecoration(
                    labelText: 'Type',
                    prefixIcon: Icon(Icons.category_outlined,
                        color: AppColors.textTertiary),
                  ),
                  items: ScheduleEntryType.values.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Row(
                        children: [
                          Icon(ScheduleEntry.iconForType(type),
                              size: 16,
                              color: Color(ScheduleEntry.defaultColorForType(
                                  type))),
                          const SizedBox(width: 10),
                          Text(ScheduleEntry.labelForType(type),
                              style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedType = value;
                        _selectedColor =
                            ScheduleEntry.defaultColorForType(value);
                      });
                    }
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _venueController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Venue (Optional)',
                    hintText: 'e.g., Room 601',
                    prefixIcon: Icon(Icons.location_on_outlined,
                        color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _courseCodeController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Course Code (Optional)',
                    hintText: 'e.g., CSE 3101',
                    prefixIcon: Icon(Icons.tag, color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.characters,
                ),
                const SizedBox(height: 14),
                _buildColorPicker(),
                if (_conflictWarning) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.destructive.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.destructive.withValues(alpha: 0.3),
                        width: 0.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.warning_amber_rounded,
                            color: AppColors.destructive, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'This time slot conflicts with an existing entry',
                            style: TextStyle(
                              fontSize: 12,
                              color:
                                  AppColors.destructive.withValues(alpha: 0.9),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _saveEntry,
                        child: Text(isEditing ? 'Update' : 'Add Entry'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildColorPicker() {
    final colors = [
      AppColors.info,
      AppColors.success,
      AppColors.warning,
      AppColors.orange,
      AppColors.destructive,
      const Color(0xFFBF5AF2),
      const Color(0xFF5AC8FA),
      const Color(0xFF30D158),
      const Color(0xFFFF375F),
      const Color(0xFF64D2FF),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Color',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: colors.map((c) {
            final isSelected = _selectedColor == c.toARGB32();
            return GestureDetector(
              onTap: () => setState(() => _selectedColor = c.toARGB32()),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: c,
                  shape: BoxShape.circle,
                  border: isSelected
                      ? Border.all(color: Colors.white, width: 2.5)
                      : null,
                ),
                child: isSelected
                    ? const Icon(Icons.check, size: 16, color: Colors.black)
                    : null,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Future<void> _pickTime(bool isStart) async {
    final current = isStart ? _startMinutes : _endMinutes;
    final initial = TimeOfDay(
      hour: current ~/ 60,
      minute: current % 60,
    );

    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
      builder: (context, child) {
        return Theme(
          data: AppTheme.darkTheme,
          child: child!,
        );
      },
    );

    if (picked != null) {
      final minutes = picked.hour * 60 + picked.minute;
      setState(() {
        if (isStart) {
          _startMinutes = minutes;
          if (_endMinutes <= _startMinutes) {
            _endMinutes = _startMinutes + 60;
          }
        } else {
          _endMinutes = minutes;
          if (_endMinutes <= _startMinutes) {
            _endMinutes = _startMinutes + 30;
          }
        }
      });
      _checkConflict();
    }
  }

  void _saveEntry() {
    if (_formKey.currentState!.validate()) {
      final entry = ScheduleEntry(
        id: widget.entry?.id,
        title: _titleController.text.trim(),
        dayOfWeek: _selectedDay,
        startMinutes: _startMinutes,
        endMinutes: _endMinutes,
        type: _selectedType,
        venue: _venueController.text.trim().isNotEmpty
            ? _venueController.text.trim()
            : null,
        courseCode: _courseCodeController.text.trim().isNotEmpty
            ? _courseCodeController.text.trim()
            : null,
        color: _selectedColor,
      );

      widget.onSave(entry);
      Navigator.of(context).pop();
    }
  }
}
