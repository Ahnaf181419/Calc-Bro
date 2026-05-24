import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/theme/app_theme.dart';

// CRUD for exam categories (Midterm, Final, Quiz, Viva, etc.).
// Default types cannot be deleted; custom types show a delete icon.
class ExamTypeManagerScreen extends StatefulWidget {
  const ExamTypeManagerScreen({super.key});

  @override
  State<ExamTypeManagerScreen> createState() => _ExamTypeManagerScreenState();
}

class _ExamTypeManagerScreenState extends State<ExamTypeManagerScreen> {
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exam Types'),
      ),
      body: Consumer<ExamProvider>(
        builder: (context, provider, _) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.examTypes.length + 1,
            itemBuilder: (context, index) {
              if (index == provider.examTypes.length) {
                return _buildAddTypeTile(context, provider);
              }
              final type = provider.examTypes[index];
              return _buildTypeTile(context, provider, type);
            },
          );
        },
      ),
    );
  }

  Widget _buildTypeTile(BuildContext context, ExamProvider provider, ExamType type) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.glassMedium,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.glassBorder, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: type.color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '${type.icon} ${type.name}',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const Spacer(),
            if (type.isDefault)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceHigh,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Default',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textTertiary,
                  ),
                ),
              )
            else
              GestureDetector(
                onTap: () async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: AppColors.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: const BorderSide(
                            color: AppColors.glassBorder, width: 0.5),
                      ),
                      title: const Text('Delete Type',
                          style: TextStyle(color: Colors.white)),
                      content: Text(
                        'Delete "${type.name}" exam type?',
                        style: const TextStyle(color: AppColors.textSecondary),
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
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  );
                  if (confirmed == true) {
                    final deleted = await provider.deleteExamType(type.id);
                    if (!deleted && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Cannot delete "${type.name}" — it is used by existing exams.',
                          ),
                        ),
                      );
                    }
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.destructive.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(Icons.delete_outline,
                      size: 16, color: AppColors.destructive),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddTypeTile(BuildContext context, ExamProvider provider) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTap: () => _showAddTypeDialog(context, provider),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.glassMedium.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.glassBorder.withValues(alpha: 0.5),
              width: 0.5,
            ),
          ),
          child: const Row(
            children: [
              Icon(Icons.add, color: AppColors.textTertiary, size: 18),
              SizedBox(width: 12),
              Text(
                'Add Custom Type',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddTypeDialog(BuildContext context, ExamProvider provider) {
    _nameController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title: const Text('Add Exam Type', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Type Name',
                hintText: 'e.g., Viva',
              ),
              textCapitalization: TextCapitalization.words,
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = _nameController.text.trim();
              if (name.isNotEmpty) {
                final colors = [
                  0xFF5AC8FA,
                  0xFF30D158,
                  0xFFFFD60A,
                  0xFFFF453A,
                  0xFFBF5AF2,
                  0xFFFF375F,
                  0xFF0A84FF,
                  0xFFFF9F0A,
                ];
                final colorValue = colors[provider.examTypes.length % colors.length];
                provider.addExamType(ExamType(
                  name: name,
                  colorValue: colorValue,
                ));
                _nameController.clear();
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
