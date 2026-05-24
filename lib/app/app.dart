import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/repositories/exam_repository.dart';
import 'package:calc_bro/data/repositories/task_repository.dart';
import 'package:calc_bro/data/repositories/study_repository.dart';
import 'package:calc_bro/data/repositories/flashcard_repository.dart';
import 'package:calc_bro/data/repositories/schedule_repository.dart';
import 'package:calc_bro/data/repositories/note_repository.dart';
import 'package:calc_bro/data/services/notification_service.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/data/models/university_profile.dart';
import 'package:calc_bro/presentation/providers/cgpa_provider.dart';
import 'package:calc_bro/presentation/providers/exam_provider.dart';
import 'package:calc_bro/presentation/providers/task_provider.dart';
import 'package:calc_bro/presentation/providers/profile_provider.dart';
import 'package:calc_bro/presentation/providers/timer_provider.dart';
import 'package:calc_bro/presentation/providers/note_provider.dart';
import 'package:calc_bro/presentation/providers/flashcard_provider.dart';
import 'package:calc_bro/presentation/providers/schedule_provider.dart';
import 'package:calc_bro/presentation/router/app_router.dart';
import 'package:calc_bro/theme/app_theme.dart';

// Root widget: wires up all repositories and services into Provider state,
// then renders MaterialApp.router with go_router and dark theme.
class App extends StatelessWidget {
  final CgpaRepository repository;
  final ExamRepository examRepository;
  final TaskRepository taskRepository;
  final StudyRepository studyRepository;
  final NoteRepository noteRepository;
  final FlashcardRepository flashcardRepository;
  final ScheduleRepository scheduleRepository;
  final NotificationService notificationService;
  final StorageService storageService;

  const App({
    super.key,
    required this.repository,
    required this.examRepository,
    required this.taskRepository,
    required this.studyRepository,
    required this.noteRepository,
    required this.flashcardRepository,
    required this.scheduleRepository,
    required this.notificationService,
    required this.storageService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Profile provider: manages university profile and onboarding state.
        ChangeNotifierProvider(
          create: (context) => ProfileProvider(
            storageService: storageService,
            isOnboardingComplete: storageService.isOnboardingCompleted,
          ),
        ),

        // CgpaProvider depends on ProfileProvider's grading scale.
        // ChangeNotifierProxyProvider automatically updates the scale when the profile changes.
        ChangeNotifierProxyProvider<ProfileProvider, CgpaProvider>(
          create: (context) => CgpaProvider(
            repository: repository,
            gradingScale: GradingPresets.getById('us_4pt').scale,
          ),
          update: (context, profile, previous) {
            final provider = previous ??
                CgpaProvider(
                  repository: repository,
                  gradingScale: profile.gradingScale,
                );
            provider.updateGradingScale(profile.gradingScale);
            return provider;
          },
        ),

        // Exam provider with notification service integration.
        ChangeNotifierProvider(
          create: (context) => ExamProvider(
            repository: examRepository,
            notificationService: notificationService,
          ),
        ),

        // Study timer / Pomodoro provider.
        ChangeNotifierProvider(
          create: (context) => TimerProvider(
            repository: studyRepository,
          ),
        ),

        // Notes provider.
        ChangeNotifierProvider(
          create: (context) => NoteProvider(
            repository: noteRepository,
          ),
        ),

        // Flashcards provider (decks + spaced repetition).
        ChangeNotifierProvider(
          create: (context) => FlashcardProvider(
            repository: flashcardRepository,
          ),
        ),

        // Weekly schedule provider.
        ChangeNotifierProvider(
          create: (context) => ScheduleProvider(
            repository: scheduleRepository,
          ),
        ),

        // Task manager provider.
        ChangeNotifierProvider(
          create: (context) => TaskProvider(
            repository: taskRepository,
          ),
        ),
      ],
      child: MaterialApp.router(
        title: 'StudyBro',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: appRouter,
      ),
    );
  }
}
