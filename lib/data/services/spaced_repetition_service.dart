import 'package:calc_bro/data/models/flashcard.dart';

class SpacedRepetitionService {
  DateTime calculateNextReview(Flashcard card, Difficulty userRating) {
    final consecutiveCorrect = card.reviewCount > 0
        ? (card.correctCount / card.reviewCount * card.reviewCount).round()
        : 0;

    int days;
    switch (userRating) {
      case Difficulty.easy:
        days = 4 * (1 + (consecutiveCorrect ~/ 2));
      case Difficulty.medium:
        days = 2 * (1 + (consecutiveCorrect ~/ 3));
      case Difficulty.hard:
        days = 1;
    }

    return DateTime.now().add(Duration(days: days));
  }

  Difficulty suggestDifficulty(Flashcard card) {
    if (card.reviewCount == 0) return Difficulty.medium;
    final ratio = card.correctCount / card.reviewCount;
    if (ratio >= 0.8) return Difficulty.easy;
    if (ratio >= 0.5) return Difficulty.medium;
    return Difficulty.hard;
  }
}
