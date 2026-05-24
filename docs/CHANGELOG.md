# StudyBro - Changelog

## v2.0.0 - StudyBro Transformation

StudyBro is a comprehensive academic companion app for university students, rebuilt from the ground up from the original AUST-specific CGPA Tracker.

---

### Rebrand & Foundation

- App renamed from "CGPA Tracker" to **StudyBro**
- New splash screen with StudyBro branding
- Hub dashboard architecture with 3-tab bottom navigation (Home, Study, Grades)
- Side drawer for quick access to all features
- Onboarding flow for new users (university name, grading scale selection, sample data)
- Settings screen with university profile and grading scale management

### Configurable Grading System

- Replaced hardcoded AUST grading scale with fully configurable system
- 5 built-in grading presets: US 4.0, AUST, Indian 10-point, UK Classification, Bangladesh
- Support for custom grading scales with any grade-to-point mapping
- Automatic data migration for existing AUST users (preserves all data)
- Semester GPA and CGPA calculations adapt to the active grading scale

### Task & Assignment Manager

- Create, edit, and delete tasks with title, description, course code, and tags
- Task types: Assignment, Homework, Project, Reading, Lab, Custom
- Priority levels: Low, Medium, High, Urgent (color-coded)
- Status tracking: Pending, In Progress, Completed
- Due dates with optional due time
- Subtask checklists within each task
- Filter by status or priority, sort by due date or priority
- Swipe to complete or delete tasks
- Dashboard widget showing upcoming pending tasks
- Overdue task detection

### Pomodoro Study Timer

- Visual circular countdown timer with animated progress ring
- Configurable focus duration (default 25 min), short break (5 min), long break (15 min)
- Automatic session flow: Focus → Short Break → repeat → Long Break after 4 sessions
- Pause, resume, stop, and skip controls
- Tag sessions with course codes for subject-wise tracking
- Study streak tracking (consecutive days with at least one focus session)
- Daily and weekly study statistics with bar charts
- Course-wise study time breakdown
- Dashboard quick-start card with today's study summary
- Customizable timer durations in settings

### Flashcards & Spaced Repetition

- Create flashcard decks organized by course/subject
- Add cards with front (question) and back (answer) text
- Custom deck colors for visual organization
- Spaced repetition algorithm (SM-2 based) for optimal review scheduling
  - Easy cards: review every 4+ days
  - Medium cards: review every 2+ days
  - Hard cards: review next day
- Full-screen study mode with animated 3D card flip
- Rate card difficulty (Easy / Medium / Hard) after each answer
- Deck statistics: total cards, learned count, accuracy rate, cards due today
- Dashboard widget showing decks with cards due for review

### Schedule Planner

- Weekly timetable grid view (Monday–Sunday, 8 AM–8 PM)
- Color-coded entries by type: Class, Lab, Study, Break, Custom
- Add entries with day, time range, venue, course code
- Automatic conflict detection when scheduling overlapping entries
- Recurring entry support
- Dashboard "Today's Schedule" card showing upcoming classes
- Tap to edit, long-press to delete entries

### Notes by Subject

- Create and edit notes with title, content, course code, and tags
- Full-text search across all notes (title, content, tags, course code)
- Pin important notes to the top
- Filter notes by course code
- Grouped display: pinned notes first, then sorted by last updated
- Swipe to delete with confirmation
- Auto-save on back navigation

### Export & Reports

- **CGPA Transcript PDF**: Semester-by-semester breakdown with grades, credits, GPA, and cumulative GPA
- **Exam Schedule PDF**: All exams with dates, times, venues, types, and status
- **Task Report PDF**: Completed vs pending breakdown, completion rate, overdue count
- **Study Statistics PDF**: Total study hours, session count, streak, weekly breakdown
- **Full Academic Report PDF**: Combined report with all of the above
- Share generated PDFs via system share sheet

---

### Technical Details

**New Data Models (8):** TaskItem, Subtask, StudySession, PomodoroSettings, FlashcardDeck, Flashcard, ScheduleEntry, SubjectNote

**New Providers (5):** TaskProvider, TimerProvider, FlashcardProvider, ScheduleProvider, NoteProvider

**New Dependencies:** pdf, printing, share_plus, path_provider

**Storage:** All data persisted locally via SharedPreferences with JSON serialization

**Migration:** Existing v1 data automatically migrated to v2 schema (AUST profile auto-created, onboarding skipped)
