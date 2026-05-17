import 'package:uuid/uuid.dart';

class SyllabusTopic {
  final String id;
  final String title;
  final String? description;
  final bool isPriority;
  final bool isStudied;
  final List<String> subtopics;

  SyllabusTopic({
    String? id,
    required this.title,
    this.description,
    this.isPriority = false,
    this.isStudied = false,
    this.subtopics = const [],
  }) : id = id ?? const Uuid().v4();

  SyllabusTopic copyWith({
    String? title,
    String? description,
    bool? isPriority,
    bool? isStudied,
    List<String>? subtopics,
  }) {
    return SyllabusTopic(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      isPriority: isPriority ?? this.isPriority,
      isStudied: isStudied ?? this.isStudied,
      subtopics: subtopics ?? this.subtopics,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SyllabusTopic &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.isPriority == isPriority &&
        other.isStudied == isStudied &&
        _listEquals(other.subtopics, subtopics);
  }

  @override
  int get hashCode =>
      Object.hash(id, title, description, isPriority, isStudied, Object.hashAll(subtopics));

  static bool _listEquals(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isPriority': isPriority,
      'isStudied': isStudied,
      'subtopics': subtopics,
    };
  }

  factory SyllabusTopic.fromJson(Map<String, dynamic> json) {
    return SyllabusTopic(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      isPriority: json['isPriority'] as bool? ?? false,
      isStudied: json['isStudied'] as bool? ?? false,
      subtopics: (json['subtopics'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );
  }
}

class SyllabusContent {
  final String id;
  final String rawText;
  final List<SyllabusTopic> topics;
  final DateTime lastEdited;

  SyllabusContent({
    String? id,
    this.rawText = '',
    this.topics = const [],
    DateTime? lastEdited,
  })  : id = id ?? const Uuid().v4(),
        lastEdited = lastEdited ?? DateTime.now();

  double get progressPercentage {
    if (topics.isEmpty) return 0.0;
    final studied = topics.where((t) => t.isStudied).length;
    return (studied / topics.length) * 100;
  }

  int get totalTopics => topics.length;
  int get studiedTopics => topics.where((t) => t.isStudied).length;
  int get remainingTopics => totalTopics - studiedTopics;

  SyllabusContent copyWith({
    String? rawText,
    List<SyllabusTopic>? topics,
    DateTime? lastEdited,
  }) {
    return SyllabusContent(
      id: id,
      rawText: rawText ?? this.rawText,
      topics: topics ?? this.topics,
      lastEdited: lastEdited ?? DateTime.now(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SyllabusContent &&
        other.id == id &&
        other.rawText == rawText &&
        _topicListEquals(other.topics, topics);
  }

  @override
  int get hashCode => Object.hash(id, rawText, Object.hashAll(topics));

  static bool _topicListEquals(List<SyllabusTopic> a, List<SyllabusTopic> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'rawText': rawText,
      'topics': topics.map((t) => t.toJson()).toList(),
      'lastEdited': lastEdited.toIso8601String(),
    };
  }

  factory SyllabusContent.fromJson(Map<String, dynamic> json) {
    return SyllabusContent(
      id: json['id'] as String,
      rawText: json['rawText'] as String? ?? '',
      topics: (json['topics'] as List<dynamic>?)
              ?.map((t) => SyllabusTopic.fromJson(t as Map<String, dynamic>))
              .toList() ??
          [],
      lastEdited: json['lastEdited'] != null
          ? DateTime.parse(json['lastEdited'] as String)
          : DateTime.now(),
    );
  }
}
