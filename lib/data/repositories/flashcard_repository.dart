import 'package:calc_bro/data/models/flashcard_deck.dart';
import 'package:calc_bro/data/models/flashcard.dart';
import 'package:calc_bro/data/services/storage_service.dart';

// Repository for flashcard decks and individual cards.
// Provides queries for due cards (based on spaced repetition scheduling)
// and deck statistics (accuracy, learned count, etc.).
class FlashcardRepository {
  final StorageService _storageService;
  List<FlashcardDeck> _decks = [];
  List<Flashcard> _cards = [];

  FlashcardRepository({required StorageService storageService})
      : _storageService = storageService;

  List<FlashcardDeck> get decks => List.unmodifiable(_decks);

  FlashcardDeck? getDeckById(String id) {
    for (final deck in _decks) {
      if (deck.id == id) return deck;
    }
    return null;
  }

  Future<void> loadData() async {
    _decks = await _storageService.loadFlashcardDecks();
    _cards = await _storageService.loadFlashcards();
  }

  Future<void> addDeck(FlashcardDeck deck) async {
    _decks.add(deck);
    await _saveDecks();
  }

  Future<void> updateDeck(FlashcardDeck deck) async {
    final index = _decks.indexWhere((d) => d.id == deck.id);
    if (index != -1) {
      _decks[index] = deck;
      await _saveDecks();
    }
  }

  // Deletes a deck and all cards belonging to it.
  Future<void> deleteDeck(String id) async {
    _decks.removeWhere((d) => d.id == id);
    _cards.removeWhere((c) => c.deckId == id);
    await _saveDecks();
    await _saveCards();
  }

  Future<void> addCard(Flashcard card) async {
    _cards.add(card);
    await _saveCards();
  }

  Future<void> updateCard(Flashcard card) async {
    final index = _cards.indexWhere((c) => c.id == card.id);
    if (index != -1) {
      _cards[index] = card;
      await _saveCards();
    }
  }

  Future<void> deleteCard(String id) async {
    _cards.removeWhere((c) => c.id == id);
    await _saveCards();
  }

  List<Flashcard> getCardsForDeck(String deckId) {
    return _cards.where((c) => c.deckId == deckId).toList();
  }

  // Cards whose next review date is null (new) or has passed.
  List<Flashcard> getDueCards(String deckId) {
    final now = DateTime.now();
    return _cards
        .where((c) =>
            c.deckId == deckId &&
            (c.nextReviewDate == null || c.nextReviewDate!.isBefore(now)))
        .toList();
  }

  int getAllDueCardCount() {
    final now = DateTime.now();
    return _cards
        .where((c) =>
            c.nextReviewDate == null || c.nextReviewDate!.isBefore(now))
        .length;
  }

  // Returns aggregate stats for a deck: total, learned (>=80% accuracy),
  // due today, and overall accuracy percentage.
  Map<String, dynamic> getDeckStats(String deckId) {
    final deckCards = getCardsForDeck(deckId);
    final total = deckCards.length;
    final now = DateTime.now();
    final learned = deckCards.where((c) {
      if (c.reviewCount == 0) return false;
      return c.correctCount / c.reviewCount >= 0.8;
    }).length;
    final dueToday = deckCards
        .where((c) =>
            c.nextReviewDate == null || c.nextReviewDate!.isBefore(now))
        .length;
    final totalReviews = deckCards.fold<int>(0, (sum, c) => sum + c.reviewCount);
    final totalCorrect = deckCards.fold<int>(0, (sum, c) => sum + c.correctCount);
    final accuracy = totalReviews > 0 ? (totalCorrect / totalReviews * 100) : 0.0;

    return {
      'total': total,
      'learned': learned,
      'dueToday': dueToday,
      'accuracy': accuracy,
    };
  }

  Future<void> _saveDecks() async {
    await _storageService.saveFlashcardDecks(_decks);
  }

  Future<void> _saveCards() async {
    await _storageService.saveFlashcards(_cards);
  }
}
