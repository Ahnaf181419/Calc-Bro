import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/services/export_service.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/presentation/providers/profile_provider.dart';
import 'package:calc_bro/presentation/widgets/export/export_button.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Export & Reports hub. Each card generates a PDF via ExportService
// and opens the share sheet. Reports are built from live provider data.
class ExportScreen extends StatelessWidget {
  const ExportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exportService = ExportService();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Export & Reports')),
      body: Consumer3<CgpaProvider, ExamProvider, ProfileProvider>(
        builder: (context, cgpaProvider, examProvider, profileProvider, _) {
          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              _buildExportCard(
                context,
                icon: Icons.school_outlined,
                iconColor: AppColors.info,
                title: 'CGPA Transcript',
                description:
                    'Semester-by-semester grades, GPA, and CGPA summary',
                button: ExportButton(
                  label: 'CGPA Transcript',
                  onGenerate: () => exportService.generateCgpaTranscript(
                    cgpaProvider.semesters,
                    cgpaProvider.gradingScale,
                    profileProvider.profile.name,
                  ),
                ),
              ),
              _buildExportCard(
                context,
                icon: Icons.calendar_today_outlined,
                iconColor: AppColors.warning,
                title: 'Exam Schedule',
                description:
                    'All upcoming and past exams with details and status',
                button: ExportButton(
                  label: 'Exam Schedule',
                  onGenerate: () => exportService.generateExamSchedule(
                    examProvider.exams,
                    examProvider.examTypes,
                  ),
                ),
              ),
              _buildExportCard(
                context,
                icon: Icons.checklist_outlined,
                iconColor: AppColors.success,
                title: 'Task Report',
                description:
                    'Completed vs pending tasks with completion rate',
                button: ExportButton(
                  label: 'Task Report',
                  onGenerate: () => exportService.generateTaskReport(
                    _buildTaskData(cgpaProvider),
                  ),
                ),
              ),
              _buildExportCard(
                context,
                icon: Icons.timer_outlined,
                iconColor: AppColors.orange,
                title: 'Study Statistics',
                description:
                    'Hours studied, streak, and subject breakdown',
                button: ExportButton(
                  label: 'Study Statistics',
                  onGenerate: () => exportService.generateStudyReport(
                    _buildStudyData(cgpaProvider),
                    0,
                    {},
                  ),
                ),
              ),
              _buildExportCard(
                context,
                icon: Icons.description_outlined,
                iconColor: const Color(0xFFBF5AF2),
                title: 'Full Academic Report',
                description: 'Everything combined into one document',
                button: ExportButton(
                  label: 'Full Academic Report',
                  onGenerate: () => exportService.generateFullReport(
                    semesters: cgpaProvider.semesters,
                    gradingScale: cgpaProvider.gradingScale,
                    profileName: profileProvider.profile.name,
                    exams: examProvider.exams,
                    examTypes: examProvider.examTypes,
                    tasks: _buildTaskData(cgpaProvider),
                    studySessions: _buildStudyData(cgpaProvider),
                    streak: 0,
                    studySettings: {},
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }

  List<Map<String, dynamic>> _buildTaskData(CgpaProvider cgpaProvider) {
    final tasks = <Map<String, dynamic>>[];
    for (final semester in cgpaProvider.semesters) {
      for (final course in semester.courses) {
        final points = course.effectivePoints(cgpaProvider.gradingScale);
        final isPassed = points >= 2.0;
        tasks.add({
          'title': course.title,
          'course': course.code.isEmpty ? semester.name : course.code,
          'dueDate': semester.name,
          'priority': points >= 3.5 ? 'high' : points >= 2.5 ? 'medium' : 'low',
          'status': isPassed ? 'completed' : 'pending',
        });
      }
    }
    return tasks;
  }

  List<Map<String, dynamic>> _buildStudyData(CgpaProvider cgpaProvider) {
    final sessions = <Map<String, dynamic>>[];
    for (final semester in cgpaProvider.semesters) {
      for (final course in semester.courses) {
        final points = course.effectivePoints(cgpaProvider.gradingScale);
        sessions.add({
          'course': course.code.isEmpty ? course.title : course.code,
          'durationMinutes': (points * 15).round(),
          'date': semester.name,
        });
      }
    }
    return sessions;
  }

  Widget _buildExportCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
    required Widget button,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            button,
          ],
        ),
      ),
    );
  }
}
