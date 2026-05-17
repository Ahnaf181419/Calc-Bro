import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/services/notification_service.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/presentation/router/app_router.dart';
import 'package:calc_bro/theme/app_theme.dart';

class App extends StatelessWidget {
  final CgpaRepository repository;
  final ExamRepository examRepository;
  final NotificationService notificationService;

  const App({
    super.key,
    required this.repository,
    required this.examRepository,
    required this.notificationService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => CgpaProvider(repository: repository),
        ),
        ChangeNotifierProvider(
          create: (context) => ExamProvider(
            repository: examRepository,
            notificationService: notificationService,
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'CGPA Tracker',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: appRouter,
      ),
    );
  }
}
