import 'package:flutter/material.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Timer control bar: play/pause (large primary circle), stop,
// and skip buttons.
class SessionControls extends StatelessWidget {
  final bool isRunning;
  final bool isPaused;
  final VoidCallback onPlayPause;
  final VoidCallback onStop;
  final VoidCallback onSkip;

  const SessionControls({
    super.key,
    required this.isRunning,
    required this.isPaused,
    required this.onPlayPause,
    required this.onStop,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ControlButton(
          icon: Icons.stop_rounded,
          label: 'Stop',
          onTap: onStop,
          enabled: isRunning,
          color: AppColors.destructive,
        ),
        const SizedBox(width: 20),
        _PrimaryControlButton(
          isPaused: isPaused,
          isRunning: isRunning,
          onTap: onPlayPause,
        ),
        const SizedBox(width: 20),
        _ControlButton(
          icon: Icons.skip_next_rounded,
          label: 'Skip',
          onTap: onSkip,
          enabled: isRunning,
          color: AppColors.textSecondary,
        ),
      ],
    );
  }
}

class _PrimaryControlButton extends StatelessWidget {
  final bool isRunning;
  final bool isPaused;
  final VoidCallback onTap;

  const _PrimaryControlButton({
    required this.isRunning,
    required this.isPaused,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final IconData icon;
    if (!isRunning) {
      icon = Icons.play_arrow_rounded;
    } else if (isPaused) {
      icon = Icons.play_arrow_rounded;
    } else {
      icon = Icons.pause_rounded;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.2),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.black,
          size: 32,
        ),
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool enabled;
  final Color color;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.enabled,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Opacity(
        opacity: enabled ? 1.0 : 0.3,
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.12),
            border: Border.all(
              color: color.withValues(alpha: 0.25),
              width: 0.5,
            ),
          ),
          child: Icon(
            icon,
            color: color,
            size: 24,
          ),
        ),
      ),
    );
  }
}
