# D3 concept specification — Context-first academic companion ("what matters right now")

**Date:** 2026-12-31 (Asia/Dhaka). **Author:** G2 design-exploration subagent (concept D3), under AGENTS.md planning rules. **Status:** DRAFT, PLANNING — a concept specification only: text, no visuals, no code, no design tokens, no design acceptance. It is one of three IA directions (D1/D2/D3) to be compared at matched fidelity per the G2 brief; it is not a design selection, and nothing here starts implementation.

**Limitation (stated per G2 brief entry criterion E-5):** zero student participants exist; recruitment is authorized (D-014) but not executed. Everything usability-shaped below is desk/heuristic construction, unvalidated. Every element maps to a frozen 2026-12-29 evidence ID, a logged decision (D-009…D-018), or is labeled an unvalidated design hypothesis / ASSUMPTION inline.

**Governing inputs:** docs/planning/G2_RESEARCH_BRIEF.md (§2.3 defines D3; §4 v1-preservation; §5 corpus; §6 task scripts; §7 acceptance; §8 non-goals), docs/planning/DECISIONS.md (D-009…D-018), phase2-synthesis.md, strategy-validation-r2.md, review-mining-r2.md (incl. §8 corrections).

**Locked owner decisions designed within:** D-018 (MVP = Alternative B: next-class-first daily value + personal text-PDF IUMS-grid import with review-before-save; manual entry always first-class; section sharing a staged pilot, NOT in first-run core; photo/OCR deferred), D-009 (no official attendance preset; self-entered target), D-010 (grades 3.50 line = user-set goal, never an honor), D-012 (differentiation by demonstrated execution, no ads, breadth, trustworthiness, accessibility), D-015 (v1 Flutter foundation; modules retained behind progressive disclosure). Attendance/eligibility copy never encourages unsafe skipping.

---

## 1. Concept statement and core hypothesis

**Concept (one paragraph).** StudyBro's single daily surface answers the student's *moment*, not a dashboard. It composes a small, hard-capped set of attention items — the next event always first, then at most two situation items (an impending exam or dated deadline; an attendance situation that needs action; a recovery-after-absence state) — derived only from local facts: the device clock, the stored schedule and its exceptions, attendance marks, exam entries, term validity, and the last-open timestamp. The surface re-composes through three derived clock-versus-schedule modes — before the day's first class, between classes, after the day's last class — plus quiet (nothing scheduled) and recovery (gap since last open) modes. Each item carries a one-line natural-language rule for why it is shown; ranking is time-sensitivity and nothing else; no urgency is manufactured. Everything else — the week grid, attendance detail, exams, and every retained v1 module — is one deliberate, consistent step away, never dependent on the current mode.

**Core hypothesis (grounded in G2 brief §2.3).** The daily job is broader than classes: a small, bounded set of attention items "ranked by time-sensitivity and nothing else… a companion that notices the student's situation (returning after absence, exam week, a cancelled day) rather than merely displaying data", kept calm by "a hard cap on how many items may ever appear, natural-language explanations for why each item is shown, and no urgency manufacturing" (G2_RESEARCH_BRIEF.md §2.3). Jobs served: J9 recover-after-missing-days-without-shame (BD-08/AM-10/AR-07), J2 know a class changed before leaving (RE-D06, BD-14/17/18), J3 attendance state (AU-04, BD-09–12, RE-D04/07/12, GR-08), J6 see what is coming — D3's strongest forward job (BD-17, RE-D05). Opportunities: OP-03-state (attendance needs action, never a verdict), OP-01 (the next event is simply the first item). All JTBDs and frequencies are unvalidated hypotheses (strategy-validation-r2.md §4).

