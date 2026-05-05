import 'package:flutter/material.dart';
import '../models/course.dart';
import '../models/grade.dart';
import '../theme/app_theme.dart';

class CourseDialog extends StatefulWidget {
  final Course? course;
  final Function(Course) onSave;

  const CourseDialog({
    super.key,
    this.course,
    required this.onSave,
  });

  @override
  State<CourseDialog> createState() => _CourseDialogState();
}

class _CourseDialogState extends State<CourseDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _codeController;
  late double _credits;
  late Grade _grade;
  late bool _clearanceMode;

  final List<double> _creditOptions = [0.75, 1.0, 1.5, 2.0, 3.0, 4.0];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.course?.title ?? '');
    _codeController = TextEditingController(text: widget.course?.code ?? '');
    _credits = widget.course?.credits ?? 3.0;
    _grade = widget.course?.grade ?? Grade.a;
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
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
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
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryGreen.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.school_outlined,
                          color: AppTheme.primaryGreen,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isEditing ? 'Edit Course' : 'Add Course',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              isEditing ? 'Update course details'
                                  : 'Enter course information',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Course Title',
                      hintText: 'e.g., Data Structures',
                      prefixIcon: Icon(Icons.book_outlined),
                    ),
                    textCapitalization: TextCapitalization.words,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter course title';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _codeController,
                    decoration: const InputDecoration(
                      labelText: 'Course Code (Optional)',
                      hintText: 'e.g., CSE 2101',
                      prefixIcon: Icon(Icons.tag),
                    ),
                    textCapitalization: TextCapitalization.characters,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<double>(
                    value: _credits,
                    decoration: const InputDecoration(
                      labelText: 'Credit Hours',
                      prefixIcon: Icon(Icons.credit_card_outlined),
                    ),
                    items: _creditOptions.map((credit) {
                      return DropdownMenuItem(
                        value: credit,
                        child: Text('$credit credits'),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _credits = value);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<Grade>(
                    value: _grade,
                    decoration: const InputDecoration(
                      labelText: 'Grade',
                      prefixIcon: Icon(Icons.grade_outlined),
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
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _grade = value);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.darkGold.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.darkGold.withOpacity(0.3),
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
                          color: AppTheme.darkGold,
                        ),
                      ),
                      subtitle: const Text(
                        'Maximum attainable grade is B (3.00)',
                        style: TextStyle(fontSize: 12),
                      ),
                      secondary: Icon(
                        Icons.shield_outlined,
                        color: AppTheme.darkGold.withOpacity(0.7),
                      ),
                      activeColor: AppTheme.darkGold,
                      checkboxShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _saveCourse,
                          child: Text(isEditing ? 'Update' : 'Add'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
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
        grade: _grade,
        clearanceMode: _clearanceMode,
      );
      widget.onSave(course);
      Navigator.of(context).pop();
    }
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
