// Configurable university profile with name and grading scale.
// The grading scale is a map from letter grade label to numeric point value.
class UniversityProfile {
  final String name;
  final Map<String, double> gradingScale;
  final double minCredits;
  final double maxCredits;
  final String gradingPresetId; // References the GradingPreset used.

  UniversityProfile({
    required this.name,
    required this.gradingScale,
    this.minCredits = 0.75,
    this.maxCredits = 6.0,
    this.gradingPresetId = 'us_4pt',
  });

  // Grade labels sorted descending (highest grade first).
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

// A named grading scale preset (e.g., "US 4.0 Scale", "AUST Scale").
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

  // Converts this preset into a full UniversityProfile with a given name.
  UniversityProfile toProfile([String universityName = 'My University']) {
    return UniversityProfile(
      name: universityName,
      gradingScale: scale,
      gradingPresetId: id,
    );
  }
}

// Registry of built-in grading scale presets for various university systems.
class GradingPresets {
  static const List<GradingPreset> all = [
    // US 4.0 scale: A+=4.0, A=4.0, A-=3.7, B+=3.3, etc.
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
    // AUST (Ahsanullah University of Science and Technology) scale.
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
    // Indian 10-point scale: O=10, A+=9, A=8, etc.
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
    // UK degree classification mapped to GPA equivalents.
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
    // Common Bangladeshi university scale with 0.25 grade steps.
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

  // Looks up a preset by its unique ID. Falls back to the first preset.
  static GradingPreset getById(String id) {
    return all.firstWhere(
      (p) => p.id == id,
      orElse: () => all.first,
    );
  }
}
