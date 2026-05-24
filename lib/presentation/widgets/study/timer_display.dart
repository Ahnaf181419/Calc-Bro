import 'dart:math';
import 'package:flutter/material.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Circular countdown timer with a CustomPaint progress ring and
// an animated label showing the current session type (FOCUS / SHORT
// BREAK / LONG BREAK).
class TimerDisplay extends StatelessWidget {
  final int remainingSeconds;
  final int totalSeconds;
  final SessionVisualType sessionType;
  final bool isRunning;

  const TimerDisplay({
    super.key,
    required this.remainingSeconds,
    required this.totalSeconds,
    required this.sessionType,
    this.isRunning = false,
  });

  Color get _activeColor {
    switch (sessionType) {
      case SessionVisualType.focus:
        return AppColors.info;
      case SessionVisualType.shortBreak:
        return AppColors.success;
      case SessionVisualType.longBreak:
        return AppColors.warning;
    }
  }

  String get _timeDisplay {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  double get _progress {
    if (totalSeconds == 0) return 0.0;
    return 1.0 - (remainingSeconds / totalSeconds);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width * 0.65;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _activeColor.withValues(alpha: 0.06),
              boxShadow: isRunning
                  ? [
                      BoxShadow(
                        color: _activeColor.withValues(alpha: 0.15),
                        blurRadius: 40,
                        spreadRadius: 10,
                      ),
                    ]
                  : null,
            ),
          ),
          SizedBox(
            width: size - 20,
            height: size - 20,
            child: CustomPaint(
              painter: _ProgressRingPainter(
                progress: _progress,
                color: _activeColor,
                backgroundColor: AppColors.surfaceHigh,
                strokeWidth: 6,
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  fontSize: size * 0.18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  letterSpacing: -1,
                ),
                child: Text(_timeDisplay),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: _activeColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 300),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _activeColor,
                    letterSpacing: 0.5,
                  ),
                  child: Text(_sessionLabel),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String get _sessionLabel {
    switch (sessionType) {
      case SessionVisualType.focus:
        return 'FOCUS';
      case SessionVisualType.shortBreak:
        return 'SHORT BREAK';
      case SessionVisualType.longBreak:
        return 'LONG BREAK';
    }
  }
}

enum SessionVisualType { focus, shortBreak, longBreak }

class _ProgressRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color backgroundColor;
  final double strokeWidth;

  _ProgressRingPainter({
    required this.progress,
    required this.color,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    if (progress > 0) {
      final progressPaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      final sweepAngle = 2 * pi * progress;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        sweepAngle,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ProgressRingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
