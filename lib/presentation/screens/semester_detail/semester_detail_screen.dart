import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';
import 'package:calc_bro/data/models/semester.dart';
import 'package:calc_bro/data/models/course.dart';
import 'package:calc_bro/core/utils/grading_utils.dart';
import 'package:calc_bro/presentation/widgets/course_tile.dart';
import 'package:calc_bro/presentation/widgets/dialogs/course_dialog.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Drill-down view of a single semester: header card with GPA,
// credits, quality points, pass rate, plus the list of courses
// with inline CRUD via CourseDialog.
class SemesterDetailScreen extends StatelessWidget {
  final String semesterId;

  const SemesterDetailScreen({
    super.key,
    required this.semesterId,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CgpaProvider>(
      builder: (context, provider, child) {
        final semester = provider.getSemesterById(semesterId);
        final gradingScale = provider.gradingScale;

        if (semester == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Semester')),
            body: const Center(
              child: Text('Semester not found',
                  style: TextStyle(color: AppColors.textSecondary)),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(
              semester.name,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined,
                    color: AppColors.textSecondary, size: 20),
                onPressed: () =>
                    _showEditSemesterDialog(context, semester),
              ),
            ],
          ),
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _buildHeader(semester, gradingScale),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Courses',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      if (semester.courses.isNotEmpty)
                        GestureDetector(
                          onTap: () =>
                              _showCourseDialog(context, semesterId, gradingScale),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.glassMedium,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppColors.glassBorder,
                                width: 0.5,
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.add,
                                    size: 16, color: Colors.white54),
                                SizedBox(width: 4),
                                Text(
                                  'Add',
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              if (semester.courses.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildEmptyState(context, semesterId, gradingScale),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final course = semester.courses[index];
                      return CourseTile(
                        course: course,
                        gradingScale: gradingScale,
                        onEdit: () =>
                            _showCourseDialog(context, semesterId, gradingScale, course),
                        onDelete: () => _deleteCourse(context, course),
                        onToggleClearance: () {
                          provider.toggleClearanceMode(
                              semesterId, course.id);
                        },
                      );
                    },
                    childCount: semester.courses.length,
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
          floatingActionButton: semester.courses.isEmpty
              ? null
              : FloatingActionButton(
                  onPressed: () =>
                      _showCourseDialog(context, semesterId, gradingScale),
                  elevation: 8,
                  shape: const CircleBorder(),
                  child: const Icon(Icons.add, size: 28),
                ),
        );
      },
    );
  }

  Widget _buildHeader(Semester semester, Map<String, double> gradingScale) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1A1A2E),
            Color(0xFF16213E),
            Color(0xFF0F3460),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.glassBorder,
          width: 0.5,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      semester.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${semester.courses.length} course${semester.courses.length != 1 ? 's' : ''}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.12),
                    width: 0.5,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      semester.isEmpty
                          ? '-'
                          : semester.gpa(gradingScale).toStringAsFixed(2),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'GPA',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.textTertiary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
                width: 0.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  semester.totalCredits(gradingScale).toStringAsFixed(1),
                  'Credits',
                ),
                Container(
                  width: 1,
                  height: 28,
                  color: Colors.white.withValues(alpha: 0.08),
                ),
                _buildStatItem(
                  semester.isEmpty
                      ? '-'
                      : semester.totalQualityPoints(gradingScale).toStringAsFixed(1),
                  'Quality Pts',
                ),
                Container(
                  width: 1,
                  height: 28,
                  color: Colors.white.withValues(alpha: 0.08),
                ),
                _buildStatItem(
                  _getPassRate(semester, gradingScale),
                  'Pass Rate',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.white.withValues(alpha: 0.4),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // Percentage of courses with grade points ≥ passing threshold.
  String _getPassRate(Semester semester, Map<String, double> gradingScale) {
    if (semester.courses.isEmpty) return '-';
    final passed = semester.courses
        .where((c) =>
            (gradingScale[c.gradeLabel] ?? 0.0) >=
            GradingUtils.passingGradePoints)
        .length;
    return '${((passed / semester.courses.length) * 100).toStringAsFixed(0)}%';
  }

  Widget _buildEmptyState(
      BuildContext context, String semesterId, Map<String, double> gradingScale) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.glassMedium,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.glassBorder,
                  width: 0.5,
                ),
              ),
              child: const Icon(
                Icons.book_outlined,
                size: 32,
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'No Courses Added',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add courses to calculate your semester GPA.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textTertiary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: () =>
                  _showCourseDialog(context, semesterId, gradingScale),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add First Course'),
            ),
          ],
        ),
      ),
    );
  }

  void _showCourseDialog(BuildContext context, String semesterId,
      Map<String, double> gradingScale,
      [Course? course]) {
    showDialog(
      context: context,
      builder: (context) => CourseDialog(
        course: course,
        gradingScale: gradingScale,
        onSave: (newCourse) {
          final provider = context.read<CgpaProvider>();
          if (course != null) {
            provider.updateCourse(semesterId, newCourse);
          } else {
            provider.addCourse(semesterId, newCourse);
          }
        },
      ),
    );
  }

  // Removes course with an undo snackbar.
  void _deleteCourse(BuildContext context, Course course) {
    final provider = context.read<CgpaProvider>();
    provider.removeCourse(semesterId, course.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${course.title} deleted'),
        action: SnackBarAction(
          label: 'Undo',
          textColor: Colors.white,
          onPressed: () {
            provider.addCourse(semesterId, course);
          },
        ),
      ),
    );
  }

  void _showEditSemesterDialog(BuildContext context, Semester semester) {
    final controller = TextEditingController(text: semester.name);
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title: const Text('Edit Semester',
            style: TextStyle(color: Colors.white)),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: controller,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Semester Name',
                ),
                textCapitalization: TextCapitalization.words,
                autofocus: true,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter semester name';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                context
                    .read<CgpaProvider>()
                    .updateSemesterName(semester.id, controller.text.trim());
                Navigator.of(context).pop();
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
