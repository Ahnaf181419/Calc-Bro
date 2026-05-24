import 'package:uuid/uuid.dart';

// Self-assessed difficulty of a flashcard, used for spaced repetition scheduling.
enum Difficulty { easy, medium, hard }

// A single question-and-answer card within a flashcard deck.
// Tracks review history for spaced repetition algorithms.
class Flashcard {
  final String id;
  final String deckId; // References FlashcardDeck.id.
  final String front; // Question/prompt side.
  final String back; // Answer side.
  final Difficulty difficulty;
  final DateTime? nextReviewDate; // When this card should be reviewed next.
  final int reviewCount; // Total times reviewed.
  final int correctCount; // Total times answered correctly.
  final DateTime createdAt;

  Flashcard({
    String? id,
    required this.deckId,
    required this.front,
    required this.back,
    this.difficulty = Difficulty.medium,
    this.nextReviewDate,
    this.reviewCount = 0,
    this.correctCount = 0,
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  Flashcard copyWith({
    String? front,
    String? back,
    Difficulty? difficulty,
    DateTime? nextReviewDate,
    int? reviewCount,
    int? correctCount,
  }) {
    return Flashcard(
      id: id,
      deckId: deckId,
      front: front ?? this.front,
      back: back ?? this.back,
      difficulty: difficulty ?? this.difficulty,
      nextReviewDate: nextReviewDate ?? this.nextReviewDate,
      reviewCount: reviewCount ?? this.reviewCount,
      correctCount: correctCount ?? this.correctCount,
      createdAt: createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Flashcard &&
        other.id == id &&
        other.deckId == deckId &&
        other.front == front &&
        other.back == back &&
        other.difficulty == difficulty &&
        other.nextReviewDate == nextReviewDate &&
        other.reviewCount == reviewCount &&
        other.correctCount == correctCount;
  }

  @override
  int get hashCode => Object.hash(
        id,
        deckId,
        front,
        back,
        difficulty,
        nextReviewDate,
        reviewCount,
        correctCount,
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'deckId': deckId,
      'front': front,
      'back': back,
      'difficulty': difficulty.name,
      'nextReviewDate': nextReviewDate?.toIso8601String(),
      'reviewCount': reviewCount,
      'correctCount': correctCount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Flashcard.fromJson(Map<String, dynamic> json) {
    return Flashcard(
      id: json['id'] as String,
      deckId: json['deckId'] as String,
      front: json['front'] as String,
      back: json['back'] as String,
      difficulty: Difficulty.values.firstWhere(
        (d) => d.name == json['difficulty'],
        orElse: () => Difficulty.medium,
      ),
      nextReviewDate: json['nextReviewDate'] != null
          ? DateTime.parse(json['nextReviewDate'] as String)
          : null,
      reviewCount: json['reviewCount'] as int? ?? 0,
      correctCount: json['correctCount'] as int? ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }
}
