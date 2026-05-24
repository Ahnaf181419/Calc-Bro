import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:calc_bro/data/models/exam.dart';

// Manages local push notifications for exam reminders.
// Schedules three notifications per exam: 1-day-before, day-of, and 2-hours-before.
class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  // Maps exam IDs to their base notification ID in SharedPreferences.
  final Map<String, int> _examIdToNotificationId = {};
  int _nextNotificationId = 1;
  bool _initialized = false;
  // Callback invoked when the user taps a notification (routes to exam detail).
  static void Function(String examId)? onNotificationTap;

  Future<void> init() async {
    if (_initialized) return;

    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Dhaka'));

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    final settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    _initialized = true;
  }

  // Extracts exam ID from the notification payload and fires the callback.
  void _onNotificationTap(NotificationResponse response) {
    final payload = response.payload;
    if (payload != null && payload.startsWith('exam_')) {
      final examId = payload.substring(5);
      onNotificationTap?.call(examId);
    }
  }

  Future<bool> requestPermissions() async {
    if (kIsWeb) return false;
    if (!Platform.isAndroid && !Platform.isIOS) return false;

    if (Platform.isAndroid) {
      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      return await androidPlugin?.requestNotificationsPermission() ?? false;
    } else if (Platform.isIOS) {
      final iosPlugin = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      return await iosPlugin?.requestPermissions(alert: true, badge: true, sound: true) ??
          false;
    }
    return false;
  }

  // Allocates 3 consecutive notification IDs for one exam.
  int _getBaseId(String examId) {
    return _examIdToNotificationId.putIfAbsent(examId, () {
      final id = _nextNotificationId;
      _nextNotificationId += 3;
      return id;
    });
  }

  // Schedules 3 notifications for a single exam:
  // 1. Day before at 9:00 AM  2. Day of at 7:00 AM  3. 2 hours before.
  Future<void> scheduleExamNotifications(Exam exam) async {
    if (!_initialized) await init();

    final examTz = tz.TZDateTime.from(exam.dateTime, tz.local);
    final baseId = _getBaseId(exam.id);

    await _scheduleNotification(
      id: baseId,
      title: '${exam.title} tomorrow',
      body: 'At ${_formatTime(exam.dateTime)} - ${exam.venue}',
      scheduledDate: tz.TZDateTime.from(
        examTz.subtract(const Duration(days: 1)).copyWith(hour: 9, minute: 0),
        tz.local,
      ),
      payload: 'exam_${exam.id}',
    );

    await _scheduleNotification(
      id: baseId + 1,
      title: '${exam.title} TODAY',
      body: 'At ${_formatTime(exam.dateTime)} - ${exam.venue}',
      scheduledDate: tz.TZDateTime.from(
        examTz.copyWith(hour: 7, minute: 0),
        tz.local,
      ),
      payload: 'exam_${exam.id}',
    );

    final twoHoursBefore = examTz.subtract(const Duration(hours: 2));
    if (twoHoursBefore.isAfter(tz.TZDateTime.now(tz.local))) {
      await _scheduleNotification(
        id: baseId + 2,
        title: '${exam.title} in 2 hours',
        body: 'At ${_formatTime(exam.dateTime)} - ${exam.venue}',
        scheduledDate: tz.TZDateTime.from(twoHoursBefore, tz.local),
        payload: 'exam_${exam.id}',
      );
    }
  }

  Future<void> cancelExamNotifications(String examId) async {
    final baseId = _examIdToNotificationId[examId];
    if (baseId == null) return;
    await _plugin.cancel(baseId);
    await _plugin.cancel(baseId + 1);
    await _plugin.cancel(baseId + 2);
  }

  Future<void> cancelAllNotifications() async {
    await _plugin.cancelAll();
  }

  // Re-schedules notifications for all upcoming, uncompleted exams.
  Future<void> rescheduleAllNotifications(List<Exam> exams) async {
    await cancelAllNotifications();
    final now = DateTime.now();
    for (final exam in exams) {
      if (!exam.isCompleted && exam.dateTime.isAfter(now)) {
        await scheduleExamNotifications(exam);
      }
    }
  }

  Future<void> _scheduleNotification({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledDate,
    String? payload,
  }) async {
    if (scheduledDate.isBefore(tz.TZDateTime.now(tz.local))) return;

    const androidDetails = AndroidNotificationDetails(
      'exam_reminders',
      'Exam Reminders',
      channelDescription: 'Notifications for upcoming exams',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();
    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      scheduledDate,
      details,
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  String _formatTime(DateTime dt) {
    return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
