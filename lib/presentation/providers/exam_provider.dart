import 'package:flutter/foundation.dart';
import 'package:calc_bro/data/models/exam.dart';
import 'package:calc_bro/data/models/exam_type.dart';
import 'package:calc_bro/data/models/syllabus_content.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/services/notification_service.dart';

class ExamProvider extends ChangeNotifier {
  final ExamRepository _repository;
  final NotificationService _notificationService;

  List<Exam> _exams = [];
  List<ExamType> _examTypes = [];
  bool _isLoading = true;

  List<Exam> get exams => _exams;
  List<ExamType> get examTypes => _examTypes;
  bool get isLoading => _isLoading;

  List<Exam> get upcomingExams => _repository.getUpcomingExams();
  List<Exam> get pastExams => _repository.getPastExams();
  Exam? get nextExam => _repository.getNextExam();
  int get daysUntilNextExam {
    final next = nextExam;
    if (next == null) return -1;
    return _repository.getDaysUntilExam(next);
  }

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
    notifyListeners();

    await _repository.loadData();
    await _repository.loadDefaultExamTypes();
    _exams = _repository.exams.toList();
    _examTypes = _repository.examTypes.toList();

    _isLoading = false;
    notifyListeners();
  }

  Exam? getExamById(String id) => _repository.getExamById(id);
  ExamType? getExamTypeById(String id) => _repository.getExamTypeById(id);
  int getDaysUntilExam(Exam exam) => _repository.getDaysUntilExam(exam);
  int getGapDays(Exam exam1, Exam exam2) => _repository.getGapDays(exam1, exam2);

  List<Exam> getExamsForDate(DateTime date) => _repository.getExamsForDate(date);
  List<Exam> getExamsForWeek(DateTime weekStart) => _repository.getExamsForWeek(weekStart);

  Future<void> addExam(Exam exam) async {
    await _repository.addExam(exam);
    _refreshState();
    await _notificationService.scheduleExamNotifications(exam);
  }

  Future<void> updateExam(Exam exam) async {
    await _notificationService.cancelExamNotifications(exam.id);
    await _repository.updateExam(exam);
    _refreshState();
    if (!exam.isCompleted) {
      await _notificationService.scheduleExamNotifications(exam);
    }
  }

  Future<void> deleteExam(String id) async {
    await _notificationService.cancelExamNotifications(id);
    await _repository.deleteExam(id);
    _refreshState();
  }

  Future<void> markExamCompleted(String id) async {
    await _notificationService.cancelExamNotifications(id);
    await _repository.markExamCompleted(id);
    _refreshState();
  }

  Future<void> toggleTopicStudied(String examId, String topicId) async {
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
  }

  Future<void> toggleTopicPriority(String examId, String topicId) async {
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
  }

  Future<void> addTopic(String examId, SyllabusTopic topic) async {
    await _repository.addSyllabusTopic(examId, topic);
    _refreshState();
  }

  Future<void> removeTopic(String examId, String topicId) async {
    await _repository.removeSyllabusTopic(examId, topicId);
    _refreshState();
  }

  Future<void> addExamType(ExamType type) async {
    await _repository.addExamType(type);
    _examTypes = _repository.examTypes.toList();
    notifyListeners();
  }

  Future<void> deleteExamType(String id) async {
    await _repository.deleteExamType(id);
    _examTypes = _repository.examTypes.toList();
    notifyListeners();
  }

  void _refreshState() {
    _exams = _repository.exams.toList();
    _examTypes = _repository.examTypes.toList();
    notifyListeners();
  }
}
