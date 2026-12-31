# D1 — Next-event-focused home ("the one thing now") — concept specification

**Date:** 2026-12-31 (Asia/Dhaka). **Author:** G2 design-exploration subagent (concept D1), under docs/planning/G2_RESEARCH_BRIEF.md. **Status:** DRAFT concept specification for direction comparison — **not an accepted design, not design sign-off, no gate scored**. Text only: no visuals, no code, no design tokens (colors, fonts, spacing, motion values are later token-phase work per G2 brief §8).

**Locked frame this concept is designed within:** D-009 (no official attendance preset; self-entered target with source and uncertainty), D-010/D-017 (grades-chart 3.50 line = user-set goal, never an honor), D-012 (differentiation by demonstrated execution, no ads, breadth, trust, accessibility — never novelty), D-015 (v1 Flutter codebase is the foundation; modules retained), D-018 (MVP = Alternative B: next-class-first daily core + personal text-PDF IUMS-grid import with review-before-save; manual entry always first-class; section-template sharing is a staged pilot NOT shown in first-run core flows; photo/OCR import deferred per D-011; attendance = state model present/absent/late/excused/cancelled/unrecorded with undo and self-entered target).

**Framing note (traceability):** G2 brief §2.1 defined D1 before the owner resolved the MVP direction (its entry criterion E-2). D-018 now locks Alternative B, which subsumes Alternative A's next-class-first core. This spec therefore executes the D1 *direction* (the one-thing-now home) inside the Alternative B *scope*: the first-run flow gains the personal text-PDF import path, and everything the brief's D1 section says about the home object, non-display discipline and falsification still governs. Where D1-as-briefed and D-018-as-locked differ, D-018 wins and the divergence is named in-line.

