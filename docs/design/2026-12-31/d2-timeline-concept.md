# G2 concept specification D2 — Timeline-oriented experience ("the day/week/term as a chronological spine")

**Date:** 2026-12-31 (Asia/Dhaka). **Author:** G2 design-exploration subagent (concept D2), executing the G2 research brief. **Status:** DRAFT / PLANNING — one of three matched-fidelity G2 direction concepts (D1 next-event home, D2 timeline spine, D3 context-first companion); not a selected design; no design acceptance, no gate scoring, no owner approval conferred. Text only: no visuals, no code, no design tokens, no numeric design decisions (G2 brief §8). Finalization of any concept requires the Excellent gate and explicit owner sign-off.

**Position under D-018.** The owner locked MVP = Alternative B: next-class-first daily value + personal text-PDF (IUMS grid) import with review-before-save + manual entry always first-class; section-template sharing as a staged pilot **not in first-run core flows**; photo/OCR import deferred (D-011); attendance as a state model with a self-entered target (D-009); v1 modules behind progressive disclosure (D-015). This concept therefore treats the D2 spine as a candidate **shape** for that locked core, not an alternative scope: the timeline must carry the next-class answer as a first-class, always-visible object (§2.3), and the setup flows follow D-018 exactly. No locked decision (D-001…D-018) is re-opened here.

**Grounding:** G2_RESEARCH_BRIEF.md §2.2 (governing D2 brief), §4 (v1 preservation), §5 (synthetic corpus E1–E12), §6 (task scripts T1–T5), §7 (acceptance), §8 (non-goals); DECISIONS.md D-009–D-018; phase2-synthesis.md; strategy-validation-r2.md §4–§6; review-mining-r2.md §5 + §8 corrections. Zero student participants exist as of this date (D-014 authorized recruitment; the owner-side day-1 outreach checklist has not yet run), so this document makes **no usability, preference, or calm claims**. Desk reasoning only; unvalidated design hypotheses are labeled **HYPOTHESIS**, assumptions **ASSUMPTION**.

---

## 1. Concept statement and core hypothesis

**Concept statement.** StudyBro 2.0's spine is a single time-ordered structure — today's sequence of classes, labs, exams and dated tasks, then the week, then the bounded term — that deliberately echoes the shape AUST students already read in their department's IUMS-generated PDF (rows = days with Sunday first, 12 × 50-minute slots from 08:00; AU2-13/AU2-24). The app opens centred on "now" with the next class as a persistent object at the top of the spine; everything else in the student's academic day flows below and around it in strict chronological order. Exceptions (a cancelled occurrence, a make-up, an exam week that suspends classes, a holiday) are not separate screens or lists — they are **states on the affected slots**, exactly where the student already expects that class to be. The v1 depth (grades, tasks, notes, focus, spaced repetition) sits behind consistent progressive disclosure, never on the spine. The concept's bet: by mapping the incumbent artifact instead of replacing it, the app's learning cost approaches zero, and both the immediate question ("what is next?") and the forward-looking one ("what is coming?") are answered inside one structure the student never has to re-learn.

