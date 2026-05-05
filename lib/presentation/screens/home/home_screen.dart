import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';
import 'package:calc_bro/presentation/widgets/cgpa_card.dart';
import 'package:calc_bro/presentation/widgets/semester_card.dart';
import 'package:calc_bro/presentation/widgets/dialogs/target_calculator_dialog.dart';
import 'package:calc_bro/theme/app_theme.dart';
import 'package:calc_bro/presentation/screens/semester_detail/semester_detail_screen.dart';
import 'package:calc_bro/presentation/screens/cgpa_chart/cgpa_chart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<CgpaProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.white24,
                strokeWidth: 2,
              ),
            );
          }

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'CGPA Tracker',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Ahsanullah University of Science & Technology',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textTertiary,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _buildMenuButton(context, provider),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: CgpaCard(
                  cgpa: provider.cgpa,
                  totalCredits: provider.totalCredits,
                  semesterCount: provider.totalSemesters,
                  onChartPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const CgpaChartScreen(),
                      ),
                    );
                  },
                  onTargetPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => TargetCalculatorDialog(
                        currentCgpa: provider.cgpa,
                        totalCredits: provider.totalCredits,
                        onCalculateRequired: ({
                          required double targetCgpa,
                          required double nextSemesterCredits,
                        }) {
                          return provider.calculateRequiredGpa(
                            targetCgpa: targetCgpa,
                            nextSemesterCredits: nextSemesterCredits,
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Semesters',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _showAddSemesterDialog(context),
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
                              Icon(Icons.add, size: 16, color: Colors.white54),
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
              if (provider.semesters.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildEmptyState(context),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final semester = provider.semesters[index];
                      return SemesterCard(
                        semester: semester,
                        index: index,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => SemesterDetailScreen(
                                semesterId: semester.id,
                              ),
                            ),
                          );
                        },
                        onDelete: () {
                          provider.removeSemester(semester.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${semester.name} deleted'),
                              action: SnackBarAction(
                                label: 'Undo',
                                textColor: Colors.white,
                                onPressed: () {
                                  provider.addSemester(semester.name);
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                    childCount: provider.semesters.length,
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          );
        },
      ),
      floatingActionButton: Consumer<CgpaProvider>(
        builder: (context, provider, _) {
          return FloatingActionButton(
            onPressed: () => _showAddSemesterDialog(context),
            elevation: 8,
            shape: const CircleBorder(),
            child: const Icon(Icons.add, size: 28),
          );
        },
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, CgpaProvider provider) {
    return PopupMenuButton<String>(
      icon: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.glassMedium,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.glassBorder, width: 0.5),
        ),
        child: const Icon(Icons.more_horiz, color: Colors.white54, size: 20),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
      ),
      color: AppColors.surfaceElevated,
      onSelected: (value) async {
        if (value == 'clear') {
          final confirmed = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(
                    color: AppColors.glassBorder, width: 0.5),
              ),
              title: const Text('Clear All Data',
                  style: TextStyle(color: Colors.white)),
              content: const Text(
                'This will permanently delete all semesters and courses.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  style: TextButton.styleFrom(
                      foregroundColor: AppColors.destructive),
                  child: const Text('Clear All'),
                ),
              ],
            ),
          );
          if (confirmed == true && context.mounted) {
            await provider.clearAllData();
          }
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'clear',
          child: Row(
            children: [
              const Icon(Icons.delete_forever_outlined,
                  size: 18, color: AppColors.destructive),
              const SizedBox(width: 12),
              Text('Clear All Data',
                  style: TextStyle(
                      color: AppColors.destructive.withValues(alpha: 0.8))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.glassMedium,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.glassBorder,
                  width: 0.5,
                ),
              ),
              child: const Icon(
                Icons.school_outlined,
                size: 36,
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Semesters Yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add your first semester to start tracking your CGPA.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textTertiary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddSemesterDialog(BuildContext context) {
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title: const Text('Add Semester',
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
                  hintText: 'e.g., Year 1 Semester 1',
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
                    .addSemester(controller.text.trim());
                Navigator.of(context).pop();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
