import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Create/edit dialog for an exam: title, course code, exam type,
// date picker, time picker, duration dropdown, and venue.
class ExamDialog extends StatefulWidget {
  final Exam? exam;
  final List<ExamType> examTypes;
  final Function(Exam) onSave;

  const ExamDialog({
    super.key,
    this.exam,
    required this.examTypes,
    required this.onSave,
  });

  @override
  State<ExamDialog> createState() => _ExamDialogState();
}

class _ExamDialogState extends State<ExamDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _courseCodeController;
  late TextEditingController _venueController;
  late String _selectedExamTypeId;
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late int _durationMinutes;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.exam?.title ?? '');
    _courseCodeController =
        TextEditingController(text: widget.exam?.courseCode ?? '');
    _venueController = TextEditingController(text: widget.exam?.venue ?? '');
    _selectedExamTypeId = widget.exam?.examTypeId ??
        (widget.examTypes.isNotEmpty ? widget.examTypes.first.id : '');
    _selectedDate = widget.exam?.dateTime ?? DateTime.now().add(const Duration(days: 7));
    _selectedTime = widget.exam != null
        ? TimeOfDay.fromDateTime(widget.exam!.dateTime)
        : const TimeOfDay(hour: 9, minute: 0);
    _durationMinutes = widget.exam?.durationMinutes ?? 120;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _courseCodeController.dispose();
    _venueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.exam != null;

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
                      isEditing ? 'Edit Exam' : 'Add Exam',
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
                    labelText: 'Exam Title',
                    hintText: 'e.g., CSE 3101 Midterm',
                    prefixIcon: Icon(Icons.edit_outlined, color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter exam title';
                    }
                    return null;
                  },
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
                DropdownButtonFormField<String>(
                  initialValue: _selectedExamTypeId,
                  style: const TextStyle(color: Colors.white),
                  dropdownColor: AppColors.surfaceElevated,
                  decoration: const InputDecoration(
                    labelText: 'Exam Type',
                    prefixIcon:
                        Icon(Icons.category_outlined, color: AppColors.textTertiary),
                  ),
                  items: widget.examTypes.map((type) {
                    return DropdownMenuItem(
                      value: type.id,
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: type.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(type.name,
                              style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => _selectedExamTypeId = value);
                  },
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: _pickDate,
                  child: AbsorbPointer(
                    child: TextFormField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Date',
                        prefixIcon: const Icon(Icons.calendar_today_outlined,
                            color: AppColors.textTertiary),
                        hintText: _formatDate(_selectedDate),
                        hintStyle: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: _pickTime,
                        child: AbsorbPointer(
                          child: TextFormField(
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: 'Time',
                              prefixIcon: const Icon(Icons.access_time,
                                  color: AppColors.textTertiary),
                              hintText: _formatTime(_selectedTime),
                              hintStyle: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        initialValue: _durationMinutes,
                        style: const TextStyle(color: Colors.white),
                        dropdownColor: AppColors.surfaceElevated,
                        decoration: const InputDecoration(
                          labelText: 'Duration',
                          prefixIcon: Icon(Icons.timer_outlined,
                              color: AppColors.textTertiary),
                        ),
                        items: [60, 90, 120, 150, 180].map((mins) {
                          return DropdownMenuItem(
                            value: mins,
                            child: Text(
                              '${mins ~/ 60}${mins % 60 != 0 ? ".${((mins % 60) / 60 * 100).round()}" : ""}h',
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) setState(() => _durationMinutes = value);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _venueController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Venue',
                    hintText: 'e.g., Room 601, Level 6',
                    prefixIcon:
                        Icon(Icons.location_on_outlined, color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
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
                        onPressed: _saveExam,
                        child: Text(isEditing ? 'Update' : 'Add Exam'),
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

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: AppTheme.darkTheme,
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return Theme(
          data: AppTheme.darkTheme,
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  void _saveExam() {
    if (_formKey.currentState!.validate()) {
      final dateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

      final exam = Exam(
        id: widget.exam?.id,
        title: _titleController.text.trim(),
        courseCode: _courseCodeController.text.trim().isNotEmpty
            ? _courseCodeController.text.trim()
            : null,
        examTypeId: _selectedExamTypeId,
        dateTime: dateTime,
        durationMinutes: _durationMinutes,
        venue: _venueController.text.trim(),
        syllabus: widget.exam?.syllabus,
        isCompleted: widget.exam?.isCompleted ?? false,
        createdAt: widget.exam?.createdAt,
      );

      widget.onSave(exam);
      Navigator.of(context).pop();
    }
  }

  String _formatDate(DateTime dt) {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[dt.month]} ${dt.day}, ${dt.year}';
  }

  String _formatTime(TimeOfDay t) {
    final hour = t.hour == 0 ? 12 : (t.hour > 12 ? t.hour - 12 : t.hour);
    final ampm = t.hour >= 12 ? 'PM' : 'AM';
    return '$hour:${t.minute.toString().padLeft(2, '0')} $ampm';
  }
}
