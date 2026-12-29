# G3 ADR candidates — StudyBro 2.0 decision research pack

**Status:** DRAFT / PLANNING — decision inputs only. Prepared 2026-12-29 by workstream W4 (G3 preparation). Nothing in this pack is decided, no technology is chosen, and no code is written. Every entry is a CANDIDATE ADR awaiting the owner's decision per AGENTS.md ("Do not finalize plans until the corresponding gate and owner approval"). The owner decides each ADR; the lead supplies recommendation input, not the decision. This file creates no issues, edits no other planning artifact, and implements nothing.

**Scope:** ten candidate ADRs covering the v1→v2 architecture surface; interdependencies mapped at the end. Every item resting on assumption rather than a source actually read is marked UNVERIFIED (OEM behaviour, device performance, provider-policy interpretation, platform timelines).

## Evidence base (all read this session, 2026-12-29)

| Source | What it contributes |
|---|---|
| AGENTS.md (repository instructions) | Non-negotiables: no unjustified rewrite, never destructive data ops, owner decides privacy/platform strategy |
| docs/planning/ARCHITECTURE.md | ADR protocol, migration/privacy/alarm requirements, model-contract language |
| docs/planning/START_HERE.md | Scope, owner requirements, gate order |
| docs/research/2026-12-29/technical-feasibility.md | TF-01…TF-52 (official-doc evidence: OCR, BYOK, alarms, widgets, iOS, storage, migration, low-end devices, zero-backend) |
| docs/research/2026-12-29/g0-baseline.md | Flutter 3.50.3 / Dart 3.14.3; analyze 72 info / 0 errors / 0 warnings; tests 155 pass / 1 fail (`full_flow_test`, unattributed); lockfile drift (7 pins, reverted) |
| docs/research/2026-12-29/g0-preflight.md | pubspec SDK ^3.11.4; v1 module inventory; hard-coded 3.50 "Dean's List" chart lines |
| docs/research/2026-12-29/phase2-synthesis.md | §2 competitor/user evidence, §4 technical constraints, §6 owner decisions, §7 AUST corpus passes |
| docs/research/2026-12-29/aust-context-r2.md | AU2-01…AU2-34 (AUST policy and publication formats; routine corpus facts AU2-24…AU2-34) |
| lib/data/services/storage_service.dart (read-only) | JSON-in-SharedPreferences, schema-v2 marker, key inventory, clear-all gaps |
| lib/data/services/notification_service.dart (read-only) | In-memory ID map, hard-coded Asia/Dhaka, inexact mode, no boot handling |
| lib/data/models/schedule_entry.dart (read-only) | Weekday+minutes model, isRecurring flag, enum-ordinal serialization |

**Verified v1 repo facts used below** (file:line from this session's reads):

- `storage_service.dart`: 12 persisted entity keys; schema marker `cgpa_tracker_schema_version` with idempotent below-v2 seeding (lines 51–65); every loader catches JSON parse errors and returns `[]` (e.g. `loadScheduleEntries`, lines 387–402) so a corrupt string silently reads as empty and the next save overwrites it; `clearAllData()` removes 7 of 12 keys — omits profile, onboarding, tasks, flashcardDecks, flashcards (lines 420–430).
- `notification_service.dart`: exam→notification-ID map is in memory with `_nextNotificationId = 1` each session (lines 13–14) while the comment claims SharedPreferences (line 12); `tz.setLocalLocation(tz.getLocation('Asia/Dhaka'))` (line 23); `AndroidScheduleMode.inexactAllowWhileIdle` (line 172); 3 notifications per exam at base/base+1/base+2; `cancelExamNotifications` no-ops after restart when the map is empty (lines 122–128); `rescheduleAllNotifications` cancels-all then re-schedules (lines 135–143).
- `schedule_entry.dart`: `dayOfWeek` 1=Mon…7=Sun + `startMinutes`/`endMinutes` + `isRecurring` bool, no occurrence dates (lines 12–19); `type` serialized as enum index (line 172).

## Candidate summary

| ADR | Question in one line | Blocks downstream |
|---|---|---|
| ADR-001 Local data store | Preferences vs SQLite (drift/sqflite) for v2 data | Nearly all: schema, alarm registry, import staging, widget snapshots, migration |
| ADR-002 Schedule model | Dated instances vs template+exception overrides | Alarms, widgets, attendance, import, calendar |
| ADR-003 Alarm architecture | Reliable reminders: permission tier, registry, boot, timezone | Reminder trust, widget freshness, smart alarms |
| ADR-004 Import pipeline | Text-PDF first vs photo/OCR vs manual-first | Schedule population, term picker, OCR packaging |
| ADR-005 BYOK storage | Key storage + consent architecture | Any AI feature, privacy policy, data-safety forms |
| ADR-006 Widget architecture | Snapshot + alarm-driven refresh vs periodic floor | OP-01 next-class experience |
| ADR-007 State management | Keep Provider vs alternatives | Nothing directly (constraint guard) |
| ADR-008 Module architecture | Module map behind progressive disclosure | G2 navigation support, issue decomposition |
| ADR-009 Migration & integrity | Non-destructive v1→v2 + fixtures + export | Release; every schema-bearing ADR |
| ADR-010 material_ui migration | Migrate now / defer+pin / incremental | "Keep v1 Flutter baseline" owner decision |

**Top 3 by blocking impact: ADR-001 → ADR-002 → ADR-003** (in that order; each depends on the previous and gates the ones after it).

---

## ADR-001 — Local data store evolution

**Status:** CANDIDATE — not decided.

**Decision question:** Where does v2's structured user data live — stay on JSON-in-SharedPreferences (v1 pattern), or migrate to SQLite (drift vs sqflite)? Includes versioned-migration, backup-restore and reinstall-state requirements.

**Options:**

**A. Stay on JSON-in-SharedPreferences** (extend keys; keep the schema-marker pattern of `storage_service.dart:51–65`).
- For: zero migration risk for existing users; no new dependency (AGENTS.md: avoid new dependency if current code works); observed v1 data is small per-entity JSON lists; ARCHITECTURE.md: "Keep original structure if benefit of reorganizing is not proven"; Play size limits are a non-issue (TF-49: 500 MB base-module ceiling).
- Against: the plugin's own docs say writes are async with "no guarantee that writes will be persisted to disk after returning… must not be used for storing critical data" (TF-34); every save rewrites the entity's entire JSON list (whole-collection rewrite per keystroke-level change, `storage_service.dart` save pattern); corrupt JSON silently loads as `[]` and is then overwritten (repo fact above — a data-loss shape); no cross-entity transactions (an import writing schedule + term + provenance atomically has no mechanism); relational growth (dated exceptions, attendance-by-date, alarm registry, import staging) multiplies list-rewrite and hand-rolled-codec costs; v1's clear-all already drifts across 12 keys (repo fact), and every new key worsens that class of bug.

**B. Migrate to SQLite via drift** (new dependency + codegen; v1-side migration is custom code either way, TF-38).
- For: documented versioned-migration machinery — `schemaVersion` + `MigrationStrategy(onCreate/onUpgrade)`, `make-migrations` generates step-by-step migrations **and a test file** for them (TF-35, TF-38), matching ARCHITECTURE.md's migration requirements exactly; transactional multi-entity writes; type-safe queries; relational model fits occurrences/exceptions/attendance/alarm registry.
- Against: new dependency + codegen toolchain on a lockfile that already drifts (g0-baseline: `pub get` bumped 7 transitive pins and had to be reverted); drift explicitly warns uninstall may not remove a backed-up DB (TF-35) — reinstall state must be tested; evidence base is drift's own docs (self-interested source); sqflite comparison incomplete in the pack (see C).

**C. Migrate to SQLite via sqflite** (hand-written migrations).
- For: TF-51 documents sqflite 2.4.8 listed on pub.dev (version only — no maintenance judgement in TF-51); no codegen; widely-used package (analyst observation, not an evidence-backed maturity claim).
- Against: hand-written SQL migrations are exactly what drift's migration docs warn about — "Writing migrations manually is error-prone… can lead to data loss" (TF-35, drift's characterization of manual migrations); no generated migration tests (ARCHITECTURE.md requires migration tests); thinnest evidence base in this pack — the sqflite page was never fully fetched (technical-feasibility.md §13 lists it as next evidence); choosing C now would be choosing on less evidence than B, not on contrary evidence.

