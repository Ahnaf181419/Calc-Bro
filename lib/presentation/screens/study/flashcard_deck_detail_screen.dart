import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:calc_bro/presentation/providers/flashcard_provider.dart';
import 'package:calc_bro/data/models/flashcard_deck.dart';
import 'package:calc_bro/data/models/flashcard.dart';
import 'package:calc_bro/presentation/screens/study/flashcard_card_editor.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Deck detail: stats header (total/learned/due/accuracy), a "Start
// Review" button when cards are due, and a scrollable list of cards
// with inline edit/delete. FAB adds new cards.
class FlashcardDeckDetailScreen extends StatelessWidget {
  final String deckId;

  const FlashcardDeckDetailScreen({super.key, required this.deckId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Deck'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'edit') {
                _showEditDeckDialog(context);
              } else if (value == 'delete') {
                _confirmDeleteDeck(context);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Text('Edit Deck'),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete Deck',
                  style: TextStyle(color: AppColors.destructive),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<FlashcardProvider>(
        builder: (context, provider, _) {
          final deck = provider.getDeckById(deckId);
          if (deck == null) {
            return const Center(child: Text('Deck not found'));
          }

          final cards = provider.getDeckCards(deckId);
          final stats = provider.getDeckStats(deckId);
          final dueCount = stats['dueToday'] as int;
          final total = stats['total'] as int;
          final learned = stats['learned'] as int;
          final accuracy = stats['accuracy'] as double;

          return ListView(
            padding: const EdgeInsets.only(bottom: 100),
            children: [
              _buildStatsHeader(deck, total, learned, dueCount, accuracy),
              if (dueCount > 0)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        provider.startStudySession(deckId);
                        context.go('/study/flashcards/$deckId/study');
                      },
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text('Start Review ($dueCount due)'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(deck.color),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Cards',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '$total card${total != 1 ? 's' : ''}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (cards.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Column(
                    children: [
                      Icon(
                        Icons.add_card,
                        size: 48,
                        color: AppColors.textTertiary,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'No cards in this deck',
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Tap + to add flashcards',
                        style: TextStyle(color: AppColors.textTertiary),
                      ),
                    ],
                  ),
                )
              else
                ...cards.map((card) => _buildCardTile(context, provider, card)),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCardSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildStatsHeader(
      FlashcardDeck deck, int total, int learned, int dueToday, double accuracy) {
    return Container(
      margin: const EdgeInsets.all(16),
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
                width: 4,
                height: 28,
                decoration: BoxDecoration(
                  color: Color(deck.color),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deck.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (deck.courseCode != null)
                      Text(
                        deck.courseCode!,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStatItem('Total', '$total', AppColors.info),
              const SizedBox(width: 16),
              _buildStatItem('Learned', '$learned', AppColors.success),
              const SizedBox(width: 16),
              _buildStatItem('Due', '$dueToday', AppColors.warning),
              const SizedBox(width: 16),
              _buildStatItem('Accuracy', '${accuracy.toStringAsFixed(0)}%', AppColors.orange),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardTile(
      BuildContext context, FlashcardProvider provider, Flashcard card) {
    return Dismissible(
      key: Key(card.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
            ),
            title: const Text('Delete Card'),
            content: const Text(
              'Delete this flashcard?',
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
                child: const Text('Delete'),
              ),
            ],
          ),
        );
      },
      onDismissed: (direction) => provider.deleteCard(card.id),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.destructive.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.destructive.withValues(alpha: 0.3),
            width: 0.5,
          ),
        ),
        child: const Icon(Icons.delete_outline, color: AppColors.destructive),
      ),
      child: GestureDetector(
        onTap: () => _showEditCardSheet(context, card),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.glassMedium,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.glassBorder, width: 0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                card.front,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Text(
                card.back,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddCardSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => FlashcardCardEditor(
        deckId: deckId,
        onSave: (front, back) {
          final card = Flashcard(
            deckId: deckId,
            front: front,
            back: back,
          );
          context.read<FlashcardProvider>().addCard(card);
        },
      ),
    );
  }

  void _showEditCardSheet(BuildContext context, Flashcard card) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => FlashcardCardEditor(
        deckId: deckId,
        initialFront: card.front,
        initialBack: card.back,
        onSave: (front, back) {
          final updated = card.copyWith(front: front, back: back);
          context.read<FlashcardProvider>().updateCard(updated);
        },
      ),
    );
  }

  void _showEditDeckDialog(BuildContext context) {
    final provider = context.read<FlashcardProvider>();
    final deck = provider.getDeckById(deckId);
    if (deck == null) return;

    final nameController = TextEditingController(text: deck.name);
    final codeController =
        TextEditingController(text: deck.courseCode ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Deck'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Deck Name',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: codeController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Course Code (optional)',
              ),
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
                final updated = deck.copyWith(
                  name: nameController.text.trim(),
                  courseCode: codeController.text.trim().isEmpty
                      ? null
                      : codeController.text.trim(),
                );
                provider.updateDeck(updated);
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteDeck(BuildContext context) {
    final provider = context.read<FlashcardProvider>();
    final deck = provider.getDeckById(deckId);
    if (deck == null) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.glassBorder, width: 0.5),
        ),
        title: const Text('Delete Deck'),
        content: Text(
          'Delete "${deck.name}" and all its cards?',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              provider.deleteDeck(deckId);
              Navigator.of(context).pop();
              context.go('/study/flashcards');
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.destructive),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
