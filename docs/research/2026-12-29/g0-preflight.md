# G0 read-only preflight — 2026-12-29
Planning branch head inspected: 8c4663ededac48a10ff48cace1122f9ca0864875, rooted in main cf2797e4b0451a9a19b5a24293a8b9796cb16a37. Previous draft implementation PR #1 is separate exploratory work, not merged. Existing APP_GUIDE is available in the user-uploaded workspace and reviewed previously; original image sketch not re-inspected in this research round. No application code changes allowed.

## Confirmed in branch source
- pubspec.yaml SDK constraint ^3.11.4; Flutter / Provider / GoRouter / SharedPreferences / local notifications.
- lib/data/models/university_profile.dart has AUST grade scale. lib/presentation/screens/cgpa_chart/cgpa_chart_screen.dart hard-codes 3.50 line and Dean's List label (lines 213, 283); controller source says Dean's List of Honor CGPA 3.750, not necessarily same measure. Verify scope, update only with approved design/migration issue later.
- lib/data/models/schedule_entry.dart recurrence boolean and weekday/time model, no exact instance date.
- lib/data/services/notification_service.dart uses in-memory ID map (despite comment mentioning SharedPreferences) and Asia/Dhaka timezone.
- lib/data/services/storage_service.dart JSON SharedPreferences and schema v2; baseline reset consistency needs audit. No destructive migration or app reset.
- Actual Flutter and Dart binaries not available in current workspace (command -v flutter dart returned no path); no baseline build/analyze/test execution or device UI testing. Do not mark baseline pass.

G0 is in progress; need checkout/Flutter SDK, original sketch/current screenshots, device and actual app walkthrough, package and release record, fixture-based migration baseline. Source findings are recorded, not corrected. No secrets or user data copied.
