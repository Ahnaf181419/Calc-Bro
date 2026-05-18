import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/services/notification_service.dart';
import 'package:calc_bro/app/app.dart';
import 'package:calc_bro/presentation/router/app_router.dart';

void main() {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      if (kReleaseMode) {
        debugPrint('FlutterError: ${details.exceptionAsString()}');
      }
    };

    try {
      final storageService = StorageService();
      await storageService.init();

      final cgpaRepository = CgpaRepository(storageService: storageService);
      final examRepository = ExamRepository(storageService: storageService);

      final notificationService = NotificationService();
      await notificationService.init();

      NotificationService.onNotificationTap = (examId) {
        appRouter.push('/exams/$examId');
      };

      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
      );

      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

      runApp(App(
        repository: cgpaRepository,
        examRepository: examRepository,
        notificationService: notificationService,
        storageService: storageService,
      ));
    } catch (e, stack) {
      debugPrint('Fatal initialization error: $e\n$stack');
      runApp(const _ErrorApp());
    }
  }, (error, stack) {
    debugPrint('Uncaught async error: $error\n$stack');
  });
}

class _ErrorApp extends StatelessWidget {
  const _ErrorApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 24),
                const Text(
                  'Something went wrong',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Please restart the app. If the problem persists, try reinstalling.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.white54),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