**Inputs consumed:** G2_RESEARCH_BRIEF.md (§2.1 D1, §3 mascot protocol, §4 v1 preservation, §5 corpus E1–E12, §6 task scripts T1–T5, §7 acceptance, §8 non-goals); DECISIONS.md (D-009…D-018); phase2-synthesis.md (§2, §3, §5, §7); strategy-validation-r2.md (§3 OP verdicts, §4 JTBDs, §5 switching costs, §6 alternatives, §7 non-goals); review-mining-r2.md (§2 registers, §5 synthesis, §8 corrections); DESIGN.md (principles, required exploration); STATUS.md (G2 launched, G0/G1 status); v1 code layout (lib/presentation/screens/*, router app_router.dart — read for the returning-v1-user story only). Zero student participants exist (D-014 authorized, execution pending owner outreach); **every usability-relevant statement below is desk-level and unvalidated**.

---

## 1. Concept statement and core hypothesis

**Concept statement.** StudyBro's home answers exactly one question — *what is happening now / next: which course, how long until it starts, which room, which teacher, and has anything changed* — as a single, calm object, and everything else the app does (timetable depth, attendance, grades, exams, tasks, notes, focus, spaced repetition) is one deliberate, consistent step or more away. The visit the app is designed around is the 30-second one: open, read one card, leave. The single answer must survive cancellations, exam weeks, term boundaries, reboots and OEM battery states (OP-04 merged as quality bar), and the home-screen widget mirrors the same single answer. Empty and "done for today" states are designed content, not blanks.

**Core hypothesis (inherited from G2 brief §2.1, verbatim claims cited):** "The dominant daily job is a single question — *what is next, when, where, and has anything changed* — and a home that answers exactly that in one glance, with everything else one deliberate step away, is the calmest and fastest surface." Jobs served: J1 (find next class now — time, room, section), J2 (know a class was cancelled/moved before leaving — via change state on the next-event object, not a buried list), J3 partially (post-class attendance mark as a secondary affordance, never the home's primary object). Opportunities: OP-01 STRENGTHEN (the core daily job; incumbents converge on it, so only execution differentiates — no account, no ads, CR-independent, offline), OP-04 as merged quality bar (widget mirrors the single next-event payload; RemoteViews snapshot model fits a single-object payload, TF-27/TF-28). This is the AH-01 "calm day agenda" family narrowed to its minimum (G2 brief §2.1).

**Evidence anchors:** J1's existence is anchored by RE-D05/RE-D06/RE-D10, RE-DR14, AH-01, BD-A04 (strategy-validation-r2.md §4, all unvalidated); the ≤10-second incumbent-lookup falsifier is OP-01(c); widget-staleness risk is documented by RR-10 (round-1, as cited in strategy-validation-r2.md §3 OP-04(a)) and RR2-52/RR2-56 (round-2 widget requests); single-day cancellation demand is RR2-32 and RR-03 (round-1, as cited in strategy-validation-r2.md §3 OP-02); fast-setup-as-product praise is RR2-05; calm erosion is RR2-62. Frequency claims for all JTBDs are hypotheses (strategy-validation-r2.md §4).

---

## 2. Information architecture

### 2.1 Screen inventory (name → one-line purpose)

**Core (daily loop):**

| Screen | Purpose |
|---|---|
| Home / "Now" | The one thing now/next: next-event object (course, countdown to start, start time, room, teacher; change/cancellation flag), plus only a "rest of today" affordance and one consistent entry to everything else. |
| Rest of today | Secondary, one gesture from home: the remaining sequence of today's classes as a plain chronological list (answers T1's forward probe without a week grid). |
| Attendance mark (sheet/dialog, not a destination) | Post-class or on-demand state chooser for one occurrence: present/absent/late/excused/cancelled/unrecorded + undo. |

**Setup (first run or later re-run):**

| Screen | Purpose |
|---|---|
| University & department chooser | No account, no sign-up anywhere; AUST preselected as default and the only fully supported choice at launch (D-003/D-007); department (CSE/EEE/CE/TE/MPE/ARCH/…) configures import heuristics and term naming only. |
| Schedule source choice | Two equal-billing paths: "Import from your department's routine PDF" and "Enter it myself" — identical size, identical styling, no "skip"/"advanced" wording on either (D-018: manual never second-class). |
| Import: document review | Shows the document's own facts before any parsing is trusted: IUMS "Generated by <date>" stamp, "Semester Wise Class Schedule, <Term>, <Year>" title, and the list of section pages found (page labels "Year: N, Semester: N (Section X)"; section-keyed pages — a section may span continuation pages (CSE: 24 pages = 21 section pages + 3 continuation pages), 23–35 pages per department — G2 brief §5, AU2-13/AU2-24). |
| Import: section pick | User picks their section page; only that section's rows are staged for import. |
| Import: row review | The staged rows (day × slot × course/room/teacher) listed for review-before-save; every row editable inline; low-confidence rows flagged; nothing is stored until the final confirmation (G2 brief §5 corpus rule 3). |
| Import: save confirmation | Summary of what will be saved (count, section, term) + the document's stamp + term label vs the user-declared current term; explicit confirm ("review-before-save"). |
| Manual: term setup | User names the term and its validity range (term validity is a first-class concept, J4; the app cannot derive the academic term from the device date — ASSUMPTION, flagged in §10). |
| Manual: week grid editor | The same grid the import produces: rows = days SUN first, 12 slots × 50 min, 08:00–06:00 (AU2-13/AU2-24); tap a day×slot cell → course form (code, room, teacher); a course at two times/two teachers gets two entries, never a merged one (RR2-51, E1). |

**Secondary (deeper, all reachable from home's single entry point):**

| Screen | Purpose |
|---|---|
| Week view | The full week grid (deeper, not home; bounded to the term's schedule, not an infinite feed — per G2 brief §2.2's bounded-spine discipline, adopted here as a secondary surface). |
| Today/exception editor | Per-occurrence changes: cancel one day, move one occurrence, add a make-up (flow §3c). |
| Schedule manager | Edit the term's template: add/edit/remove classes, manage terms, re-run import for a new term. |
| Course detail | One course: schedule occurrences, attendance states and self-entered target, exams if linked. |
| Attendance overview | Per-course state counts, denominator explainer, user-entered threshold with source and uncertainty (D-009); never an official eligibility claim. |
| Tools surface ("More") | The single progressive-disclosure level holding all retained v1 modules (see §6; placement PROVISIONAL). |
| Settings | Notifications (opt-in; never overclaimed), backup/export (local), appearance, language readiness, data/migration. |

**Platform surfaces:** home-screen widget (mirrors the single next-event payload; "last updated" honesty; per-class-boundary updates per TF-28 engineering constraint — R-D1c); app shortcuts (long-press launcher → frequent modules; see §3e). Notification strategy is out of this concept's scope except the trust rules in §4.

### 2.2 Navigation structure

- **One top-level screen: Home.** There is no multi-tab bottom bar in this concept; the home's single consistent control (one button/gesture, exact chrome undecided — that is component work, not IA) opens the Tools surface. DESIGN.md's "consistent paths, progressive disclosure" is the rule: every module is reachable by the same path from every state, never dependent on a transient home state (G2 brief §4 rule 1).
- **Depth ladder:** Home (0) → Rest of today (1) → Week view (2) → Schedule manager (2–3); Home (0) → Tools (1) → each module (2) → module detail (3). Attendance mark and exception editing are sheets, not destinations, so they never consume a nav level.
- **Back behavior** follows platform convention; every screen above is reachable without network (offline-first; no network is never an error — §4).
- **Why one top level:** a single-object home with one secondary entry is the D1 discipline itself; adding a second peer tab would recreate the feature-catalog home anti-pattern (AR-01; RR2-62 "slopified — less was more"; DESIGN.md "a dashboard is not a warehouse").

---

## 3. Key flows (step-by-step, text)

### 3a. First-run setup with NO account (D-018 import path)

1. **Launch.** No splash marketing, no sign-up screen — accounts do not exist in this flow (START_HERE owner constraints; strategy-validation-r2.md §7 non-goals). First visible choice is university.
2. **Choose university & department.** AUST is preselected (default); department is picked from the AUST list. This is local configuration only: it sets grid conventions and import heuristics. It never implies the app is an official university surface — the app is a personal copy, never the authority (strategy-validation-r2.md §5 item 7).
3. **Declare current term.** The user states their current term (e.g., "Spring 2026") once. ASSUMPTION: the app cannot infer the academic term from the device clock; the user-declared term is the reference against which imported documents are checked for staleness (E5). (Open question §10 #2 — override semantics.)
4. **Choose the source path — equal billing.** Two options presented side-by-side: *"Import from your department's routine PDF"* and *"Type it in myself"*. Neither is labeled "advanced", "skip", or "later"; both are described with their honest costs ("a few minutes of reviewing" vs "a few minutes of typing"). D-018: manual must never feel second-class; the equal-billing rule is the concept's mechanism for that. Ordering (import first vs manual first) is an open variable (§10 #6).
5. **Import path — document review.** The user picks a PDF *already on their device* (they downloaded it from their department page themselves; the app never fetches, never scrapes, never touches IUMS — offline-first and the institutional-scraping non-goal, strategy-validation-r2.md §7). The app extracts the text layer locally (text extraction suffices for the published CSE/EEE/CE grids — phase2-synthesis.md §7; no OCR, so the ML Kit Bangla gap TF-03 does not apply; photo/scan import is out of scope per D-011). The review screen shows the document's **own facts first**: the IUMS "Generated on <date>" stamp, the "Semester Wise Class Schedule, <Term>, <Year>" title, and every section page label found (G2 brief §5; aust-context-r2.md conclusion 2 as cited in phase2-synthesis.md §7). Error checks run here: E5 stale stamp, E6 wrong-department heading, E7 wrong-typed document — see §4 for their error states; none may import silently.
6. **Pick the section page.** From the list of parsed page labels ("Year: 1, Semester: 2 (Section X)"), the user picks theirs. Only that section's rows are staged; the other 20+ pages are ignored.
7. **Review the parsed rows.** The staged rows are listed (day, slot, course code, room, teacher), each one editable inline; rows the parser flags as low-confidence are visually distinct **and carry shape+text flags, not color alone** (G2 brief §7 criterion 2). The user fixes a wrong row by tapping it and correcting the field (course/room/teacher/slot). The T2 bar governs this screen: zero wrong rows may be silently accepted; the design's answer is that nothing exists in stored data yet — every row is "unreviewed" until the user either confirms the batch or edits it.
8. **Confirm term validity via the document's own stamp.** The save summary repeats the document's IUMS stamp and term label next to the user-declared current term and asks for one explicit confirmation ("This is my current term's schedule"). A mismatch (e.g., TE's Fall 2025 document while the user declared Spring 2026 — E5/AU2-30) is a blocking error state with a clear explanation, not a warning the user can tap through unknowingly.
9. **Save (review-before-save).** One confirmation commits: "N classes for Section X, <term> — including your M corrections — will be saved." Only now is anything written. Home opens with the next event computed.
10. **Manual path (equally first-class).** The user defines the term (name + validity range), then works in the week grid editor: SUN-first rows, 12 slots, 08:00–06:00 (AU2-13/AU2-24). Tapping a cell opens the course form (code, room, teacher); a long-press offers copy-to-another-slot for multi-day courses; a course legitimately held at two times with two teachers is two entries (RR2-51, E1). The same confirmation step closes the flow. The activation metric is identical for both paths: time to a usable schedule (RR2-05 validates fast setup as user-salient; blocked/confusing first value is an abandonment trigger, RR2-34).
11. **What is deliberately absent from first run:** section-template sharing (staged pilot, not in first-run core flows — D-018), any account or verification step, any OCR/photo promise, any mascot (no-character configuration first, G2 brief §3.1), and any notification permission prompt (that lives in settings or a later contextual moment, never blocking setup — TF-23).

### 3b. The 30-second daily visit

1. **Open the app.** Home renders from local data instantly (no network exists in this loop; cold-start budget on low-end Android is an engineering acceptance item — BD-02 context, TF-26 device matrix, TF-46 "whole-app offline behaviour remains untested until device QA").
2. **Read one object.** The next-event card shows: course code + name, countdown to start ("starts in 25 min") alongside the absolute start time, room, teacher, section if relevant. During a class: "Now: <course> — until 11:20". In a gap: "Free until 11:30 — next: <course>, <room>". After the last class: "Done for today — next: tomorrow 08:00 <course>, <room>". During an exam-suspended week (E4): the object becomes the next exam entry, clearly labeled as an exam — a design hypothesis to validate in T1, since a blank or class-shaped answer during exam week is a named failure signal (§10 #1).
3. **Trust state on the object.** If the next event was touched by an exception (cancelled today, moved), the card itself carries the change flag and the reason ("cancelled today — department notice", one line). J2 is answered *on the object*, not in a list elsewhere (G2 brief §2.1).
4. **Leave.** Nothing on the home competes for attention: no badge, no streak, no count, no news feed (§5). If the user wants more, exactly one gesture reveals "rest of today" (the day's remaining sequence as a plain list) — the answer to T1's forward probe.
5. **Secondary affordance (never primary):** when a class ends, its card offers the attendance mark sheet (§3d). The daily-visit story is complete without it (J3 partial by design, G2 brief §2.1).
6. **Widget parity.** The launcher widget mirrors the same single answer (same object, same honesty); freshness is driven by per-class-boundary alarms, not only the ≥30-minute periodic floor (TF-27/TF-28; R-D1c), and the widget shows its "last updated" time rather than confidently stale content (RR-10 wrong-widget-time complaint, round-1 as cited in strategy-validation-r2.md §3 OP-04(a)).

### 3c. One-day cancellation / make-up

1. **Enter from the object or the day.** From the home card's menu, the "rest of today" list, the week view, or course detail — the same exception sheet opens for one specific occurrence (date + class).
2. **State the change.** Options: *cancelled just this day* (default selection), *moved this day* (new slot/room), *cancelled for the rest of the term* (explicit, never the default). The single-day scope is the default because one-date cancellation has been requested since 2019 (RR2-32; RR-03 round-1 as cited in strategy-validation-r2.md §3 OP-02) and per-instance editing is the evidence-backed core of OP-02.
3. **Optional reason.** A free-text note and/or the source ("teacher said in class", "department notice") — provenance the student can later trust; nothing is required.
4. **Immediate, contained effect.** The occurrence is marked cancelled (a state, not a deletion — it stays visible in history with its reason); the term template is untouched. The next-event card recomputes instantly — this is R-D1b handled by design: the change is applied to the object the user will actually look at, and the "correction destroys the series" failure (T2 failure signal) is structurally impossible because template and occurrence are separate records.
5. **Make-up.** *Add a one-off occurrence*: pick date + slot (+ room if different), optionally flagged "make-up". Two entries in one slot render as two entries, one flagged — never a forced merge (E1; RR2-51's duplicate-entry pain is honored, not fought).
6. **Undo.** A short-lived undo confirmation follows every exception change, and full change history remains in the schedule manager; the user can revert any single change later. (Alarm/reminder cancellation must follow the same instance semantics — canceling one occurrence must never leave a stale alert; strategy-validation-r2.md OP-04(a).)

### 3d. Marking attendance with undo and unknown states

1. **Open the sheet.** From a just-ended class card (secondary affordance), the "rest of today" list, or course detail. The sheet names the exact occurrence (course, date, slot) — the wrong-class mis-mark is a documented failure family (RR2-51-style state confusion) and is prevented by naming the target explicitly.
2. **Choose a state.** Present / Absent / Late / Excused / Cancelled / **Unrecorded** (concept proposal: OP-03's five-state model — present/absent/excused/cancelled/unrecorded — plus "Late", a new concept-proposed state pending validation and owner approval; D-018 locks only "an attendance state model with a self-entered target"). Unrecorded is the default and a real state, not an absence of data: "I don't remember" is an honest, keepable answer (T3's bar: the unknown class is left unrecorded, never forced into present/absent).
3. **Cancelled classes are never a choice.** An occurrence already marked cancelled is excluded automatically — the sheet doesn't ask about it (T3 failure signal: "cancelled class presented as present/absent").
4. **Undo, immediately and later.** Any state change can be undone in-place right after marking, and every occurrence's state can be re-set later from course detail; history is preserved (never overwritten — data integrity per G2 brief §4 rule 5).
5. **Backfill (mid-semester / after absence).** Course detail lists past occurrences by state, including "unrecorded" ones; the user can mark them in bulk or one by one, or leave them unrecorded deliberately. Mid-semester install with history predating first app use is a real case (E11; RR2-28 backfill request) — the model supports entering past states, never silently guessing them.
6. **Standing, with honesty — never advice.** The attendance overview shows counts by state and the **denominator explainer** (T4): counted = occurrences that happened and were recorded (present/absent/late/excused); excluded = cancelled; unknown = unrecorded, shown as a separate "N not yet recorded" line with a bounded range ("if all unrecorded were attended: X+N of Y+N") — the bounded-range display is a design hypothesis (§10 #5). The target is the **user's own entered number**, displayed with its source and the standing uncertainty note: AUST's own pages currently conflict between 70% and 60%, and the app takes no side (D-009; AU2-01/AU2-02 conflict as documented in phase2-synthesis.md §2.5). **Copy discipline: nothing in this concept ever advises skipping** — no "safe to skip N" framing, no bunk calculus; the surface records what the student did and compares it to the target the student set (GR-08 implication; strategy-validation-r2.md §7 non-goal "safe bunk"). No eligibility verdict, no official preset, ever.

### 3e. Returning-v1-user story (REQUIRED walkthrough — G2 brief §4 rule 6)

**Context (v1 as it exists in the repo, verified by reading lib/presentation/):** v1's shell is a bottom NavigationBar with three tabs — Home (dashboard), Study, Grades — and a dashboard linking weekly schedule, exam routines (calendar/timeline/week tabs), tasks, notes, focus timer, flashcard decks, export and settings; providers exist for cgpa, exam, flashcard, note, profile, schedule, task and timer data. **No evidence any v1 user exists** (OP-05 demoted to obligation; strategy-validation-r2.md §8: no v1 usage facts); this walkthrough is a migration-obligation story, not a usage claim.

1. **Upgrade, data intact.** The v1 install updates in place; migration is export-first with v1 keys preserved until owner-approved deletion (TF-40/TF-41 per G2 brief §4 rule 5); no destructive migration, no reset. All semesters, courses, exams, tasks, notes, flashcard decks, timer settings and the weekly schedule arrive intact. D-015 locks the v1 codebase as the foundation; this concept inherits that data.
2. **First open after upgrade.** The home is the new next-event card, and because the migrated schedule already has this week's classes, the card is immediately true — the returning user's first experience of D1 is an answer, not an empty state (G2 brief §4 rule 5: reaching a module with old data must never render blank/broken; empty-state designs in §4 cover genuinely empty modules).
3. **A one-time "where everything went" index.** Before the first home render (or as a dismissible overlay on first launch only), one screen maps old paths to new: *Grades tab → Tools → Grades*; *Study tab (timer/flashcards) → Tools → Focus / Flashcards*; *dashboard schedule card → Rest of today / Week view / Schedule manager*; *exams → Tools → Exams*; *tasks/notes → Tools*. Dismissible, never repeated, never modal-blocking beyond first launch. This index is a design hypothesis — whether it suffices versus keeping a top-level Grades tab is exactly what the pending G0 UX walkthrough (E-4) and validation must answer (§10 #7).
4. **Finding grades.** One consistent gesture → Tools → Grades: the CGPA chart with semesters, exactly the v1 data, with one deliberate change — the 3.50 line is labeled *"your goal"* (user-set, editable), never "Dean's List"/honor (D-010/D-017; the official threshold is 3.750, AU2-01 single official source per phase2-synthesis.md §2.5). A one-time migration note explains the relabel in one sentence (whether that note is wanted is open — §10 #11). No other grades data changes.
5. **Finding tasks and notes.** Same single path: Tools → Tasks / Notes, with legacy items intact and module-empty states designed (§4) so an unused module shows a first-class empty state, not a blank screen.
6. **Muscle-memory accommodation.** Android app shortcuts on the launcher icon (long-press) expose Grades, Tasks and Notes directly — a platform feature, not new navigation; the home IA stays single-object. PROVISIONAL + hypothesis: which modules earn shortcuts awaits evidence of use.
7. **No re-setup, no re-permission.** The university/department/terms are derived from migrated data; no first-run wizard replays for a returning user; notification settings carry over as opt-in (TF-23).
8. **What changes for them, honestly:** the home they knew (dashboard of module cards) is replaced by the one-thing-now card; everything else is one gesture deeper. That trade is the D1 bet itself and is falsifiable (§8) — no usability claim is made here.

---

## 4. State coverage (empty, loading, error, offline — required content, G2 brief §7 criterion 3)

### 4.1 Empty states (first-class content, never blanks)

| State | Design |
|---|---|
| **First run, no schedule yet** | The home itself hosts the setup invitation: the empty next-event area states "No schedule yet" and offers the same two equal-billing choices as setup (import PDF / type it in) — the home never renders as a blank dashboard; setup is re-runnable from here. |
| **No classes today** | "Nothing today." The next-event object becomes tomorrow's first class (labeled as tomorrow) — the object always answers *what is next*, even across a day boundary. Whether tomorrow's class should show by default or only on request is open (§10 #3). |
| **Term gap (no current term)** | During the between-terms week (E10) the home says the current term ended and offers the new-term import path — term rollover friction is documented (RR2-14 re-auth-per-semester on a comparator, advertised/untested; J4). |
| **Module-empty (grades/tasks/notes with no data)** | Each retained module has a designed empty state with its one primary action (e.g., Tasks: "Add your first task") — mandated because legacy v1 data must never render broken/blank (G2 brief §4 rule 5). |
| **Exam week, classes suspended** | E4: the object becomes the next exam (labeled "Exam"), or an honest "classes suspended this week" if no exam is entered — never a fake class answer and never a blank (T1 failure signal). Hypothesis, §10 #1. |

### 4.2 Loading states

- **Import parsing:** determinate progress where the parser can report stages (text extracted → pages found → section parsed); parsing is device-local and fast for text PDFs (phase2-synthesis.md §7), so the loading state is honest and brief, never a spinner over a network call that does not exist.
- **Home cold start:** renders from local data; the design target is no perceptible loading state on a low-end device (BD-02 context) — an engineering acceptance item, untested until device QA (TF-46; TF-26 device matrix).
- **After save/import confirmation:** a brief, labeled "saving" state; never an ambiguous full-screen block.

### 4.3 Error states (explicit, never silent imports — G2 brief §5 corpus rule 3)

| Error | Detection (fixture) | Design |
|---|---|---|
| **Stale document** — IUMS stamp / term label older than the user-declared current term | E5 (TE publishes Fall 2025 while current term is Spring 2026 — AU2-30) | Blocking error showing the document's own stamp and term label vs the declared term, in plain language: "This schedule is from Fall 2025; you said your current term is Spring 2026." Paths: get the current document (user action, outside the app) or re-enter the correct term. Whether an explicit override may exist is open (§10 #2); silent import is impossible by construction (nothing saves before confirmation). |
| **Wrong-department document** — page heading names a different programme | E6 (MPE's page serves a routine headed Civil Engineering — AU2-31) | Error: "This document is for Civil Engineering, not <chosen department>." The document's own heading is shown as evidence. User re-picks department or document. |
| **Wrong-typed document** — no schedule-like structure parseable | E7a (ARCH's routine page serves a 2013 prospectus — AU2-32) | Error: "This doesn't look like a class schedule." No partial import of garbage rows; manual path offered with equal billing. |
| **Image-only / unreadable PDF** — zero extractable characters | E7b (Feb 2025 image PDF, no text layer — AU2-22; ARCH unread — AU2-14) | Error: "This PDF has no selectable text — it's probably a photo or scan. Photo import isn't supported yet." Explicitly does NOT promise OCR (D-011; TF-03 Bangla gap documented wherever import is discussed — G2 brief §7 criterion 5). Manual path offered. |
| **Partially parsed rows / low confidence** | E1/E2-shaped fixtures (overlaps, spanning labs, two-entry same slot) | Not a blocking error: rows land in the review list flagged for attention (shape + text, never color alone); the user resolves them before save. E2's lab-vs-lecture distinction is surfaced by slot span and room prefix in the review row. |
| **No published source for a department** | E8 (SoB/Ed publish nothing — AU2-14) | Not an app error at all (the app never fetches): setup simply presents manual entry as the natural path for that department, with no dead import option dangled. |
| **University closures / make-up days** | E9 (ad-hoc notices, no subscribable feed — AU2-12) | The user applies closures as exceptions themselves (§3c); the app never claims to know closure status — honesty over false authority. |
| **Notification permission denied** | TF-23 (Android 13+ default-off) | Not an error, never blocking: reminders are optional; a calm, non-nagging prompt appears only when the user enables a reminder. No "guaranteed notification" claims anywhere (strategy-validation-r2.md §7). |
| **Widget staleness** | R-D1b/R-D1c (RR-10; RR2-52/56) | The widget displays "last updated <time>" when the periodic floor is its only refresh; per-class-boundary alarms are the engineering answer (TF-28). The widget never presents a stale time as current. |
| **Data/migration integrity** | TF-40/TF-41; backup-restore/reinstall fixtures | Migration failure states are blocking and explicit (never a silent partial load); export/backup lives in Settings as a trust feature users can articulate (review-mining-r2.md §5.3: data trust is fragile and remembered). |

### 4.4 Offline is not an error

No core flow contains a network step: home, day, week, attendance, exceptions, all module surfaces, export/backup — local (OP-04/TF-46 capability level; whole-app offline remains untested until device QA, stated). The import path reads a file the user already has. There is no "you are offline" banner anywhere because being offline is the normal, designed condition (offline-first, START_HERE owner constraints). No UI element implies server-side state.

---

## 5. What the home deliberately does NOT show (calm discipline — G2 brief §2.1 non-display, restated as commitments)

Per the brief's D1 non-display list, the home screen shows **none** of:

- **No week grid** (week view is two gestures deep, bounded to the term).
- **No grades/CGPA charts** (Tools → Grades; the goal line stays there, D-010).
- **No exam list** — even in exam weeks the object is one next exam, never a list (hypothesis, §10 #1).
- **No attendance statistics** (marks are sheets; standing lives in course detail/overview).
- **No focus/notes/SR/tasks modules, no bus, no social or engagement surfaces of any kind.**
- **No mascot interaction on the home** (this concept is authored in the no-character configuration first, per G2 brief §3.1 rule 1; mascot exploration is a separate optional sub-track and never gates).
- **Nothing aggregate as a home card** — no counts, streaks, badges, progress rings, "daily summary" or any engagement metric (G2 brief §8 non-goals: AR-05/06/08, AR-13, AH-05; RR2-62 calm-erosion; DESIGN.md "no decorative badges or meaningless copy").
- **No tasks "when relevant" either.** AH-01's family wording allows tasks on calm agendas; D1 narrows to the minimum, so even relevant tasks are one gesture away, not on the home — the single-object discipline is the concept and is not traded away (this is the sharpest divergence from the adjacent-market anchor, and it is falsifiable via T1's probe).
- **Empty states are content, not blanks** (§4.1) — "no schedule yet" and "nothing today" are designed answers, per the brief.

---

## 6. Module placement (PROVISIONAL — pending E-4 / G0 UX walkthrough and any owner-supplied v1 usage data)

G2 brief §4 rule 3 governs: module prominence decisions wait for v1 baseline evidence; every placement below is provisional and marked so. What is NOT provisional: every v1 module stays accessible, discoverable and consistent (brief §4 rule 1), none is a top-level dashboard card (rule 2), and preservation includes the AU-06/D-010 correction (rule 4).

| Module (v1 retained, D-015) | Placement in D1 | Notes |
|---|---|---|
| Weekly schedule (v1's schedule module) | Home → Rest of today (1) / Week view (2); Schedule manager (2) | The schedule is the home's data source, but the grid itself is never on the home. |
| Attendance (new state model) | Sheets from class cards/day list (0–1); Course detail (2); Overview (2) | Never home content; never official eligibility (D-009). |
| Grades/CGPA | Tools (1) → Grades (2) | 3.50 line = user-set goal, relabel per D-010/D-017; migration note hypothesis (§10 #11). |
| Exams | Tools (1) → Exams (2); single next exam may appear as the home object during suspended weeks (§10 #1) | v1's exam tabs retained behind the module. |
| Tasks | Tools (1) → Tasks (2) | No home card, no "relevant task" surfacing (§5). |
| Notes | Tools (1) → Notes (2) | Module-empty state designed (§4.1). |
| Focus timer | Tools (1) → Focus (2) | No timer stats anywhere on daily surfaces. |
| Spaced repetition (flashcards) | Tools (1) → Flashcards (2) | v1 decks and study stats intact. |
| Settings / Export-backup | Home menu → Settings (1) | Export as trust feature (review-mining-r2.md §5.3); no account anywhere. |

**Section-template sharing (OP-06 staged pilot):** deliberately absent from all first-run core flows and from the home (D-018). Its eventual pilot surface, if the pilot is ever approved and run, would live as an import *source option* inside the schedule manager — never on the home, never in setup. Nothing in this concept depends on it (backend-free by construction: this concept has no backend at all).

**Mascot:** none, anywhere in this concept (§5; G2 brief §3.1: no-character configuration runs first and is first-class, not a fallback).

---

## 7. Accessibility notes (floor, not feature — OP-09 merged verdict; G2 brief §7 criterion 2)

- **Contrast:** consistent with current accessibility guidance; **numeric targets are deferred to the token phase** (DESIGN.md step 5; G2 brief §7 criterion 2 explicitly not set here). The known failure mode to design against: pale-color readability complaints (AR-08) and "muted ≠ accessible" (AH-07).
- **Screen-reader labels for the next-event card:** the card exposes one coherent semantic label — course, start time, room, teacher, and relative time ("CSE 201, starts at 10:30 AM, in 25 minutes, Room 401, Ms. Rahman") — rather than unlabeled text fragments; the countdown is queryable on demand and is **not** a continuously-churning live region (no announcement spam). Change/cancellation flags are announced as part of the object's label ("cancelled today" reads first), so a screen-reader user gets the same one-glance answer.
- **Status never color-only:** every state (cancelled, moved, make-up, low-confidence import row, attendance state) carries shape + text labels (G2 brief §7 criterion 2).
- **Large text:** the single-object home is the best-case large-text layout by construction; the card must reflow at platform font scaling without truncating room/course (testing at scale is a prototype-phase check; DESIGN.md inclusive principles).
- **Reduced motion:** no content depends on animation; the countdown is text, not an animated dial; every state change has a static presentation (DESIGN.md; G2 brief §7 criterion 2).
- **Touch targets:** all interactive elements at accessible sizes (criterion 2); the exception sheet and attendance chooser are designed for one-handed hallway use (DESIGN.md product intent).
- **Bangla/English mixed content (acceptance floor, not a feature):** course/teacher/room fields render and accept mixed script end-to-end (import review rows, manual entry, home card) — E12 is the stress fixture, and it is labeled a synthetic stress case beyond verified routine content (G2 brief §5). **No Bangla UI default is assumed** (OP-09(b): preference unverified; G2 brief A-5); the UI language question is out of this concept's scope. Local date/time formats throughout. The Bangla OCR gap (TF-03) is irrelevant to the text-PDF path and is documented wherever import is discussed (§4.3) — no Bangla OCR is promised (G2 brief §7 criterion 5).
- **Low-end devices:** cold-start and widget snapshot budgets are engineering acceptance items on the TF-26 device matrix (BD-02 context); this concept's single-object home minimizes per-visit render cost by design.

---

## 8. Falsification hooks — how D1 is judged (task scripts T1–T5, G2 brief §6; all UNEXECUTED protocols)

Success is measured **relative to the participant's current tool** (gallery photo / CR-shared artifact / existing app), never against an invented absolute (G2 brief §6 shared measures; OP-01(c) falsifier). D1-specific predictions, each mapped to the brief's named failure signals:

| Script | What kills or shrinks THIS concept |
|---|---|
| **T1** ("next class, when and where" + unprompted forward probe; fixtures: baseline crowded, E3 post-cancellation, E4 exam week) | D1 slower or more error-prone than the participant's current tool, or than D2/D3, on the core lookup → the one-glance claim fails (R-D1d: if current tools give a ≤10 s satisfied lookup, this home is parity). Forward probe ("what else today / this Thursday?") unanswerable or measurably slow through "rest of today"/week view → R-D1a confirmed: under-serves forward-looking jobs (J6) and the home must widen. Stale answer after E3 (cancellation not on the object) or blank/confusing surface on E4 → single-object trust fails (R-D1b; corpus-test falsifier). |
| **T2** (import the section PDF, then fix a seeded wrong-room and wrong-slot row) | Any wrong row saved without review — impossible by construction here (nothing stores before confirmation), so the test probes whether the review UI makes review *happen*, not just available: if participants wave through flagged rows, the design failed. Section mis-selected (page-label list unclear), reviewed-vs-unreviewed rows indistinguishable, or the wrong-row correction destroying the series → import path fails its 0-silently-accepted bar (OP-02(c)). Participant cannot state what will and won't be imported → the save summary failed. |
| **T3** (mark attendance; one unremembered class, one cancelled) | Forced binary on the unknown class (Unrecorded not discoverable/understandable), cancelled class offered as present/absent, no undo used when requested, or mark applied to the wrong class → the state model's UI failed despite the model being right. |
| **T4** (explain the denominator; where does the comparison number come from?) | Participant cannot explain counted/excluded/unknown, or leaves believing the app states official AUST policy → D-009 violated in effect; the bounded-range display (§3d) is the specific hypothesis under test (§10 #5). |
| **T5** (away a week; open the app and get records current) | Participant cannot find the recovery path unaided (backfill from course detail), sees blank-slate treatment of the gap, encounters any streak/guilt copy (none exists here — if any is perceived, wording failed), or suffers data overwrite → recovery design failed (J9; RR2-28). Note D1's specific exposure: the home's single object says nothing about the gap — whether that is calm (nothing nags) or neglect (the week's unmarked classes are invisible) is exactly what T5 discriminates. |
| **E-corpus tests (E1–E12, run as fixture renders, not user tasks)** | Any fixture producing a confusing or blank home (E3, E4, E5, E10) or an ambiguous review state (E1 overlaps, E2 spanning labs) fails the trust principle (DESIGN.md: highlight actual actionable state). |
| **OP-01 observation study (6–10 students, timed, current tools)** | Median ≈ ≤10 s incumbent lookup, near-zero errors, stated satisfaction → the home adds no measurable value over the incumbent artifact; D1 survives as table stakes only (strategy-validation-r2.md §3 OP-01(c)). |

Matched-fidelity discipline (G2 brief §2 comparison note): D1 must be compared against D2/D3 on the same fixtures and scripts, with the no-character control first (§3.1), before any direction claim.

---

## 9. Originality statement (G2 brief §7 criterion 1 — originality audit row required)

| Concept D1 | Nearest documented comparator (all **advertised, untested**) | Deliberate difference |
|---|---|---|
| Single next-event home object | ClassCue (RE-D13) advertises section schedules, attendance, sharing, no account; VarsityKotha (RE-D06) advertises a next-class countdown with an AUST page; PreConnect (RE-D05) advertises a today-snapshot | No screen from any of them was viewed or copied — this project's comparator evidence is listing text and store reviews only (direct-market-r2.md, review-mining-r2.md logged-out protocol). D1's difference is scope discipline: one object, everything else deliberately hidden (§5), no ads, no account, no CR dependence, and an attendance state model with a self-entered threshold instead of comparator attendance features (six states incl. Late — concept-proposed, pending validation). No next-class widget paywall (RR2-07 is an undated review anecdote reporting ClassCue's next-class widget as premium-only — StudyBro's daily loop has no paid tier at all). |

**Drawn from evidence (desk, unvalidated):** the one-question framing (G2 brief §2.1 hypothesis, anchored on OP-01/J1/AH-01); review-before-save and document-fact surfacing (G2 brief §5 corpus rules; aust-context-r2.md conclusions as cited in phase2-synthesis.md §7); the attendance state model (OP-03's five states; "Late" concept-proposed, pending validation; D-018 locks the model-with-self-entered-target requirement); per-instance exceptions (RR2-32, RR-03 as cited in strategy-validation-r2.md §3 OP-02); term-staleness error states (E5–E7, AU2-30/31/32/22/14); module retention and the 3.50 relabel (D-015, D-010/D-017, AU2-01/AU-06); the grid conventions (AU2-13/AU2-24); the non-display list (G2 brief §2.1); trust/undo/export emphasis (review-mining-r2.md §5.2/5.3).

**Invented for this concept (unvalidated design hypotheses, labeled):** the screen inventory and one-top-level navigation chrome; equal-billing source choice; the user-declared current term as the staleness reference; the "where everything went" one-time index and launcher app shortcuts for returning v1 users; the bounded-range attendance display; the next-exam-as-object during suspended weeks; the "last updated" widget honesty line; "done for today → tomorrow's first class" as the object's continuation. No user preference, persona, quote or frequency was invented anywhere; every JTBD/frequency reference is labeled hypothesis (strategy-validation-r2.md §4).

**No-cloning confirmation:** no competitor screen, layout, mascot, wording or visual system was imitated — none was ever observed (all comparator knowledge is advertised listing text and reviews, per phase2-synthesis.md §2.1 and G2 brief §5 standing qualifier). No mascot exists in this concept at all (no-character configuration, G2 brief §3.1); nothing here approaches Notice's advertised pigeon mascot (RE2-D15) or any other character. ClassCue/Notice/PreConnect/VarsityKotha/MyStudyLife/Structured/Schedo are evidence sources about the market, never templates. Differentiation claims are execution promises (free, no ads, offline, accessible, breadth) per D-012 — mechanisms here are deliberately non-novel.

---

## 10. Open questions for the validation study (listed, not answered)

1. May the home object become the next exam during exam-suspended weeks (E4), and if so, how is it labeled so the "no exam list on the home" discipline survives? (T1/E4 discriminates; hypothesis in §3b/§4.1.)
2. Does the stale-document error (E5) allow an explicit user override with re-confirmed term labels, or block outright? What confirmation wording prevents silent term mislabeling? (T2/E5.)
3. Does "done for today" show tomorrow's first class by default, or only on request? (Calm vs J6 forward-look tension; T1 probe.)
4. Which surface best hosts the post-class attendance mark — the ended-class card, the rest-of-today list, or course detail? (T3 discriminates.)
5. Does the bounded-range attendance display (given unrecorded classes) aid or confuse the denominator explanation? (T4.)
6. Does choice *ordering* (import listed first vs manual first) in the source-choice screen measurably affect perceived second-class status of manual entry, or is equal billing sufficient? (D-018's "manual never second-class" needs a measure; no preference evidence exists.)
7. Is the one-time "where everything went" index plus launcher shortcuts sufficient for returning v1 users, or must Grades retain a top-level tab? (Awaits G0 UX walkthrough, E-4; no v1 usage facts exist — strategy-validation-r2.md §8.)
8. Should university/department setup carry dated per-department publication notes (which departments publish current IUMS text PDFs — AU2-27–31), given the copy-rot risk, or stay silent and let the document's own stamp carry validity?
9. Does the widget's visible "last updated" line build trust or anxiety? (RR-10 wrong-time complaint vs clutter; RR2-52/56 widget requests are for features, not honesty.)
10. What countdown phrasing serves stressed readers best — relative ("in 25 min"), absolute ("10:30 AM"), or both? (T1 timing includes reading comprehension under a synthetic 10:20 AM Sunday context.)
11. Is the one-time migration note explaining the 3.50→goal relabel (D-010/D-017) intrusive or appreciated? (No evidence either way.)
12. How do returning users (if any exist) react to the loss of the v1 dashboard home — reorientation cost vs calm gain? (T1/T5 with a v1-experienced participant cohort, if one can be recruited; currently zero known v1 users.)

---

## Self-audit (author's, not independent acceptance)

- **Read-only except this file.** One file created: docs/design/2026-12-31/d1-next-event-concept.md. No git commands, no product code touched, no dependency changes, no design tokens, no visuals, no mascot concepts, no student-validation claims, no gate scored, no design acceptance — this is one of three matched-fidelity concept specifications for the direction comparison required by DESIGN.md and G2 brief §7 criterion 9.
- **Evidence discipline:** every ID cited exists in the files read for this task (G2_RESEARCH_BRIEF.md; DECISIONS.md; phase2-synthesis.md; strategy-validation-r2.md incl. its round-2 addendum; review-mining-r2.md incl. §8 corrections). Round-1 IDs used in this document (RR-03, RR-10, RE-D05/D06/D10/D13, RE-DR14, AR-01, AR-05/06/08, AR-13, AH-01, AH-05, AH-07, BD-02, BD-A04, AU-06, GR-08; JTBDs J1/J2/J3/J4/J6/J9; opportunities OP-01…OP-06, OP-09) appear only as they are quoted in the round-2 files and the G2 brief. v1 structural facts (three-tab navigation, module screens, providers) were read directly from lib/presentation/ for §3e only.
- **Assumptions labeled:** user-declared current term (§3a #3, ASSUMPTION); equal-billing sufficiency (§10 #6); all items in §9's "invented" list are labeled design hypotheses. No invented user preferences, quotes, frequencies or satisfaction claims. All comparator statements carry advertised/untested. Attendance copy contains no skip encouragement (GR-08 implication; strategy-validation-r2.md §7 non-goal; D-009 honored throughout).
- **Known limits:** zero student participants exist (D-014 execution pending); all T1–T5 hooks are unexecuted protocols; the corpus is synthetic (A-4); v1 usage facts do not exist, so §3e is an obligation walkthrough, not a usage claim; whole-app offline and widget freshness are untested until device QA (TF-46; TF-28); this concept's relative value versus D2/D3 is unknowable until the matched-fidelity comparison runs.