**ASSUMPTION (D3-specific, unverified — the concept's largest exposure).** The three-moment layer (morning brief / between-classes check / evening wrap-up) is an *analyst construction* layered onto the brief's D3. No evidence in the frozen base observes *when* students open a schedule app; no morning, commute-time or evening usage rhythm is verified anywhere in round 1 or round 2. The modes are therefore designed as derived clock facts ("your first class starts at 08:50", "your last class ended at 15:50") and are never phrased as claims about student routines ("get ready", "wind down"). If validation shows ad-hoc opening, the mode layer collapses to a single "now" composition and D3 converges toward D1 plus bounded attention items (see §10; G2 brief's D3 warning on inventing routines).

**Known risks inherited (G2 brief §2.3) and where this spec mitigates them:** R-D3a ranking manufactures urgency → §2.3 ranking rules, §5; R-D3b opacity of item logic → §2.3 why-lines, §7.2; R-D3c attendance denominator depends on excluding cancelled classes and on the unresolved 70%/60% policy conflict (AU2-01 vs AU2-02; D-016 request pending) → §3c/§3d/§8 T4; R-D3d most opinionated direction, largest v1 reorientation (G0 walkthrough pending, E-4) → §2.2 rule 3, §3f; R-D3e ranking logic is the most engineering-heavy home and leaks into empty/error states → §4.

---

## 2. Information architecture

### 2.1 Screen inventory

| # | Surface | Role | Anchor |
|---|---|---|---|
| S1 | **Today (context surface)** | The home. Derived mode + hard-capped attention items; next event always the first item. | G2 brief §2.3; D-018 next-class-first |
| S2 | **Week** | The verified IUMS grid structure (SUN-first, 12 × 50-min slots, 08:00–18:00; section-keyed pages, a section may span continuation pages) with exceptions shown as state on the affected slots; term-bounded, never an infinite feed. One gesture from Today. | AU2-13/AU2-24; J5; RR2-32; G2 brief §5 base format |
| S3 | **Schedule editor** | Manual entry (first-class), per-instance exceptions, term validity, duplicate entries for the same course at two times/teachers. | D-018; RR2-51; J5 (BD-13–18) |
| S4 | **Import** | Personal text-PDF (IUMS grid) import: document-fact display, mandatory section selection, row-level review/correction, term validity. Review-before-save; zero silent saves. | D-018; AU2-27–29; G2 brief §5 corpus rules |
| S5 | **Attendance** | Per-course state model (present/absent/late/excused/cancelled/unrecorded — OP-03's five states plus concept-proposed "Late", pending validation), undo, self-entered target with explicit source and uncertainty. | D-018 (state-model requirement) / D-009 (self-entered target); OP-03; T3/T4 |
| S6 | **Exams & deadlines** | Exam entries incl. superseded-by-revision state; dated tasks surface here as deadline items. | AU2-16/17; E4; J6 |
| S7 | **Library (v1 modules, progressive disclosure)** | One consistent destination: grades/CGPA (D-010 relabel), tasks, notes, focus timer, spaced repetition, exports. | G2 brief §4; D-015 |
| — | Settings | User-created class/exam reminders, appearance, export/backup. | §5; TF-40/41 |

A home-screen widget mirroring only the first attention item is an optional later surface bounded by RemoteViews and the ≥30-minute periodic floor (TF-27/TF-28) — deliberately outside this concept's core.

### 2.2 Navigation rules

1. **Today is root and default.** Opening the app always lands on Today: no account, no login, no intermediate screen (D-012 no-account execution posture; OP-01).
2. **Context modes never gate navigation.** S2–S7 are reachable identically in every mode; no module's location depends on a transient context state (G2 brief §4.1: no module may be orphaned or made state-dependent). The mode layer changes only *what Today shows*, never *where things live*.
3. **One consistent module path.** All v1 modules sit behind the single Library destination (S7) in every mode — the structural mitigation for R-D3d (the biggest v1 reorientation of the three directions).
4. **Week is one gesture away** from Today, so the forward-look jobs (J6) never force the home to become a spine (G2 brief §2.2's density discipline applies to D3's secondary surfaces).
5. **Back and undo are always available** on attendance marks and schedule edits (T3's undo measure; RR2-51 correction-friction family).

### 2.3 Context computation — local only (privacy floor)

**Inputs (all device-local):** device clock (timezone correctness is assumed; v1's hard-coded Dhaka timezone is a confirmed gap to be priced in G3 — phase2-synthesis §4 — and no concept surface may depend on a wrong clock silently); stored schedule, per-instance exceptions and term-validity window; attendance marks; exam entries and their supersession state; user-created dated tasks; last-open timestamp for gap detection.

**Excluded inputs (privacy floor, by design):** location, GPS, Wi-Fi/Bluetooth, any sensor, contacts, system calendar, network state, and any network call. No context fact requires connectivity (BD-02/BD-05 device and data constraints; D-004 device-local; offline is normal, §4).

**Mode derivation — deterministic, transparent, each rule visible in the item's why-line:**

| Mode | Rule (derived fact, not a routine claim) | Surface |
|---|---|---|
| M1 Before first class | now < start of today's first scheduled event | Morning brief (§3b) |
| M2 Between classes | today's first event has started; a later event remains today | Gap + next class (§3c) |
| M3 Day ended | now > end of today's last scheduled event (or all of today's events have passed) | Evening wrap-up (§3d) |
| M4 Quiet | no events scheduled today | Quiet state (§4) |
| M5 Recovery | last open ≥ 2 days ago (proposed threshold — design hypothesis) with intervening scheduled classes | Recovery item on Today (§3e) |

Mode labels are phrased as derived facts about the schedule ("Before your first class — 08:50"), never as claims about the student's behavior (§1 ASSUMPTION).

**Attention-item ranking (R-D3a mitigation).** Items are ordered strictly by time-to-effect; the next event is always first (D-018); ties break deterministically by schedule order; the cap is 3 items (proposed — a comparison-fidelity decision to settle across D1/D2/D3, not a design token; G2 brief §2.3 "hard cap"). Only schedule-derived facts may create items — no engagement, streak or usage logic may ever add one. Every item renders one plain-language rule line ("Shown because: you last opened the app on Tuesday, and 3 classes since then are unrecorded") — the R-D3b mitigation, which doubles as the screen-reader narration (§7.2).

**"Time-to-leave" boundary (explicit).** The concept computes and displays only *time until an event starts* (schedule − clock). It does **not** compute departure times, prep times or travel estimates: no verified travel-time data or routine exists (OP-07 DEMOTE; route data exists only inside scanned, dated notices — AU2-15/AU2-18/19 per the strategy-validation addendum), and the exploratory PR's commute planning is not approved scope. Any departure-time framing is out of concept scope pending validation (§10).

---

## 3. Key flows (text only)

### 3a. First-run setup — no account, schedule first

1. **Land on Today immediately.** First-run empty state (§4): "Nothing here yet — add your classes" with two first-class paths side by side; no language wall, no tour, no permission prompts. The notification permission is requested only when the user creates their first reminder (TF-23; Android 13+ default-off).
2. **Manual entry (always first-class — D-018).** Add one class: course name/code, day, time (a slot picker defaulting to the IUMS 12 × 50-min grid, free-form allowed), room. Term validity is handled here too: the manual path asks for (or defers with an explicit "no term set" state) the same user-declared term the import path validates against, so term-boundary and rollover behaviour (E10, T4/T5) applies to manually entered classes identically. Save → Today renders the next occurrence instantly. The user can stop here and be done: time-to-first-value is one entry, not a term (fast setup is a documented praise driver, RR2-05; manual-entry cost is the #1 documented switching barrier, AR-03/RR-12 (RR-12 as cited in strategy-validation-r2.md §5; corrected after audit G2A-02) — so the first ask is one class).
3. **Import (personal text-PDF, IUMS grid — D-018).** Pick a PDF from the device; parse locally, on-device, nothing uploaded (D-004). The review screen shows the document's own facts first — "Generated by IUMS on <date>", term label, programme heading, page/section count (aust-context-r2 conclusion 2; G2 brief §5 corpus rule 3). Section selection is mandatory before import (multi-section documents; CSE 24 / EEE 35 / CE 23 / TE 31 / MPE 24 pages — AU2-13/AU2-24–31). Then the row-level review grid: every extracted row shown as data (course, day, slots, room, teacher); ambiguous rows are flagged and require an explicit decision; every row is editable in place; unfixable rows can be excluded. Term validity is set as an explicit "valid until" date (editable). Save commits only reviewed rows — the bar is zero silently accepted wrong rows (strategy-validation-r2 §3 OP-02(c); T2). Import error paths (E5–E8) stop at the document facts and route to manual entry — never a silent import, never a dead end (§4).
4. **No attendance target at setup.** The self-entered target (D-009) is requested only when the user first opens S5 Attendance; setup asks nothing speculative.
5. **No section sharing anywhere in first-run flows** (D-018: staged pilot, owner-gated, introduced only post-core).

### 3b. Morning open → brief → out the door (M1)

**Trigger:** the user opens the app; now < today's first class start. No notification is involved — the user opened it themselves; nothing was pushed (§5).

**Today shows, in order (cap 3):**
1. **First class** — course, room, start time, and *time until it starts* (schedule − clock; a countdown to start, never a departure recommendation — §2.3 boundary).
2. **Changes on today's classes**, if any exist (cancelled, moved, superseded) — stated as facts with their source (user edit or imported revision), because a missed cancellation is the most trust-destroying fact a daily surface can carry (J2; R-D1b applies to D3's first item equally; E3).
3. **Exam / deadline item**, only if real: an exam within the exam horizon (proposed 7 days — design hypothesis) or dated tasks due today (from the retained v1 tasks module; empty by default). On exam-suspended days (E4), the exam *is* the first attention item — classes are suspended, so the schedule-derivation puts exams first without special-casing.

**Action discipline:** the morning brief requires no action. The primary affordance is reading and leaving (DESIGN.md: "help them get information and leave"). One secondary action: open the Week (J6). No attendance affordance exists in M1 — no class has ended yet.

**Out the door:** the user closes the app and nothing follows — no notification unless they previously set a class/exam reminder themselves; the product contains no re-engagement mechanism of any kind (§5; strategy-validation-r2 §7 overclaim non-goal).

### 3c. Between-classes check (M2)

**Trigger:** open while today's first event has started or ended and a later event remains.

**Today shows:**
1. **Next class** — the same object as the morning brief (course, room, start, time-until-start).
2. **Gap length, stated plainly** — "1h 10m until Thermodynamics, 11:00, R-304." A derived fact only: no gap-filling suggestions, no places, no transport, no productivity advice (§5; OP-07 DEMOTE; anti feature-catalog — AR-01/RR2-62).
3. **Quick attendance mark for the class that just ended** — one secondary affordance: present / absent / late / excused / unrecorded (Late is concept-proposed, not a locked state; default unrecorded — the honest state, T3), one tap, undoable. A cancelled class is never offered as a marking choice (E3 logic; T3; R-D3c).

**Boundary:** the check is read-first; marking is optional and skippable with no penalty and no follow-up nudge (§5).

### 3d. Evening wrap-up (M3) — without guilt mechanics

**Trigger:** open after today's last scheduled event has ended (or all of today's events have passed).

**Today shows:**
1. **Today, factually:** the classes that happened, the changes as they occurred, and the honest marking state — "3 classes, 2 marked, 1 unrecorded." Unrecorded is a state, not a failure (T3/T5; OP-03). No percentage, no target comparison, no verdict on this surface: percentages and the self-entered target live in S5 Attendance with source and uncertainty (D-009; AU2-01/02 conflict; D-016 request pending).
2. **One optional action:** backfill marks for today — per-class, undoable; leaving classes unrecorded is always a valid end state. This same affordance, scaled, is the recovery path (M5, §3e).
3. **Tomorrow's first class** — course, room, time: the forward anchor that ends the wrap-up (J1/J6), derived from the same local facts.

**Guilt mechanics — explicitly absent, evidence-anchored:** no streaks, no "you missed X days", no sad states, no mascot disappointment, no leaderboards, no competitive minutes, no punitive anything (strategy-validation-r2 §7 non-goal table: AR-05/06/08, AR-13, AH-05; DESIGN.md: "no parasocial pressure, punitive reminders"; G2 brief §3.1: no shame for missed classes). The measure is T5's: the participant's own words contain no shame/guilt language. The recovery-without-shame pattern is a comparator *hypothesis* (J9; BD-08/AM-10/AR-07 — all unvalidated); this concept is built to test it, not to assume it.

**Dismissibility:** the wrap-up is a view, not a chore. Leaving without acting costs nothing, changes no state, and is never remarked upon later.

### 3e. Return after a gap — recovery mode (M5)

**Trigger:** last open ≥ 2 days ago (proposed threshold — design hypothesis) with scheduled classes in the gap.

**Today shows, in order:** the next event first (always); then one recovery item, capped and plain: "While you were away: 4 classes were scheduled — 1 was cancelled (E3), 3 unrecorded. Mark them, or leave them unrecorded." Nothing is auto-marked, blanked or overwritten (RR2-28 mid-semester backfill failure mode; data-trust fragility — RR2-06 is a single unverified anecdote but the design is visibly conservative anyway). Every offered action is per-class, undoable, optional. The item's why-line: "Shown because you last opened the app on <date>." If validation shows J9's "occasional" frequency cannot justify a home-layer item, recovery demotes to a state within the attendance surface (G2 brief §2.3 falsification; §10).

### 3f. Returning-v1-user walkthrough (required — G2 brief §4, item 6)

**Scenario:** an existing v1 user (data in grades/CGPA, exams, reminders, focus timer, spaced repetition, tasks, timetable, notes) upgrades into the D3 shell. No v1 user count is known to exist (OP-05(d); START_HERE unresolved questions); this walkthrough is a design obligation, not a claim about a population.

1. **Upgrade preserves data.** Migration is non-destructive: export-first, v1 keys preserved until owner-approved deletion; migration tests must cover fresh install, upgrade, backup-restore and reinstall (technical-feasibility §8 / TF-40/TF-41; G2 brief §4.5). No module may render a blank or broken state for legacy data (§4 empty-state rules).
2. **First open after upgrade** lands on Today, in the mode derived from the *migrated v1 timetable* — the user's next class is already the first item. No re-setup, no account, no import required.
3. **One-time orientation, non-blocking:** a single dismissible notice states that everything from v1 is in the Library and names the path once (S7). No tour, no forced walkthrough (fast-setup discipline RR2-05; no feature-catalog first impression, AR-01).
4. **Grades arrives corrected:** the 3.50 chart line is relabelled the user's goal — never an honor — with a source note that the official Dean's List threshold is 3.750 (D-010 approved; AU2-01 single official source; D-017 queues the relabel). Existing data renders intact around the relabel.
5. **v1 reminders survive** as user-set class/exam reminders — the product's only notification class (§5). The concept claims no alarm reliability: v1's confirmed gaps (in-memory alarm IDs, missing boot receiver, hard-coded Dhaka timezone — phase2-synthesis §4) are G3 scope, and no surface may word a reminder as "guaranteed" (strategy-validation-r2 §7).
6. **Findability is the falsifier:** every module is reachable from one place in every mode (§2.2 rule 3). A returning-v1-user walkthrough *task* (participant finds grades/tasks/notes unaided) is a proposed addition to the T1–T5 protocol — it is not in the current script set, and adding it is an owner decision (§10).

---

## 4. State coverage (G2 brief §7.3: required content, not polish)

**Offline is normal, not a state.** All context computation is local (§2.3); Today, Week, Attendance, Exams, Library and Import function identically offline, and no connectivity indicator exists on Today — offline is the default posture, not an error (BD-02/BD-05). Whole-app offline behavior remains untested until device QA (TF-46); this concept claims local data only, never verified device behavior.

| State | Design |
|---|---|
| First run / no schedule | Today renders the setup-first state: the two first-class paths (manual, import) with one sentence each; no blank screen, no mock data, no fake "welcome" content (G2 brief §7.3) |
| Quiet day (M4) | "Nothing scheduled today" + tomorrow's first class; attention items appear only if real (exam horizon, dated tasks, M5 recovery) |
| Term ended (E10) | Term-validity expiry → Today states the term ended and offers new import or manual update; Week renders read-only; nothing blanks, nothing is deleted (J4; RR2-14 rollover friction) |
| Import parsing (the only loading state) | Local parse progress with cancel; no network spinner exists anywhere in the product |
| E5 stale document | Import stops and shows the document's own IUMS stamp and term label against the current term (AU2-30); the user may proceed only via an explicit, acknowledged choice that sets term validity themselves — otherwise re-pick or manual entry. Never silent (a TE student's only source may legitimately be one term old — AU2-30 models exactly this). **The acknowledged-override is a design HYPOTHESIS** — D1 blocks at E5 and D2 offers a persistent stale marker; the divergence is recorded for the T2/E5 comparison |
| E6 wrong-department document | Import stops: shows the document's programme heading vs the expected department (MPE's page serves a Spring 2022 routine headed Civil Engineering — AU2-31); routes to manual entry |
| E7 wrong-typed / image-only document | 0 extractable characters → "this document has no text layer" + manual entry (the Feb 2025 image PDF, AU2-22; ARCH's 2013 prospectus, AU2-32); photo/OCR import is deferred scope anyway (D-011) |
| E8 no published source | Not an in-app error: departments that publish nothing (SoB/Ed — AU2-14) get guidance copy only — "your department publishes no routine; add classes manually" |
| Exam superseded (E4) | The exam entry shows a superseded state with the revision's date; the Today exam item reflects the *current* entry, never the stale one (AU2-16/17: exam routines get revised by fresh notices) |
| University closure (E9) | Closures are user-entered schedule exceptions applying to the affected days; no subscribable feed exists or is implied (AU2-12: AUST announces closures as ad-hoc notices) |
| Mixed-script data | Course/teacher fields render Bangla+English mixed content natively; no field assumes one script (E12 stress fixture; OP-09 floor; A-5) |

**Error-state discipline (R-D3e mitigation):** every import error surfaces the document's own facts (stamp, term, programme heading) — provenance as the trust device (aust-context-r2 conclusion 2; import trust is visibly conservative); every error ends in a working path (manual entry is always first-class), never a dead end; no error state auto-discards or mutates user data.

---

## 5. What this concept deliberately does NOT show (calm discipline)

Per the G2 brief §2.3 D3 non-display list, §8 non-goals, and the task's explicit constraints:

1. **No invented commute or departure times.** No travel estimates, no "leave by", no prep-time defaults, no transport content of any kind. Route data exists only inside scanned, dated notices (AU2-15/AU2-18/19); OP-07 is DEMOTE; the exploratory PR's commute planning is not approved scope. The only time statement anywhere is time-until-event, derived from the stored schedule (§2.3).
2. **No location or sensor use, ever.** Context is clock + local data only (privacy floor, §2.3; D-004).
3. **No notifications beyond user-set class/exam reminders.** No re-engagement push, no "morning brief" notification, no evening nudge, no daily digest, no marketing. A reminder exists only because its user created it; permission is requested at that moment (TF-23); no "guaranteed" wording anywhere (strategy-validation-r2 §7 overclaim non-goal).
4. **No grades/CGPA charts, focus statistics, SR queue, or module catalog on Today** (G2 brief §2.3/§4.2; "A dashboard is not a warehouse" — DESIGN.md; RR2-62 "slopified — less was more"; AR-01).
5. **No attendance percentages, targets or eligibility framing on the daily surface** — only the marking state; the self-entered target and its uncertainty live in S5 (D-009; AU2-01/02; official-eligibility/badge non-goal). Attendance and eligibility copy never encourages unsafe skipping ("safe bunk" framing is a non-goal — GR-08 implication; discovery OP-03).
6. **No streaks, guilt, shame copy, leaderboards, competitive minutes or punitive points** (AR-05/06/08, AR-13, AH-05; DESIGN.md "no parasocial pressure, punitive reminders").
7. **No urgency manufacturing:** no badge counts, no red-dot theater, no "don't miss!" copy; ranking is time-sensitivity only (R-D3a).
8. **No mascot on the context surface.** The no-character control is the default configuration (G2 brief §3.1); mascot exploration is a separate optional sub-track that never gates or delays anything, and the no-character alternative stays first-class.
9. **No AI branding.** Import is described as on-device text extraction with review — accuracy language only (review-mining-r2 §5.7: zero explicit AI mentions in the sample — a sample observation, not attitude evidence — and import trust matters more than AI branding).
10. **No social features, feeds, accounts, or network dependency** (strategy-validation-r2 §7; D-012 no-account/no-ads execution posture; ClassCue's AdMob-vs-data-safety discrepancy is the documented counter-position — phase2-synthesis §2.1, advertised/untested).
11. **No fabricated social proof, personas, or "students like you" content** (AGENTS.md anti-fabrication).
12. **No section-sharing surfaces in first-run core flows** (D-018: staged pilot, owner-gated, post-core only).

---

## 6. Module placement (PROVISIONAL)

**Provisional per E-4 and OP-05(d): module prominence decisions wait for the G0 v1 UX walkthrough and any owner-supplied v1 usage data.** The table below is a placement *hypothesis*, not a decision; it will be revisited when that evidence exists. G0's baseline suite is green (156/0, a4bbee9 — D-015), but the UX walkthrough does not exist yet.

| v1 module (D-015) | Placement in D3 | Rationale |
|---|---|---|
| Timetable | Promoted into the core: Week (S2) + Schedule editor (S3) + Today's first item | The daily job's substrate (OP-01 STRENGTHEN; D-018) |
| Attendance | New core surface S5 + between-classes quick mark + wrap-up/recovery backfill | OP-03-state; D-009; T3/T4/T5 |
| Exams | Core surface S6 + Today exam item | J6 — D3's strongest forward job |
| Tasks | Library, but dated tasks surface as bounded Today deadline items | J6 partial; the data exists, the daily surface stays bounded |
| Grades/CGPA | Library only; 3.50 line relabelled as user-set goal (D-010/D-017) | OP-05 obligation: retain and correct, never lead |
| Notes | Library only | Term-frequency module; prominence unverified |
| Focus timer | Library only | Same |
| Spaced repetition | Library only | Same |
| Reminders | Settings; v1 reminders migrate; the product's only notification class | §5 |
| Export/backup | Settings (Library-adjacent) | TF-40/TF-41; portability as a trust feature (RE-DR08, AM-07) |

Standing rules: no module becomes a top-level Today card by default (G2 brief §4.2); every module is reachable in every mode through the one Library path (§4.1); no module may depend on a transient context state (§4.1).

---

## 7. Accessibility (G2 brief §7.2 floor; OP-09 cross-cutting)

1. **Reduced motion.** A context-mode change is a content swap; with reduced-motion enabled it is an instant replacement — no transition is required to understand that the surface re-composed. Mode identity is carried by a text label, never by motion or color alone (no color-only status encoding; shape + text labels — G2 brief §7.2; AH-07: muted palette ≠ accessible; AR-08 pale-color readability complaint).
2. **Screen-reader narration of the brief.** Today has a defined linear reading order: the mode statement first ("Before your first class"), then items in display order, each item's why-line read as part of the item. The natural-language rule lines (R-D3b mitigation) are the narration — the brief is speakable by construction. Countdown values announce on focus, not continuously (a per-minute live region would be noise — design hypothesis, to verify with screen-reader users; §10).
3. **Large text.** The ≤3-item list reflows vertically; no fixed-height cards, no horizontal clipping. The grid surfaces (Week) are where large text bites hardest, and they are secondary in D3 — the list-first IA is this direction's accessibility advantage over a spine-first home (R-D2a contrast); it must still be verified on device.
4. **Bangla/English mixed content.** Data fields render mixed script natively (the E12 stress variant is an acceptance test, not a claim about real routine content — it is labeled synthetic beyond verified routine content per the G2 brief §5); no Bangla UI default is assumed (A-5; OP-09(b): preference unverified); UI language follows system locale, content language follows content.
5. **Low-end devices.** All context computation is trivial local derivation (clock vs. stored rows; no heavy ranking loops); evaluation on at least one low-end Android device is required before any performance claim (BD-02; G2 brief §6 protocol note).
6. **Verification status: unexecuted.** No screen-reader, large-text or low-end runs exist; all of the above is design intent, marked missing validation (E-5).

---

## 8. Falsification hooks vs task scripts T1–T5 (G2 brief §6 — unexecuted protocols)

| Script | What D3 must demonstrate | What kills or shrinks D3 |
|---|---|---|
| T1 (next class; forward probe; repeats on E3 and E4) | The first item answers "when and where is your next class" (room + time) as fast as D1's single object — including after the E3 cancellation and during the E4 exam week; the unprompted probe ("what else today / this Thursday") is answerable from Today's remaining items or one gesture to Week | Mode label or why-lines add lookup time vs D1/D2 (the §2.3 falsifier: the companion layer is noise → strip to D1/D2 behavior); stale first item after E3; blank/confusing surface on E4; probe unanswerable |
| T2 (import; catch and fix 2 wrong rows) | Identical Alternative-B import behavior: both wrong rows caught and corrected; zero silently accepted wrong rows; participant can state what will and will not be imported; section correctly selected | Any unreviewed wrong row saved; section mis-selected; participant cannot tell reviewed from unreviewed rows; the context layer distracting from review (a D3-specific failure signal) |
| T3 (mark attendance; one unknown, one cancelled) | The between-classes quick mark and wrap-up backfill serve T3: the unknown class is left **unrecorded**; the cancelled class is not offered as a present/absent choice; undo is used | Forced binary on the unknown class; cancelled class presented as a choice; no undo; mark applied to the wrong class (RR2-51 state-confusion family) |
| T4 (explain the denominator) | The why-line discipline extends into attendance: the participant explains what counts, what is excluded and what is unknown, and identifies the threshold as self-entered with explicit uncertainty (D-009; AU2-01/02 conflict) | Participant believes the app states official AUST policy; denominator unexplainable; cancelled or unrecorded classes silently counted (R-D3c) |
| T5 (return after a week) | M5 recovery discovered unaided; backfill or explicit unrecorded without distress; no data overwritten or lost; participant's own words contain no shame/guilt language | Blank-slate treatment of the gap; streak/guilt copy surfacing; backfill impossible (RR2-28); recovery requires help → J9 demotes to a state within D1/D2 (G2 brief §2.3) |

Standing D3 falsifiers from the G2 brief §2.3, restated as this concept's own kill conditions: corpus tests where attention items mis-fire on cancelled classes (RR2-51-family state confusion), stale imports (E5–E7) or exam weeks (E4) → the situation-awareness logic is untrustworthy; ranked items adding task time versus a plain chronological list in matched tasks → the companion layer is noise. Comparison discipline: matched fidelity vs D1/D2 on the same fixtures (§5) and the same scripts (§6), no-mascot control first (§3.1).

---

## 9. Originality statement (G2 brief §7.1 — originality audit row)

No screen, layout, wording, mascot or visual system imitates a recognizable proprietary interface; this concept specifies no visuals at all. Nearest documented comparators and the deliberate differences:

| Comparator (evidence) | Advertised behavior (all **advertised, untested**; AUST adoption UNKNOWN) | Deliberate difference |
|---|---|---|
| PreConnect (RE-D05; RE-DR13/14) | Today-snapshot with cache-first local data; "ease of finding information" review anchor; calm-overview positioning language | No login/account; no campus-services surface; bounded attention items with visible derivation rules; no commute/transport content; offline-normal by construction |
| ClassCue (RE2-D01+; RE-D13) | On-device scanning, section schedules, attendance, sharing, no account, 58-university lists incl. AUST; AdMob disclosure vs data-safety label discrepancy | No ads (the D-012 counter-position); text-PDF-first import with provenance surfacing, not photo/OCR-first (D-011); no preset thresholds (D-009); unrecorded as a first-class state; no sharing in first-run (D-018) |
| Schedo (RE-D09; GR-08) | Attendance/bunk tracking praise (7 of 10 sampled, mostly undated reviews — anecdotal, non-representative; review-mining-r2 §5.5, corrected §8) | No bunk-forecast or skip-adjacent framing; attendance is state + self-entered target with uncertainty |
| My Study Life (RE-D02) | Schedule scanning, premium-gated (RR2-30/34/38) | Free daily core; paywalling daily basics is the documented sharpest irritant this concept counters (review-mining-r2 §5.1) |
| Notice (RE2-D15) | Routine/notice/chat app with advertised pigeon mascot "Pidgie" and networked CR-room/chat backend | No mascot on core surfaces (no-character control is default); no chat, no backend, no networked features |
| Structured (AM-03) | One chronological schedule; "uncongested week view" request anchor (RR2-56) | Different IA root: bounded context items, not a spine; the week is secondary |
| Loop / Microsoft To Do listings (AM-07/AM-10) | "Compassionate return" / reset-without-shame patterns — the J9 hypothesis sources | Recovery designed as unmarked-state honesty with undo, not a productivity "reset" feature |

PreConnect's calm-daily-overview language is *positioning*, not tested behavior; nothing here copies its screens, and its calm claim is not evidence of calm. All comparator mechanisms carry the standing advertised/untested qualifier. The concept's own voice is factual, derived-state language — "3 classes, 2 marked, 1 unrecorded" — with no gamified or marketing register anywhere.

---

## 10. Open questions for the validation study (owner-gated; D-014 authorized, not executed)

**Context-rhythm assumptions (the concept's largest unverified surface — the G2 brief's warning applies):**
1. When do students actually open a schedule app — morning before first class, between classes, evening, or ad hoc? No time-of-day usage evidence exists in the frozen base. If opening is ad hoc, the three-moment layer collapses to a single "now" composition (§1 ASSUMPTION) — the modes must be confirmed or cut.
2. Does an evening wrap-up correspond to any real student behavior, or is it an invented ritual? Nothing in the evidence base observes a day-closing moment.
3. Is the recovery threshold (≥2 days, proposed) and its single-item presentation right — or does J9's "occasional" frequency fail to justify a home-layer item (G2 brief §2.3 falsification)?
4. Is the between-classes gap length useful information or noise?

**Attention-layer comprehension (R-D3a/R-D3b):**
5. Can participants explain why items appear and in what order (T4/T5)? Does the why-line add comprehension or clutter?
6. Does the ≤3-item cap hold on crowded days, E4 exam weeks and E3 post-cancellation days (T1)?
7. Does time-until-class reduce wrong-room/wrong-time errors versus the participant's current tool (T1's comparative baseline — success is measured against the incumbent artifact, not an absolute)?

**Attendance (D-009 / R-D3c):**
8. Is per-class quick marking tolerated labor, or rejected as more work than value (OP-03(c) falsifier: ≥6 of 8–10 rejecting)?
9. Can participants explain the denominator after seeing the state model (T4)?

**Import / setup:**
10. T2 on the synthetic corpus: zero silently accepted wrong rows; correct section selection; term validity understood. Real-document revalidation waits for owner-supplied redacted samples (phase2-synthesis §7; corpus is synthetic — A-4).
11. Notification-permission conversion when requested at first reminder creation (TF-23 timing — design hypothesis).

**Returning v1 users:**
12. Can a returning v1 user find grades/tasks/notes unaided via the Library path (G2 brief §4 item 6)? A returning-user walkthrough task is *proposed* for the protocol — an owner decision, not a current script.

**Platform / language:**
13. Bangla UI preference — unverified (A-5; OP-09(b)); no default assumed.
14. Mixed-script (E12) and large-text rendering on the low-end device matrix (BD-02; TF-26 and technical-feasibility.md §12 item 3).
15. Widget mirroring of the first item (TF-27/TF-28 physics) — a later surface, deliberately outside this concept's core.

---

## Self-audit (author's, not independent acceptance)

- **No new evidence created.** Every evidence ID cited exists in the frozen 2026-12-29 base (the G2 brief's input list) or the decision log (D-009…D-018); round-1 IDs (AR-01/03/05/06/08/13, AH-05/07, BD-01–20, RE-D02/04/05/06/09/11/12/13, RE-DR08/13/14, GR-07/08, AU-04/05/06) are cited only as they appear quoted in the round-2 files and the G2 brief. No user preferences, frequencies, quotes, personas or satisfaction claims were invented; all JTBDs and frequencies are labeled unvalidated; competitor statements carry advertised/untested; AUST adoption of every comparator is UNKNOWN.
- **ASSUMPTION / hypothesis labels:** the three-moment context layer (§1), the recovery threshold (§2.3, §3e), the exam horizon (§3b), the 3-item cap (§2.3), countdown announce-on-focus (§7.2) — all labeled design hypotheses inline, all listed in §10 for the validation study.
- **Scope discipline held:** no commute/departure computation, no location, no sensors, no notifications beyond user-set class/exam reminders, no mascot on core surfaces, no section sharing in first-run, no OCR, no accounts — per D-011, D-018 and the G2 brief's non-display list (§5).
- **Read-only except this file;** no git commands; no product code, tokens or visuals. This is one of three matched-fidelity directions, not a selection; finalization requires the Excellent gate and explicit owner sign-off (AGENTS.md; G2 brief §7.9).
- **Known limits:** zero participants (E-5) — nothing here is student-validated; the G0 UX walkthrough is still pending (E-4), so module placement stays provisional; the corpus is synthetic (A-4); the task scripts are unexecuted drafts. No sibling direction files (D1/D2) existed under docs/design/ at time of writing; this concept was constructed independently from the G2 brief §2.3, so matched-fidelity comparison remains fair.
