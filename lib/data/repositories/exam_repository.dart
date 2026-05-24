import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/data/models/syllabus_content.dart';
import 'package:calc_bro/data/services/storage_service.dart';

// Repository for exam data, exam types, and syllabus tracking.
// Provides filtered queries (upcoming, past, by date/week/semester/type).
class ExamRepository {
  final StorageService _storageService;
  List<Exam> _exams = [];
  List<ExamType> _examTypes = [];

  ExamRepository({required StorageService storageService})
      : _storageService = storageService;

  List<Exam> get exams => List.unmodifiable(_exams);
  List<ExamType> get examTypes => List.unmodifiable(_examTypes);

  Exam? getExamById(String id) {
    for (final exam in _exams) {
      if (exam.id == id) return exam;
    }
    return null;
  }

  ExamType? getExamTypeById(String id) {
    for (final type in _examTypes) {
      if (type.id == id) return type;
    }
    return null;
  }

  List<Exam> getUpcomingExams() {
    final now = DateTime.now();
    return _exams
        .where((e) => !e.isCompleted && e.dateTime.isAfter(now))
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  List<Exam> getPastExams() {
    final now = DateTime.now();
    return _exams
        .where((e) => e.isCompleted || e.dateTime.isBefore(now))
        .toList()
      ..sort((a, b) => b.dateTime.compareTo(a.dateTime));
  }

  List<Exam> getExamsBySemester(String tag) {
    return _exams.where((e) => e.semesterTag == tag).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  List<Exam> getExamsByType(String typeId) {
    return _exams.where((e) => e.examTypeId == typeId).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  Exam? getNextExam() {
    final upcoming = getUpcomingExams();
    return upcoming.isEmpty ? null : upcoming.first;
  }

  Duration? getTimeUntilNextExam() {
    final next = getNextExam();
    if (next == null) return null;
    return next.dateTime.difference(DateTime.now());
  }

  int getDaysUntilExam(Exam exam) {
    final now = DateTime.now();
    final examDate = DateTime(exam.dateTime.year, exam.dateTime.month, exam.dateTime.day);
    final today = DateTime(now.year, now.month, now.day);
    return examDate.difference(today).inDays;
  }

  // Number of calendar days between two exams (absolute value).
  int getGapDays(Exam exam1, Exam exam2) {
    final date1 = DateTime(exam1.dateTime.year, exam1.dateTime.month, exam1.dateTime.day);
    final date2 = DateTime(exam2.dateTime.year, exam2.dateTime.month, exam2.dateTime.day);
    return date2.difference(date1).inDays.abs();
  }

  List<Exam> getExamsForDate(DateTime date) {
    return _exams.where((e) {
      return e.dateTime.year == date.year &&
          e.dateTime.month == date.month &&
          e.dateTime.day == date.day;
    }).toList();
  }

  List<Exam> getExamsForWeek(DateTime weekStart) {
    final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
    final weekEnd = start.add(const Duration(days: 7));
    return _exams.where((e) {
      final examDate = DateTime(
        e.dateTime.year, e.dateTime.month, e.dateTime.day,
      );
      return !examDate.isBefore(start) && examDate.isBefore(weekEnd);
    }).toList();
  }

  Future<void> loadData() async {
    final examsResult = await _storageService.loadExams();
    final typesResult = await _storageService.loadExamTypes();

    final hadStoredExams = await _storageService.hasKey(
      StorageService.examsKey,
    );
    final hadStoredTypes = await _storageService.hasKey(
      StorageService.examTypesKey,
    );

    _exams = examsResult;
    _examTypes = typesResult;

    _dataLoadFailed = (hadStoredExams && examsResult.isEmpty) ||
        (hadStoredTypes && typesResult.isEmpty);
  }

  bool _dataLoadFailed = false;
  bool get dataLoadFailed => _dataLoadFailed;

  // Populates default exam types if none exist and data didn't fail to load.
  Future<void> loadDefaultExamTypes() async {
    if (_examTypes.isEmpty && !_dataLoadFailed) {
      _examTypes = ExamType.defaults;
      await _saveExamTypes();
    }
  }

  Future<void> addExam(Exam exam) async {
    _exams.add(exam);
    await _saveExams();
  }

  Future<void> updateExam(Exam exam) async {
    final index = _exams.indexWhere((e) => e.id == exam.id);
    if (index != -1) {
      _exams[index] = exam;
      await _saveExams();
    }
  }

  Future<void> deleteExam(String id) async {
    _exams.removeWhere((e) => e.id == id);
    await _saveExams();
  }

  Future<void> markExamCompleted(String id) async {
    final index = _exams.indexWhere((e) => e.id == id);
    if (index != -1) {
      _exams[index] = _exams[index].copyWith(isCompleted: true);
      await _saveExams();
    }
  }

  Future<void> addExamType(ExamType type) async {
    _examTypes.add(type);
    await _saveExamTypes();
  }

  bool isExamTypeInUse(String typeId) {
    return _exams.any((e) => e.examTypeId == typeId);
  }

  // Deletes an exam type only if no exams reference it.
  Future<bool> deleteExamType(String id) async {
    if (isExamTypeInUse(id)) return false;
    _examTypes.removeWhere((t) => t.id == id);
    await _saveExamTypes();
    return true;
  }

  // Updates a single syllabus topic's studied/priority flags.
  Future<void> updateSyllabusTopic({
    required String examId,
    required String topicId,
    bool? isStudied,
    bool? isPriority,
  }) async {
    final index = _exams.indexWhere((e) => e.id == examId);
    if (index == -1) return;

    final exam = _exams[index];
    final topicIndex = exam.syllabus.topics.indexWhere((t) => t.id == topicId);
    if (topicIndex == -1) return;

    final updatedTopics = List<SyllabusTopic>.from(exam.syllabus.topics);
    updatedTopics[topicIndex] = updatedTopics[topicIndex].copyWith(
      isStudied: isStudied,
      isPriority: isPriority,
    );

    _exams[index] = exam.copyWith(
      syllabus: exam.syllabus.copyWith(topics: updatedTopics),
    );
    await _saveExams();
  }

  Future<void> addSyllabusTopic(String examId, SyllabusTopic topic) async {
    final index = _exams.indexWhere((e) => e.id == examId);
    if (index == -1) return;

    final exam = _exams[index];
    final updatedTopics = List<SyllabusTopic>.from(exam.syllabus.topics)..add(topic);
    _exams[index] = exam.copyWith(
      syllabus: exam.syllabus.copyWith(topics: updatedTopics),
    );
    await _saveExams();
  }

  Future<void> removeSyllabusTopic(String examId, String topicId) async {
    final index = _exams.indexWhere((e) => e.id == examId);
    if (index == -1) return;

    final exam = _exams[index];
    final updatedTopics = exam.syllabus.topics.where((t) => t.id != topicId).toList();
    _exams[index] = exam.copyWith(
      syllabus: exam.syllabus.copyWith(topics: updatedTopics),
    );
    await _saveExams();
  }

  Future<void> updateSyllabusRawText(String examId, String rawText) async {
    final index = _exams.indexWhere((e) => e.id == examId);
    if (index == -1) return;

    _exams[index] = _exams[index].copyWith(
      syllabus: _exams[index].syllabus.copyWith(rawText: rawText),
    );
    await _saveExams();
  }

  Future<void> _saveExams() async {
    await _storageService.saveExams(_exams);
  }

  Future<void> _saveExamTypes() async {
    await _storageService.saveExamTypes(_examTypes);
  }
}
