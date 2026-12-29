/// User-configurable timing for the offline campus planner.
class CampusPlanPreferences {
  final int commuteMinutes;
  final int preparationMinutes;
  final int arrivalBufferMinutes;

  const CampusPlanPreferences({
    this.commuteMinutes = 30,
    this.preparationMinutes = 30,
    this.arrivalBufferMinutes = 10,
  }) : assert(commuteMinutes >= 0 && commuteMinutes <= 240),
       assert(preparationMinutes >= 0 && preparationMinutes <= 180),
       assert(arrivalBufferMinutes >= 0 && arrivalBufferMinutes <= 120);

  Map<String, dynamic> toJson() => {
    'commuteMinutes': commuteMinutes,
    'preparationMinutes': preparationMinutes,
    'arrivalBufferMinutes': arrivalBufferMinutes,
  };

  factory CampusPlanPreferences.fromJson(Map<String, dynamic> json) {
    int read(String key, int fallback, int max) {
      final value = json[key];
      return value is int && value >= 0 && value <= max ? value : fallback;
    }

    return CampusPlanPreferences(
      commuteMinutes: read('commuteMinutes', 30, 240),
      preparationMinutes: read('preparationMinutes', 30, 180),
      arrivalBufferMinutes: read('arrivalBufferMinutes', 10, 120),
    );
  }
}
