import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cgpa_provider.dart';
import '../models/semester.dart';
import '../models/course.dart';
import '../widgets/course_tile.dart';
import '../widgets/course_dialog.dart';
import '../theme/app_theme.dart';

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

        if (semester == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Semester')),
            body: const Center(child: Text('Semester not found')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(semester.name),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => _showEditSemesterDialog(context, semester),
              ),
            ],
          ),
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _buildHeader(semester),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Courses',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (semester.courses.isNotEmpty)
                        TextButton.icon(
                          onPressed: () =>
                              _showCourseDialog(context, semesterId),
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('Add'),
                        ),
                    ],
                  ),
                ),
              ),
              if (semester.courses.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildEmptyState(context, semesterId),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final course = semester.courses[index];
                      return CourseTile(
                        course: course,
                        onEdit: () =>
                            _showCourseDialog(context, semesterId, course),
                        onDelete: () => _deleteCourse(context, course),
                        onToggleClearance: () {
                          provider.toggleClearanceMode(semesterId, course.id);
                        },
                      );
                    },
                    childCount: semester.courses.length,
                  ),
                ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ),
          floatingActionButton: semester.courses.isEmpty
              ? null
              : FloatingActionButton(
                  onPressed: () => _showCourseDialog(context, semesterId),
                  child: const Icon(Icons.add),
                ),
        );
      },
    );
  }

  Widget _buildHeader(Semester semester) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryGreen.withOpacity(0.9),
            AppTheme.darkGreen.withOpacity(0.95),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryGreen.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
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
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      semester.isEmpty ? '-' : semester.gpa.toStringAsFixed(2),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      'GPA',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  Icons.credit_card_outlined,
                  '${semester.totalCredits.toStringAsFixed(1)}',
                  'Credits',
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.white.withOpacity(0.2),
                ),
                _buildStatItem(
                  Icons.grade_outlined,
                  semester.isEmpty
                      ? '-'
                      : semester.totalQualityPoints.toStringAsFixed(2),
                  'Quality Pts',
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.white.withOpacity(0.2),
                ),
                _buildStatItem(
                  Icons.percent,
                  _getCompletionRate(semester),
                  'Pass Rate',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 18),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  String _getCompletionRate(Semester semester) {
    if (semester.courses.isEmpty) return '-';
    final passedCourses =
        semester.courses.where((c) => c.grade.points >= 2.0).length;
    final rate = (passedCourses / semester.courses.length) * 100;
    return '${rate.toStringAsFixed(0)}%';
  }

  Widget _buildEmptyState(BuildContext context, String semesterId) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.gold.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.book_outlined,
                size: 56,
                color: AppTheme.darkGold,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Courses Added',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkGreen,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Add courses to calculate your semester GPA.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => _showCourseDialog(context, semesterId),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.gold,
                foregroundColor: AppTheme.darkGreen,
              ),
              icon: const Icon(Icons.add),
              label: const Text('Add First Course'),
            ),
          ],
        ),
      ),
    );
  }

  void _showCourseDialog(BuildContext context, String semesterId,
      [Course? course]) {
    showDialog(
      context: context,
      builder: (context) => CourseDialog(
        course: course,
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

  void _deleteCourse(BuildContext context, Course course) {
    final provider = context.read<CgpaProvider>();
    provider.removeCourse(semesterId, course.id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${course.title} deleted'),
        action: SnackBarAction(
          label: 'Undo',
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
        title: const Text('Edit Semester'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: controller,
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
