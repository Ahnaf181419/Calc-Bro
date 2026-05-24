import 'package:calc_bro/data/models/flashcard.dart';

// Implements a simple spaced repetition algorithm.
// The next review interval grows based on consecutive correct answers
// and the user's self-reported difficulty rating for each card.
class SpacedRepetitionService {
  // Calculates the next review date based on the user's difficulty rating.
  // Easy: interval grows faster (4 * n days), Hard: always 1 day.
  DateTime calculateNextReview(Flashcard card, Difficulty userRating) {
    // Approximate consecutive correct count from the card's history.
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

  // Suggests a difficulty based on the card's historical accuracy rate.
  // >= 80% correct -> easy, >= 50% -> medium, else hard.
  Difficulty suggestDifficulty(Flashcard card) {
    if (card.reviewCount == 0) return Difficulty.medium;
    final ratio = card.correctCount / card.reviewCount;
    if (ratio >= 0.8) return Difficulty.easy;
    if (ratio >= 0.5) return Difficulty.medium;
    return Difficulty.hard;
  }
}
