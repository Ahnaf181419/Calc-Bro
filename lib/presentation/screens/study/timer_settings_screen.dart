import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/models/pomodoro_settings.dart';
import 'package:calc_bro/presentation/providers/timer_provider.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Slider-based settings for focus duration, short/long break
// durations, and sessions-before-long-break count.
class TimerSettingsScreen extends StatefulWidget {
  const TimerSettingsScreen({super.key});

  @override
  State<TimerSettingsScreen> createState() => _TimerSettingsScreenState();
}

class _TimerSettingsScreenState extends State<TimerSettingsScreen> {
  late int _focusDuration;
  late int _shortBreakDuration;
  late int _longBreakDuration;
  late int _sessionsBeforeLongBreak;

  @override
  void initState() {
    super.initState();
    final provider = context.read<TimerProvider>();
    _focusDuration = provider.settings.focusDuration;
    _shortBreakDuration = provider.settings.shortBreakDuration;
    _longBreakDuration = provider.settings.longBreakDuration;
    _sessionsBeforeLongBreak = provider.settings.sessionsBeforeLongBreak;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Timer Settings')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          _buildSettingCard(
            title: 'Focus Duration',
            subtitle: '$_focusDuration minutes',
            icon: Icons.timer_outlined,
            color: AppColors.info,
            value: _focusDuration.toDouble(),
            min: 1,
            max: 120,
            divisions: 119,
            onChanged: (v) => setState(() => _focusDuration = v.round()),
          ),
          const SizedBox(height: 12),
          _buildSettingCard(
            title: 'Short Break',
            subtitle: '$_shortBreakDuration minutes',
            icon: Icons.coffee_outlined,
            color: AppColors.success,
            value: _shortBreakDuration.toDouble(),
            min: 1,
            max: 30,
            divisions: 29,
            onChanged: (v) => setState(() => _shortBreakDuration = v.round()),
          ),
          const SizedBox(height: 12),
          _buildSettingCard(
            title: 'Long Break',
            subtitle: '$_longBreakDuration minutes',
            icon: Icons.weekend_outlined,
            color: AppColors.warning,
            value: _longBreakDuration.toDouble(),
            min: 5,
            max: 60,
            divisions: 55,
            onChanged: (v) => setState(() => _longBreakDuration = v.round()),
          ),
          const SizedBox(height: 12),
          _buildSettingCard(
            title: 'Sessions Before Long Break',
            subtitle: '$_sessionsBeforeLongBreak sessions',
            icon: Icons.repeat_rounded,
            color: AppColors.orange,
            value: _sessionsBeforeLongBreak.toDouble(),
            min: 2,
            max: 10,
            divisions: 8,
            onChanged: (v) =>
                setState(() => _sessionsBeforeLongBreak = v.round()),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: _saveSettings,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.info,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'Save Settings',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required ValueChanged<double> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.glassMedium,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.glassBorder, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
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
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: color,
              inactiveTrackColor: AppColors.surfaceHigh,
              thumbColor: color,
              overlayColor: color.withValues(alpha: 0.12),
              trackHeight: 4,
              thumbShape:
                  const RoundSliderThumbShape(enabledThumbRadius: 8),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  void _saveSettings() {
    final provider = context.read<TimerProvider>();
    provider.updateSettings(PomodoroSettings(
      focusDuration: _focusDuration,
      shortBreakDuration: _shortBreakDuration,
      longBreakDuration: _longBreakDuration,
      sessionsBeforeLongBreak: _sessionsBeforeLongBreak,
    ));
    Navigator.pop(context);
  }
}
