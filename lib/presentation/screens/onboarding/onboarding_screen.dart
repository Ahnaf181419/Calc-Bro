import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/models/university_profile.dart';
import 'package:calc_bro/theme/app_theme.dart';
import 'package:calc_bro/presentation/providers/profile_provider.dart';

// Two-page onboarding: welcome + setup (university name, grading
// scale preset, sample-data toggle). Runs once per install.
class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;
  final _universityController = TextEditingController(text: 'My University');
  String _selectedPresetId = 'us_4pt';
  bool _loadSampleData = true;

  @override
  void dispose() {
    _pageController.dispose();
    _universityController.dispose();
    super.dispose();
  }

  // Advance to the second (setup) page unless already there.
  void _nextPage() {
    if (_currentPage < 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  // Persist profile and flag onboarding as complete.
  void _complete() {
    final preset = GradingPresets.getById(_selectedPresetId);
    final profile = preset.toProfile(_universityController.text.trim());
    context.read<ProfileProvider>().completeOnboarding(profile);
    widget.onComplete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (page) =>
                    setState(() => _currentPage = page),
                children: [
                  _buildWelcomePage(),
                  _buildSetupPage(),
                ],
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomePage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                  color: AppColors.glassBorder, width: 0.5),
            ),
            child: const Icon(
              Icons.school_rounded,
              size: 50,
              color: AppColors.info,
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Welcome to StudyBro',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Your all-in-one academic companion.\nTrack grades, manage exams, and ace your studies.',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _nextPage,
              child: const Text('Get Started'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSetupPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          const Text(
            'Quick Setup',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tell us about your university',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 32),
          TextField(
            controller: _universityController,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: 'University Name',
              prefixIcon: Icon(Icons.account_balance, color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Grading Scale',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          ...GradingPresets.all.map((preset) => _buildPresetTile(preset)),
          const SizedBox(height: 24),
          _buildSampleDataToggle(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildPresetTile(GradingPreset preset) {
    final isSelected = _selectedPresetId == preset.id;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => setState(() => _selectedPresetId = preset.id),
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.info.withValues(alpha: 0.12)
                  : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? AppColors.info.withValues(alpha: 0.5)
                    : AppColors.glassBorder,
                width: isSelected ? 1.5 : 0.5,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        preset.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isSelected ? AppColors.info : Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        preset.description,
                        style: TextStyle(
                          fontSize: 12,
                          color: isSelected
                              ? AppColors.info.withValues(alpha: 0.7)
                              : AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  const Icon(Icons.check_circle, color: AppColors.info, size: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSampleDataToggle() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => setState(() => _loadSampleData = !_loadSampleData),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.glassBorder, width: 0.5),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(
                  value: _loadSampleData,
                  onChanged: (v) =>
                      setState(() => _loadSampleData = v ?? false),
                  activeColor: AppColors.info,
                  side: const BorderSide(color: AppColors.textTertiary),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Load sample data',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Add example semesters to explore the app',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Row(
        children: [
          if (_currentPage > 0)
            TextButton(
              onPressed: () => _pageController.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
              ),
              child: const Text('Back'),
            ),
          const Spacer(),
          Row(
            children: List.generate(
              2,
              (i) => Container(
                width: i == _currentPage ? 24 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: i == _currentPage
                      ? AppColors.info
                      : AppColors.textTertiary,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          const Spacer(),
          if (_currentPage == 1)
            ElevatedButton(
              onPressed: _complete,
              child: const Text('Done'),
            ),
        ],
      ),
    );
  }
}
