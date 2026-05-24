import 'package:uuid/uuid.dart';

// A named collection of flashcards, typically for one subject or course.
// Tracks aggregate review statistics across all cards in the deck.
class FlashcardDeck {
  final String id;
  final String name;
  final String? courseCode; // Optional link to a course.
  final int color; // ARGB color for visual identification.
  final DateTime createdAt;
  final DateTime? lastReviewed; // Last time any card in the deck was reviewed.
  final int totalReviews; // Total review count across all cards.

  FlashcardDeck({
    String? id,
    required this.name,
    this.courseCode,
    this.color = 0xFF42A5F5,
    DateTime? createdAt,
    this.lastReviewed,
    this.totalReviews = 0,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  FlashcardDeck copyWith({
    String? name,
    String? courseCode,
    int? color,
    DateTime? lastReviewed,
    int? totalReviews,
  }) {
    return FlashcardDeck(
      id: id,
      name: name ?? this.name,
      courseCode: courseCode ?? this.courseCode,
      color: color ?? this.color,
      createdAt: createdAt,
      lastReviewed: lastReviewed ?? this.lastReviewed,
      totalReviews: totalReviews ?? this.totalReviews,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FlashcardDeck &&
        other.id == id &&
        other.name == name &&
        other.courseCode == courseCode &&
        other.color == color &&
        other.lastReviewed == lastReviewed &&
        other.totalReviews == totalReviews;
  }

  @override
  int get hashCode => Object.hash(
        id,
        name,
        courseCode,
        color,
        lastReviewed,
        totalReviews,
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'courseCode': courseCode,
      'color': color,
      'createdAt': createdAt.toIso8601String(),
      'lastReviewed': lastReviewed?.toIso8601String(),
      'totalReviews': totalReviews,
    };
  }

  factory FlashcardDeck.fromJson(Map<String, dynamic> json) {
    return FlashcardDeck(
      id: json['id'] as String,
      name: json['name'] as String,
      courseCode: json['courseCode'] as String?,
      color: json['color'] as int? ?? 0xFF42A5F5,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      lastReviewed: json['lastReviewed'] != null
          ? DateTime.parse(json['lastReviewed'] as String)
          : null,
      totalReviews: json['totalReviews'] as int? ?? 0,
    );
  }
}
