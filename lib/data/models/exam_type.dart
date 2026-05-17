import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class ExamType {
  final String id;
  final String name;
  final int colorValue;
  final String icon;
  final bool isDefault;

  ExamType({
    String? id,
    required this.name,
    required this.colorValue,
    this.icon = '📝',
    this.isDefault = false,
  }) : id = id ?? const Uuid().v4();

  Color get color => Color(colorValue);

  ExamType copyWith({
    String? name,
    int? colorValue,
    String? icon,
    bool? isDefault,
  }) {
    return ExamType(
      id: id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      icon: icon ?? this.icon,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ExamType &&
        other.id == id &&
        other.name == name &&
        other.colorValue == colorValue &&
        other.icon == icon &&
        other.isDefault == isDefault;
  }

  @override
  int get hashCode => Object.hash(id, name, colorValue, icon, isDefault);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'colorValue': colorValue,
      'icon': icon,
      'isDefault': isDefault,
    };
  }

  factory ExamType.fromJson(Map<String, dynamic> json) {
    return ExamType(
      id: json['id'] as String,
      name: json['name'] as String,
      colorValue: json['colorValue'] as int,
      icon: json['icon'] as String? ?? '📝',
      isDefault: json['isDefault'] as bool? ?? false,
    );
  }

  static List<ExamType> get defaults => [
        ExamType(
          name: 'Midterm',
          colorValue: 0xFFFFD60A,
          icon: '📋',
          isDefault: true,
        ),
        ExamType(
          name: 'Final',
          colorValue: 0xFFFF453A,
          icon: '📝',
          isDefault: true,
        ),
        ExamType(
          name: 'Quiz',
          colorValue: 0xFF5AC8FA,
          icon: '❓',
          isDefault: true,
        ),
        ExamType(
          name: 'Lab Exam',
          colorValue: 0xFF30D158,
          icon: '🔬',
          isDefault: true,
        ),
        ExamType(
          name: 'Assignment',
          colorValue: 0xFFBF5AF2,
          icon: '📄',
          isDefault: true,
        ),
        ExamType(
          name: 'Presentation',
          colorValue: 0xFFFF375F,
          icon: '🎤',
          isDefault: true,
        ),
      ];
}
