import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/data/models/syllabus_content.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/services/notification_service.dart';

// ChangeNotifier provider for exams and syllabus management.
// Coordinates exam CRUD with push notification scheduling.
class ExamProvider extends ChangeNotifier {
  final ExamRepository _repository;
  final NotificationService _notificationService;

  List<Exam> _exams = [];
  List<ExamType> _examTypes = [];
  bool _isLoading = true;
  String? _error;
  final Completer<void> _initCompleter = Completer<void>();

  List<Exam> get exams => _exams;
  List<ExamType> get examTypes => _examTypes;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Future<void> get initialized => _initCompleter.future;

  List<Exam> get upcomingExams => _repository.getUpcomingExams();
  List<Exam> get pastExams => _repository.getPastExams();
  Exam? get nextExam => _repository.getNextExam();
  int get daysUntilNextExam {
    final next = nextExam;
    if (next == null) return -1;
    return _repository.getDaysUntilExam(next);
  }

  // Average syllabus study progress across all exams that have topics defined.
  double get overallStudyProgress {
    if (_exams.isEmpty) return 0.0;
    final examsWithTopics = _exams.where((e) => e.syllabus.topics.isNotEmpty).toList();
    if (examsWithTopics.isEmpty) return 0.0;
    final totalProgress = examsWithTopics.fold<double>(
      0.0,
      (sum, exam) => sum + exam.syllabus.progressPercentage,
    );
    return totalProgress / examsWithTopics.length;
  }

  ExamProvider({
    required ExamRepository repository,
    required NotificationService notificationService,
  })  : _repository = repository,
        _notificationService = notificationService {
    _loadData();
  }

  Future<void> _loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _repository.loadData();
      await _repository.loadDefaultExamTypes();
      _exams = _repository.exams.toList();
      _examTypes = _repository.examTypes.toList();
    } catch (e) {
      _error = 'Failed to load exam data.';
    } finally {
      _isLoading = false;
      _initCompleter.complete();
      notifyListeners();
    }
  }

  Exam? getExamById(String id) => _repository.getExamById(id);
  ExamType? getExamTypeById(String id) => _repository.getExamTypeById(id);
  int getDaysUntilExam(Exam exam) => _repository.getDaysUntilExam(exam);
  int getGapDays(Exam exam1, Exam exam2) => _repository.getGapDays(exam1, exam2);

  List<Exam> getExamsForDate(DateTime date) => _repository.getExamsForDate(date);
  List<Exam> getExamsForWeek(DateTime weekStart) => _repository.getExamsForWeek(weekStart);

  Future<void> addExam(Exam exam) async {
    try {
      await _repository.addExam(exam);
      _refreshState();
      await _notificationService.scheduleExamNotifications(exam);
      _error = null;
    } catch (e) {
      _error = 'Failed to add exam.';
      notifyListeners();
    }
  }

  Future<void> updateExam(Exam exam) async {
    try {
      await _notificationService.cancelExamNotifications(exam.id);
      await _repository.updateExam(exam);
      _refreshState();
      if (!exam.isCompleted) {
        await _notificationService.scheduleExamNotifications(exam);
      }
      _error = null;
    } catch (e) {
      _error = 'Failed to update exam.';
      notifyListeners();
    }
  }

  Future<void> deleteExam(String id) async {
    try {
      await _notificationService.cancelExamNotifications(id);
      await _repository.deleteExam(id);
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to delete exam.';
      notifyListeners();
    }
  }

  Future<void> markExamCompleted(String id) async {
    try {
      await _notificationService.cancelExamNotifications(id);
      await _repository.markExamCompleted(id);
      _refreshState();
      _error = null;
    } catch (e) {
      _error = 'Failed to mark exam as completed.';
      notifyListeners();
    }
  }

  Future<void> toggleTopicStudied(String examId, String topicId) async {
    try {
      final exam = _repository.getExamById(examId);
      if (exam == null) return;
      final topic = exam.syllabus.topics.where((t) => t.id == topicId).firstOrNull;
      if (topic == null) return;
      await _repository.updateSyllabusTopic(
        examId: examId,
        topicId: topicId,
        isStudied: !topic.isStudied,
      );
      _refreshState();
    } catch (e) {
      _error = 'Failed to update topic.';
      notifyListeners();
    }
  }

  Future<void> toggleTopicPriority(String examId, String topicId) async {
    try {
      final exam = _repository.getExamById(examId);
      if (exam == null) return;
      final topic = exam.syllabus.topics.where((t) => t.id == topicId).firstOrNull;
      if (topic == null) return;
      await _repository.updateSyllabusTopic(
        examId: examId,
        topicId: topicId,
        isPriority: !topic.isPriority,
      );
      _refreshState();
    } catch (e) {
      _error = 'Failed to update topic.';
      notifyListeners();
    }
  }

  Future<void> addTopic(String examId, SyllabusTopic topic) async {
    try {
      await _repository.addSyllabusTopic(examId, topic);
      _refreshState();
    } catch (e) {
      _error = 'Failed to add topic.';
      notifyListeners();
    }
  }

  Future<void> removeTopic(String examId, String topicId) async {
    try {
      await _repository.removeSyllabusTopic(examId, topicId);
      _refreshState();
    } catch (e) {
      _error = 'Failed to remove topic.';
      notifyListeners();
    }
  }

  Future<void> addExamType(ExamType type) async {
    try {
      await _repository.addExamType(type);
      _examTypes = _repository.examTypes.toList();
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Failed to add exam type.';
      notifyListeners();
    }
  }

  Future<bool> deleteExamType(String id) async {
    try {
      final deleted = await _repository.deleteExamType(id);
      if (deleted) {
        _examTypes = _repository.examTypes.toList();
        _error = null;
        notifyListeners();
      }
      return deleted;
    } catch (e) {
      _error = 'Failed to delete exam type.';
      notifyListeners();
      return false;
    }
  }

  void _refreshState() {
    _exams = _repository.exams.toList();
    _examTypes = _repository.examTypes.toList();
    notifyListeners();
  }
}
