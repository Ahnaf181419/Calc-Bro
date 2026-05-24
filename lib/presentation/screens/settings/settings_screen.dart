import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/presentation/providers/profile_provider.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';
import 'package:calc_bro/data/models/university_profile.dart';
import 'package:calc_bro/theme/app_theme.dart';

// University name, grading scale, and destructive data-clearing
// actions. Inline dialogs keep the list simple.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Consumer<ProfileProvider>(
        builder: (context, profileProvider, _) {
          final profile = profileProvider.profile;
          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              _buildSectionHeader('University'),
              _buildTile(
                icon: Icons.account_balance_outlined,
                title: 'University Name',
                subtitle: profile.name,
                onTap: () => _editUniversityName(context, profileProvider),
              ),
              _buildTile(
                icon: Icons.grade_outlined,
                title: 'Grading Scale',
                subtitle: GradingPresets.getById(profile.gradingPresetId).name,
                onTap: () => _showGradingScalePicker(context, profileProvider),
              ),
              const SizedBox(height: 16),
              _buildSectionHeader('Data'),
              _buildTile(
                icon: Icons.delete_sweep_outlined,
                title: 'Clear CGPA Data',
                subtitle: 'Remove all semesters and courses',
                onTap: () => _confirmClearCgpa(context),
                isDestructive: true,
              ),
              _buildTile(
                icon: Icons.delete_forever_outlined,
                title: 'Clear All Data',
                subtitle: 'Remove everything and reset app',
                onTap: () => _confirmClearAll(context),
                isDestructive: true,
              ),
              const SizedBox(height: 32),
              Center(
                child: Text(
                  'StudyBro v1.0.0',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textTertiary,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textTertiary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? AppColors.destructive : Colors.white70,
        size: 22,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? AppColors.destructive : Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: AppColors.textTertiary),
      ),
      trailing: isDestructive
          ? null
          : const Icon(Icons.chevron_right, color: AppColors.textTertiary, size: 20),
      onTap: onTap,
    );
  }

  // Opens an AlertDialog to rename the university.
  void _editUniversityName(
      BuildContext context, ProfileProvider provider) {
    final controller = TextEditingController(text: provider.profile.name);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title:
            const Text('University Name', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(labelText: 'Name'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                provider.updateUniversityName(controller.text.trim());
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // Radio-list dialog that switches the grading preset.
  void _showGradingScalePicker(
      BuildContext context, ProfileProvider provider) {
    String selected = provider.profile.gradingPresetId;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
          ),
          title: const Text('Grading Scale',
              style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: GradingPresets.all.map((preset) {
              final isSelected = selected == preset.id;
              return RadioListTile<String>(
                value: preset.id,
                groupValue: selected,
                title: Text(
                  preset.name,
                  style: TextStyle(
                    color: isSelected ? AppColors.info : Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  preset.description,
                  style: const TextStyle(
                      fontSize: 11, color: AppColors.textTertiary),
                ),
                activeColor: AppColors.info,
                onChanged: (v) => setState(() => selected = v!),
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final preset = GradingPresets.getById(selected);
                provider.updateProfile(preset.toProfile(provider.profile.name));
                Navigator.pop(context);
              },
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );
  }

  // Destructive — calls CgpaProvider.clearCgpaData().
  void _confirmClearCgpa(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title: const Text('Clear CGPA Data?',
            style: TextStyle(color: Colors.white)),
        content: const Text(
          'This will remove all semesters and courses. This cannot be undone.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<CgpaProvider>().clearCgpaData();
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.destructive),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  // Destructive — calls CgpaProvider.clearAllData() and resets the app.
  void _confirmClearAll(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title: const Text('Clear All Data?',
            style: TextStyle(color: Colors.white)),
        content: const Text(
          'This will remove everything and reset the app. This cannot be undone.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<CgpaProvider>().clearAllData();
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.destructive),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }
}
