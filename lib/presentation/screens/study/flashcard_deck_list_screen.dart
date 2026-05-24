import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/providers/flashcard_provider.dart';
import 'package:calc_bro/data/models/flashcard_deck.dart';
import 'package:calc_bro/presentation/widgets/flashcard/deck_card.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Grid of flashcard decks showing name, card count, due count,
// and a progress bar. Tapping opens the deck detail screen.
class FlashcardDeckListScreen extends StatelessWidget {
  const FlashcardDeckListScreen({super.key});

  static const List<int> deckColors = [
    0xFF42A5F5,
    0xFFAB47BC,
    0xFFEF5350,
    0xFF26A69A,
    0xFFFF7043,
    0xFF5C6BC0,
    0xFF66BB6A,
    0xFFFFCA28,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Flashcards'),
      ),
      body: Consumer<FlashcardProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.info),
            );
          }

          final decks = provider.allDecks;

          if (decks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.style_outlined,
                    size: 64,
                    color: AppColors.textTertiary,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No flashcard decks yet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Create a deck to start studying',
                    style: TextStyle(color: AppColors.textTertiary),
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: decks.length,
            itemBuilder: (context, index) {
              final deck = decks[index];
              final cards = provider.getDeckCards(deck.id);
              final dueCount = provider.getDueCount(deck.id);
              final stats = provider.getDeckStats(deck.id);

              return DeckCard(
                deck: deck,
                cardCount: cards.length,
                dueCount: dueCount,
                learnedCount: stats['learned'] as int,
                onTap: () => context.go('/study/flashcards/${deck.id}'),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDeckDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showCreateDeckDialog(BuildContext context) {
    final nameController = TextEditingController();
    final codeController = TextEditingController();
    int selectedColorIndex = 0;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Create Deck'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Deck Name',
                  hintText: 'e.g., Biology Chapter 5',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: codeController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Course Code (optional)',
                  hintText: 'e.g., BIO 101',
                ),
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Color',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(deckColors.length, (index) {
                  final isSelected = index == selectedColorIndex;
                  return GestureDetector(
                    onTap: () =>
                        setDialogState(() => selectedColorIndex = index),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Color(deckColors[index]),
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(color: Colors.white, width: 2.5)
                            : null,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isNotEmpty) {
                  final deck = FlashcardDeck(
                    name: nameController.text.trim(),
                    courseCode: codeController.text.trim().isEmpty
                        ? null
                        : codeController.text.trim(),
                    color: deckColors[selectedColorIndex],
                  );
                  context.read<FlashcardProvider>().addDeck(deck);
                  Navigator.pop(context);
                }
              },
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }
}