**D. Split store** — preferences for flags/settings (onboarding, pomodoro settings, profile), SQLite for academic entities (schedule, attendance, alarm registry, import sessions).
- For: TF-34's caveat is about *critical* data — flags aren't critical; smallest SQLite surface; v1's flag keys keep their exact shape (`storage_service.dart` onboardingKey/pomodoroSettingsKey).
- Against: two persistence codepaths and two mental models; the entity half inherits all of B/C's costs; Auto Backup must be reasoned about for both halves (TF-36: both preferences files and SQLite databases are backed up by default).

**Requirements any option must satisfy** (ARCHITECTURE.md + TF-36/TF-40): versioned, idempotent migration guarded by a marker key (TF-39 precedent); tolerate restore-before-first-launch and reinstall-after-uninstall; never auto-delete v1 keys until verified and owner-approved (AGENTS.md); fixture matrix per ADR-009.

**Risks / open questions:** real v1 data volumes are unknown (no fixtures exist; g0-baseline: no schedule or storage tests in the tree); drift/sqflite behavior on our pinned toolchain untested; TF-34 documents new `SharedPreferencesAsync`/DataStore-based APIs exist — implications for staying-on-A unread; no official guidance prescribes a preferences→SQLite migration strategy at all (TF-41) — whichever option wins, the strategy is ours to define and defend.

**Blocks downstream:** ADR-002 (occurrence/exception schema), ADR-003 (persisted alarm-ID registry), ADR-004 (staged import sessions), ADR-006 (persisted widget snapshots), ADR-009 (migration destination). Highest-leverage ADR in the pack.

