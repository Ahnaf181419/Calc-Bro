# CalcBro - Post-Review Fix Plan

> **Date:** 2026-05-17
> **Status:** In Progress

---

## Phase 1: Critical Fixes

### 1.1 Remove `clamp(0.0, 4.0)` from `calculateRequiredGpa`
- **File:** `lib/presentation/providers/cgpa_provider.dart:115`
- **Fix:** Remove `.clamp(0.0, 4.0)` so the "Target not achievable" warning can trigger
- **Also update:** `target_calculator_dialog.dart` to check the unclamped value correctly

### 1.2 Separate `clearCgpaData` from `clearAllData`
- **Files:** `lib/data/services/storage_service.dart`, `lib/data/repositories/cgpa_repository.dart`
- **Fix:** Add `clearCgpaData()` that only removes semesters key; keep `clearAllData()` as nuclear option
- **Update:** Home screen to call `clearCgpaData()` for the menu option

### 1.3 Add global error handlers to `main.dart`
- **File:** `lib/main.dart`
- **Fix:** Add `FlutterError.onError`, `PlatformDispatcher.instance.onError`, `runZonedGuarded`
- Wrap initialization in try-catch with fallback

---

## Phase 2: High-Priority Bug Fixes

### 2.1 Add try/catch error handling to both providers
- **Files:** `lib/presentation/providers/cgpa_provider.dart`, `lib/presentation/providers/exam_provider.dart`
- **Fix:** Add `String? _error` field, try/catch in all async methods, expose `errorMessage` getter

### 2.2 Fix undo logic to restore full semester with courses
- **File:** `lib/presentation/screens/home/home_screen.dart:162-175`
- **Fix:** Store full semester object in closure, add `restoreSemester()` to provider/repository that preserves ID and courses

### 2.3 Fix Dismissible key in syllabus_topic_tile
- **File:** `lib/presentation/widgets/exam/syllabus_topic_tile.dart:25`
- **Fix:** Use `ValueKey(topic.id)` instead of `ValueKey(title + isStudied.toString())`

### 2.4 Move TextEditingController out of build()
- **File:** `lib/presentation/screens/exam_routine/exam_type_manager_screen.dart:133`
- **Fix:** Convert to StatefulWidget, create controller in `initState`, dispose in `dispose`

### 2.5 Add null-safety for route parameters
- **File:** `lib/presentation/router/app_router.dart:76,109`
- **Fix:** Replace `state.pathParameters['id']!` with null check, redirect to `/home` or show error

### 2.6 Fix notification ID collisions
- **File:** `lib/data/services/notification_service.dart:62,73,86`
- **Fix:** Use a sequential counter-based ID mapping instead of hashCode

### 2.7 Fix orphaned exam types on delete
- **File:** `lib/data/repositories/exam_repository.dart:140-143`
- **Fix:** Check if any exam references the type before deletion; prevent or warn

### 2.8 Fix silent data loss on corrupted storage
- **File:** `lib/data/repositories/exam_repository.dart:97-107`
- **Fix:** Differentiate between "empty because fresh install" vs "empty because read failure"

### 2.9 Add Platform fallback in notification_service
- **File:** `lib/data/services/notification_service.dart:43-53`
- **Fix:** Add web/desktop fallback or guard with `kIsWeb` / Platform checks

---

## Phase 3: Code Quality & Type Safety

### 3.1 Extract duplicated `_getGradeLabel` to shared utility
- **Files:** `cgpa_card.dart:267-278`, `target_calculator_dialog.dart:341-352`
- **Fix:** Move to `lib/core/utils/grading_utils.dart`

### 3.2 Extract duplicated `_formatDate` / `_formatTime` to shared utility
- **Files:** `exam_routine_screen.dart`, `exam_detail_screen.dart`, `exam_card.dart`
- **Fix:** Create `lib/core/utils/date_formatters.dart`

