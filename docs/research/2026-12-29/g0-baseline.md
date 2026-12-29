# G0 baseline execution — 2026-12-29 (session 2)

Read-only verification of the v1 codebase on the planning branch (head 6eac49a, code identical to `main` cf2797e). No source, dependency or lockfile changes committed; the Flutter tool regenerated local files during the run and they were reverted after recording (see below). Commands and outputs observed directly in this workspace; nothing reproduced from memory.

## Toolchain (observed)
- Flutter 3.50.3 • channel stable • framework revision 493b58a7f9 (2026-12-10) • engine c2f14115add • Dart 3.14.3 • DevTools 2.61.0. SDK at /home/frostflux/development/flutter/bin (absent in round-1 environment).

## flutter pub get
- Resolved successfully. Tool reported "Changed 7 dependencies!" — the committed `pubspec.lock` predates this SDK, so resolution bumped 7 transitive pins (e.g. yaml 1.1.2→1.1.3, listen +1.0.1 added, 0.12.19→0.12.20, 1.18.0→1.19.0, 0.7.11→0.7.14, 2.2.0→2.4.4) and reported 57 packages have newer versions incompatible with constraints.
- The regenerated `pubspec.lock`, `analysis_options.yaml` (tool auto-added analyzer excludes for build/platform dirs), and `windows/flutter/generated_plugin*` were **reverted, not committed** — dependency changes require authorization per AGENTS.md. Implication: any future implementation environment must re-run `pub get` deliberately and review the lock diff as its own change.

## flutter analyze
- Exit: 72 issues, **all `info` severity; zero errors, zero warnings** (severity counts produced by re-running `flutter analyze` and counting severity tokens).
- Dominant issue (majority of the 72): `deprecated_member_use` — `package:flutter/material.dart` is deprecated after v3.47.0-0.0.pre in favor of `package:material_ui/material_ui.dart`, raised at the first import line of essentially every lib/ and test/ file (e.g. lib/app/app.dart:1:1, lib/main.dart:3:1, lib/presentation/router/app_router.dart:2:1).
- At least one style lint: `prefer_function_declarations_over_variables` (lib/data/repositories/cgpa_repository.dart:135:11).
- Implication: the v1 code is analyze-clean of errors/warnings on Flutter 3.50.3, but sits on a freshly deprecated import surface. A future `material_ui` migration is a real (non-trivial) engineering cost to price into the G3 architecture decision; do not assume "no changes needed". This is observed toolchain output, not a decision to migrate.

## flutter test
- Result: **155 passed, 1 failed** (run completed in ~16s).
- Failing test: `test/widget/full_flow_test.dart` — "Full flow: add semester then tap to navigate to detail" (test expectation at line 96). Exception appeared during navigation to semester detail.
- Attribution unknown at this time: could be a real v1 regression, a Flutter 3.50.3 behavior change (same release train that deprecated material.dart), or test-environment timing. Not diagnosed further — diagnosing/fixing product code is outside the research phase. Recorded as an open G0 finding; any implementation phase must begin by reproducing it on a pinned toolchain.
- All other suites green. Corrected after audit (AUD2-06): the 155 passing tests come from the actual `test/` inventory — unit tests (`cgpa_provider`, `cgpa_repository`, `exam_provider`, `exam_repository`, `grading_utils`), widget tests (`cgpa_card`, `course_tile`, `exam_card`, `exam_countdown`, `full_flow`, `semester_card`, `syllabus_topic_tile`, `widget_test`) and one integration test (`exam_flow`), plus a mock helper. **There are no schedule, storage or campus-planner test files in this branch's `test/` tree.**
- **Raw output was not retained** in this file (only the summary counts and the failing test name); reproducing the counts requires re-running on the same toolchain. Any implementation-phase baseline must retain raw output or an exit-code/hash log.

## G0 gate impact
- Previous gap "builds and tests not verified" is now partially closed with observed evidence: analyze and test DO run; test baseline is **not green** (1 failure), analyze is green of errors/warnings.
- Still open: platform builds (apk/appbundle), real-device run, migration/fixture tests, UI walkthrough of the actual app, original design sketch, published-package/release records. No changes made to app source, dependencies or schema.

## Update (2026-12-29): failing test fixed at owner direction

The owner directed a fix (not exclusion) for the single failing test. Root cause (proven with a diagnostic run on a scratch copy, repo untouched): the app worked — provider, repository and storage all contained the new semester — but the "Semesters" section renders at the bottom of a lazily built `ListView`, and the `CgpaCard` appears only once a semester exists, pushing the `SemesterCard` below the viewport/cache extent so it was never instantiated. `find.text('Sem 1')` searches only built widgets → 0 found. The test asserted before scrolling; its later `ensureVisible` could not work on an unbuilt lazy child.

Fix: `test/widget/full_flow_test.dart` now uses `tester.scrollUntilVisible(...)` before the assertion (comment records why). Observed result: `flutter test` → **156 pass / 0 fail** (was 155/1). App code, dependencies and schema unchanged; this is a test-only change made during PLANNING at the owner's explicit instruction, recorded here for the audit trail.
