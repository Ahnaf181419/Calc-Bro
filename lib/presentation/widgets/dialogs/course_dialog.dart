import 'package:flutter/material.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Create/edit dialog for a course: title, code, credit hours,
// grade label (from the active grading scale), and a clearance
// mode toggle that caps the max grade at B (3.00).
class CourseDialog extends StatefulWidget {
  final Course? course;
  final Function(Course) onSave;
  final Map<String, double> gradingScale;

  const CourseDialog({
    super.key,
    this.course,
    required this.onSave,
    required this.gradingScale,
  });

  @override
  State<CourseDialog> createState() => _CourseDialogState();
}

class _CourseDialogState extends State<CourseDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _codeController;
  late double _credits;
  late String _gradeLabel;
  late bool _clearanceMode;

  final List<double> _creditOptions = [0.75, 1.0, 1.5, 2.0, 3.0, 4.0];

  List<String> get _gradeLabels =>
      widget.gradingScale.keys.toList().reversed.toList();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.course?.title ?? '');
    _codeController = TextEditingController(text: widget.course?.code ?? '');
    _credits = widget.course?.credits ?? 3.0;
    _gradeLabel = widget.course?.gradeLabel ?? _gradeLabels.first;
    _clearanceMode = widget.course?.clearanceMode ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.course != null;

    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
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
                      isEditing ? 'Edit Course' : 'Add Course',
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
                const SizedBox(height: 6),
                Text(
                  isEditing
                      ? 'Update course details'
                      : 'Enter course information',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _titleController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Course Title',
                    hintText: 'e.g., Data Structures',
                    prefixIcon: Icon(Icons.book_outlined,
                        color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter course title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _codeController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Course Code',
                    hintText: 'e.g., CSE 2101',
                    prefixIcon: Icon(Icons.tag, color: AppColors.textTertiary),
                  ),
                  textCapitalization: TextCapitalization.characters,
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<double>(
                  initialValue: _credits,
                  style: const TextStyle(color: Colors.white),
                  dropdownColor: AppColors.surfaceElevated,
                  decoration: const InputDecoration(
                    labelText: 'Credit Hours',
                    prefixIcon: Icon(Icons.credit_card_outlined,
                        color: AppColors.textTertiary),
                  ),
                  items: _creditOptions.map((credit) {
                    return DropdownMenuItem(
                      value: credit,
                      child: Text(
                        '$credit credits',
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => _credits = value);
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _gradeLabel,
                  style: const TextStyle(color: Colors.white),
                  dropdownColor: AppColors.surfaceElevated,
                  decoration: InputDecoration(
                    labelText: 'Grade',
                    prefixIcon: Icon(Icons.grade_outlined,
                        color: AppColors.textTertiary),
                  ),
                  items: _gradeLabels.map((label) {
                    final points = widget.gradingScale[label] ?? 0.0;
                    return DropdownMenuItem(
                      value: label,
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppColors.gradeColor(points),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            label,
                            style: const TextStyle(color: Colors.white),
                          ),
                          const Spacer(),
                          Text(
                            points.toStringAsFixed(2),
                            style: TextStyle(
                              color: AppColors.textTertiary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => _gradeLabel = value);
                  },
                ),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.orange.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.orange.withValues(alpha: 0.15),
                      width: 0.5,
                    ),
                  ),
                  child: CheckboxListTile(
                    value: _clearanceMode,
                    onChanged: (value) {
                      setState(() => _clearanceMode = value ?? false);
                    },
                    title: const Text(
                      'Clearance Mode',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.orange,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: const Text(
                      'Max grade capped at B (3.00)',
                      style: TextStyle(
                          fontSize: 12, color: AppColors.textTertiary),
                    ),
                    secondary: Icon(
                      Icons.shield_outlined,
                      color: AppColors.orange.withValues(alpha: 0.6),
                      size: 20,
                    ),
                    activeColor: AppColors.orange,
                    checkboxShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                  ),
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
                    const SizedBox(height: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _saveCourse,
                        child: Text(isEditing ? 'Update' : 'Add Course'),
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

  void _saveCourse() {
    if (_formKey.currentState!.validate()) {
      final course = Course(
        id: widget.course?.id,
        title: _titleController.text.trim(),
        code: _codeController.text.trim(),
        credits: _credits,
        gradeLabel: _gradeLabel,
        clearanceMode: _clearanceMode,
      );
      widget.onSave(course);
      Navigator.of(context).pop();
    }
  }
}
