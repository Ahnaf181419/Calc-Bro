import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/flashcard_deck.dart';
import 'package:calc_bro/data/models/flashcard.dart';
import 'package:calc_bro/data/repositories/flashcard_repository.dart';
import 'package:calc_bro/data/services/spaced_repetition_service.dart';

// ChangeNotifier provider for flashcard decks and study sessions.
// Manages a study queue with shuffling, card rating, and spaced repetition scheduling.
class FlashcardProvider extends ChangeNotifier {
  final FlashcardRepository _repository;
  final SpacedRepetitionService _srService = SpacedRepetitionService();

  bool _isLoading = true;
  String? _error;
  List<Flashcard> _studyQueue = []; // Cards queued for the current study session.
  int _currentIndex = 0; // Position in the study queue.
  int _sessionCorrect = 0;
  int _sessionTotal = 0;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<FlashcardDeck> get allDecks => _repository.decks;
  int get totalDueCards => _repository.getAllDueCardCount();
  List<Flashcard> get studyQueue => List.unmodifiable(_studyQueue);
  int get currentIndex => _currentIndex;
  int get sessionCorrect => _sessionCorrect;
  int get sessionTotal => _sessionTotal;
  bool get isStudyComplete => _studyQueue.isNotEmpty && _currentIndex >= _studyQueue.length;

  FlashcardProvider({required FlashcardRepository repository})
      : _repository = repository {
    _loadData();
  }

  Future<void> _loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.loadData();
    } catch (e) {
      _error = 'Failed to load flashcard data.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  FlashcardDeck? getDeckById(String id) => _repository.getDeckById(id);

  int getDueCount(String deckId) => _repository.getDueCards(deckId).length;

  List<Flashcard> getDeckCards(String deckId) =>
      _repository.getCardsForDeck(deckId);

  Map<String, dynamic> getDeckStats(String deckId) =>
      _repository.getDeckStats(deckId);

  Future<void> addDeck(FlashcardDeck deck) async {
    try {
      await _repository.addDeck(deck);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add deck.';
      notifyListeners();
    }
  }

  Future<void> updateDeck(FlashcardDeck deck) async {
    try {
      await _repository.updateDeck(deck);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update deck.';
      notifyListeners();
    }
  }

  Future<void> deleteDeck(String id) async {
    try {
      await _repository.deleteDeck(id);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete deck.';
      notifyListeners();
    }
  }

  Future<void> addCard(Flashcard card) async {
    try {
      await _repository.addCard(card);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add card.';
      notifyListeners();
    }
  }

  Future<void> updateCard(Flashcard card) async {
    try {
      await _repository.updateCard(card);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to update card.';
      notifyListeners();
    }
  }

  Future<void> deleteCard(String id) async {
    try {
      await _repository.deleteCard(id);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete card.';
      notifyListeners();
    }
  }

  // Starts a study session with due cards from a given deck, shuffled randomly.
  void startStudySession(String deckId) {
    _studyQueue = _repository.getDueCards(deckId)..shuffle();
    _currentIndex = 0;
    _sessionCorrect = 0;
    _sessionTotal = 0;
    notifyListeners();
  }

  // Rates the current card and schedules its next review via spaced repetition.
  // Hard-rated cards are not counted as correct.
  Future<void> rateCard(String cardId, Difficulty difficulty) async {
    final cardIndex = _studyQueue.indexWhere((c) => c.id == cardId);
    if (cardIndex == -1) return;

    final card = _studyQueue[cardIndex];
    final isCorrect = difficulty != Difficulty.hard;
    final nextReview = _srService.calculateNextReview(card, difficulty);

    final updated = card.copyWith(
      reviewCount: card.reviewCount + 1,
      correctCount: card.correctCount + (isCorrect ? 1 : 0),
      nextReviewDate: nextReview,
      difficulty: difficulty,
    );

    _studyQueue[cardIndex] = updated;
    _sessionTotal++;
    if (isCorrect) _sessionCorrect++;

    await _repository.updateCard(updated);

    _currentIndex++;
    notifyListeners();
  }

  void endStudySession() {
    _studyQueue = [];
    _currentIndex = 0;
    _sessionCorrect = 0;
    _sessionTotal = 0;
    notifyListeners();
  }
}
