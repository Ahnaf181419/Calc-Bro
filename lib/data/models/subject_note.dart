import 'package:uuid/uuid.dart';

// A user-written study note that can be tagged and optionally linked to a course.
// Supports pinning for quick access at the top of the notes list.
class SubjectNote {
  final String id;
  final String title;
  final String? courseCode; // Optional link to a course.
  final String content; // Markdown or plain text content.
  final List<String> tags; // User-defined tags for categorization.
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPinned; // Pinned notes appear first in the list.

  SubjectNote({
    String? id,
    required this.title,
    this.courseCode,
    this.content = '',
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isPinned = false,
  })  : id = id ?? const Uuid().v4(),
        tags = tags ?? [],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  SubjectNote copyWith({
    String? title,
    String? courseCode,
    String? content,
    List<String>? tags,
    DateTime? updatedAt,
    bool? isPinned,
  }) {
    return SubjectNote(
      id: id,
      title: title ?? this.title,
      courseCode: courseCode ?? this.courseCode,
      content: content ?? this.content,
      tags: tags ?? this.tags,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      isPinned: isPinned ?? this.isPinned,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SubjectNote &&
        other.id == id &&
        other.title == title &&
        other.courseCode == courseCode &&
        other.content == content &&
        _listEquals(other.tags, tags) &&
        other.isPinned == isPinned;
  }

  bool _listEquals(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(
        id,
        title,
        courseCode,
        content,
        Object.hashAll(tags),
        isPinned,
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'courseCode': courseCode,
      'content': content,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isPinned': isPinned,
    };
  }

  factory SubjectNote.fromJson(Map<String, dynamic> json) {
    return SubjectNote(
      id: json['id'] as String,
      title: json['title'] as String,
      courseCode: json['courseCode'] as String?,
      content: json['content'] as String? ?? '',
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : DateTime.now(),
      isPinned: json['isPinned'] as bool? ?? false,
    );
  }
}
