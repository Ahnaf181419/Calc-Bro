import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/providers/flashcard_provider.dart';
import 'package:calc_bro/data/models/flashcard.dart';
import 'package:calc_bro/presentation/widgets/flashcard/flashcard_flip_card.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Study/review session with flip-card animation, progress indicator,
// and difficulty rating buttons (Hard / Good / Easy) that feed back
// into the spaced-repetition algorithm.
class FlashcardStudyScreen extends StatefulWidget {
  final String deckId;

  const FlashcardStudyScreen({super.key, required this.deckId});

  @override
  State<FlashcardStudyScreen> createState() => _FlashcardStudyScreenState();
}

class _FlashcardStudyScreenState extends State<FlashcardStudyScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<FlashcardProvider>();
      if (provider.studyQueue.isEmpty) {
        provider.startStudySession(widget.deckId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Consumer<FlashcardProvider>(
        builder: (context, provider, _) {
          if (provider.isStudyComplete) {
            return _buildSessionComplete(provider);
          }

          if (provider.studyQueue.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 64,
                    color: AppColors.success,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No cards due for review',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => context.go('/study/flashcards/${widget.deckId}'),
                    child: const Text('Back to Deck'),
                  ),
                ],
              ),
            );
          }

          final card = provider.studyQueue[provider.currentIndex];
          final total = provider.studyQueue.length;
          final current = provider.currentIndex + 1;

          return SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          provider.endStudySession();
                          context.go('/study/flashcards/${widget.deckId}');
                        },
                        icon: const Icon(Icons.close),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '$current of $total',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  '${((current - 1) / total * 100).toStringAsFixed(0)}%',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textTertiary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(3),
                              child: LinearProgressIndicator(
                                value: current / total,
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.08),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.info,
                                ),
                                minHeight: 4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: FlashcardFlipCard(
                      frontText: card.front,
                      backText: card.back,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildDifficultyButton(
                          label: 'Hard',
                          icon: Icons.close,
                          color: AppColors.destructive,
                          onPressed: () =>
                              provider.rateCard(card.id, Difficulty.hard),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDifficultyButton(
                          label: 'Good',
                          icon: Icons.check,
                          color: AppColors.warning,
                          onPressed: () =>
                              provider.rateCard(card.id, Difficulty.medium),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDifficultyButton(
                          label: 'Easy',
                          icon: Icons.done_all,
                          color: AppColors.success,
                          onPressed: () =>
                              provider.rateCard(card.id, Difficulty.easy),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDifficultyButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 0.5,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionComplete(FlashcardProvider provider) {
    final correct = provider.sessionCorrect;
    final total = provider.sessionTotal;
    final accuracy = total > 0 ? (correct / total * 100).toStringAsFixed(0) : '0';

    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.emoji_events_outlined,
                  size: 40,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Session Complete!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildResultStat('Cards', '$total', AppColors.info),
                  const SizedBox(width: 32),
                  _buildResultStat('Correct', '$correct', AppColors.success),
                  const SizedBox(width: 32),
                  _buildResultStat('Accuracy', '$accuracy%', AppColors.warning),
                ],
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    provider.endStudySession();
                    context.go('/study/flashcards/${widget.deckId}');
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