**Core hypothesis (from G2 brief §2.2).** Students already think in the timetable's own structure — a week that starts Sunday, 50-minute periods from 08:00 (the verified IUMS grid, AU2-13/AU2-24) — so a chronological spine (today, then the week) maps the incumbent artifact onto the app with near-zero learning. The spine answers J1 *and* forward-looking jobs in one structure: today's sequence first, the full week one gesture away, exceptions shown as state on the affected slots. Jobs served (all frequencies are unvalidated hypotheses, strategy-validation-r2.md §4): J1 (next class within today's sequence), J2 (changes visible where they happen), J4 (a new term's routine lands on the same spine, preserving term validity), J5 (per-instance edits live on the spine), J6 (see what is coming — this direction's core bet). Opportunities: OP-01 as the today view, OP-02-manual (exceptions and term validity are the evidence-backed core: RR-03 as cited in strategy-validation-r2.md §3 OP-02; RR2-32 single-day cancellation requested since 2019; RR2-14 semester-rollover friction; RR2-51 duplicate-entry pain for the same class at two times), OP-03-state. Positive anecdote anchors: the closest comparator's best review praises a minutes-long walkthrough, a week view "at a glance", and a near-miss from mixing up lab and seminar times (RR2-05); a Structured reviewer asks for an "uncongested week view" (RR2-56); Structured markets one chronological schedule (AM-03) — all advertised/anecdotal, untested.

**The brief's flagged risk, taken as this concept's central design problem.** R-D2a: density/clutter — a full 12-slot × 6-day week is 72 cells, exactly the "warehouse" anti-pattern the project forbids (DESIGN.md "A dashboard is not a warehouse"; RR2-62 "slopified — less was more"); readability under large text and small/low-end screens is the failure mode (AR-08 pale-color readability; AH-07: a muted palette does not imply accessibility). Grid familiarity is worthless if the grid renders as clutter. This concept's answer is structural, not cosmetic: the **day is a single-column time-ordered list** (never a grid), the week is an at-a-glance echo that expands into day lists on demand, and only the term is a map (§2). Each collapse mechanism is a HYPOTHESIS for the T1 density probe (§8). Secondary risks carried from the brief: R-D2b (semester edges and exceptions corrupt a rigid spine — RR2-32, RR2-14, AU2-16/AU2-17, AU2-12), R-D2c (no evidence yet that AUST students *want* the grid inside an app versus the photo/PDF they already carry — strategy-validation-r2.md §5 zero-maintenance incumbent), R-D2d (widget/alarm engineering is heavier for a spine-shaped answer than a single next-event answer — TF-27/TF-28).

## 2. Information architecture

### 2.1 Zoom levels — one spine, three magnifications

The day, week and term are **one object at three zoom levels**, not three features. Switching is a single control plus gesture; state (which day, scroll position, selected section) is preserved across zooms. ASSUMPTION: a zoom metaphor is comprehensible without instruction; untested.

| Level | Shape | Content | Role |
|---|---|---|---|
| **Day** (default on open) | Single-column, time-ordered vertical list; time gutter down one edge; one entry per slot/occurrence | Today's classes/labs (course code, room, teacher — cell contents per AU2-13), exams and dated tasks at their times, exception states on their slots, attendance marks on past slots; a compact "now" header pinned above the list (§2.3) | Answers J1/J2 and the post-class attendance mark (J3) inline (§3d). A list, never a grid: reflow-safe under large text by construction (§7) |
| **Week** | At-a-glance echo of the IUMS grid orientation: days Sunday-first, one row/column per day; each day collapses to a compact summary (count + first/next class + exception flags); dense days do **not** render all cells at once — expand a day and it becomes the Day list for that date | The week's shape: which days are loaded, where exams/holidays/closures fall, where the next class sits in the week | Answers J6 ("what else do I have today / this Thursday" — T1's forward probe) in one gesture. How dense days collapse into readable summaries is the brief's open G2 research question; this concept's candidate answer (count + flags + expand) is a HYPOTHESIS |
| **Term** (bounded) | A map of the term's validity window, not an infinite calendar: term label + validity dates + the document's IUMS stamp; week-by-week markers for exam weeks, holidays, closures; the end-of-term boundary and the next-term import point | Where the spine begins and ends; when a refresh is needed (J4); what the source document was | Guards the brief's rule that the spine shows the term's schedule, not an infinite feed. Import/refresh entry lives here (§3a, §3c) |

The week grid deliberately reuses the IUMS orientation (SUN first, 50-minute slots) so it reads as "the routine I already know" — the mental-model transfer is the concept's core bet and is untested (R-D2c).

### 2.2 Screen inventory

| Screen | Contents | Evidence / constraint anchor |
|---|---|---|
| S1 Day spine (home) | Now header (§2.3) + today's chronological list; empty/quiet states (§4) | OP-01; D-018 next-class-first |
| S2 Week echo | §2.1 week level | AU2-13/AU2-24; RR2-05; RR2-56 |
| S3 Term map | §2.1 term level; import/refresh entry; source provenance | J4; AU2-16/17; AU2-30 |
| S4 Occurrence detail (per slot) | One event: course, room, teacher, time; occurrence-level actions (cancel/move this occurrence, mark attendance, open course) | J5; RR2-32; RR-03 (as cited in strategy-validation-r2.md §3 OP-02) |
| S5 Import flow | Document check → section page selection → row review/correction → term validity → save (§3a) | D-018; corpus E1–E7; G2 brief §5 |
| S6 Manual grid entry | The same review-then-save semantics, entered by hand in the grid's own orientation (§3a) | D-018 manual first-class |
| S7 Course detail | A course's occurrences across the spine, attendance marks, per-course self-entered target (D-009 copy rules §3d) | OP-03-state |
| S8 Modules (v1 depth) | Grades/CGPA, exams, tasks, notes, focus timer, spaced repetition — PROVISIONAL placement (§6) | G2 brief §4; D-015 |
| S9 Settings | Data export/backup, notifications, display/motion preferences, walkthrough re-run | TF-40/41; TF-23 |
| Widget / lock-screen surface | The now-answer only (next event, time, room, time-until, change state) — never the whole spine (R-D2d mitigation; RemoteViews constraints TF-27/TF-28; iOS timelines fit this pattern, TF-32) | OP-04 quality bar |

### 2.3 "Now" is always visible — the spine's hard rule