### 3.3 Replace `dynamic` with proper types
- **Files:** `exam_detail_screen.dart:184`, `cgpa_chart_screen.dart:396`, `exam_week_tab.dart:114`, `exam_calendar_tab.dart:272`
- **Fix:** Add proper type parameters (`Exam`, `Semester`, `List<Exam>`)

### 3.4 Fix `DropdownButtonFormField` `initialValue` → `value`
- **Files:** `exam_dialog.dart:131,201`, `course_dialog.dart:129,199`
- **Fix:** Replace `initialValue` with `value` parameter

### 3.5 Fix `debugLogDiagnostics` to use `kDebugMode`
- **File:** `lib/presentation/router/app_router.dart:45`
- **Fix:** `debugLogDiagnostics: kDebugMode`

### 3.6 Remove unused `mocktail` or start using it
- **File:** `pubspec.yaml`
- **Fix:** Keep for Phase 4, no change now

### 3.7 Fix hardcoded pass threshold
- **File:** `semester_detail_screen.dart:308-313`
- **Fix:** Extract to named constant in grading_utils

---

## Phase 4: Test Suite Improvements

### 4.1 Replace `Future.delayed` with deterministic init await
- **Files:** All test files using `Future.delayed(50-100ms)`
- **Fix:** Add `Future<void> get initialized` getter to providers; await it in tests

### 4.2 Use mocktail for NotificationService mock
- **Files:** `exam_provider_test.dart`, `widget_test.dart`, `full_flow_test.dart`, `exam_flow_test.dart`
- **Fix:** Replace hand-rolled mocks with `mocktail`-generated mocks

### 4.3 Extract shared test helpers
- **Fix:** Create `test/helpers/` with shared mocks, builders, pump helpers

### 4.4 Add missing model tests
- **Fix:** Add tests for Semester, Course, Exam, ExamType, SyllabusContent toJson/fromJson round-trips

### 4.5 Add missing repository method tests
- **Fix:** Test `getTimeUntilNextExam()`, `getExamsForWeek()` in exam_repository_test

### 4.6 Fix misleading test assertions
- **Fix:** `syllabus_topic_tile_test.dart` tests that claim callback testing but never tap

---

## Phase 5: UX Polish & Accessibility

### 5.1 Implement notification tap deep-link
- **File:** `lib/data/services/notification_service.dart:38-40`
- **Fix:** Navigate to `/exams/:id` on notification tap using GoRouter

### 5.2 Add `confirmDismiss` to syllabus_topic_tile
- **File:** `lib/presentation/widgets/exam/syllabus_topic_tile.dart:24`
- **Fix:** Add confirmation dialog before destructive swipe

### 5.3 Add Semantics widgets for accessibility
- **Files:** `syllabus_topic_tile.dart`, `study_progress_bar.dart`
- **Fix:** Add `Semantics` with label, hint, button: true

### 5.4 Fix duration display
- **File:** `exam_detail_screen.dart:225-226`
- **Fix:** Show "45min", "1h 30min" format instead of "0.7h"

### 5.5 Add data schema versioning
- **File:** `lib/data/services/storage_service.dart`
- **Fix:** Store `schema_version` key, add migration path for future changes

### 5.6 Make timezone auto-detect
- **File:** `lib/data/services/notification_service.dart:16`
- **Fix:** Detect device timezone, fallback to Asia/Dhaka

### 5.7 Handle midnight crossing in timeRange
- **File:** `lib/data/models/exam.dart:52-59`
- **Fix:** Show "+1 day" indicator when end time crosses midnight

### 5.8 Fix exam type color cycling
- **File:** `exam_type_manager_screen.dart:216`
- **Fix:** Assign color at creation time, store in ExamType model

### 5.9 Remove unnecessary Consumer for FAB
- **File:** `home_screen.dart:187-196`
- **Fix:** Remove Consumer wrapper since FAB doesn't use provider data
