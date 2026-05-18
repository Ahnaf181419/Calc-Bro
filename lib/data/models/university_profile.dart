class UniversityProfile {
  final String name;
  final Map<String, double> gradingScale;
  final double minCredits;
  final double maxCredits;
  final String gradingPresetId;

  UniversityProfile({
    required this.name,
    required this.gradingScale,
    this.minCredits = 0.75,
    this.maxCredits = 6.0,
    this.gradingPresetId = 'us_4pt',
  });

  List<String> get gradeLabels =>
      gradingScale.keys.toList().reversed.toList();

  double? getPointsForGrade(String label) => gradingScale[label];

  UniversityProfile copyWith({
    String? name,
    Map<String, double>? gradingScale,
    double? minCredits,
    double? maxCredits,
    String? gradingPresetId,
  }) {
    return UniversityProfile(
      name: name ?? this.name,
      gradingScale: gradingScale ?? this.gradingScale,
      minCredits: minCredits ?? this.minCredits,
      maxCredits: maxCredits ?? this.maxCredits,
      gradingPresetId: gradingPresetId ?? this.gradingPresetId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'gradingScale': gradingScale,
      'minCredits': minCredits,
      'maxCredits': maxCredits,
      'gradingPresetId': gradingPresetId,
    };
  }

  factory UniversityProfile.fromJson(Map<String, dynamic> json) {
    return UniversityProfile(
      name: json['name'] as String? ?? 'My University',
      gradingScale: (json['gradingScale'] as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, (v as num).toDouble())),
      minCredits: (json['minCredits'] as num?)?.toDouble() ?? 0.75,
      maxCredits: (json['maxCredits'] as num?)?.toDouble() ?? 6.0,
      gradingPresetId: json['gradingPresetId'] as String? ?? 'us_4pt',
    );
  }

  static UniversityProfile get defaultProfile =>
      GradingPresets.getById('us_4pt').toProfile('My University');
}

class GradingPreset {
  final String id;
  final String name;
  final String description;
  final Map<String, double> scale;

  const GradingPreset({
    required this.id,
    required this.name,
    required this.description,
    required this.scale,
  });

  UniversityProfile toProfile([String universityName = 'My University']) {
    return UniversityProfile(
      name: universityName,
      gradingScale: scale,
      gradingPresetId: id,
    );
  }
}

class GradingPresets {
  static const List<GradingPreset> all = [
    GradingPreset(
      id: 'us_4pt',
      name: 'US 4.0 Scale',
      description: 'Standard US grading (A=4.0, B=3.0, C=2.0)',
      scale: {
        'A+': 4.0, 'A': 4.0, 'A-': 3.7,
        'B+': 3.3, 'B': 3.0, 'B-': 2.7,
        'C+': 2.3, 'C': 2.0, 'C-': 1.7,
        'D+': 1.3, 'D': 1.0,
        'F': 0.0,
      },
    ),
    GradingPreset(
      id: 'aust',
      name: 'AUST Scale',
      description: 'Ahsanullah University (A+=4.0, 0.25 steps)',
      scale: {
        'A+': 4.0, 'A': 3.75, 'A-': 3.50,
        'B+': 3.25, 'B': 3.00, 'B-': 2.75,
        'C+': 2.50, 'C': 2.25,
        'D': 2.00,
        'F': 0.0,
      },
    ),
    GradingPreset(
      id: 'indian_10',
      name: 'Indian 10-Point',
      description: 'Indian university (O=10, A+=9, ...)',
      scale: {
        'O': 10.0, 'A+': 9.0, 'A': 8.0,
        'B+': 7.0, 'B': 6.0,
        'C': 5.0,
        'P': 4.0,
        'F': 0.0,
      },
    ),
    GradingPreset(
      id: 'uk_classification',
      name: 'UK Classification',
      description: 'UK system mapped to GPA equivalent',
      scale: {
        'First': 4.0,
        'Upper 2:1': 3.5,
        'Lower 2:2': 3.0,
        'Third': 2.5,
        'Pass': 2.0,
        'Fail': 0.0,
      },
    ),
    GradingPreset(
      id: 'bangladesh_standard',
      name: 'Bangladesh Standard',
      description: 'Common BD university scale (0.25 steps)',
      scale: {
        'A+': 4.0, 'A': 3.75, 'A-': 3.50,
        'B+': 3.25, 'B': 3.00, 'B-': 2.75,
        'C+': 2.50, 'C': 2.25, 'C-': 2.00,
        'D': 1.75,
        'F': 0.0,
      },
    ),
  ];

  static GradingPreset getById(String id) {
    return all.firstWhere(
      (p) => p.id == id,
      orElse: () => all.first,
    );
  }
}