A timeline that hides the next class fails the core job (J1; D-018's next-class-first lock; the OP-01 falsifier: if the incumbent photo/PDF already answers in ≲10 s, a slower spine is parity-or-worse). Rules, all mandatory for this concept:

1. **Open lands on the Day spine centred on now** — never on the week, never scrolled to midnight. The now-position is computed from local time; no network, no loading state (offline-first).
2. **A persistent now header** sits above the Day list and never scrolls away: next event (or current event, or "done for today"), time, room, time-until, and a change/cancellation flag if present. This is D1's single answer embedded as the spine's head — the concept concedes D1's point about J1 rather than competing with it.
3. **Zooming out (week/term) never destroys the return path**: the current time position stays marked, and one action returns to now-centred Day.
4. **The widget mirrors the same single now-answer** (S9 row), not a spine — because RemoteViews widgets cannot render the list anyway (TF-27/TF-28) and a ≥30-minute periodic floor makes a stale spine worse than a stale single answer.
5. **When there is no answer** (no schedule, quiet day, term ended), the now header becomes the explicit state message and the next useful thing (setup entry, next occupied day, term refresh) — never a blank (§4; G2 brief §7.3).

### 2.4 Navigation model

Two top-level surfaces only: **Timeline** (S1/S2/S3 as one zoomable spine) and **Modules** (S8), plus Settings. No third tab, no dashboard. Rationale: every v1 module must have a discoverable, consistent home (G2 brief §4.1) without any module becoming a top-level card (G2 brief §4.2; anti-pattern AR-01/RR2-62). Contextual deep entries exist but never orphan the module: a dated task on the spine opens the task in Tasks; Tasks itself remains reachable from S8. The Modules surface's internal organization is PROVISIONAL (§6). Back behavior follows platform convention; no hamburger, no nested drawers beyond one level. ASSUMPTION: a two-surface shell is enough for eight v1 modules at low prominence; pending E-4/G0 evidence.

## 3. Key flows (step-by-step, text only)

### 3a. First-run setup without account (import path and manual path)

No account is created anywhere in the flow; every step works offline; the file never leaves the device (D-004 device-local extraction; G2 brief §8 non-goals: no cloud upload).

1. **Welcome → one screen, two choices, no gate:** "Get your schedule in" offering (i) *Import your department's routine PDF* and (ii) *Enter it by hand*, presented as equal paths (D-018: manual entry always first-class). Section-template sharing is **absent from first-run** — it is a staged pilot, not a core flow (D-018).
2. **Import → document check.** User picks a local PDF (system file picker). The app extracts text and surfaces the document's own facts before anything else: the IUMS stamp ("Generated by IUMS on \<date\>"), the title ("Semester Wise Class Schedule, \<Term\>, \<Year\>"), and the programme heading (G2 brief §5; aust-context conclusion 2 as cited there). Checks run in this order, each with an explicit outcome (§4): text present? (image-only/no text layer → error E7, AU2-22/AU2-14); stamp found and current? (one term old → stale error E5, AU2-30); programme heading consistent with the expected department? (mismatch → wrong-department error E6, AU2-31); document is actually a routine? (wrong-typed → E7, AU2-32).
3. **Section page selection.** The document has many pages (23–35 per department; CSE 24 / EEE 35 / CE 23 / TE 31 / MPE 24; AU2-13/AU2-24…31). The app lists the section pages it found ("Year N, Semester N (Section X)") as a selectable list with search by section letter/year; the user picks theirs; nothing is imported until a section is chosen (T2 failure signal: section mis-selected).
4. **Row review and correction (review-before-save).** The parsed grid for the chosen section is presented as an editable, time-ordered list grouped by day (SUN first) — the same Day-list shape as the home spine, so review teaches the app's own structure. One row per cell: day, slot time, course code, room, teacher. Rows where extraction was ambiguous or the cell was empty are visibly marked "needs review" and cannot be bulk-accepted silently; duplicates (same course at two times/two teachers) are kept as **two entries, never merged** (RR2-51; E1). The user corrects wrong rows inline (T2: one row deliberately mis-imported, one mis-read). **Nothing is saved until the user explicitly confirms the reviewed set** (G2 brief §7.4 trust behavior; the 0-silently-accepted-wrong-rows bar, strategy-validation-r2.md §3 OP-02(c)).
5. **Term validity.** The reviewed set is shown with the document's stamp date and term label as **data** the user can see and act on: "This schedule is stamped \<date\>, term \<Term\> \<Year\>. Term runs until you replace it." Saving records provenance (source file name, stamp, term, section) in the term map (S3).
6. **Manual grid entry** (first-class alternative): the user gets the same orientation — a SUN-first day × slot grid scaffold with 50-minute slots — and fills cells; the same review-then-save confirmation applies; the same term validity is entered by hand. Manual entry produces the same result object as import (same spine, same exception semantics), so no capability is import-only. ASSUMPTION: mirroring the IUMS grid orientation in manual entry reduces entry errors by matching the artifact the student copies from; untested.
7. **First value check:** after save, the app lands on the Day spine centred on now — the setup's success condition is the now header answering J1 immediately (activation metric: time to usable schedule; RR2-05 fast-setup praise as the salient anchor).

### 3b. Daily use — open → timeline centred on now → next class/room visible

1. App opens (local data only; no loading state for the spine itself — §4).
2. **Lands on the Day spine centred on now.** The now header reads, e.g.: next class, course code, 10:00 AM, room, "in 40 minutes". One glance = the answer (J1).
3. Below the header, today's remaining sequence in order; past slots are present but visually and semantically secondary (they carry attendance actions, §3d).
4. A change (cancellation/makeup) is visible as state on the affected slot **and** as a flag on the now header if it affects the next event (J2) — never buried in a separate feed.
5. Scroll for the rest of the day; one gesture to the week (J6); the return-to-now affordance is always present (§2.3 rule 3).
6. No interaction is required to keep this correct: schedule data is local and static; only user edits (§3c) or a term refresh (S3) change it — the app is a personal copy, never a live authority (strategy-validation-r2.md §5 switching-cost #7; BD-A04).

### 3c. Schedule exceptions as timeline edits (J5)

All edits are made **on the affected slot**, from the Day list, week echo, or occurrence detail (S4). Two scopes, explicitly distinguished at every edit: *this occurrence only* vs *the whole series*. The default is occurrence-only (the evidence-backed pain is exactly single-instance edits: RR2-32; RR-03 as cited in strategy-validation-r2.md §3 OP-02).

1. **Single-day cancellation.** Open the slot → "Cancel this class (this day only)" → optional reason → confirm. Effect preview before commit: this date shows the slot in a cancelled state; the rest of the term's series is untouched; the class is excluded from attendance denominators (§3d). Nothing is deleted (state, not erasure — G2 brief §7.4 trust; no destructive edits).
2. **Makeup / reschedule.** Open the slot → "Move this occurrence" → new date/time/room → confirm. The moved occurrence appears at its new time flagged as a makeup (E1: two courses in one slot, one flagged as make-up, must render as two visible entries, not an overwrite). The original slot shows a moved state with a pointer to the new time.
3. **Day-level closures.** Mark a whole day closed (holiday, one-day closure — AU2-12; E9: closures arrive as ad-hoc AUST notices, so the user enters what the notice said; no subscribable feed is implied). All that day's slots take the cancelled-with-reason state at once; Saturday make-up days are entered the same way.
4. **Exam weeks.** When the user adds exam entries (from S8 Exams or the term map), an exam window can suspend class slots for its dates: class slots render as suspended, exam entries render at their own date/time/room per the per-program exam format (Date / Day / Course No / Course Name, fixed room+time — E4, AU2-16/AU2-11). A **superseded** exam entry (revised by a fresh notice, AU2-17) is replaced, not duplicated, with the revision marked as such — never silently (trust behavior, G2 brief §7.4).
5. **Term boundary / new term.** At term end (E10), the term map shows validity ending; the new term's document (new stamp, new section pages) is imported through the same S5 flow and lands on the same spine — old term data is retained behind the term boundary, not overwritten (J4; RR2-14 rollover friction is the pain being designed against; no re-login exists because there is no account).
6. Every exception edit is undoable and produces no stale alarm: cancelling an occurrence removes that occurrence's reminder only, leaving the series' future reminders intact (reminder≠alarm discipline; RR2-51/AR-03 family; OP-04 as merged quality bar).

### 3d. Attendance marking inline with the timeline (OP-03-state)

1. A past class slot (or the course's row in S7) offers the mark action. States: **present / absent / late / excused / cancelled / unrecorded**, with **undo** always available (D-018 state model; T3's bar). The default is and stays **unrecorded** — the app never forces a binary choice on a class the student doesn't remember (T3: "the unknown class is left unrecorded").
2. Cancelled classes (§3c) show their cancelled state and are **not presented as a marking choice**; they are excluded from the course's denominator.
3. Marks are made on the slot in place — one action from the spine; no separate attendance screen is required for daily use (a per-course summary exists in S7 only).
4. Per-course standing vs a **self-entered target** (D-009): wherever a percentage or count appears (S7), the compared-against number is labeled as the *user's own target*, its source shown as "set by you", and the official 70%/60% conflict is surfaced as explicit uncertainty (e.g., "AUST's own pages state both 70% and 60%; we don't claim either — your target is yours"). No preset, no eligibility verdict, no "safe to skip" framing anywhere (G2 brief §8 non-goals; AU2-01/02 conflict; strategy-validation-r2.md §7 non-goal table).
5. **Backfill after a gap:** past unrecorded slots remain markable (E11: mid-semester install; RR2-28); a gap of several days presents the unrecorded range as-is — backfill optional, never required, never narrated as failure (J9 recovery posture; no streak/guilt copy — G2 brief §8).

### 3e. Returning-v1-user walkthrough (REQUIRED — G2 brief §4 item 6)

Design constraint: legacy v1 data arrives intact (export-first, v1 keys preserved until owner-approved deletion — TF-40/TF-41; no destructive migration implied anywhere).

1. **Detection:** on first open after upgrade, the app detects existing v1 data (grades, tasks, notes, exams, focus, SR history) — the timeline is empty (no schedule existed in v1), but the Modules surface is populated.
2. **No blank, no broken surface:** the Day spine's empty state says, in effect, "Your schedule isn't set up yet — your grades, tasks and notes from before are all here," with two visible paths: the §3a setup, and a "find your stuff" walkthrough.
3. **One-time, skippable, re-runnable walkthrough (from Settings):** a short guided path showing where each v1 module now lives (S8), including: Grades/CGPA — with the 3.50 line relabelled as a **user-set goal** (D-010 approved; the 3.50-vs-3.750 conflict is flagged, not hidden: the official single-source threshold is 3.750, AU2-01); Tasks, Notes, Exams, Focus timer, Spaced repetition — each named, each reachable in the walkthrough in the same way it will be reachable afterwards (consistent paths, G2 brief §4.1).
4. The walkthrough never blocks setup: the user can leave it at any step and return; module prominence shown in the walkthrough is PROVISIONAL pending the G0 v1 UX walkthrough and owner usage data (E-4; OP-05(d)).
5. Data integrity is demonstrated, not asserted: export/backup is offered during the walkthrough (one action), so the returning user's first new memory of the app is safety, not risk (data-trust fragility: RR2-06 unverified ClassCue anecdote; portability requests RR2-02/32 as cited in review-mining-r2.md §5.3).

## 4. State coverage

Required content per G2 brief §7.3. Every state is designed as a first-class answer, never a blank.

| State | Trigger / fixture | Design |
|---|---|---|
| First run, no schedule | No term data | Day spine shows the now header in setup mode ("No schedule yet") + the two equal paths from §3a. Nothing else renders (no module cards, no samples) |
| Quiet day | A day with zero scheduled events (corpus baseline includes an empty day) | "Nothing today" + a pointer to the next occupied day (date, first class) — the J1 answer moves to the next real event; week/term remain reachable (J6) |
| Loading | Document parse (S5) only | Progress + cancel. Opening the app itself never shows a loading state — data is local; offline is the normal case, not a degraded one |
| **Offline is normal, not an error** | No connectivity | No offline badge, no retry loops, no error copy anywhere in core flows — nothing in the spine requires a network (offline-first; whole-app offline behaviour still needs device QA, TF-46). Where a user might expect live refresh (term change), the term map explains the model: this is a personal copy of a published document; official pages are the authority (BD-A04; strategy-validation-r2.md §5 #7) |
| Stale document | Import stamp one term old; term label ≠ current term (E5; AU2-30) | Explicit error at document check: stamp and term shown as data, with the choice to reject (recommended) or import anyway with a persistent "imported from stale document" marker on the term map. Never a silent import |
| Wrong-department document | Page heading names a different programme (E6; AU2-31) | Error at document check naming the mismatch (expected vs found programme heading); manual entry and re-pick offered. Never imported |
| Wrong-typed document / image-only PDF | Prospectus instead of a routine; 0 extractable characters (E7; AU2-32; AU2-22; AU2-14) | Error: "This document has no readable text / isn't a routine." Photo/OCR is explicitly out of scope here (deferred per D-011; the ML Kit Bangla gap TF-03 is why). The offered path is manual entry — a live path, not a dead end |
| No published source | Department publishes nothing (E8; AU2-14) | Not an app error at all: setup copy states plainly that some departments publish no routine, and manual entry is the intended path |
| Ambiguous rows (import) | Cells that parse with low confidence (E1 overlaps; E2 spanning labs) | Marked "needs review" in S5, cannot be bulk-accepted; spanning labs render as one 3-slot entry with distinct room prefix noted (E2/RR2-05 lab-vs-lecture near-miss) |
| Permission denied | Notification permission default-off (TF-23) | Spine unaffected; reminders degrade with honest wording ("Android may not show reminders until you allow notifications") — no alarm overclaims (G2 brief §7.4; non-goal: "guaranteed" notifications) |
| Term ended | Validity end passed (E10) | Now header: "This term's schedule has ended" + next-term import entry; old term retained behind the boundary; the one-week gap with no schedule renders as the quiet-day state |
| Mid-semester start | Attendance history predates first use (E11; RR2-28) | Earlier slots default unrecorded; optional backfill offered once, dismissible |
| Error inside an edit | Corrupt/edited occurrence | Undo-first recovery; no data deletion path exists in the UI |

## 5. What this concept deliberately does NOT show (calm discipline)

From G2 brief §2.2's non-display list, enforced as hard exclusions:

- **No module cards** — no grades/CGPA, no focus timer, no spaced repetition, no notes on any spine level. No attendance dashboard on the spine (per-course standing lives in S7, off the spine).
- **No undated items forced onto the spine** — undated tasks and notes stay off the spine by default rather than being pushed into false time slots (G2 brief §2.2, AH-01/AH-09-family hypothesis). Only things with a real time appear: classes, labs, exams, dated tasks/deadlines.
- **No infinite calendar feed** — the spine is bounded by the term; nothing auto-fills beyond validity (G2 brief §2.2).
- **No aggregate statistics, streaks, engagement surfaces, bus, social, community, chat** (G2 brief §8; D-012 posture).
- **No official eligibility claims, no attendance presets, no "safe to skip" framing** (D-009; G2 brief §8; unsafe-skipping copy is a standing prohibition).
- **No mascot in this concept** — the concept is specified in the mandatory no-character configuration first (G2 brief §3.1); mascot overlays, if ever explored, are a separate matched-control track and never gate the spine.

**Clutter budget (the guard against the timeline becoming a dashboard).** The spine may render exactly these things: (1) time-ordered events with their cell contents (course, room, teacher), (2) exception states on slots, (3) attendance marks on past slots, (4) term-boundary markers, (5) the now header. Anything else appearing on any spine level requires an explicit, logged design decision — this budget is the operational answer to R-D2a and the "warehouse" anti-pattern (DESIGN.md; RR2-62). The week echo's per-day summary is capped (count + flags + next class), and expanding one day replaces the view rather than adding density to it.

## 6. Module placement — **PROVISIONAL** (pending E-4 / G0 v1 UX walkthrough and any owner-supplied v1 usage data; OP-05(d))

All placements below are provisional per G2 brief §4.3; prominence decisions wait for evidence. What is *not* provisional: every module has a defined, discoverable, consistent home; no module is orphaned or reachable only through a transient state (G2 brief §4.1); none is a top-level dashboard card (G2 brief §4.2); legacy data arrives intact with export-first safety (TF-40/TF-41).

| v1 module | Provisional placement | Notes |
|---|---|---|
| Grades/CGPA | S8 Modules, first group | 3.50 line relabelled as a user-set goal (D-010 approved; D-017 queues the correction); the 3.50-vs-3.750 conflict stays visible as flagged uncertainty (G2 brief §4.4) |
| Exams | S8 Modules; exam entries also surface on the spine at their date/time (spine shows the *event*, the module owns management) | E4 states; superseded-revision handling §3c.4 |
| Tasks | S8 Modules; tasks with deadlines appear on the spine at their due time (undated tasks stay off the spine, §5) | |
| Notes | S8 Modules only — timeless content, never on the spine | |
| Focus timer | S8 Modules | Not on the spine; a focus session is self-chosen, never suggested by the timeline (calm discipline, G2 brief §7.6: no urgency manufacturing / dark patterns) |
| Spaced repetition | S8 Modules | Same discipline: no queue pressure on the spine |
| Attendance (new core) | Inline on the spine (§3d) + per-course detail in S7 | This is the one v1-adjacent area that is core, per D-018 |
| Backup/export | Settings (S9), offered once during the returning-user walkthrough (§3e.5) | TF-40/41 |

The Modules surface's internal grouping/order is a HYPOTHESIS for the validation study (§10), not a placement decision.

## 7. Accessibility

- **Never colour alone.** Every state on the spine — cancelled, moved/makeup, suspended, exam, attendance marks (present/absent/late/excused/unrecorded) — carries a shape/text label in addition to any colour (G2 brief §7.2; R-D2a/AR-08/AH-07 failure modes).
- **Screen-reader path through the time-ordered list.** The Day spine's fundamental structure is a linear, chronological list — the natural TalkBack reading order *is* the timeline: now header first (announced as: next event, time, room, time-until, change flag), then each event in order announcing time, course, room, teacher, state. The week echo exposes a list-mode equivalent (one row per day summarizing count + flags) so a screen-reader user never has to navigate a 2-D grid; grid mode and list mode are alternate renderings of the same data, with list mode available at all times, not buried as a fallback. Occurrence actions (mark attendance, cancel this occurrence) are reachable from the focused event in reading order.
- **Large text.** The Day spine is a single-column list: reflow at platform font scaling is safe by construction (no fixed-height grid cells anywhere on the default surface). The week echo degrades to the day-list rendering rather than clipping when text scaling exceeds the summary's fit — a rule, not an option (AR-08/AH-07; large-text variants are required in every task script, G2 brief §6).
- **Reduced motion — no parallax, ever.** No scroll-linked or parallax animation on any spine level; no animated centring on open (the spine opens positioned at now, it does not travel there); state changes use no motion by default, and any later motion is omitted entirely under the platform reduced-motion setting (G2 brief §7.2 requires reduced-motion versions of every animated state; this concept minimizes the surface that could ever animate).
- **Bangla/English mixed content.** Course titles and teacher names may carry mixed script (E12 synthetic stress case); rendering must be correct for mixed-script strings throughout the spine, S5 review rows, and S7; no assumption of a Bangla UI (preference unverified, OP-09); date conventions (the grid's own 08:00 AM–06:00 PM style) parse and display tolerant of both conventions. E12 is labeled in the corpus as a stress case beyond verified routine content, and this concept claims only readiness for it, not observed performance.
- **Touch targets and low-end hardware.** Accessible target sizes on slot rows and the now header; evaluation on at least one low-end Android device is an acceptance requirement (BD-02 context; G2 brief §7.2). Widget contrast is checked at a plain-text level (widget is text-answer only, §2.3 rule 4).

## 8. Falsification hooks vs task scripts T1–T5 (G2 brief §6 — all unexecuted protocols; zero participants exist)

| Script | What this concept predicts | Specific measures | Kill / shrink signals (from the brief's D2 falsification row, §2.2) |
|---|---|---|---|
| **T1** — "When and where is your next class?" + unprompted forward probe ("What else today / this Thursday?"), on baseline crowded, E3 post-cancellation, E4 exam week | The now header answers J1 within the ≤10 s parity bar vs the participant's own current tool; the week echo answers the forward probe; correctness survives E3 (cancelled state on slot + header flag) and E4 (suspended classes, exam entries) | **Time-to-next-class** (now header read, stopwatch); room+time correctness; errors after E3; non-blank, non-confusing surface on E4; forward-probe correctness and whether the participant uses the week view unprompted; all vs the same task on the incumbent photo/PDF (OP-01 falsifier baseline) | Scanning a full spine is measurably slower/more error-prone than D1's single answer for J1 across fresh, crowded and post-cancellation fixtures **and** the J6 advantage does not materialize (students don't use the forward view) → the home should not be a spine; demote the week to a secondary view |
| **T2** — import the synthetic IUMS text PDF, then fix one mis-imported row (wrong room) and one mis-read row (wrong slot) | Document check passes; section selection correct; both seeded errors caught in the row review; zero silently accepted wrong rows; correction leaves the series intact | **Import-correction accuracy**: caught / missed / silently-accepted counts per row (the 0-wrong bar, strategy-validation-r2.md §3 OP-02(c)); section mis-selection count; whether the user can tell reviewed from needs-review rows; whether correction breaks the series (J5/RR2-32 failure class); time; user's own statement of what will and won't be imported | Any wrong row saved without review; section mis-selected; correction destroys the series |
| **T3** — mark today's attendance; one class not remembered; one cancelled | Inline marking from the spine; the unknown class stays unrecorded; the cancelled class is not presented as a choice; undo used when asked | State choices recorded per class (unrecorded must persist); cancelled-class handling; undo usage; wrong-class marking count (RR2-51 state-confusion family) | Forced binary on the unknown class; cancelled class offered as present/absent; no undo |
| **T4** — explain the denominator and where the compared-against number comes from | The user can explain what counts (cancelled excluded, unrecorded still unknown) and identifies the target as self-entered (D-009; §3d.4) | Denominator explanation quality; any participant leaving believing the app states official AUST policy | Any official-policy belief; unexplainable denominator; cancelled/unrecorded silently counted |
| **T5** — return after a week away, get records up to date | The gap renders as unrecorded range; backfill optional; no guilt copy; no data loss | Recovery path discovered unaided; data intact; participant language screened for shame/guilt | Blank-slate treatment of the gap; streak/guilt copy; backfill impossible (RR2-28 failure) |

**Corpus render hooks (E1–E12).** E1 (overlap + make-up + same-course-two-times as two entries), E2 (3-slot spanning lab vs adjacent lecture), E10 (term boundary mid-week) must render unambiguously on the spine — per the brief, overlaps/spanning labs/term-boundary fixtures rendering ambiguously falsify the mapping-to-mental-model hypothesis where the format is irregular. E5–E8 exercise the §4 error states; E9 the day-level closure; E12 the mixed-script floor.

**Observation/interview hook (when the owner's D-014 study runs).** Students with CR-shared or photographed routines who report never consulting a week view inside any app → J4/J6 demand insufficient for home placement (requires student validation; the OP-01 observation study covers part of this; R-D2c).

**Engineering hook.** The single-answer widget (§2.3 rule 4) must be bench-tested within the RemoteViews ≥30-minute floor with per-class-boundary alarms (TF-27/TF-28; TF-32; alarm benches TF-18–TF-29, device matrix per TF-26/TF-12 §12.3) — if spine-shaped freshness cannot be engineered honestly, R-D2d shrinks the widget to the now-answer permanently (as already specified) and the concept lives with it.

## 9. Originality statement (no competitor cloning)

StudyBro's D2 spine is an original construction grounded in a public institutional format (the IUMS-generated department routine, AU2-13/AU2-24), not in any competitor's interface. Comparators are evidence about the market, never templates; all their claims are **advertised, untested**, and AUST adoption of any of them is UNKNOWN (D-012; phase2-synthesis.md §2.1).

| Nearest documented comparator | What it advertises / shows (untested) | Deliberate difference in this concept |
|---|---|---|
| ClassCue (RE-D13/RE2-D01+; direct-market-r2.md) | On-device routine extraction with pre-save review, dated weeks, one-time cancellations and make-ups, attendance, one-tap sharing, no account, offline; AdMob data collection disclosed in policy vs "No data collected" Play label (documented textual discrepancy, cause unverified) | Same problem space by necessity (D-018 locks these jobs), different substance: provenance-first import that surfaces the document's own IUMS stamp/term/programme as data with explicit stale/wrong-department/wrong-typed error states (aust-context conclusion 2 as cited in G2 brief §5); no ads and no data collection; attendance as a six-state model with a self-entered target under a visible policy conflict (D-009) rather than tracking toward a bar; no account anywhere; original wording and structure, no screen/layout imitation |
| Structured (AM-03; RR2-55/56) | One chronological schedule (marketed); users request an "uncongested week view"; recurring-task paywall friction | The spine is not a generic day planner: it is bounded by the term, oriented to a specific institutional grid (SUN-first, 50-minute slots), carries academic exception states (makeup, exam-week suspension, closures) and attendance inline; free core with nothing daily paywalled; the "uncongested week" request is answered structurally (collapsed summaries, §2.1) not decoratively |
| Untis-family grid timetables and Smart Timetable (direct-market-r2.md global comparator set, as inventoried in phase2-synthesis.md §1 — advertised, untested) | Traditional school grid timetable apps | The week echo is a zoom level of one personal spine, not the product's primary object; the Day default is a linear list for accessibility and large-text safety (§7); no school/administrator data model — the user's personal copy with term provenance |
| VarsityKotha (RE-D06; AU-07) | CR-set section routines distributed to students; AUST email-domain gate | Individual-first and CR-independent: the personal import/manual path works with zero social dependency; section sharing is only a staged pilot, out of first-run (D-018); no verification gate of any kind |
| Notice (RE2-D15) | Routine/notice/chat app with an advertised pigeon mascot "Pidgie" | No mascot in this concept (no-character configuration first, G2 brief §3.1); no chat/network surface; no backend |
| MyStudyLife (RE-D02), Schedo (RE-D09), PreConnect (RE-D05) | Advertised import/schedule/attendance/sharing features | Cited only as market evidence; nothing borrowed — distinct structure, voice and posture (D-012: differentiation by demonstrated execution, no ads, breadth, trustworthiness, accessibility) |

No wording, layout, mascot or visual system in this concept imitates any of the above; no mascot exists here at all. Where mechanisms coincide (review-before-save, one-time cancellation), the coincidence is evidence-driven convergence on documented user pain (RR2-32; RR-03 as cited in strategy-validation-r2.md §3 OP-02; G2 brief §7.1 requires exactly this audit row, and the differences above are deliberate design substance, not recoloring).

## 10. Open questions for the validation study (owner-authorized per D-014; none answered here)

1. **J1 parity:** does the now header reach the ≲10 s next-class bar vs the participant's incumbent photo/PDF, on a low-end device, under large text? (OP-01 falsifier; T1.)
2. **J6 reality:** do students actually use the forward/week view unprompted — or is R-D2c right that the zero-maintenance photo wins and no in-app week is ever consulted? (T1 probe; observation study.)
3. **Grid transfer:** does the SUN-first week echo actually read as "the routine I know" to an AUST student, or does grid orientation inside an app carry no familiarity benefit at all?
4. **Dense-day collapse:** which week-summary form (count + flags + next class, vs other collapses) stays readable and honest at 6–7 occupied slots, at large text, on small screens? (R-D2a; the brief deliberately left this open; T1 crowded fixture.)
5. **Import accuracy and cost:** on the synthetic corpus, what are caught/missed/silently-accepted rates for seeded row errors (T2), and how long does correction take relative to full manual entry — i.e., does the import path actually beat the first-class manual path for a 24-page document? (D-018's premise; needs the owner-supplied redacted corpus later.)
6. **Attendance labor:** is inline per-class marking tolerated after the novelty fades, or rejected as more work than the notebook/register photo? (OP-03 falsifier; T3/T5.)
7. **Exception comprehension:** after a single demonstration, can users correctly predict what a "cancel this occurrence only" edit does to the series, the day, the attendance denominator, and reminders? (T2/T3; J5.)
8. **Term model:** does stamp-based term validity (S3) make sense to students at a real term boundary — do they notice staleness, and do they find the re-import path unaided? (E5/E10; J4.)
9. **Returning-v1-user walkthrough:** can a legacy-data user find grades/tasks/notes unaided after the walkthrough — and does the walkthrough itself add calm or noise? (G2 brief §4 item 6; requires the G0 v1 UX walkthrough first, E-4.)
10. **Mixed script and screen reader:** do E12 mixed-script strings render and read correctly on the low-end device with TalkBack, at large text? (OP-09 floor.)
11. **Widget sufficiency:** with the widget reduced to the single now-answer (R-D2d mitigation), do users perceive the widget as useful enough, or does the concept's widget story under-deliver vs a week-shaped widget desire (RR2-32's weekly-widget request)?

---

## Self-audit (author's, not independent acceptance)

- **No new evidence created.** Every evidence ID cited exists in the frozen 2026-12-29 base as consumed via G2_RESEARCH_BRIEF.md, DECISIONS.md (D-001…D-018), phase2-synthesis.md, strategy-validation-r2.md, review-mining-r2.md (§5 with §8 corrections applied — Schedo 7/10 attendance, 69 sampled / 68 coded). Round-1 IDs (RR-03, AR-03, AR-08, AH-01/07/09, AM-03, RE-D02/D05/D06/D09/D13, AU-07, BD-02, BD-A04) are cited only as they appear quoted in the round-2 files read. No user preferences, personas, quotes, frequencies, usability or calm claims were invented; JTBD frequencies remain labeled hypotheses. Competitor statements carry advertised/untested qualifiers; AUST adoption of any comparator is UNKNOWN.
- **ASSUMPTION labels** appear at: zoom-metaphor comprehensibility (§2.1), two-surface shell sufficiency (§2.4), manual-entry grid orientation reducing errors (§3a.6). **HYPOTHESIS labels** appear at: week-summary collapse form (§2.1), Modules internal grouping (§6), mixed-script readiness (§7). The concept's overall bet (mental-model transfer) is untested by design and carries the brief's R-D2a–R-D2d risks openly (§1).
- **Scope discipline:** no visuals, no code, no design tokens, no numeric design decisions, no mascot, no brand/name choices, no module-prominence decisions (all provisional per E-4/OP-05(d)); D-009/D-010/D-011/D-012/D-015/D-018 honored as stated; no unsafe-skipping or eligibility copy anywhere; offline is normal, not an error state.
- **Read-only except this file.** No git commands run; no product code, dependency, schema or release artifact touched; no gate scored; no design acceptance claimed. This concept confers no approval and competes only as one of three matched-fidelity directions under the G2 brief's comparison discipline.