**Decider:** owner. Lead recommendation input required (the pack's framing only; no recommendation is recorded here).

---

## ADR-002 — Schedule model: dated instances vs weekday recurrence

**Status:** CANDIDATE — not decided.

**Decision question:** Does v2 model class occurrences as dated instances, as a weekly template + dated exception overrides, or keep v1's date-less weekday recurrence? (v1: `dayOfWeek` + minutes + `isRecurring`, no instance dates — `schedule_entry.dart:12–19`.)

**Evidence context:** ClassCue advertises dated weeks, one-time cancellations and make-ups, and odd/even weeks (phase2-synthesis §2 — publisher claims, untested); review evidence shows schedule management breaking at semester edges, with single-day cancellation requested since 2019 (phase2-synthesis §2.7, convenience sample). AUST publishes term-scoped per-section weekly grids (AU2-24: IUMS-generated, 12×50-min slots 08:00–18:00, SUN-first, one page per section); source currency varies by department (AU2-27/28/29 current Spring 2026; AU2-30 TE one term behind); holidays, one-day closures, Saturday make-up days and full suspensions arrive as ad-hoc notices (AU2-12); exam schedules get revised via fresh notices (AU2-17); semester labels run one year behind calendar time (AU2-11/12); exact term dates remain UNVERIFIED (AU2-23, image-only calendar). ARCHITECTURE.md already mandates the contract language: "versioned weekly template and dated occurrences/exceptions", "term bounds", "single source of truth for occurrence and agenda".

**Options:**

**A. Weekly template + term bounds + dated exception overrides** (cancel / move / make-up / one-off).
- For: closest to v1 (weekday + `isRecurring` maps onto the template) — smallest migration; matches how AUST actually publishes (weekly grid + notice-driven exceptions, AU2-24 + AU2-12/17); matches ARCHITECTURE.md's contract language verbatim; single-day cancellation — the documented user pain — becomes one exception row, not a materialization problem; manual entry stays easy (enter the weekly grid once), protecting the owner's manual-entry-always requirement (START_HERE.md owner requirements).
- Against: occurrence computation (template ∩ term bounds − exceptions) must be defined, shared and tested ("shared academic event engine", ARCHITECTURE.md) — one more piece of core logic; term bounds are user-entered until calendar dates are verified (AU2-23); alarms/widgets need a next-occurrence computation layer.

**B. Pure dated instances** (every class stored as a dated row).
- For: trivial occurrence semantics for alarms and attendance; import can write rows directly; no recurrence-expansion logic anywhere.
- Against: requires verified term bounds at import — currently UNVERIFIED (AU2-23), so users must enter start/end dates anyway; a routine edit after import becomes a mass row update; manual routine entry degenerates into entering weeks of dated rows, violating the manual-entry-ease requirement (START_HERE.md owner requirements: unlimited manual entry); storage volume grows linearly with term length.

**C. Materialize-on-import** (parse template, expand to dated instances within term bounds; keep the template as provenance; re-import re-materializes with override merge).
- For: import-first users get exact dated rows (accurate alarms); template preserved for per-term re-import — AUST re-publishes every term (AU2-27…29 stamps); template + instances mirrors the source document's own structure (AU2-24).
- Against: the merge rules for user-edited instances vs re-imported templates are the hardest logic in any option, and ARCHITECTURE.md + AU2-17 both demand "never auto-overwrite user-edited events" — that rule lives exactly where C is riskiest; largest test surface.

**D. Keep v1 model unchanged.**
- For: zero work; existing serialization untouched.
- Against: cannot express single-day cancellation (documented user pain, phase2-synthesis §2.7), term rollover, or notice-driven suspensions (AU2-12); attendance-by-date has no occurrence identity to attach to (ARCHITECTURE.md requires present/absent/excused/canceled/unrecorded); alarms cannot respect term edges; `isRecurring = false` currently has no instance date to make a one-off meaningful (repo fact).

**Risks / open questions:** term-bounds source — user entry vs verified academic calendar (AU2-23; the calendar is image-only and OCR-unread this session — UNVERIFIED until a device/OCR pass or owner confirmation); attendance modeling depends on occurrence identity (this ADR defines it); enum-ordinal serialization (`schedule_entry.dart:172`) needs a compatibility plan under any model change — reordering `ScheduleEntryType` silently corrupts stored data; semester-label-vs-calendar-year mismatch (AU2-11/12) must be handled in any date inference.

**Blocks downstream:** ADR-003 (alarms need occurrences to schedule against), ADR-004 (import must materialize something), ADR-006 (widget next-class computation), attendance and academic-calendar features. Blocked by: ADR-001 (where the model is stored).

**Decider:** owner. Lead recommendation input required.

---

## ADR-003 — Notification and alarm architecture

**Status:** CANDIDATE — not decided.

**Decision question:** How do v2 reminders become reliable — persisted alarm IDs, boot rescheduling, which exact-alarm permission tier (`SCHEDULE_EXACT_ALARM` vs `USE_EXACT_ALARM`), full-screen-intent consent for exam alarms, timezone handling, and the POST_NOTIFICATIONS default-off reality?

**Evidence context (v1 gaps verified in source):** in-memory exam→ID map restarting at 1 each session (`notification_service.dart:13–14`, comment at line 12 claims persistence it doesn't have); after restart `cancelExamNotifications` no-ops and orphans scheduled notifications (lines 122–128); hard-coded `Asia/Dhaka` (line 23); `inexactAllowWhileIdle` (line 172); no boot receiver; no exact-alarm permission handling. TF-18: inexact alarms fire within ~1 hour on Android 12+ (longer under battery restrictions); exact tiers ascend `setExact` → `setExactAndAllowWhileIdle` → `setAlarmClock` (never adjusted, exits low-power modes). TF-19: `SCHEDULE_EXACT_ALARM` is user-granted, revocable, not pre-granted on 13+ fresh installs, denied on backup-restore to Android 14, and revocation force-stops the app and cancels every alarm (must handle `ACTION_SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED` like `BOOT_COMPLETED`; check `canScheduleExactAlarms()`); `USE_EXACT_ALARM` is auto-granted and irrevocable but Play-policy-limited. TF-20: all alarms die at shutdown; `RECEIVE_BOOT_COMPLETED` + receiver, only works if the app was launched once, component enabled only while alarms exist. TF-22 (Play policy): `USE_EXACT_ALARM` is "highly restricted" — for alarm/timer apps or "calendar applications with event notifications"; whether a timetable app qualifies is an interpretation knowable only at submission (UNVERIFIED); `USE_FULL_SCREEN_INTENT` auto-grants only for alarm-setting or call apps — everyone else needs explicit user consent + Play declaration. TF-23: `POST_NOTIFICATIONS` is off by default on 13+, and one "Don't allow" means never prompted again until uninstall/reinstall. TF-24: FSI shows full-screen only while locked; heads-up while in use. TF-26: flutter_local_notifications 23.2.0 already supports exact + FSI (the gap is v1's usage, not the plugin); exact mode merely logs an error when permission is missing; OEM background kills (Xiaomi, Huawei) are unfixable at plugin level; Samsung caps ~500 alarms; plugin needs Flutter 3.44.0+ (baseline 3.50.3 satisfies this — g0-baseline) and core-library desugaring / AGP 9.1.1+ (repo's AGP version not read this session — UNVERIFIED, implementation-time check). TF-30: iOS local notifications are first-party and feasible. TF-31: the iOS 64-pending-notification limit is a secondary source, UNVERIFIED. TF-33: no documented iOS equivalent of exact background alarms or FSI; Critical Alerts entitlement UNVERIFIED (TF-52).

**Options:**

**A. `SCHEDULE_EXACT_ALARM` package (the TF-22-safe path):** persisted alarm-ID registry surviving restarts (interacts with ADR-001); boot receiver + permission-state-change receiver, component-enabled only while alarms exist (TF-20/19); in-context POST_NOTIFICATIONS prompt (TF-23); graceful inexact fallback + user guidance when exact permission is denied; device timezone with user-visible override replacing the hard-coded Dhaka.
- For: TF-22 explicitly routes non-alarm/calendar apps to `SCHEDULE_EXACT_ALARM`; handles the full revoke lifecycle (TF-19); reboot loss fixed (TF-20); fixes all four verified v1 defects.
- Against: two consent steps (notifications + exact alarms) risk drop-off — how Bangladeshi users respond is UNVERIFIED (device test needed); when exact is denied, reminders degrade to ≤1-hour-late inexact (TF-18).

**B. `USE_EXACT_ALARM` package:** same engineering, but declare `USE_EXACT_ALARM` for auto-grant.
- For: no permission UX; cannot be revoked (TF-19) — less state handling, no state-change receiver needed.
- Against: TF-22 "highly restricted"; the timetable-as-calendar classification is a submission-time interpretation (UNVERIFIED); a Play rejection threatens the release itself; declaration-form overhead either way.

**C. Tiered escalation:** `setAlarmClock` for user-designated critical alarms (e.g. exam morning), `exactAllowWhileIdle` for pre-class reminders, inexact for gentle nudges.
- For: TF-18 documents a never-deferred tier that leaves low-power modes — the only OS guarantee matching "alarm"; review evidence shows users explicitly distinguish reminders from alarms (phase2-synthesis §2.7); maps onto the merged OP-04 trust quality bar.
- Against: documented battery cost (TF-18/21); Samsung's ~500-alarm cap constrains how far ahead bulk scheduling can go (TF-26); three tiers = more UX decisions and more test matrix.

**D. Stay v1 (inexact, in-memory IDs).**
- For: zero work.
- Against: TF-18 allows up to ~1h delay (more under battery restrictions); reboot wipes all exam reminders (TF-20); orphaned notification IDs after restart (repo fact); the "next class in 5 minutes" job simply fails.

**Required regardless of option:** separate alarm namespaces for class vs exam reminders (ARCHITECTURE.md); cancel/update only the app's own occurrences; timezone correctness including device-TZ changes and term boundaries (v1's hard-code is wrong for any non-Dhaka user and for planned global expansion — START_HERE.md owner requirements); separate handling so OEM-killed alarms degrade visibly, not silently.

**Risks / open questions:** OEM background kills are documented as unfixable at plugin level (TF-26) and their severity in the Bangladeshi device mix is UNVERIFIED — device-matrix testing + user-facing troubleshooting guidance are part of any option; Play classification for B is UNVERIFIED; iOS cannot promise exact alarms or full-screen exam alerts (TF-33) — the honest iOS path is local notifications (TF-30) + a rolling scheduling window if the 64 limit verifies (TF-31, UNVERIFIED); desugaring/AGP prerequisites UNVERIFIED in this repo (TF-26).

**Blocks downstream:** widget freshness strategy (ADR-006 depends on per-class alarms), exam-reminder reliability, the "smart alarm" feature concept. Depends on: ADR-002 (occurrences to schedule) + ADR-001 (persisted registry).

**Decider:** owner. Lead recommendation input required (option B's policy risk vs option A's consent friction is an owner-level tradeoff).

---

## ADR-004 — Routine import pipeline

**Status:** CANDIDATE — not decided.

**Decision question:** What does the v2 import pipeline look like at launch — text-PDF extraction first, photo/OCR paths, or manual-first — and what review-before-save / provenance / error-state contract applies to all of them?

**Evidence context:** AUST's largest engineering departments publish current IUMS-generated *text* PDFs — CSE/EEE/CE Spring 2026, 24/35/23 pages, 40.5k/55.3k/37.7k extractable characters, per-section pages, 12×50-min slots, SUN-first, course+room+teacher cells (AU2-24/27/28/29): text extraction suffices, no OCR needed. But source currency and correctness vary: TE is one term behind (AU2-30); MPE's published routine is ~4 years stale *and* headed Civil Engineering — a wrong-department document (AU2-31); ARCH's page serves a 2013 prospectus plus an unread image PDF (AU2-32); CE PG is from 2019 (AU2-34). Exam schedules are scanned with noisy date digits (AU2-25); the bus schedule is scanned with Bangla bus names (AU2-26); the academic calendar is image-only (AU2-23). OCR capability: ML Kit v2 has no Bangla script at all (TF-03; TF-01); bundled Latin ≈4 MB/arch vs unbundled 260 KB with a Play-services first-use download wait (TF-02, TF-44); Tesseract `ben.traineddata` exists, Apache-2.0, but its quality on real routine photos is undocumented and the Flutter bridge is low-adoption (TF-06/07); mixed Bangla+English single-pass behavior is UNKNOWN (TF-07); cloud OCR violates the local-first default (TF-08); ML Kit is on-device but carries a metrics disclosure obligation (TF-04/TF-50). Phase2-synthesis §7: student photos/screenshots, Bangla notices and image-only documents remain untested — R-015 narrowed, not closed. Phase2-synthesis §6 owner decision #1 asks exactly this: manual-first MVP vs bounded English-only import. ARCHITECTURE.md requires deterministic table parsing, manual review fallback, staged import sessions with uncertainty/source, conflict/dedup checks, review before commit, atomic rollback-safe import.

**Options:**

**A. Text-PDF extraction first** (IUMS-grid parser) with mandatory review-before-save, provenance metadata and explicit error states; photo/OCR deferred to a device-tested later phase.
- For: the only import path with a verified, current, machine-readable corpus behind it (AU2-24…29); zero dependence on untested OCR quality; provenance fields are directly evidenced — the documents carry their own "Generated by IUMS on ⟨date⟩" stamp, term and programme heading (AU2-24, AU2-27…34); error states have observed cases to be designed against (AU2-31 stale+wrong-department, AU2-32 wrong-typed document); matches the ARCHITECTURE.md staged-review contract.
- Against: a narrower promise than photo import — students holding only a phone photo, a screenshot, or an ARCH-style image PDF (AU2-22) are unserved; ClassCue already advertises photo import (publisher claim, untested — phase2-synthesis §2.1), so a marketing parity gap exists even where execution quality is unknown.

**B. Photo/OCR at launch** (ML Kit Latin for photos; Tesseract for Bangla).
- For: covers photos and screenshots — the plausible dominant real-world workflow, though UNVERIFIED (no student evidence exists, phase2-synthesis §5: zero participants); matches advertised competitor features.
- Against: Bangla has no ML Kit path (TF-03); Tesseract Bangla quality on real AUST routine photos is completely untested (technical-feasibility §12 items 1–2); mixed-script single-pass behavior UNKNOWN (TF-07); low-adoption plugin maintenance risk (TF-07); bundling choice adds ~4 MB/arch or a Play-services dependency (TF-02/44); latency/battery on 1 GB-RAM devices untested (TF-42).

**C. Both text-PDF and photo/OCR at launch.**
- For: broadest coverage day one.
- Against: doubles the untested surface before any device evidence exists; contradicts incremental delivery; the OCR device tests this pack's evidence base explicitly demands have not run (technical-feasibility §12).

**D. Manual-first launch** (structured manual entry + share/export of entered routines via file or QR; document import deferred entirely).
- For: TF-47 — QR/file sharing of templates stays backend-free; manual entry always works, which is an owner requirement (START_HERE.md owner requirements); no parsing risk at launch; smallest scope.
- Against: does not reduce setup cost — the core friction import exists to solve; leaving a verified, extractable corpus (AU2-24…29) unused is an unusually low-risk capability to omit; review evidence ties schedule-setup pain to abandonment (phase2-synthesis §2.7 semester-edge theme, convenience sample).

**Contract required regardless of option:** staged review-before-save with per-cell uncertainty display and a zero-silently-accepted-wrong-time/date gate (ARCHITECTURE.md; round-1 gate cited in aust-context-r2 implications §2); provenance metadata — source document reference/URL, IUMS generation stamp, term, programme heading (AU2-24…34); explicit error states for stale, wrong-department and wrong-typed documents (AU2-31/32 — direct observed cases); term picker keyed to the label, not the calendar year (AU2-11/12: semester labels run a year behind); revision/supersede handling so re-imports never auto-overwrite user-edited events (AU2-17, ARCHITECTURE.md); conflict/dedup checks against existing entries; atomic commit with rollback.

**Risks / open questions:** R-015 remains open for photos/screenshots and Bangla notices (phase2-synthesis §7); exam-routine import (scanned, noisy date digits — AU2-25) is a separate, harder pipeline than class routines and should be scoped separately; the import corpus is still synthetic — no redacted real samples have been supplied (phase2-synthesis §7 still-open items); section selection is mandatory before parsing (24+ per-section pages — AU2-24).

**Blocks downstream:** ADR-002 (what import materializes), term-picker UX, the OCR packaging decision (bundled vs unbundled, TF-02/44) if B/C chosen. This ADR *is* phase2-synthesis §6 owner decision #1.

**Decider:** owner. Lead recommendation input required.

---

## ADR-005 — BYOK credential storage and consent architecture

**Status:** CANDIDATE — not decided.

**Decision question:** How are optional user-supplied AI provider keys stored, and what consent/disclosure architecture surrounds them?

**Evidence context:** Android Keystore keeps key material out of the app process with TEE/StrongBox binding (TF-15); `flutter_secure_storage` 11.2.0 provides KeyStore-backed RSA OAEP + AES-GCM storage (7.64M weekly downloads, maintained) but documents an Auto Backup restore failure — `InvalidKeyException` when plugin data is restored without the Keystore key (TF-16); Auto Backup carries preferences/files to Google Drive by default, so key material must be excluded via `dataExtractionRules` (Android 12+) / `fullBackupContent` (≤11), or credentials moved to Block Store (TF-17). Provider terms: Gemini unpaid tier uses submitted content to improve products with possible human review ("Do not submit sensitive, confidential or personal information"); paid tier does not train and keeps only violation-detection logs; 18+ requirement; "not for consumer use" clause whose application to a student's own key in our app is an interpretation question (TF-09); Bangladesh is in Gemini's available regions (TF-10). OpenAI: no training on API inputs by default, but abuse-monitoring logs (which may contain prompts/responses) are retained up to 30 days; zero-data-retention variants are enterprise-only (TF-11/12). Anthropic: "may not train models on Customer Content", but the terms are "not for consumer use" and contractually require notifying users that output factual assertions need independent verification (TF-13); Bangladesh supported (TF-14). No fetched provider page documents an explicit BYOK-in-third-party-app policy — "no provider prohibits it" is an assumption needing legal/owner review (technical-feasibility §3 synthesis); provider key-restriction guidance was not located (TF-52, UNVERIFIED). ARCHITECTURE.md: OS-backed secure storage, explicit enable/revoke/delete, masked entry, test-connection flow, no key in logs/analytics/screenshots/crash-dumps/exports/backups, no raw key in shared preferences, consent before any document leaves the device, disclose provider/data transmitted/possible charges, prefer restricted credentials.

**Options:**

**A. Keystore-backed encrypted storage** (`flutter_secure_storage`) + cloud-backup exclusion via `dataExtractionRules` + full consent/disclosure flow.
- For: documented platform + plugin path (TF-15/16/17); the exclusion obligation is concrete manifest work, not research (TF-17); consent content is contractual, not optional — Gemini unpaid-vs-paid retention difference and human-review warning (TF-09), OpenAI 30-day abuse logs (TF-12), Anthropic output-verification notice (TF-13).
- Against: rooted-device extraction resistance untested for this project (TF-16 assumption status); the restore-orphan failure needs UX (key lost on restore → guided re-entry) — documented `InvalidKeyException` path (TF-16/17); BYOK-in-app provider policy is an assumption (legal review); key-restriction capabilities UNVERIFIED (TF-52) though ARCHITECTURE.md prefers restricted credentials.

**B. Block Store API for the credential.**
- For: TF-17 — Google's own recommendation for credentials ("don't store them in shared preferences or a file… use Block Store APIs"); rides Google's backup path for credentials.
- Against: no Flutter plugin evidence fetched this session; Block Store addresses backup/restore, not at-rest protection beyond what the platform gives; the evidence is too thin to price this option — needs a dedicated research round before it is real.

**C. Session-only key** (entered per session, held in memory, never persisted).
- For: eliminates the theft-from-storage, backup-leak and restore-orphan classes entirely; simplest privacy story.
- Against: repeated friction on every AI use; identical provider-side disclosures still required; the key still transits device memory and the keyboard while in use — exposure reduced, not removed.

**D. Defer BYOK to a post-launch phase.**
- For: the core scope is documented as feasible offline at capability level (TF-46) — whole-app offline behaviour is untested until device QA; BYOK is opt-in by the owner's own framing (START_HERE.md owner requirements); deferral removes the legal-review item from the launch critical path.
- Against: the owner has already confirmed BYOK as desired optional scope (START_HERE §7) — deferral is a scoping decision only the owner can make; AI-assisted features (import assistance, mascot Q&A) would wait for it.

**Required regardless of option:** consent screen stating provider, what is transmitted, retention differences (Gemini unpaid tier content use + human review — TF-09; OpenAI 30-day abuse logs — TF-12; Anthropic no-training + output-verification notice — TF-13), possible third-party charges, and how to disable/clear the key (ARCHITECTURE.md); no key material in exports/backups/logs/screenshots (AGENTS.md); masked key entry with test-connection flow; Play data-safety form alignment; note that ML Kit metrics disclosure (TF-04) is a *separate* obligation if OCR ships.

**Risks / open questions:** legal review of the consumer-use clauses (TF-09, TF-13) and of the no-explicit-BYOK-policy assumption; provider key-restriction guidance unfetched (TF-52); iOS Keychain official docs unfetched — iOS storage evidence rests on the plugin README only (TF-16/TF-52); BYOK network latency/cost UX from Bangladesh networks untested (technical-feasibility §12 item 10).

**Blocks downstream:** any AI-assisted feature; privacy-policy content; Play data-safety declarations; export/backup design (must structurally exclude key material — interplay with ADR-009).

**Decider:** owner (privacy and provider policy are owner decisions per AGENTS.md). Lead recommendation input required.

---

## ADR-006 — Widget architecture

**Status:** CANDIDATE — not decided.

**Decision question:** How do home-screen widgets stay correct and fresh — native RemoteViews with persisted state snapshots refreshed by per-class alarms, or periodic refresh within platform floors?

**Evidence context:** Android widgets are RemoteViews layouts running in the launcher's process — no custom views, no Flutter rendering natively; the app must persist a snapshot the provider can read even when the app process is dead (TF-27/TF-29); Android 17 enforces a per-widget bitmap memory ceiling. `updatePeriodMillis` has a documented **30-minute floor** — a periodic-only widget cannot express "next class changes at 10:00 sharp"; `onUpdate` gets ~10 seconds before ANR; long work must go to WorkManager (TF-28). `home_widget` 0.11.0 provides the data/trigger plumbing but still requires writing the widget UI natively; the "render and display Flutter widgets" mode exists but its resource behavior is untested (TF-29). iOS WidgetKit gives frequently-viewed widgets ~40–70 reloads per day (≈15–60 min cadence), timeline entries ≥5 minutes apart, and explicitly recommends "generate a timeline for as many future dates as possible" — a timetable is the textbook case; the app can trigger reloads when data changes while foregrounded (TF-32). Push-refreshed widgets would require a backend (TF-47) — out of zero-backend scope. Low-end floor is 1 GB RAM (TF-42). Process death on Android means "next class" data must be persisted and readable without the app running (TF-27/TF-29). flutter_local_notifications already supports what the refresh triggers need (TF-26).

**Options:**

**A. Persisted snapshot + app-driven updates on data change + per-class-boundary alarms (Android) / timeline entries (iOS).**
- For: TF-28 — the 30-minute floor cannot express class-boundary changes, so freshness requires app-driven updates; TF-32 — timelines are Apple's designed mechanism for exactly this case, and the same snapshot design serves both platforms (TF-32 implication); persisted snapshots cover process death (phase2-synthesis §4).
- Against: freshness on Android rides on ADR-003's exact alarms — permission UX and revoke fragility included (TF-19); per-class alarms consume Samsung's ~500-alarm budget if scheduled far ahead (TF-26); battery cost on 1 GB devices UNVERIFIED (device test — technical-feasibility §12 item 6).

**B. Periodic-only refresh** (≥30 min Android / system budget iOS).
- For: no alarm-permission dependency; simplest engineering; WorkManager is documented for maintenance work (TF-25).
- Against: TF-28 — next-class can be stale for up to 30 minutes around boundaries, undermining OP-01 "next class instantly" (phase2-synthesis §3: STRENGTHEN — differentiation narrowed); no fix exists within the floor; the stale window is structural, not a bug to patch later.

**C. Flutter-rendered widget visuals** (home_widget render mode).
- For: one UI codebase for widget appearance.
- Against: TF-29 documents that native widget code is still the plugin's normal path and the render mode's resource behavior is untested; the Android 17 bitmap ceiling (TF-27) plus the 1 GB device floor (TF-42) make full-frame rendering the risky end; UNVERIFIED on low-end hardware.

**D. Defer widgets past launch.**
- For: scope control; OP-04 was merged into a quality bar rather than a standalone outcome (phase2-synthesis §3).
- Against: the home screen is plausibly the highest-value surface for the OP-01 next-class job (analyst hypothesis; no usage data exists); after the ClassCue overlap (phase2-synthesis §2.1 — execution, not feature list, is what remains), deferring the widget concedes execution ground on the one differentiator the evidence leaves open.

**Contract required regardless of option:** the snapshot must be persisted (readable with the app process dead — TF-27, phase2-synthesis §4), lock-screen-safe content only (no sensitive detail on locked screens — ARCHITECTURE.md), sized for the bitmap ceiling (TF-27) and 1 GB devices (TF-42); iOS entries ≥5 min apart within the daily budget (TF-32).

**Risks / open questions:** Android 17 bitmap ceiling behavior in practice (technical-feasibility §12 item 6 — UNVERIFIED); OEM background kills also delay alarm-driven refresh (TF-26 — UNVERIFIED severity in the BD device mix); iOS worst-case cadence on-device is UNVERIFIED (the 40–70 budget is "typically", per TF-32); the iOS 64-notification limit interacts with any notification-driven refresh strategy (TF-31, secondary source).

**Blocks downstream:** OP-01 next-class experience; G2 lock-screen/home-screen design assumptions. Depends on: ADR-002 (occurrence computation for "next class"), ADR-003 (alarm-driven refresh triggers), ADR-001 (snapshot persistence).

**Decider:** owner. Lead recommendation input required (freshness vs alarm-permission friction is the core tradeoff).

---

## ADR-007 — State management: keep Provider or evaluate alternatives

**Status:** CANDIDATE — not decided.

**Decision question:** Keep Provider for v2, or evaluate an alternative state-management approach? **Framing constraint from the tasking and AGENTS.md:** any move must be justified by evidence of pain, not fashion; the no-unjustified-rewrite rule applies.

**Evidence status — honest:** this pack contains **no evidence of Provider pain**. The observed baseline is 155/156 tests passing, and the single failure (`full_flow_test`, navigation) is unattributed and not state-library-specific (g0-baseline). v1's layering (data models/repositories/services + presentation providers/screens/widgets) is confirmed in repo and ARCHITECTURE.md. No TF row evaluates state libraries. AGENTS.md: "No unjustified framework rewrite… Reuse sound existing code." ARCHITECTURE.md: "Keep original structure if benefit of reorganizing is not proven."

**Options:**

**A. Keep Provider**; document conventions as features grow.
- For: no rewrite cost; satisfies the AGENTS.md constraint by default; existing tests and layering keep working; no documented pain exists to justify anything else.
- Against: none evidenced. Possible future frictions (provider scoping in large trees, testability at scale) are speculative and UNVERIFIED.

**B. Evaluate an alternative** (Riverpod, Bloc, etc.) before building new features.
- For: none evidenced in this pack; a migration could only be justified by demonstrated pain — test flakiness tied to state, scoping bugs, refactor friction — none of which the baseline shows.
- Against: contradicts the no-rewrite constraint as written; a presentation-layer-wide diff compounding the material_ui surface (ADR-010); re-learn cost for every future agent/contributor.

**C. Mixed adoption** — new features use a second pattern alongside Provider.
- For: avoids a big-bang rewrite.
- Against: two patterns means duplicate conventions and cross-feature coupling — exactly what ARCHITECTURE.md prohibits; no evidence justifies the split; AGENTS.md keeps imports/IDs stable where compatible.

**Design note (real, non-fashion):** headless flows — boot rescheduling and permission-state-change handling (TF-19/20), widget snapshot writes — must not depend on UI-scoped state. A service/repository-level path is required *regardless of which state library stays*. That is an architecture-shape question this ADR should settle, independent of the library question.

**Risks / open questions:** none evidenced. The candidate exists mainly to record that "no change" is the evidence-backed default and to force any future migration proposal to first document concrete, reproduced pain.

**Blocks downstream:** nothing directly. Interacts with ADR-008 (where new feature state lives) and ADR-010 (a state rewrite must never be bundled with the import migration).

**Decider:** owner. Lead recommendation input expected; per the constraint framing, the burden of proof sits on any option other than A.

---

## ADR-008 — Module architecture and progressive disclosure

**Status:** CANDIDATE — not decided.

**Decision question:** How do v1 modules (grades/CGPA, exams, tasks, notes, focus, spaced repetition) and new modules (schedule, attendance, import, reminders, widgets, mascot, settings/privacy) integrate behind progressive disclosure without dashboard clutter — within the existing layered structure?

**Evidence context:** the repo's confirmed shape is data (models/repositories/services) + presentation (providers/screens/widgets) — ARCHITECTURE.md baseline, verified in `storage_service.dart`'s repository/service layering. ARCHITECTURE.md prescribes: modular monolith; stable feature/domain interfaces; a shared academic event engine; feature modules for academic schedule, attendance, study, grades, exam, task, notes, imports, reminders, widgets, mascot, settings/privacy; prevent cross-feature coupling, duplicate truth sources, dependency cycles; "Keep original structure if benefit of reorganizing is not proven." START_HERE owner requirements: "no overwhelming dashboards or mandatory gamification"; retain/fix/remove/rebuild/defer v1 features *based on evidence* (START_HERE.md owner requirements). Phase2-synthesis §3: OP-05 "preserve v1 features" is demoted to an obligation — no evidence any v1 user exists, and v1 carries a policy error (the 3.50 "Dean's List" line — aust-context-r2 resolved verdict; g0-preflight, which cites code lines 213/283 of `lib/presentation/screens/cgpa_chart/cgpa_chart_screen.dart`). v1 persists 12 entity families (storage_service.dart key inventory); no schedule/storage tests exist (g0-baseline). Zero student participants — no evidence on module priority (phase2-synthesis §5).

**Options:**

**A. Layer-preserving module map:** keep the four existing layers; group features as module folders *within* them; one shared academic-event engine (the occurrence computation from ADR-002) as the only sanctioned cross-module dependency; GoRouter route structure carries progressive disclosure.
- For: satisfies "keep original structure unless benefit is proven" (ARCHITECTURE.md); smallest diff; route-level disclosure needs no code reorganization at all; the event engine matches ARCHITECTURE.md's "shared academic event engine" guidance directly.
- Against: module boundaries are convention, not enforced — drift risk as modules multiply; requires a written dependency rule (allowed/forbidden imports) to actually prevent cycles.

**B. Feature-sliced refactor** (feature-first packages owning their data + presentation behind interfaces).
- For: enforced boundaries; cleaner parallel agent work later (AGENTS.md: isolate agents in non-overlapping files).
- Against: reorganizes the whole tree against the no-rewrite constraint with no evidenced pain; risks import/ID stability (AGENTS.md: keep imports and IDs stable where compatible); a large structural migration diff landing on a baseline whose one failing test is still unattributed (g0-baseline).

**C. Minimal adjacency:** add new modules beside v1 code with no explicit module map; progressive disclosure purely in navigation.
- For: least work.
- Against: duplicate truth sources become likely — schedule truth vs v1 exam dates vs future attendance — which ARCHITECTURE.md explicitly prohibits; the event-engine dependency never gets defined, so every module re-implements occurrence logic; the 12-key preference sprawl (repo fact) keeps growing without a schema home (ADR-001).

**Progressive disclosure note:** which features recede and which foreground is a G2 navigation/design decision; this ADR only guarantees the code shape can support any of them. The UX constraint it must encode: no dashboard clutter (START_HERE §9) — v1 features retain entry points but do not all demand prime placement.

**Risks / open questions:** mascot placement is a G2 design variable with a mandatory no-character control (phase2-synthesis §2.3); whether focus/SR/notes stay in launch scope at all is an owner retain/defer decision (START_HERE §11); no user evidence ranks module importance (zero participants, phase2-synthesis §5).

**Blocks downstream:** G2 navigation concepts (they need to know the code supports them); implementation-phase issue decomposition (module boundaries define issue scopes); where new tests land.

**Decider:** owner (retained-v1 feature scope is explicitly the owner's; code shape takes lead recommendation input).

---

## ADR-009 — Migration and data-integrity strategy

**Status:** CANDIDATE — not decided.

**Decision question:** What strategy guarantees v1 user data survives into v2 — non-destructive migration, export/backup, and fixture-based migration tests? (Context: the G0 baseline's one failing test, `full_flow_test`, is unattributed, and no schedule/storage tests exist — g0-baseline.)

**Evidence context (repo facts verified this session):** v1 already has an idempotent marker-key migration precedent — `cgpa_tracker_schema_version` with below-v2 seeding (`storage_service.dart:51–65`); every loader swallows JSON parse errors and returns `[]` (e.g. lines 387–402), so corrupt data silently reads as empty and the next save overwrites it; `clearAllData()` omits 5 of 12 keys (lines 420–430) — the "clear-all omits some data" defect confirmed; enums serialize as ordinals (`schedule_entry.dart:172`) — any enum reorder silently corrupts stored data under naive migration. Platform facts: Auto Backup includes both preferences and SQLite by default, 25 MB quota, and restore happens *before first launch* (TF-36); drift warns a backed-up DB can reappear after uninstall (TF-35); the four install states that must be tested are fresh, upgrade, restored-from-backup, reinstall-after-uninstall (TF-40); the plugin documents its own idempotent marker-key migration as safe to re-run every launch (TF-39); **no official guidance prescribes a preferences→SQLite migration strategy** (TF-41) — the strategy is ours to define; export format is an app-level design choice with no platform prescription (TF-37). g0-baseline: `pub get` on the current SDK bumps 7 transitive pins (lockfile reverted) — future environments must re-baseline deliberately.

**Options:**

**A. Export-first + dual-read + idempotent marker migration:** on first v2 launch, snapshot the v1 JSON to a dated backup artifact before any write; migrate transactionally (if ADR-001 picks SQLite) or extend in place (if staying); dual-read the old store until the new one passes verification; marker key guards re-runs (TF-39 pattern); v1 keys retained until verified and owner-approved deletion (AGENTS.md).
- For: a rollback path always exists (AGENTS.md: never destructively migrate); covers TF-40's four install states; every step is fixture-verifiable; the export artifact doubles as the user-facing backup format (TF-37 is app-defined either way).
- Against: most engineering of the options; the export artifact itself must be privacy-safe — no key material (ADR-005 interplay), no personal data in repo fixtures (AGENTS.md).

**B. In-place versioned migration only** (no export artifact).
- For: less code; extends v1's existing marker pattern.
- Against: no rollback artifact if migration corrupts — and the verified silent-`[]`-then-overwrite path (repo fact) makes corruption realistic, not hypothetical; TF-36/40 restore/reinstall states can still surprise an in-place-only plan.

**C. User-driven export/import only** (migration = user exports from old version, imports into new).
- For: least automatic risk; maximal user agency.
- Against: users who do not act are silently stranded on old data — contradicting the acceptance framing "how v1 users/data survive" (START_HERE §5 acceptance).

**Fixture test matrix required regardless** (ARCHITECTURE.md + TF-40 + repo facts): fresh install; v1 schema v2 → v2 upgrade; restored-from-backup (restore-before-launch, TF-36); reinstall-after-uninstall (TF-35/40); malformed/partial storage — migration must fail loudly, never treat corrupt JSON as empty (the verified v1 behavior is the bug class to catch); interrupted mid-migration upgrade; large data; reset/clear-all consistency (fixing the omitted-keys defect deletes *more* data — a product change requiring owner approval, per AGENTS.md and the repo rule against destructive ops); enum-ordinal fixtures for every serialized enum.

**Precondition:** reproduce and attribute `full_flow_test` on a pinned toolchain with raw output retained (g0-baseline open finding; raw output was not retained in G0). Migration tests are only as trustworthy as the harness they run on.

**Blocks downstream:** release; every schema-bearing ADR (001, 002); the v1-users-survive acceptance criterion (START_HERE §5).

**Decider:** owner (post-verification deletion of v1 keys is explicitly owner-approved per AGENTS.md; the export format is user-facing).

---

## ADR-010 — material.dart → material_ui deprecation handling

**Status:** CANDIDATE — not decided.

**Decision question:** How does v2 handle the material.dart → material_ui deprecation — migrate now, defer and pin, or migrate incrementally?

**Evidence context:** g0-baseline (observed toolchain output): Flutter 3.50.3 / Dart 3.14.3; `flutter analyze` reports 72 issues, **all info severity, zero errors, zero warnings**; the dominant issue is `deprecated_member_use` — `package:flutter/material.dart` deprecated after v3.47.0-0.0.pre in favor of `package:material_ui/material_ui.dart`, raised at the first import line of essentially every lib/ and test/ file (examples: `lib/app/app.dart:1:1`, `lib/main.dart:3:1`, `lib/presentation/router/app_router.dart:2:1`); at least one unrelated style lint hides among them (`prefer_function_declarations_over_variables`, `lib/data/repositories/cgpa_repository.dart:135:11`). Phase2-synthesis §6 owner decision #5 names this explicitly: whether to keep the v1 Flutter baseline as foundation given the deprecation cost and the failing test — a G3 question with evidence now in hand. **No TF row covers material_ui semantics, API deltas, or the severity timeline — all UNVERIFIED in this pack.**

**Options:**

**A. Migrate now** (mechanical import swap across essentially every file, then full test and visual verification).
- For: clears the analyzer to zero; keeps the Flutter upgrade runway open; the change is mechanical and reviewable as one isolated change (AGENTS.md: no unrelated changes — it must *not* ride along with feature work).
- Against: touches essentially every file (g0-baseline) while the branch is frozen for planning; material_ui behavioral/API differences are UNVERIFIED — nothing in the evidence base describes them, so a migration-cost spike is a prerequisite, not optional; "tests green" is an unreliable completion signal while the one failing test remains unattributed (g0-baseline).
- Cost implication: a whole-tree diff plus a verification pass — the single largest mechanical change in the v2 plan.

**B. Defer and pin:** stay on Flutter 3.50.3 + material.dart; record as scheduled debt; revisit when severity escalates or before the next deliberate Flutter upgrade.
- For: zero churn now; the deprecation is info-level — analyze already exits with zero errors/warnings (g0-baseline); AGENTS.md's no-unjustified-rewrite applies; the cost is already priced as a real engineering item, not assumed away (g0-baseline implication).
- Against: every new file written under the old import widens the eventual diff; if a future Flutter raises the severity or removes material.dart, the upgrade happens on the platform's schedule, not ours — timeline UNVERIFIED; 72 info issues are noise that masks real lints (the cgpa_repository lint already hides among them — g0-baseline).
- Cost implication: near-zero now; the deferred cost grows with every new file and is unbounded in time (UNVERIFIED when the deprecation escalates).

**C. Incremental:** new code imports material_ui; existing files migrate opportunistically per-issue.
- For: bounded per-change cost; no freeze-period mega-diff.
- Against: whether material and material_ui coexist cleanly in one widget tree is UNVERIFIED (no evidence in this pack — theme/data interplay unknown); a mixed surface risks subtle visual inconsistencies; import churn spreads across every future PR instead of one reviewable change.

**Risks / open questions:** material_ui API/theme deltas (needs a spike — no doc in this evidence base); severity-escalation timeline (UNVERIFIED); interaction with the failing `full_flow_test` (attribute it first — g0-baseline); plugin-ecosystem compatibility under material_ui (UNVERIFIED; `pub get` already drifts 7 transitive pins on the current SDK — g0-baseline).

**Blocks downstream:** the "keep v1 Flutter baseline" owner decision (phase2-synthesis §6 #5); if A is chosen, it freezes all other presentation-layer work during the swap.

**Decider:** owner (platform strategy per AGENTS.md). Lead recommendation input required.

---

## Cross-ADR dependency map

```
ADR-001 (data store) ──┬──> ADR-002 (schedule model) ──┬──> ADR-003 (alarms) ──> ADR-006 (widgets)
                       │                                └──> ADR-004 (import)
                       ├──> ADR-009 (migration/integrity) ──> release
                       └──> ADR-006 (snapshot persistence)
ADR-005 (BYOK)  — independent; touches manifest (backup rules) and privacy disclosures
ADR-007 (state) — guard rail; no dependencies
ADR-008 (modules) — depends on ADR-002's event engine concept; feeds G2
ADR-010 (material_ui) — independent; competes for presentation-layer attention with everything else
```

Suggested opening order for the owner (sequencing input, not a decision): ADR-001 → ADR-002 → ADR-003, since each gates the next; ADR-010 can be decided independently at any time; ADR-005's legal-review items have long lead times and can start in parallel.

## Open evidence gaps feeding these ADRs (from technical-feasibility §12/§13, not closed in this pack)

- Tesseract Bangla OCR quality/latency and multi-language (ben+eng) behavior on real AUST routine photos — device tests (ADR-004).
- Exact-alarm reliability on the Bangladeshi device mix (OEM kills, force-stop, reboot, revocation) — device matrix (ADR-003/006).
- `SCHEDULE_EXACT_ALARM` grant flow, FSI consent UX, and Play's classification of a timetable app — device + submission-time (ADR-003).
- iOS 64-pending-notification limit (secondary source) and WidgetKit worst-case cadence — on-device re-verification (ADR-003/006).
- flutter_secure_storage key survival across Auto Backup restore, with/without exclusion rules — device test (ADR-005).
- Apple Critical Alerts / Keychain official docs and provider key-restriction guidance — fetch routes failed (TF-52, UNVERIFIED) (ADR-005).
- sqflite package page — never fully fetched (TF-51 is version-only) (ADR-001).
- material_ui API/theme deltas and escalation timeline — no evidence in this pack (ADR-010).
- Real (redacted) AUST routine/exam samples for the import corpus — currently synthetic only (ADR-004).
- v1 `full_flow_test` failure attribution on a pinned toolchain with raw output retained (ADR-009 precondition, and a trust signal for ADR-010's "migrate now" verification).

---

*End of pack. Ten candidate ADRs, all CANDIDATE status, none decided. No technology chosen, no code written, no issues created, no other files modified. Prepared as G3 input; the owner opens and decides each ADR with lead recommendation input.*




