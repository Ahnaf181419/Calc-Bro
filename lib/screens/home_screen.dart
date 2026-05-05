import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cgpa_provider.dart';
import '../widgets/cgpa_card.dart';
import '../widgets/semester_card.dart';
import '../widgets/target_calculator_dialog.dart';
import '../theme/app_theme.dart';
import 'semester_detail_screen.dart';
import 'cgpa_chart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.school, size: 20),
            ),
            const SizedBox(width: 10),
            const Text('CGPA Tracker'),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) async {
              if (value == 'clear') {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Clear All Data'),
                    content: const Text(
                        'This will permanently delete all semesters and courses.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        style:
                            TextButton.styleFrom(foregroundColor: AppTheme.errorRed),
                        child: const Text('Clear All'),
                      ),
                    ],
                  ),
                );
                if (confirmed == true && context.mounted) {
                  await context.read<CgpaProvider>().clearAllData();
                }
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'clear',
                child: Row(
                  children: [
                    Icon(Icons.delete_forever_outlined,
                        size: 20, color: AppTheme.errorRed),
                    SizedBox(width: 12),
                    Text('Clear All Data',
                        style: TextStyle(color: AppTheme.errorRed)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<CgpaProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppTheme.primaryGreen),
            );
          }

          return CustomScrollView(
            slivers: [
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
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Semesters',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (provider.semesters.isNotEmpty)
                        TextButton.icon(
                          onPressed: () => _showAddSemesterDialog(context),
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('Add'),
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
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          );
        },
      ),
      floatingActionButton: Consumer<CgpaProvider>(
        builder: (context, provider, child) {
          return FloatingActionButton.extended(
            onPressed: () => _showAddSemesterDialog(context),
            icon: const Icon(Icons.add),
            label: const Text('Add Semester'),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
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
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.school_outlined,
                size: 64,
                color: AppTheme.primaryGreen,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Semesters Yet',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkGreen,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Start by adding your first semester to track your academic progress.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => _showAddSemesterDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('Add First Semester'),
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
        title: const Text('Add Semester'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: controller,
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
                context.read<CgpaProvider>().addSemester(controller.text.trim());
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
