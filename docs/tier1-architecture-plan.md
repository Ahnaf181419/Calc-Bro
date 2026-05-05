# CGPA Tracker - Tier 1 Architecture Advancement Plan

> **Project:** CGPA Tracker for Ahsanullah University of Science and Technology  
> **Tier:** 1 - Architecture & Code Quality  
> **Date:** 2026-05-05  
> **Status:** Phase 3 Complete

---

## Table of Contents

1. [Current State Assessment](#1-current-state-assessment)
2. [Advancement Goals](#2-advancement-goals)
3. [Target Architecture](#3-target-architecture)
4. [Phase 1: Project Structure](#4-phase-1-project-structure)
5. [Phase 2: Data Layer](#5-phase-2-data-layer)
6. [Phase 3: Presentation Layer](#6-phase-3-presentation-layer)
7. [Phase 4: Navigation (GoRouter)](#7-phase-4-navigation-gorouter)
8. [Phase 5: Screens Update](#8-phase-5-screens-update)
9. [Phase 6: Widgets Update](#9-phase-6-widgets-update)
10. [Phase 7: Testing Suite](#10-phase-7-testing-suite)
11. [Phase 8: Final Verification](#11-phase-8-final-verification)
12. [Phase 9: Exam Routine Feature](#12-phase-9-exam-routine-feature)
13. [Dependencies](#13-dependencies)
14. [AUST Grading Scale Reference](#14-aust-grading-scale-reference)

---

## 1. Current State Assessment

### What Works

| Aspect | Implementation |
|--------|---------------|
| UI/UX | Dark glassmorphism iOS-style design |
| State Management | Provider with ChangeNotifier |
| Persistence | SharedPreferences with JSON serialization |
| Navigation | Navigator 1.0 (push/pop) |
| Features | GPA/CGPA calculation, target calculator, trend chart, clearance mode |
| Sample Data | 2 pre-built semesters on first run |
| Theme | Pure black bg, glass cards, iOS colors |

### Gaps Identified

| Gap | Impact |
|-----|--------|
| No separation of concerns | Provider mixes UI logic, data operations, and persistence |
| No repository pattern | Storage operations scattered in provider |
| Navigator 1.0 only | No deep linking, limited route management |
| Minimal testing | Only 1 basic widget test |
| Single provider for everything | Hard to test, hard to scale |
| No error handling strategy | Silent failures on storage operations |

---

## 2. Advancement Goals

### Primary Goals

1. **MVVM Architecture** - Proper layer separation (UI → ViewModel → Repository → Service)
2. **GoRouter Navigation** - Declarative routing with deep linking
3. **Comprehensive Testing** - Unit, widget, and integration tests
4. **Code Quality** - Clean, modular, null-safe, well-documented

### Constraints

| Constraint | Decision |
|------------|----------|
| State Management | Keep Provider (not switching to Riverpod) |
| Persistence | Keep SharedPreferences (local only, no cloud) |
| UI Theme | Keep dark glass design (already implemented) |
| Breaking Changes | Incremental refactor, app must work after each phase |

---

## 3. Target Architecture

### MVVM Layer Diagram

```
┌─────────────────────────────────────────────┐
│                  UI Layer                     │
│  Screens, Widgets, Dialogs                   │
│  (consume ViewModels, trigger user actions)  │
└──────────────────┬──────────────────────────┘
                   │ consume
┌──────────────────▼──────────────────────────┐
│              ViewModel Layer                  │
│  CgpaProvider (ChangeNotifier)               │
│  (transforms data for UI, handles events)    │
└──────────────────┬──────────────────────────┘
                   │ consumes
┌──────────────────▼──────────────────────────┐
│              Repository Layer                 │
│  CgpaRepository (Single Source of Truth)     │
│  (data operations, caching, validation)      │
└──────────────────┬──────────────────────────┘
                   │ uses
┌──────────────────▼──────────────────────────┐
│               Service Layer                   │
│  StorageService (SharedPreferences wrapper)  │
│  (raw data I/O, JSON serialization)          │
└──────────────────┬──────────────────────────┘
                   │ reads/writes
┌──────────────────▼──────────────────────────┐
│            Persistence Layer                  │
│  SharedPreferences (local device storage)    │
└─────────────────────────────────────────────┘
```

### Target Folder Structure

```
lib/
├── main.dart                              # App entry point
├── app/
│   └── app.dart                           # MaterialApp.router + providers
├── core/
│   ├── constants/
│   │   └── app_constants.dart             # App-wide constants
│   └── utils/
│       └── grading_utils.dart             # GPA/CGPA calculation logic
├── data/
│   ├── models/
│   │   ├── grade.dart                     # Grade enum (A+ to F)
│   │   ├── course.dart                    # Course model
│   │   └── semester.dart                  # Semester model
│   ├── repositories/
│   │   └── cgpa_repository.dart           # SSOT for all academic data
│   └── services/
│       └── storage_service.dart           # SharedPreferences wrapper
├── presentation/
│   ├── providers/
│   │   └── cgpa_provider.dart             # ViewModel (ChangeNotifier)
│   ├── screens/
│   │   ├── home/
│   │   │   └── home_screen.dart           # Dashboard
│   │   ├── semester_detail/
│   │   │   └── semester_detail_screen.dart # Course management
│   │   └── cgpa_chart/
│   │       └── cgpa_chart_screen.dart     # Trend visualization
│   ├── widgets/
│   │   ├── cgpa_card.dart                 # Main CGPA display
│   │   ├── semester_card.dart             # Semester list item
│   │   ├── course_tile.dart               # Course display
│   │   └── dialogs/
│   │       ├── course_dialog.dart         # Add/Edit course
│   │       └── target_calculator_dialog.dart # Target GPA calc
│   └── router/
│       └── app_router.dart                # GoRouter configuration
└── theme/
    └── app_theme.dart                     # Dark glass theme + colors

test/
├── unit/
│   ├── grading_utils_test.dart
│   ├── cgpa_repository_test.dart
│   └── cgpa_provider_test.dart
├── widget/
│   ├── cgpa_card_test.dart
│   ├── semester_card_test.dart
│   └── course_tile_test.dart
└── integration/
    └── full_flow_test.dart
```

---

## 4. Phase 1: Project Structure ✅ DONE

### Task 1.1: Create Directory Structure ✅

Create all necessary directories:

```
lib/app/
lib/core/constants/
lib/core/utils/
lib/data/models/
lib/data/repositories/
lib/data/services/
lib/presentation/providers/
lib/presentation/screens/home/
lib/presentation/screens/semester_detail/
lib/presentation/screens/cgpa_chart/
lib/presentation/widgets/dialogs/
lib/presentation/router/
test/unit/
test/widget/
test/integration/
```

### Task 1.2: Move Existing Files ✅

| Current Location | New Location |
|-----------------|--------------|
| `lib/models/grade.dart` | `lib/data/models/grade.dart` |
| `lib/models/course.dart` | `lib/data/models/course.dart` |
| `lib/models/semester.dart` | `lib/data/models/semester.dart` |
| `lib/services/storage_service.dart` | `lib/data/services/storage_service.dart` |
| `lib/utils/grading_system.dart` | `lib/core/utils/grading_utils.dart` |
| `lib/providers/cgpa_provider.dart` | `lib/presentation/providers/cgpa_provider.dart` |
| `lib/screens/home_screen.dart` | `lib/presentation/screens/home/home_screen.dart` |
| `lib/screens/semester_detail_screen.dart` | `lib/presentation/screens/semester_detail/semester_detail_screen.dart` |
| `lib/screens/cgpa_chart_screen.dart` | `lib/presentation/screens/cgpa_chart/cgpa_chart_screen.dart` |
| `lib/widgets/cgpa_card.dart` | `lib/presentation/widgets/cgpa_card.dart` |
| `lib/widgets/semester_card.dart` | `lib/presentation/widgets/semester_card.dart` |
| `lib/widgets/course_tile.dart` | `lib/presentation/widgets/course_tile.dart` |
| `lib/widgets/course_dialog.dart` | `lib/presentation/widgets/dialogs/course_dialog.dart` |
| `lib/widgets/target_calculator_dialog.dart` | `lib/presentation/widgets/dialogs/target_calculator_dialog.dart` |
| `lib/theme/app_theme.dart` | `lib/theme/app_theme.dart` (unchanged) |

### Task 1.3: Update All Imports ✅

After moving files, update every `import` statement across the entire codebase to reflect new paths.

---

## 5. Phase 2: Data Layer ✅ DONE

### Task 2.1: Create `CgpaRepository` ✅

**File:** `lib/data/repositories/cgpa_repository.dart`

**Purpose:** Single Source of Truth (SSOT) for all academic data. Handles all CRUD operations and delegates persistence to `StorageService`.

**Interface:**

```dart
class CgpaRepository {
  final StorageService _storageService;
  List<Semester> _semesters = [];

  // Read operations
  List<Semester> get semesters => List.unmodifiable(_semesters);
  Semester? getSemesterById(String id);

  // Load from storage
  Future<void> loadData();

  // Semester CRUD
  Future<void> addSemester(String name);
  Future<void> removeSemester(String id);
  Future<void> updateSemesterName(String id, String newName);

  // Course CRUD
  Future<void> addCourse(String semesterId, Course course);
  Future<void> updateCourse(String semesterId, Course course);
  Future<void> removeCourse(String semesterId, String courseId);
  Future<void> toggleClearanceMode(String semesterId, String courseId);

  // Utility
  Future<void> clearAllData();
  Future<void> loadSampleData();
}
```

**Key Principles:**
- Repository is the ONLY class that modifies semester/course data
- All mutations go through the repository
- Auto-saves after every mutation via `StorageService`
- Returns immutable data (unmodifiable lists)

### Task 2.2: Refactor `StorageService` ✅

**File:** `lib/data/services/storage_service.dart`

**Changes:**
- Make it a pure service (stateless wrapper around SharedPreferences)
- Remove any business logic
- Keep only raw data I/O operations
- Add error handling with try/catch and return `Result` types

### Task 2.3: Update Models ✅

**Files:** `lib/data/models/`

**Changes:**
- Ensure all models are immutable (use `copyWith`)
- Add proper `==` and `hashCode` overrides
- Keep existing `toJson()` / `fromJson()` methods
- No changes to business logic in models

---

## 6. Phase 3: Presentation Layer ✅ DONE

### Task 3.1: Refactor `CgpaProvider` (ViewModel) ✅

**File:** `lib/presentation/providers/cgpa_provider.dart`

**Changes:**
- Inject `CgpaRepository` via constructor
- Remove direct `StorageService` calls
- Delegate all data operations to repository
- Focus on UI state management only

**Interface:**

```dart
class CgpaProvider extends ChangeNotifier {
  final CgpaRepository _repository;

  bool _isLoading = true;
  List<Semester> _semesters = [];

  // Computed getters
  double get cgpa { ... }
  double get totalCredits { ... }
  int get totalSemesters => _semesters.length;
  List<double> get semesterGpas { ... }

  // Load data
  Future<void> loadData() async { ... }

  // Delegate to repository
  Future<void> addSemester(String name) async { ... }
  Future<void> removeSemester(String id) async { ... }
  // ... etc

  // Target calculator (stays in provider since it's UI logic)
  double calculateRequiredGpa({ ... }) { ... }
}
```

---

## 7. Phase 4: Navigation (GoRouter)

### Task 4.1: Add GoRouter Dependency

**File:** `pubspec.yaml`

```yaml
dependencies:
  go_router: ^14.6.0
```

### Task 4.2: Create `AppRouter`

**File:** `lib/presentation/router/app_router.dart`

**Route Configuration:**

| Route | Screen | Parameters |
|-------|--------|------------|
| `/` | Splash Screen | - |
| `/home` | HomeScreen | - |
| `/semester/:id` | SemesterDetailScreen | `semesterId` |
| `/chart` | CgpaChartScreen | - |

**Features:**
- Fade + slide page transitions
- Deep linking support
- Typed route parameters
- Redirect from `/` to `/home` after splash

### Task 4.3: Create `App` Widget

**File:** `lib/app/app.dart`

- Use `MaterialApp.router` instead of `MaterialApp`
- Wrap with `ChangeNotifierProvider<CgpaProvider>`
- Inject `CgpaRepository` into provider

### Task 4.4: Update `main.dart`

- Simplify to just: `initServices()` → `runApp(App())`
- Keep `StorageService.init()` and system UI configuration

---

## 8. Phase 5: Screens Update

### Task 5.1: Update HomeScreen

**File:** `lib/presentation/screens/home/home_screen.dart`

**Changes:**
- Replace `Navigator.push()` with `context.go()` / `context.push()`
- Keep all existing UI (dark glass theme unchanged)
- Use `GoRouter` for navigation to semester detail and chart

### Task 5.2: Update SemesterDetailScreen

**File:** `lib/presentation/screens/semester_detail/semester_detail_screen.dart`

**Changes:**
- Extract `semesterId` from GoRouter path parameters
- Replace `Navigator.push()` with GoRouter calls

### Task 5.3: Update CgpaChartScreen

**File:** `lib/presentation/screens/cgpa_chart/cgpa_chart_screen.dart`

**Changes:**
- Minimal - just update import paths

---

## 9. Phase 6: Widgets Update

### Task 6.1: Update All Widgets

**Changes across all widgets:**
- Update import paths to new locations
- No UI changes (keep dark glass design)
- Ensure all widgets use `context.read<T>()` for actions and `Consumer<T>` for state

| Widget | File | Changes |
|--------|------|---------|
| CgpaCard | `presentation/widgets/cgpa_card.dart` | Import paths only |
| SemesterCard | `presentation/widgets/semester_card.dart` | Import paths only |
| CourseTile | `presentation/widgets/course_tile.dart` | Import paths only |
| CourseDialog | `presentation/widgets/dialogs/course_dialog.dart` | Import paths only |
| TargetCalculatorDialog | `presentation/widgets/dialogs/target_calculator_dialog.dart` | Import paths only |

---

## 10. Phase 7: Testing Suite

### Task 7.1: Unit Tests

#### `test/unit/grading_utils_test.dart`

Test all GPA/CGPA calculation functions:

```
- calculateGpa() with various grade/credit combinations
- calculateCgpa() across multiple semesters
- calculateRequiredGpa() for target calculator
- Edge cases: 0 credits, empty semesters, clearance mode
- Grade enum: fromLabel(), allGrades, points mapping
```

#### `test/unit/cgpa_repository_test.dart`

Test repository with fake storage service:

```
- loadData() success and failure
- addSemester() / removeSemester() / updateSemesterName()
- addCourse() / updateCourse() / removeCourse()
- toggleClearanceMode()
- clearAllData()
- loadSampleData() on first run
- Immutability: returned lists are unmodifiable
```

#### `test/unit/cgpa_provider_test.dart`

Test ViewModel with fake repository:

```
- Initial state (isLoading, empty semesters)
- cgpa / totalCredits / totalSemesters getters
- calculateRequiredGpa()
- State updates after CRUD operations
- notifyListeners() called after each mutation
```

### Task 7.2: Widget Tests

#### `test/widget/cgpa_card_test.dart`

```
- Renders CGPA value correctly
- Displays correct grade label
- Shows progress bar at correct width
- Trend and Target buttons are tappable
```

#### `test/widget/semester_card_test.dart`

```
- Renders semester name and GPA
- Shows course count and credits
- Tap triggers callback
- Swipe-to-delete works
```

#### `test/widget/course_tile_test.dart`

```
- Renders course title, code, credits
- Shows grade badge with correct color
- Clearance mode badge visible when enabled
- Popup menu options work
```

### Task 7.3: Integration Tests

#### `test/integration/full_flow_test.dart`

End-to-end user flow:

```
1. App launches → splash screen
2. Home screen shows sample data (CGPA ~3.39)
3. Tap semester → semester detail screen
4. Add new course → verify GPA updates
5. Edit course grade → verify GPA updates
6. Delete course → verify GPA updates
7. Go back to home → verify CGPA updated
8. Open chart → verify data displayed
9. Open target calculator → verify calculation
```

---

## 11. Phase 8: Final Verification

### Task 8.1: Static Analysis

```bash
flutter analyze
```

Expected: 0 errors, 0 warnings (info-level deprecation warnings acceptable)

### Task 8.2: Run Tests

```bash
flutter test
```

Expected: All tests pass

### Task 8.3: Build APK

```bash
flutter build apk --release --target-platform=android-arm64
```

Expected: Successful build, APK < 20MB

### Task 8.4: Build Windows

```bash
flutter build windows
```

Expected: Successful build

### Task 8.5: Manual Verification Checklist

- [ ] App launches with splash screen
- [ ] Sample data loads correctly
- [ ] CGPA displays correct value (~3.39)
- [ ] Can navigate to semester detail
- [ ] Can add/edit/delete courses
- [ ] Clearance mode toggle works
- [ ] Target calculator works
- [ ] Chart shows correct trend
- [ ] Data persists after app restart
- [ ] Swipe-to-delete semester works
- [ ] All glass UI renders correctly

---

## 13. Dependencies

### Add to `pubspec.yaml`

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.2
  shared_preferences: ^2.3.3
  fl_chart: ^0.69.2
  uuid: ^4.5.1
  go_router: ^14.6.0
  flutter_local_notifications: ^18.0.1
  timezone: ^0.9.4
  intl: ^0.19.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  mocktail: ^1.0.4
  integration_test:
    sdk: flutter
```

### Dependency Justification

| Package | Version | Purpose |
|---------|---------|---------|
| `provider` | ^6.1.2 | State management (ChangeNotifier + DI) |
| `shared_preferences` | ^2.3.3 | Local data persistence |
| `fl_chart` | ^0.69.2 | GPA trend line chart |
| `uuid` | ^4.5.1 | Unique IDs for courses/semesters/exams |
| `go_router` | ^14.6.0 | Declarative routing with deep linking |
| `flutter_local_notifications` | ^18.0.1 | Offline local exam notifications |
| `timezone` | ^0.9.4 | Timezone-aware notification scheduling |
| `intl` | ^0.19.0 | Date/time formatting for exam dates |
| `mocktail` | ^1.0.4 | Mocking for unit tests |
| `integration_test` | SDK | End-to-end testing |

---

## 14. AUST Grading Scale Reference

| Grade | Points | Min Percentage |
|-------|--------|---------------|
| A+ | 4.00 | 80% |
| A | 3.75 | 75% |
| A- | 3.50 | 70% |
| B+ | 3.25 | 65% |
| B | 3.00 | 60% |
| B- | 2.75 | 55% |
| C+ | 2.50 | 50% |
| C | 2.25 | 45% |
| D | 2.00 | 40% |
| F | 0.00 | <40% |

### GPA Formula

```
GPA = Σ(Grade Points × Credit Hours) / Σ(Credit Hours)
CGPA = Σ(All Semester Quality Points) / Σ(All Semester Credits)
```

### Clearance Mode

When enabled for a course, the maximum attainable Grade Point is capped at **3.00 (Grade B)**.

### Credit Hour Options

`0.75, 1.0, 1.5, 2.0, 3.0, 4.0`

---

## Execution Notes

- Each phase should be completed and verified before moving to the next
- After Phase 2, the app should still build and run correctly
- After Phase 4, navigation should work with GoRouter
- Phase 7 (tests) can be developed in parallel with phases 5-6
- Phase 9 (Exam Routine) can be developed in parallel with Phase 7 (tests)
- The dark glass UI theme remains unchanged throughout all phases
- All new screens and widgets must follow the existing dark glass design language

---

## 12. Phase 9: Exam Routine Feature

### 12.1 Feature Overview

A comprehensive exam routine management system with countdown timers, study progress tracking, and offline local notifications.

| Aspect | Specification |
|--------|--------------|
| **Data Fields** | Date, Time, Venue, Duration, Exam Type, Syllabus (Rich Text) |
| **Grid Layout** | Tabbed - Calendar Month / Horizontal Timeline / Week View |
| **Navigation** | New bottom tab (alongside Home, Chart) |
| **Course Link** | Global list with optional semester tag |
| **Exam Types** | Custom user-defined (Midterm, Final, Quiz, Lab, Project, etc.) |
| **Days Left** | Large countdown badge in detail, small indicator in grid cards |
| **Gap Between Exams** | Prominently displayed between exam cards |
| **Syllabus Format** | Rich Text (bold, lists, priorities, checkable topics) |
| **Notifications** | Offline local notifications (1 day before + same day) |
| **Study Tracker** | Mark syllabus topics as studied with progress % |

### 12.2 Data Models

#### `lib/data/models/exam.dart`

```dart
class Exam {
  final String id;                    // UUID
  final String title;                 // e.g., "CSE 3101 Midterm"
  final String? courseCode;           // Optional: "CSE 3101"
  final String? semesterTag;          // Optional: "Year 3 Semester 1"
  final String examTypeId;            // Links to ExamType
  final DateTime dateTime;            // Exam date and time
  final int durationMinutes;          // Duration in minutes
  final String venue;                 // e.g., "Room 601, Level 6"
  final SyllabusContent syllabus;     // Rich text syllabus
  final bool isCompleted;             // Marked after exam
  final DateTime createdAt;
  final DateTime updatedAt;
}
```

#### `lib/data/models/exam_type.dart`

```dart
class ExamType {
  final String id;                    // UUID
  final String name;                  // e.g., "Midterm", "Final", "Quiz"
  final int colorValue;               // Color for visual distinction
  final String icon;                  // Icon identifier
  final bool isDefault;               // System default types can't be deleted

  // Default types:
  // - Midterm (amber)
  // - Final (red)
  // - Quiz (cyan)
  // - Lab Exam (green)
  // - Assignment (purple)
  // - Presentation (pink)
}
```

#### `lib/data/models/syllabus_content.dart`

```dart
class SyllabusContent {
  final String id;
  final String rawText;               // Full text content
  final List<SyllabusTopic> topics;   // Structured topic list
  final DateTime lastEdited;

  // Computed
  double get progressPercentage {     // % of topics marked as studied
    if (topics.isEmpty) return 0.0;
    final studied = topics.where((t) => t.isStudied).length;
    return (studied / topics.length) * 100;
  }
  int get totalTopics => topics.length;
  int get studiedTopics => topics.where((t) => t.isStudied).length;
  int get remainingTopics => totalTopics - studiedTopics;
}

class SyllabusTopic {
  final String id;
  final String title;                 // e.g., "Chapter 1: Introduction"
  final String? description;          // Optional details
  final bool isPriority;              // Highlighted as important
  final bool isStudied;               // User marked as studied
  final List<String> subtopics;       // Optional sub-items

  SyllabusTopic copyWith({
    String? title,
    String? description,
    bool? isPriority,
    bool? isStudied,
    List<String>? subtopics,
  });
}
```

### 12.3 New Files to Create

#### Models

```
lib/data/models/exam.dart
lib/data/models/exam_type.dart
lib/data/models/syllabus_content.dart
```

#### Repository

```
lib/data/repositories/exam_repository.dart
```

**Interface:**

```dart
class ExamRepository {
  final StorageService _storageService;
  List<Exam> _exams = [];
  List<ExamType> _examTypes = [];

  // Exams
  List<Exam> get exams => List.unmodifiable(_exams);
  List<Exam> getUpcomingExams();           // Sorted by dateTime, future only
  List<Exam> getExamsBySemester(String tag);
  List<Exam> getExamsByType(String typeId);
  Exam? getExamById(String id);
  Exam? getNextExam();                     // Closest upcoming exam
  Duration? getTimeUntilNextExam();        // Days/hours until next exam
  Duration? getGapBetweenExams(int index); // Gap between consecutive exams
  int getDaysUntilExam(Exam exam);
  int getGapDays(Exam exam1, Exam exam2);

  Future<void> loadExams();
  Future<void> addExam(Exam exam);
  Future<void> updateExam(Exam exam);
  Future<void> deleteExam(String id);
  Future<void> markExamCompleted(String id);
  Future<void> loadDefaultExamTypes();

  // Exam Types
  List<ExamType> get examTypes => List.unmodifiable(_examTypes);
  Future<void> addExamType(ExamType type);
  Future<void> deleteExamType(String id);

  // Syllabus
  Future<void> updateSyllabusTopic({
    required String examId,
    required String topicId,
    bool? isStudied,
    bool? isPriority,
  });
  Future<void> addSyllabusTopic(String examId, SyllabusTopic topic);
  Future<void> removeSyllabusTopic(String examId, String topicId);
  Future<void> updateSyllabusRawText(String examId, String rawText);
}
```

#### Provider (ViewModel)

```
lib/presentation/providers/exam_provider.dart
```

**Interface:**

```dart
class ExamProvider extends ChangeNotifier {
  final ExamRepository _repository;
  final NotificationService _notificationService;

  bool _isLoading = true;
  List<Exam> _exams = [];
  List<ExamType> _examTypes = [];

  // Getters
  List<Exam> get upcomingExams;
  List<Exam> get pastExams;
  Exam? get nextExam;
  int get daysUntilNextExam;
  double get overallStudyProgress;

  // CRUD
  Future<void> loadExams();
  Future<void> addExam(Exam exam);
  Future<void> updateExam(Exam exam);
  Future<void> deleteExam(String id);
  Future<void> markExamCompleted(String id);

  // Syllabus
  Future<void> toggleTopicStudied(String examId, String topicId);
  Future<void> toggleTopicPriority(String examId, String topicId);
  Future<void> addTopic(String examId, SyllabusTopic topic);
  Future<void> removeTopic(String examId, String topicId);

  // Exam Types
  Future<void> addExamType(ExamType type);
  Future<void> deleteExamType(String id);

  // Notifications
  Future<void> scheduleExamNotifications(Exam exam);
  Future<void> cancelExamNotifications(String examId);
}
```

#### Screens

```
lib/presentation/screens/exam_routine/
├── exam_routine_screen.dart           # Main screen with tab bar + bottom nav
├── tabs/
│   ├── exam_calendar_tab.dart         # Calendar month view
│   ├── exam_timeline_tab.dart         # Horizontal timeline view
│   └── exam_week_tab.dart             # Week view
├── exam_detail_screen.dart            # Full exam detail + syllabus editor
└── exam_type_manager_screen.dart      # Manage custom exam types
```

#### Widgets

```
lib/presentation/widgets/exam/
├── exam_card.dart                     # Grid exam card with countdown badge
├── exam_countdown_widget.dart         # Large days-left circular display
├── exam_gap_indicator.dart            # Gap days between consecutive exams
├── exam_dialog.dart                   # Add/Edit exam form dialog
├── exam_type_chip.dart                # Colored chip for exam type
├── syllabus_editor.dart              # Rich text syllabus editor
├── syllabus_topic_tile.dart           # Individual topic with checkbox
├── study_progress_bar.dart            # Circular/radial progress indicator
└── empty_exam_state.dart              # Empty state when no exams
```

#### Services

```
lib/data/services/notification_service.dart   # Local notification scheduler
```

### 12.4 UI Design Specification (Dark Glass)

#### Bottom Navigation Bar

```
┌─────────────────────────────────────────────┐
│  [Home]      [Exams]      [Chart]           │
│   GPA        Routine      Trend             │
└─────────────────────────────────────────────┘
```

- Dark glass style background (surface elevated)
- White icons for active tab, gray for inactive
- Thin glass border on top edge

#### Exam Routine Screen Layout

```
┌─────────────────────────────────────────────┐
│  Exam Routine                    [+ Add]     │
│                                              │
│  ┌─────────────────────────────────────────┐ │
│  │  Next Exam: CSE 3101 Midterm            │ │
│  │  ████████████  3 days left  ██████████  │ │
│  │  Mon, May 12 • 9:00 AM • Room 601      │ │
│  │  Study Progress: ██████░░░░  60%        │ │
│  └─────────────────────────────────────────┘ │
│                                              │
│  [Calendar]  [Timeline]  [Week]   ← tabs    │
│  ─────────────────────────────              │
│                                              │
│  ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐       │
│  │ S  M │ │ T  W │ │ T  F │ │ S    │       │
│  │ 11 12│ │ 13 14│ │ 15 16│ │ 17   │       │
│  │  🔴  │ │  🟡  │ │      │ │  🔴  │       │
│  └──────┘ └──────┘ └──────┘ └──────┘       │
│     ↑         ↑                    ↑        │
│   CSE Mid  MATH Quiz           PHY Final   │
│                                              │
│  ── 2 day gap ── ── 1 day gap ──            │
│                                              │
└─────────────────────────────────────────────┘
```

#### Exam Card (Grid Item)

```
┌──────────────────────────────┐
│  🔴 Midterm                  │  ← Exam type badge
│  ─────────────────────────── │
│  CSE 3101                    │  ← Title
│  Data Structures             │  ← Course name
│                              │
│  Mon, May 12                 │  ← Date
│  9:00 AM - 11:00 AM         │  ← Time + Duration
│  Room 601                    │  ← Venue
│                              │
│  ┌────────┐                  │
│  │ 3 days │                  │  ← Countdown badge (color-coded)
│  │  left  │                  │     Red: <2 days
│  └────────┘                  │     Amber: <5 days
│  ██████░░░░  60%             │     Green: >5 days
└──────────────────────────────┘
```

#### Exam Detail + Syllabus Screen

```
┌─────────────────────────────────────────────┐
│  ← Exam Detail                    [Edit]     │
│                                              │
│  ┌─────────────────────────────────────────┐ │
│  │  🔴 Midterm                             │ │
│  │  CSE 3101 - Data Structures             │ │
│  │                                         │ │
│  │  📅 Monday, May 12, 2026                │ │
│  │  🕘 9:00 AM - 11:00 AM (2h)            │ │
│  │  📍 Room 601, Level 6                   │ │
│  └─────────────────────────────────────────┘ │
│                                              │
│  ┌─────────────────────────────────────────┐ │
│  │  ██████████████ 3 DAYS LEFT             │ │  ← Large countdown
│  └─────────────────────────────────────────┘ │
│                                              │
│  Study Progress              ██████░░ 60%    │
│  6 of 10 topics completed                    │
│                                              │
│  Syllabus                                    │
│  ─────────────────────────────              │
│  ☑ Chapter 1: Introduction           ⭐     │  ← Priority + checked
│  ☑ Chapter 2: Arrays & Linked Lists  ⭐     │
│  ☑ Chapter 3: Stacks & Queues               │
│  ☐ Chapter 4: Trees & Graphs         ⭐     │  ← Unchecked
│  ☐ Chapter 5: Sorting Algorithms             │
│  ☐ Chapter 6: Hashing                       │
│  ☐ Chapter 7: Heaps                         │
│  ☐ Chapter 8: Graph Algorithms              │
│  ☐ Chapter 9: Dynamic Programming           │
│  ☐ Chapter 10: NP-Completeness              │
│                                              │
│  [+ Add Topic]                               │
│                                              │
└─────────────────────────────────────────────┘
```

#### Gap Indicator Between Exams

```
┌──────────┐     ┌────────────────┐     ┌──────────┐
│ CSE Mid  │     │   2 day gap    │     │ PHY Final│
│ May 12   │─────│   ⚠ Tight!    │─────│ May 14   │
└──────────┘     └────────────────┘     └──────────┘

┌──────────┐     ┌────────────────┐     ┌──────────┐
│ MATH Quiz│     │   5 day gap    │     │ EEE Lab  │
│ May 16   │─────│   ✓ Comfortable│─────│ May 21   │
└──────────┘     └────────────────┘     └──────────┘
```

Gap severity levels:
- **< 1 day**: Red warning "Back-to-back!"
- **1-2 days**: Amber "Tight schedule"
- **3-5 days**: Green "Comfortable"
- **> 5 days**: Gray "Relaxed"

### 12.5 Three Tabbed Views

#### Tab 1: Calendar Month View

```
┌─────────────────────────────────────────┐
│        ◀  May 2026  ▶                   │
│                                          │
│  Sun  Mon  Tue  Wed  Thu  Fri  Sat      │
│  ──────────────────────────────────      │
│                 1    2    3    4   5     │
│   6    7    8    9   10   11  [12]  ← Red dot
│ [13]  14  [15]  16   17   18  [19]  ← Multiple exams
│  20   21   22   23   24   25   26       │
│  27   28   29   30   31                  │
│                                          │
│  ──────────────────────────────          │
│  ● 3 exams this month                   │
│  ● Next: CSE Midterm (3 days)           │
└─────────────────────────────────────────┘
```

- Dots on exam dates, color-coded by exam type
- Tap a date to see exam details
- Swipe left/right to change month
- Current date highlighted with white circle

#### Tab 2: Horizontal Timeline View

```
┌─────────────────────────────────────────┐
│  Today: May 9                           │
│                                          │
│  ┌──────┐  ┌──────┐  ┌──────┐  ┌──────┐│
│  │ May12│  │ May13│  │ May15│  │ May19││
│  │CSE   │──│MATH  │──│PHY   │──│EEE   ││
│  │Mid   │  │Quiz  │  │Final │  │Lab   ││
│  │3d left│  │4d gap│  │2d gap│  │      ││
│  └──────┘  └──────┘  └──────┘  └──────┘│
│     ↑                                   │
│   NEXT                                  │
│                                          │
│  ◀ ─────────────────────────────── ▶    │
└─────────────────────────────────────────┘
```

- Horizontally scrollable exam cards
- Gap indicators between cards
- "NEXT" arrow pointing to closest upcoming exam
- Past exams shown as faded/completed

#### Tab 3: Week View

```
┌─────────────────────────────────────────┐
│        May 11 - May 17, 2026            │
│  ◀ Previous Week    Next Week ▶         │
│                                          │
│  ┌─────┬─────┬─────┬─────┬─────┬─────┬─────┐
│  │ Sun │ Mon │ Tue │ Wed │ Thu │ Fri │ Sat │
│  │ 11  │ 12  │ 13  │ 14  │ 15  │ 16  │ 17  │
│  ├─────┼─────┼─────┼─────┼─────┼─────┼─────┤
│  │     │🔴Mid│🟡Qui│     │🔴Fin│     │     │
│  │     │CSE  │MATH │     │PHY  │     │     │
│  │     │9AM  │2PM  │     │9AM  │     │     │
│  │     │R601 │R503 │     │R601 │     │     │
│  └─────┴─────┴─────┴─────┴─────┴─────┴─────┘
│                                          │
│  3 exams this week                       │
└─────────────────────────────────────────┘
```

- 7-column grid (Sun-Sat)
- Each cell shows exam card if exam exists
- Empty cells are clean
- Swipe to change week
- Current day column highlighted

### 12.6 Local Notification Service

#### `lib/data/services/notification_service.dart`

**Package:** `flutter_local_notifications`

**How it works (100% offline):**

| Component | Description |
|-----------|-------------|
| **Scheduling** | Uses device OS notification scheduler (no internet) |
| **Android** | Uses `AlarmManager` via `flutter_local_notifications` |
| **iOS** | Uses `UserNotifications` framework |
| **Persistence** | Scheduled notifications survive app restart |
| **Permissions** | Request on first exam creation |

**Notification Triggers:**

| Trigger | Timing | Message |
|---------|--------|---------|
| **1 day before** | 9:00 AM day before | "CSE 3101 Midterm tomorrow at 9:00 AM - Room 601" |
| **Same day morning** | 7:00 AM exam day | "CSE 3101 Midterm TODAY at 9:00 AM - Room 601" |
| **2 hours before** | 2 hours before exam | "CSE 3101 Midterm in 2 hours - Room 601" |

**Interface:**

```dart
class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin;

  Future<void> init();
  Future<void> requestPermissions();
  Future<void> scheduleExamNotifications(Exam exam);
  Future<void> cancelExamNotifications(String examId);
  Future<void> cancelAllNotifications();
  Future<void> rescheduleAllNotifications(List<Exam> exams);
}
```

### 12.7 Bottom Navigation Structure

Updated navigation with GoRouter + Bottom Navigation:

```
lib/presentation/router/app_router.dart

StatefulShellRoute.indexedStack(
  branches: [
    StatefulShellBranch(routes: [
      GoRoute(path: '/home', builder: HomeScreen),
    ]),
    StatefulShellBranch(routes: [
      GoRoute(path: '/exams', builder: ExamRoutineScreen),
      GoRoute(path: '/exams/:id', builder: ExamDetailScreen),
    ]),
    StatefulShellBranch(routes: [
      GoRoute(path: '/chart', builder: CgpaChartScreen),
    ]),
  ],
)
```

Navigation bar items:

| Tab | Icon | Label | Route |
|-----|------|-------|-------|
| Home | `Icons.school_outlined` | GPA | `/home` |
| Exams | `Icons.calendar_today_outlined` | Exams | `/exams` |
| Chart | `Icons.show_chart` | Trend | `/chart` |

### 12.8 GoRouter Updated Routes

| Route | Screen | Parameters |
|-------|--------|------------|
| `/` | Splash Screen | - |
| `/home` | HomeScreen | - |
| `/exams` | ExamRoutineScreen | - |
| `/exams/:id` | ExamDetailScreen | `examId` |
| `/exams/:id/syllabus` | SyllabusEditorScreen | `examId` |
| `/exams/types` | ExamTypeManagerScreen | - |
| `/semester/:id` | SemesterDetailScreen | `semesterId` |
| `/chart` | CgpaChartScreen | - |

### 12.9 Updated Folder Structure (Including Exam Routine)

```
lib/
├── main.dart
├── app/
│   └── app.dart
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   └── utils/
│       └── grading_utils.dart
├── data/
│   ├── models/
│   │   ├── grade.dart
│   │   ├── course.dart
│   │   ├── semester.dart
│   │   ├── exam.dart                  # NEW
│   │   ├── exam_type.dart             # NEW
│   │   └── syllabus_content.dart      # NEW
│   ├── repositories/
│   │   ├── cgpa_repository.dart
│   │   └── exam_repository.dart       # NEW
│   └── services/
│       ├── storage_service.dart
│       └── notification_service.dart  # NEW
├── presentation/
│   ├── providers/
│   │   ├── cgpa_provider.dart
│   │   └── exam_provider.dart         # NEW
│   ├── screens/
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   ├── semester_detail/
│   │   │   └── semester_detail_screen.dart
│   │   ├── cgpa_chart/
│   │   │   └── cgpa_chart_screen.dart
│   │   └── exam_routine/              # NEW
│   │       ├── exam_routine_screen.dart
│   │       ├── exam_detail_screen.dart
│   │       ├── exam_type_manager_screen.dart
│   │       └── tabs/
│   │           ├── exam_calendar_tab.dart
│   │           ├── exam_timeline_tab.dart
│   │           └── exam_week_tab.dart
│   ├── widgets/
│   │   ├── cgpa_card.dart
│   │   ├── semester_card.dart
│   │   ├── course_tile.dart
│   │   ├── dialogs/
│   │   │   ├── course_dialog.dart
│   │   │   └── target_calculator_dialog.dart
│   │   └── exam/                      # NEW
│   │       ├── exam_card.dart
│   │       ├── exam_countdown_widget.dart
│   │       ├── exam_gap_indicator.dart
│   │       ├── exam_dialog.dart
│   │       ├── exam_type_chip.dart
│   │       ├── syllabus_editor.dart
│   │       ├── syllabus_topic_tile.dart
│   │       ├── study_progress_bar.dart
│   │       └── empty_exam_state.dart
│   └── router/
│       └── app_router.dart
└── theme/
    └── app_theme.dart

test/
├── unit/
│   ├── grading_utils_test.dart
│   ├── cgpa_repository_test.dart
│   ├── cgpa_provider_test.dart
│   ├── exam_repository_test.dart       # NEW
│   └── exam_provider_test.dart         # NEW
├── widget/
│   ├── cgpa_card_test.dart
│   ├── semester_card_test.dart
│   ├── course_tile_test.dart
│   ├── exam_card_test.dart             # NEW
│   ├── exam_countdown_test.dart        # NEW
│   └── syllabus_topic_tile_test.dart   # NEW
└── integration/
    ├── full_flow_test.dart
    └── exam_flow_test.dart             # NEW
```

### 12.10 Exam Routine Tasks

#### Task 9.1: Data Models

- [ ] Create `lib/data/models/exam_type.dart` with default types
- [ ] Create `lib/data/models/syllabus_content.dart` with topic tracking
- [ ] Create `lib/data/models/exam.dart` with all fields + toJson/fromJson

#### Task 9.2: Repository

- [ ] Create `lib/data/repositories/exam_repository.dart`
- [ ] Implement CRUD for exams
- [ ] Implement CRUD for exam types
- [ ] Implement syllabus topic management
- [ ] Implement countdown/gap calculation methods
- [ ] Add exam filtering (by semester, type, upcoming/past)

#### Task 9.3: Notification Service

- [ ] Create `lib/data/services/notification_service.dart`
- [ ] Initialize `flutter_local_notifications`
- [ ] Schedule 1-day-before notification
- [ ] Schedule same-day notification
- [ ] Schedule 2-hours-before notification
- [ ] Handle notification tap (deep link to exam detail)
- [ ] Cancel/reschedule on exam update/delete

#### Task 9.4: Provider

- [ ] Create `lib/presentation/providers/exam_provider.dart`
- [ ] Inject `ExamRepository` + `NotificationService`
- [ ] Implement all CRUD methods
- [ ] Implement syllabus topic toggling
- [ ] Auto-schedule notifications on exam creation

#### Task 9.5: Widgets

- [ ] Create `exam_card.dart` - Grid card with countdown badge
- [ ] Create `exam_countdown_widget.dart` - Large circular countdown
- [ ] Create `exam_gap_indicator.dart` - Gap between exams with severity
- [ ] Create `exam_dialog.dart` - Add/Edit exam form (date picker, time picker, venue, type selector)
- [ ] Create `exam_type_chip.dart` - Colored chip for exam type
- [ ] Create `syllabus_editor.dart` - Rich text editor with add/remove topics
- [ ] Create `syllabus_topic_tile.dart` - Checkbox tile with priority star
- [ ] Create `study_progress_bar.dart` - Circular progress indicator
- [ ] Create `empty_exam_state.dart` - Empty state illustration

#### Task 9.6: Screens

- [ ] Create `exam_routine_screen.dart` - Tab bar + next exam card + 3 views
- [ ] Create `exam_calendar_tab.dart` - Calendar month grid with exam dots
- [ ] Create `exam_timeline_tab.dart` - Horizontal scrollable timeline
- [ ] Create `exam_week_tab.dart` - 7-column week grid
- [ ] Create `exam_detail_screen.dart` - Full exam info + syllabus + progress
- [ ] Create `exam_type_manager_screen.dart` - Manage custom exam types

#### Task 9.7: Navigation Update

- [ ] Update `app_router.dart` with StatefulShellRoute (bottom tabs)
- [ ] Add exam routes: `/exams`, `/exams/:id`, `/exams/:id/syllabus`, `/exams/types`
- [ ] Create bottom navigation bar widget
- [ ] Update `main.dart` with multiple providers

#### Task 9.8: Tests

- [ ] Unit test: `exam_repository_test.dart` (CRUD, filtering, countdown, gap)
- [ ] Unit test: `exam_provider_test.dart` (state management, notification scheduling)
- [ ] Widget test: `exam_card_test.dart` (renders countdown, type badge)
- [ ] Widget test: `exam_countdown_test.dart` (displays correct days)
- [ ] Widget test: `syllabus_topic_tile_test.dart` (toggle studied, toggle priority)
- [ ] Integration test: `exam_flow_test.dart` (add exam → verify countdown → mark topics)

### 12.11 Exam Routine Color Coding (Dark Glass Theme)

| Element | Color | Usage |
|---------|-------|-------|
| **Midterm** | `Color(0xFFFFD60A)` | Yellow/amber |
| **Final** | `Color(0xFFFF453A)` | Red |
| **Quiz** | `Color(0xFF5AC8FA)` | Cyan/blue |
| **Lab Exam** | `Color(0xFF30D158)` | Green |
| **Assignment** | `Color(0xFFBF5AF2)` | Purple |
| **Presentation** | `Color(0xFFFF375F)` | Pink |
| **Custom** | User-selected | Any color |

**Countdown badge colors:**

| Days Left | Color | Urgency |
|-----------|-------|---------|
| > 7 days | `Colors.white24` | Low |
| 5-7 days | `Color(0xFF30D158)` | Normal |
| 2-4 days | `Color(0xFFFFD60A)` | Warning |
| < 2 days | `Color(0xFFFF453A)` | Urgent |
| Completed | `Colors.white10` | Done |

**Gap indicator colors:**

| Gap | Color | Label |
|-----|-------|-------|
| < 1 day | `Color(0xFFFF453A)` | "Back-to-back!" |
| 1-2 days | `Color(0xFFFFD60A)` | "Tight schedule" |
| 3-5 days | `Color(0xFF30D158)` | "Comfortable" |
| > 5 days | `Colors.white24` | "Relaxed" |

### 12.12 SharedPreferences Storage Keys

```dart
// Existing
static const String semestersKey = 'cgpa_tracker_semesters';

// New (Exam Routine)
static const String examsKey = 'cgpa_tracker_exams';
static const String examTypesKey = 'cgpa_tracker_exam_types';
```

### 12.13 Rich Text Syllabus Editor Features

| Feature | Description |
|---------|-------------|
| **Add Topic** | Text input to add new syllabus topic |
| **Toggle Priority** | Star icon to mark topic as important |
| **Toggle Studied** | Checkbox to mark topic as studied |
| **Reorder Topics** | Drag handle to reorder topic list |
| **Delete Topic** | Swipe-to-delete individual topics |
| **Raw Text Notes** | Free-form text area below structured topics |
| **Progress Tracking** | Auto-calculated based on studied/total ratio |

### 12.14 Notification Permission Flow

```
App Launch
    │
    ▼
User creates first exam
    │
    ▼
Request notification permission
    ├── Granted → Schedule notifications
    │              ├── 1 day before at 9:00 AM
    │              ├── Same day at 7:00 AM
    │              └── 2 hours before exam
    └── Denied → Skip notifications, show info toast
                  "Notifications disabled. Enable in Settings."
```

Notification handling:
- Tap on notification → Deep link to `/exams/:id` (exam detail screen)
- Notifications auto-cancelled when exam is deleted
- Notifications rescheduled when exam date/time is updated
