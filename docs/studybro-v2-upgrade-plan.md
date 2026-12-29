# StudyBro 2.0 — implementation plan

## Goal
Evolve the existing StudyBro Flutter application into an offline-first academic companion. Preserve the package identifiers, SharedPreferences keys, existing user records, grade calculations, study tools, tasks, notes, exams and exports. Develop on a dedicated branch; do not replace or merge main until validated.

## Existing codebase audit
- Flutter/Dart (pubspec SDK constraint ^3.11.4), Provider, GoRouter.
- `lib/data/models`, repositories, services; `lib/presentation/providers`, screens, widgets. Reuse this separation.
- StorageService stores lists as JSON in SharedPreferences; schema currently version 2. This is not a relational database. New features should initially use additive keys; if sustained scale requires a database, migrate via copy, validation, and rollback rather than removing old keys.
- ScheduleEntry stores weekday, minutes from midnight, entry type, venue, course code, recurrence flag and UUID. Non-recurring entries have no date, and the repository's weekly queries do not distinguish them from recurring entries. A dated occurrence model is necessary before scheduling real alarms or attendance events.
- ExamProvider already owns CRUD and notification integration; reuse it rather than maintaining a second exam database. Current NotificationService uses an in-memory exam ID allocator, hard-coded Asia/Dhaka timezone, inexact scheduling and cancel-all behavior. Fix restart-safe ID allocation, timezone handling, selective cancellation, platform capability checks, and error reporting before adding class alarms.
- The weekly schedule grid currently displays 08:00–20:00. Imported entries beyond that window need a flexible timetable view.
- StorageService's existing clear-all implementation omits some persisted entities (tasks, flashcards and profile/onboarding). Fix reset consistency and provider reload independently; keep user data intact during upgrades.
- Existing tests cover CGPA, exam repositories/providers and widgets. Expand coverage for scheduling, persistence, importing, attendance and notification behavior. No Flutter SDK is available in the current editing environment, so new tests are written but not run here.

## Phase 1 — campus planner (initial increment)
- Derive the next dated recurring class/lab from the existing schedule; omit study/break/custom and undated non-recurring entries.
- Compute the first class on the next applicable academic day and suggested wake, leave and arrival times from locally persisted commute, preparation and arrival buffers.
- Add the upcoming class and morning preview to Home without discarding existing dashboard modules.
- Refresh the preview as time passes. Clearly label it as a suggestion: no actual alarms are scheduled.
- Store preferences separately under `studybro_campus_plan_preferences` with default values; no existing keys or schema version are changed.
- Add deterministic date and storage tests; run Flutter test/analyze and test on devices before merging.
- Limitations: recurring classes repeat indefinitely until term bounds and cancellation exceptions are added; device local timezone is used; only recurring class/lab entries power this initial preview.

## Phase 2 — calendar and course identity
- Add term dates and dated occurrences with stable IDs and one-time rescheduling/cancellation; retain existing recurring templates.
- Treat course code as a display/legacy linking aid, not a global unique key. Add optional stable course and term IDs; preserve historical CGPA course records and never infer a link without confirmation.
- Add academic holidays and bus routes/stops/trips; bus schedules need direction, service days and applicable dates.
- Support local agenda across classes, exams and tasks; leave manual entry available offline.
- Preserve weekly schedule conflict checks; account for validity dates and cancellations.

## Phase 3 — AI routine and notice importer
- Provider-neutral extraction boundary for routine images, exam notices, bus timetables and academic calendars. Start with routine and exam types.
- Explicit upload consent; send only the chosen document for extraction. Never embed a provider secret in Flutter; use an authenticated, rate-limited server for a cloud model. Make the provider and quota policy configurable; choose them with the owner before deployment.
- Validate structured extraction: title, day/date, local start/end, venue, type, course code, source text and uncertainty. Reject malformed dates, invalid times and ambiguous AM/PM; show uncertain fields rather than silently inventing values.
- Review editable candidates, duplicate and conflict detection including batch-internal conflicts, merge/skip options and confirmation before persisting. Reuse ScheduleRepository and ExamRepository; make batch persistence rollback-safe.
- Weekly AI usage and AI correction limits must be enforced by backend if monetized; manual correction and manual schedule creation remain unlimited.
- Acceptance: representative AUST and other university formats, ambiguous scans, rejected documents, duplicate uploads, no network, partial failures, retry, and review cancellation leave existing data unchanged.

## Phase 4 — reliable alerts
- Refactor notification IDs into a persisted mapping (or collision-safe stable allocator) and distinct namespaces for exams and classes.
- Use real device timezone and dated occurrences; account for cancellation, holiday exceptions, bus departures, travel preferences, overnight wake times and permissions.
- Distinguish ordinary scheduled notifications from actual system alarm behavior. Implement Android native capabilities and fallback for denied permissions; implement only OS-supported iOS behavior. Never promise exact sound or lock-screen visibility without device validation.
- Test restart, device reboot, permission changes, timezone changes, app upgrades, edited/deleted occurrences and independent alarm cancellation.

## Phase 5 — attendance and dashboard
- Add attendance by dated occurrence with present/absent/excused/canceled/unrecorded states; never count missing records as absent by default.
- Count applicable held classes and configurable course targets; calculate projected maximum allowable misses without rounding up attendance thresholds.
- Add fast recording and correction; course and term filters; course-specific rules.
- Promote upcoming class, next exam, today’s tasks and attendance; keep navigation to Grades, Study, notes, reports and original features.
- Implement native home-screen widgets and supported lock-screen surfaces using a minimal shared snapshot with timestamp; test updates and privacy settings on-device.

## Phase 6 — StudyBro companion
- Original mascot, offline animation states, XP and achievements. Derive rewards from persisted activity events with idempotency and reversal on edits; avoid penalties for missed days/classes.
- Consume existing completed study sessions, task completions and flashcard reviews; avoid changing grade records.
- Support accessibility/reduced motion and optionally hide the mascot.

## Release gates
1. Establish baseline on the owner’s Flutter SDK: `flutter pub get`, `flutter analyze`, `flutter test`.
2. Validate additive storage upgrade using snapshots of all old keys (never real personal data in tests).
3. Test Android/iOS on real devices, including notification and widget behavior, before declaring these features supported.
4. Manual QA of grades, exams, syllabus, timer, flashcards, tasks, notes, schedule, exports, onboarding and reset.
5. Review AI privacy notice, backend cost/abuse controls and user-facing limitations.
6. Use draft PRs and owner review. Keep main and release version unchanged until the complete upgrade passes.
