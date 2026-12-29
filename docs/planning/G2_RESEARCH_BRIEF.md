# G2 research brief — product/experience design direction study (DRAFT, PLANNING)

**Date:** 2026-12-29 (Asia/Dhaka). **Author:** Workstream W2 subagent (G2 design-research brief preparation), under AGENTS.md planning rules. **Status:** DRAFT brief for owner review.

**What this file is:** the brief that G2 (product/experience design) will execute *after* the owner approves scope. **What this file is not:** G2 work. It contains no visuals, no mockups, no selected concept, no mascot concept, no numeric design decisions (colors, fonts, spacing, motion values are later work), and no design acceptance. Every competitor statement below carries the standing qualifier: **advertised / untested** (publisher listing or policy text, not verified shipped behavior; AUST adoption of any comparator is UNKNOWN).

**Inputs consumed (evidence base, frozen 2026-12-29):** docs/planning/DESIGN.md, docs/planning/START_HERE.md, docs/research/2026-12-29/discovery-synthesis.md, phase2-synthesis.md, strategy-validation-r2.md, review-mining-r2.md (incl. §8 corrections), adjacent-market.md, technical-feasibility.md, aust-context-r2.md (routine/policy rows), direct-market-r2.md (Notice row RE2-D15 and synthesis). G1 status at time of writing: **CONDITIONAL**; zero student participants exist (phase2-synthesis.md §1). Nothing in this brief is student-validated.

---

## 1. Entry criteria and pre-approval assumptions

### 1.1 Entry criteria — what must be TRUE before G2 starts

| # | Criterion | Why it gates G2 | Evidence |
|---|---|---|---|
| E-1 | **Owner explicitly approves G2 scope** (what G2 may explore and produce), separate from this brief's acceptance | START_HERE G2 row; AGENTS.md: no product design finalization before gate + owner approval | START_HERE.md workstreams; AGENTS.md |
| E-2 | **Owner decides (or explicitly defers with bounds) the MVP direction** among the three presented alternatives — A: next-class shell around v1; B: setup-cost killer with section sharing; C: refine v1 only | The three IA directions in §2 assume a daily-class surface exists; Alternative C has no new daily surface, so under C the direction study collapses toward v1 refinement. Choosing directions before this decision would prejudge an owner decision | strategy-validation-r2.md §6 ("No winner is chosen or recommended — that is an owner decision"); phase2-synthesis.md §3 |
| E-3 | This brief is accepted (or revised and re-accepted) by the planning lead / owner | G2 must not inherit an unreviewed brief | AGENTS.md planning hygiene |
| E-4 | **G0 v1 UX walkthrough evidence exists before any v1-module-prominence decision.** G2 may design progressive-disclosure shells (§4) before this, but must not finalize module placement/prominence without it | OP-05 verdict: "module prominence decisions wait for v1 baseline evidence"; G0 is PARTIAL (measured analyze/test with 155 pass / 1 unattributed failure, no walkthrough) | strategy-validation-r2.md §3 OP-05(d); phase2-synthesis.md §5 G0 row and §2.9 |
| E-5 | **Owner authorizes student recruitment (and accessibility-tester recruitment) before any usability testing executes.** Until then every task script in §6 remains an unexecuted protocol and G2 concept evaluation is desk/heuristic only, with that limitation stated on every artifact | Zero participants; owner declined recruitment in round 1; "the only path to an honest Excellent gate" | phase2-synthesis.md §5/§6.4; discovery-synthesis.md §Explicit non-goals |
| E-6 | G1 CONDITIONAL status and its open items (attendance policy conflict, Bangla OCR gap, ClassCue AdMob-label discrepancy, no student validation) are carried into G2 as explicit constraints, not silently dropped | Substantive changes re-open gates; G2 cannot be *finally accepted* while grounding evidence is missing | phase2-synthesis.md §5/§6; START_HERE.md ("G2/G3 cannot be finally accepted until dependencies and requirements are grounded") |

### 1.2 Assumptions this brief makes WITHOUT approval (assumptions, not decisions)

- **A-1:** The owner-confirmed constraints hold (Android-first with iOS compatibility planned, AUST-first, free, no ads, offline-first, no paid backend at launch, v1 not disposable). These are owner-confirmed positions (START_HERE.md), not this brief's choices.
- **A-2:** G2 explores the daily-core job cluster (next class, manual schedule + exceptions, attendance state model — OP-01, OP-02-manual, OP-03-state) as the IA center. This is an exploration assumption consistent with Alternatives A and B; if the owner picks C, §2 must be re-scoped before execution.
- **A-3:** The v1 Flutter codebase remains the foundation for planning purposes. The baseline question (material_ui deprecation cost, failing test) is a G3 question with evidence in hand; no G2 artifact may assume v1 flows are defect-free.
- **A-4:** The schedule test corpus (§5) is **synthetic** until the owner supplies redacted AUST documents; no real teacher/student names or reproduced documents.
- **A-5:** Bangla/English **mixed content** handling is an acceptance floor (OP-09 verdict: cross-cutting, not a feature). Bangla *UI* preference is unverified; no G2 artifact may assume it.
- **A-6 (conditional on D-009):** Attendance thresholds stay **self-entered targets with explicit source and uncertainty**; no official preset, ever, until the 70% vs 60% conflict is closed by an authoritative source (AU2-01 vs AU2-02; phase2-synthesis §6 item 3).
- **A-7 (conditional on OD-03/OD-05):** unless the owner decides otherwise at the OD-03/OD-05 decisions, this brief assumes import research covers the **text-PDF path** (documented feasible for published department routines — aust-context-r2.md §Lead desk pass 2, AU2-27–29) and that photo/OCR import and BYOK AI stay out of G2's IA scope pending the Bangla-OCR device test (phase2-synthesis §6 item 1; TF-03/TF-06).
- **A-8:** A mascot may be explored as an optional overlay only (§3); no G2 artifact assumes mascot value.

---

## 2. Three IA direction briefs (research directions, not designs)

Framing inherited from discovery-synthesis.md §Design exploration brief: the daily flow is to be tested as an **information-architecture problem**, not visual polish; these three directions are "researchable alternatives, not approved layouts"; competitor screens must never be cloned. Per DESIGN.md §Required exploration, at least three substantially distinct directions are required before any design decision, compared with low-fidelity task prototypes rather than screenshot beauty.

Each direction below states: hypothesis, jobs served (OP/JTBD IDs from strategy-validation-r2.md §4 — all JTBDs are **unvalidated**, frequency is hypothesis), what it deliberately does NOT show (calm discipline), key risks, and falsification evidence. All three must be produced at matched fidelity in G2 so comparison is fair.

### 2.1 Direction D1 — Next-event-focused home ("the one thing now")

**Hypothesis.** The dominant daily job is a single question — *what is next, when, where, and has anything changed* — and a home that answers exactly that in one glance, with everything else one deliberate step away, is the calmest and fastest surface. The screen's primary object is the next event (class, gap, or "done for today"), plus just enough state (change/cancellation flag, room, time-to-leave) to be trustworthy.

**Jobs served.** J1 (find next class now — time, room, section), J2 (know a class was cancelled/moved before leaving — via change state on the next-event object, not a buried list), J3 partially (post-class quick attendance mark as a secondary affordance, never the home's primary object). Opportunities: OP-01 (STRENGTHEN — the core daily job), OP-04 as merged quality bar (the home's answer must survive cancellation/reboot/OEM states; widget mirrors the same single answer — the RemoteViews snapshot model fits a single next-event payload, TF-27/TF-28). Adjacent hypothesis AH-01 ("calm day agenda: visible next class/time/room, today's upcoming classes, tasks only when relevant") is the family this direction narrows to its minimum.

**What it deliberately does NOT show.** No week grid, no grades/CGPA charts, no exam list, no attendance statistics, no focus/notes/SR/tasks modules, no bus, no social or engagement surfaces, no mascot interaction on the home (mascot never gates, §3). Nothing aggregate is a home card; module access is via progressive disclosure (§4). Empty-day and "no schedule yet" states are first-class designs, not blanks.

**Key risks.**
- **R-D1a:** Under-serves forward-looking jobs (J6 — what's coming; spikes before midterms/finals). One next-event answer may force extra navigation exactly when stress peaks.
- **R-D1b:** The single answer is wrong the moment a cancellation is missed — the direction concentrates all trust in one object; stale state is maximally visible (J2; widget-time staleness is a documented round-1 complaint — RR-10 as cited in strategy-validation-r2.md §3 OP-04(a); round-2 widget themes RR2-52/RR2-56).
- **R-D1c:** Widget freshness physics: a mirrored single answer degrades at the ≥30-minute periodic floor unless per-class-boundary alarms drive updates (TF-28; TF-32 shows iOS timelines fit this pattern; both are Android/iOS constraints, not design choices).
- **R-D1d:** If current tools already give a ≤10 s next-class lookup with satisfaction, this home is parity, not value (OP-01's own falsifier).

**Falsification evidence (what would kill or shrink it).**
- The OP-01 observation study (6–10 students, current tools, timed): median ≈ ≤10 s lookup, near-zero errors, stated satisfaction → the home adds no measurable value over the incumbent artifact; direction survives only as table stakes (strategy-validation-r2.md §3 OP-01(c)).
- Task T1 (§6) at scale: D1 slower or more error-prone than D2/D3 on crowded days, after cancellations, or for "what's after next" probes → the one-glance claim fails.
- Corpus tests (E3/E4, §5): a cancelled or exam-displaced day renders a confusing or blank home → the single-object design fails the trust principle (DESIGN.md: "highlight actual actionable state").

### 2.2 Direction D2 — Timeline-oriented experience ("the day/week as a chronological spine")

**Hypothesis.** Students already think in the timetable's own structure — a week that starts Sunday, 50-minute periods from 08:00 (the verified IUMS grid, AU2-13/AU2-24) — so a chronological spine (today, then the week) maps the incumbent artifact onto the app with near-zero learning. The spine answers J1 *and* forward-looking jobs in one structure: today's sequence first, the full week one gesture away, exceptions (cancellations, make-ups, exam weeks) shown as state *on* the affected slots.

**Jobs served.** J1 (next class within today's sequence), J2 (changes visible on the timeline where they happen), J5 (change one occurrence without breaking the term template — the spine is where per-instance edits live), J6 (see what is coming — the direction's core bet), J4 partially (a new term's routine lands on the same spine, preserving term validity). Opportunities: OP-01 (as today view), OP-02-manual (exceptions/term validity are the evidence-backed core: RR-03/RR2-32 single-day cancellation requested since 2019, RR2-14 semester-rollover friction, RR2-51 duplicate-entry pain for same-class-two-times). Comparator behavior is *advertised/untested*: Structured markets one chronological schedule (AM-03) and reviewers ask for an "uncongested week view" (RR2-56) and appreciate timelines while wanting a real alarm (AR-03) — these are anecdote anchors, not validation.

**What it deliberately does NOT show.** No module cards, no grades/CGPA, no focus/SR/notes, no attendance dashboards, no bus, no social. Time-less items (undated tasks, notes) stay off the spine by default rather than being forced into false time slots (hypothesis from AH-01/AH-09 family: "allow unscheduled tasks without forcing false precision" — AM-03-derived, untested). The spine is **bounded**: it shows the term's schedule, not an infinite calendar feed; and density discipline is explicit — a full 12-slot × 6-day week is 72 cells, exactly the "warehouse" anti-pattern (DESIGN.md: "A dashboard is not a warehouse"; RR2-62 "slopified — less was more"; adjacent anti-pattern: "turning today's screen into a feature catalog", AR-01/AM-03/10). How the spine collapses dense days into readable summaries is a research question for G2, deliberately not answered here.

**Key risks.**
- **R-D2a:** Density/clutter — the structural risk that a week spine becomes the dashboard-everything the project forbids; readability under large text and small/low-end screens is the failure mode (AR-08 pale-color readability; AH-07: muted palette ≠ accessible).
- **R-D2b:** Semester edges and exceptions corrupt a rigid spine: one-day cancellation (RR2-32), rollover (RR2-14), exam-week substitution (AU2-16/AU2-17: exam routines get revised by fresh notices — effective-date handling), holidays (AU2-12).
- **R-D2c:** Learning-structure assumption is untested: no evidence yet that AUST students *want* the grid inside an app versus the photo/PDF they already carry (strategy-validation-r2.md §5: gallery photo is a zero-maintenance incumbent; usage UNKNOWN).
- **R-D2d:** Widget/alarm engineering is heavier for a spine-shaped answer than a single next-event answer (TF-27/TF-28 RemoteViews constraints).

**Falsification evidence (what would kill or shrink it).**
- T1 (§6, including its forward-look probe): scanning a full spine is measurably slower/more error-prone than D1's single answer for J1 across fresh, crowded and post-cancellation fixtures, *and* the J6 advantage does not materialize (students do not use the forward view in task flows) → the home should not be a spine; demote the week to a secondary view.
- Observation/interviews (when authorized): students with CR-shared or photographed routines report never consulting a week view inside any app → J4/J6 demand insufficient for home placement (requires student validation; OP-01's observation study covers part of this).
- Corpus tests (E1/E2/E10): overlaps, spanning labs, or term-boundary fixtures render ambiguously on the spine → the mapping-to-mental-model hypothesis fails where the format is irregular.

### 2.3 Direction D3 — Context-first academic companion ("what matters right now")

**Hypothesis.** The daily job is broader than classes: a small, bounded set of *attention items* — next event, an impending exam/deadline, an attendance situation that needs action, a "you were away, here is how to catch up" state — ranked by time-sensitivity and nothing else. This is a companion that notices the student's situation (returning after absence, exam week, a cancelled day) rather than merely displaying data. The discipline that keeps it calm: a hard cap on how many items may ever appear, natural-language explanations for why each item is shown, and no urgency manufacturing.

**Jobs served.** J9 (recover after missing days without shame or lost data — anchors BD-08/AM-10/AR-07 as cited in strategy-validation-r2.md §4), J2 (changes surface as situation changes), J3 (attendance attention state), J6 (upcoming exams/deadlines — the direction's strongest forward job). Opportunities: OP-03-state (attendance needs action, e.g. unmarked streak of classes — never a verdict), OP-01 (the next event is simply the first item). The "compassionate return after a gap" pattern is a comparator hypothesis from Loop/Microsoft To Do listings (AM-07/AM-10 — advertised, untested).

**What it deliberately does NOT show.** No grades/CGPA charts on any main surface, no focus-timer statistics, no SR queue, no module catalog, no mascot mood as content, no engagement metrics of any kind — no streaks, no guilt copy, no leaderboards, no competitive minutes (strategy-validation-r2.md §7 non-goal table: AR-05/06/08, AR-13, AH-05; DESIGN.md: "no parasocial pressure, punitive reminders"). Attendance items must never imply official eligibility (A-6; AU2-01/02 conflict; non-goal: "Official exam-eligibility or Dean's List badges/presets").

**Key risks.**
- **R-D3a:** Ranking mixed item types manufactures urgency — the exact dark-pattern drift DESIGN.md forbids ("highlight actual actionable state not urgency for its own sake"); the direction is the closest of the three to dashboard-everything and must be policed hardest.
- **R-D3b:** Opacity: if students cannot explain why an item appeared, trust collapses (DESIGN.md trust principles; review evidence on trust fragility: RR2-06 ClassCue data-loss anecdote — unverified — and §5.3 of review-mining-r2.md: data trust is fragile and remembered).
- **R-D3c:** Attendance "needs attention" logic depends on the denominator problem (AU2-01 vs AU2-02) and on excluding cancelled classes from counts; a wrong denominator is a silent policy claim (OP-03 falsifier: ask students to explain the denominator).
- **R-D3d:** Most opinionated direction → largest divergence from v1 (v1 users, if any exist, face the biggest reorientation; G0 walkthrough pending per E-4). Also the most explanation-heavy design (why each item exists), which costs comprehension on first use.
- **R-D3e:** Ranking logic is the most engineering-heavy home; complexity leaks into empty/error states.

**Falsification evidence (what would kill or shrink it).**
- T4/T5 (§6): participants cannot explain why items appear or in what order; or ranked items add task time versus a plain chronological list in matched tasks → the companion layer is noise; strip to D1/D2 behavior.
- Corpus tests: attention items mis-fire on cancelled classes (RR2-51-style state confusion), stale imports (E5–E7), or exam weeks (E4) → the situation-awareness logic is untrustworthy.
- If J9's frequency hypothesis ("occasional") holds after validation, a dedicated home layer for recovery over-serves a rare job → recovery becomes a state *within* D1/D2 rather than its own surface (requires student validation).

**Comparison discipline (all directions).** Matched fidelity; the same fixtures (§5) and the same task scripts (§6); the no-mascot control (§3) applies identically; v1-module access paths (§4) designed in every direction. Per DESIGN.md, evaluation covers speed, comprehension, trust, mistake/recovery, density, accessibility, calmness, perceived usefulness, intent to return — with results or clearly marked missing validation.

---

## 3. Mascot protocol and the mandatory no-character control

**Standing verdict.** OP-08 is DEMOTED to a G2 design variable with a **mandatory no-character control** (phase2-synthesis.md §3; strategy-validation-r2.md §3 OP-08(d)). A mascot is not a product opportunity, never gates core utility, and must never slow a core task or invade screens (AH-05; adjacent anti-patterns; DESIGN.md mascot section). A mascot is also **not novel in this market**: the BD comparator Notice (The Code Brewery) advertises a routine/notice/chat app whose listing includes a mascot — "Pidgie, our friendly class pigeon" (RE2-D15, direct-market-r2.md; phase2-synthesis.md §2.3). All Notice claims are advertised/untested; site unreachable at retrieval.

### 3.1 The no-mascot control condition (non-negotiable)

1. Every concept, prototype and usability task in G2 runs first in a **no-character configuration**. Mascot variants are overlays added to an already-complete, already-testable design.
2. Every usability task that runs with a mascot present runs matched (same fixture, same task) with it absent; preference is never measured by aesthetics alone (OP-08 falsifier: mascot variants add task time or reduce perceived calm versus control → ship off by default or not at all).
3. Users can hide/disable the mascot entirely; hiding it must not remove any functionality (DESIGN.md; adjacent anti-pattern: forcing a mood/mascot interaction to see the next class — AR-01).
4. The no-character alternative is a first-class deliverable, not a fallback (DESIGN.md: "a no-character alternative" is required in the mascot exploration).

### 3.2 Mascot exploration protocol (executed later, only as an optional G2 sub-track)

- **Originality bar raised by the market:** because Notice already advertises a friendly pigeon mascot (RE2-D15), originality screening must explicitly exclude bird/pigeon-class concepts and any near-"friendly class pigeon" framing, in addition to the general prohibition on copying known characters (DESIGN.md). Preliminary trademark/domain screening (not legal clearance) per concept.
- **Minimum set:** at least 3 distinct original character concepts plus the no-character alternative (DESIGN.md). Abstract, symbolic, creature or object-inspired forms are all open; no winner is presumed. This brief specifies none.
- **Optional and never blocking:** mascot exploration never blocks or delays any task, prototype or usability session (schedule it as a separate track; if time or budget runs short, it is the first thing cut, and that cut is recorded).
- **Expression and ethics:** poses for welcome, focus, completion, rest, supportive setback, notification/quiet mode — with **no shame for missed classes or grades**; no guilt, streaks, punishment, leaderboards or paid bait; XP/progression, if any, optional, idempotent, derived from meaningful achievements; a no-gamification alternative designed in parallel (DESIGN.md; strategy-validation-r2.md §7).
- **Accessibility and motion:** reduced-motion/static fallback for every state; screen-reader behavior defined; recognition must survive black/white and 24–48 dp avatar/launcher/widget sizes (DESIGN.md evaluation criteria).
- **Performance budgets:** offline operation, battery/frame/asset-size budgets; original assets with tracked provenance and licenses only.
- **Validation:** all preference claims require owner-authorized student testing (blinded preference and matched-task testing where possible, per DESIGN.md). Zero participants exist today; no mascot preference may be asserted from desk evidence.
- **Anti-fabrication:** no concept in the eventual exploration may be described as student-preferred, warm, or calming without observed test evidence.

---

## 4. v1-preservation constraint (progressive disclosure, not dashboard clutter)

**The verdict G2 inherits.** OP-05 is DEMOTED from opportunity to **retention/migration obligation**: "keep data and access, fix policy errors (AU-06), but module prominence decisions wait for v1 baseline evidence" (strategy-validation-r2.md §3 OP-05(d); phase2-synthesis.md §3: "an obligation, not an opportunity"). The owner constraint that v1 is not disposable stands (START_HERE.md); v1 breadth (grades/CGPA, exams, tasks, notes, focus, spaced repetition) is a *potential* differentiator pending v1 baseline and user evidence (phase2-synthesis.md §2.1) — not a layout instruction.

**What this means for every G2 concept:**

1. **Every v1 module stays accessible in every direction.** Grades/CGPA, exams, tasks, notes, focus timer and spaced repetition must each have a defined, discoverable, consistent home in D1/D2/D3 (DESIGN.md: "consistent paths, progressive disclosure"). No concept may orphan a module or make it dependent on a transient state.
2. **No module becomes a top-level dashboard card by default.** The daily surface answers the daily job; module depth is reached by progressive disclosure. This is the explicit instruction inherited from the design exploration brief ("Keep grades/tasks/exams/notes/focus accessible without making every module a top-level dashboard card" — discovery-synthesis.md §Design exploration brief) and DESIGN.md ("A dashboard is not a warehouse").
3. **Prominence decisions wait for evidence.** Per E-4 and OP-05(d), where a module sits (second-level tab vs deeper) is provisional in all G2 concepts until the G0 UX walkthrough and any owner-supplied v1 usage data. Concepts must mark module placement as provisional.
4. **Preservation includes correction, not just retention.** v1 carries a policy error: the 3.50 "Dean's List" chart line conflicts with the official 3.750 CGPA threshold on the Controller of Examinations page (AU2-01; AU-06 as cited in strategy-validation-r2.md §3 OP-05(b) and phase2-synthesis.md §2.5). If OD-02 (D-010) is approved, G2 concepts show the line relabelled as a user-set personal goal, never as an honor; until the owner decides, concepts must mark the line's placement and label as **provisional** and visibly flag the 3.50-vs-3.750 policy conflict rather than resolving it by design (phase2-synthesis.md §6 item 2).
5. **Data integrity constraints on design.** No concept may imply destructive migration or data reset; designs for module surfaces must assume legacy v1 data arrives intact (export-first, v1 keys preserved until owner-approved deletion — technical-feasibility.md §8/TF-40/TF-41; migration tests must cover fresh install, upgrade, backup-restore and reinstall states). Reaching a module with old data must not render a blank or broken state (empty-state requirements, §7).
6. **Every concept documents the returning-v1-user story:** a walkthrough of how an existing user finds their grades/tasks/notes in the new IA, as part of the concept's flow set, before any usability claim.

---

## 5. Synthetic AUST schedule test-corpus spec

**Purpose.** Realistic fixtures for G2 prototypes, import-review flows and usability tasks, so concepts are tested on schedule shapes that match what AUST actually publishes — not on generic timetables. **The corpus is synthetic** (A-4): no real documents are copied, no real teacher/student names; the owner has not yet supplied redacted samples, so real-document validation remains open (phase2-synthesis.md §7; discovery-synthesis.md next-round #1).

**Base format (verified from the published source, not invented).** Every baseline fixture is a text document mimicking the IUMS-generated grid (AU2-13; AU2-24; AU2-27–29):

- Header stamp: "Generated by IUMS on <date>" (+ time) — the stamp must be *data*, surfaced by any import/review UI (aust-context-r2.md §Lead desk pass 2, conclusion 2).
- Title: "Semester Wise Class Schedule, <Term>, <Year>".
- One page per section, labeled "Year: N, Semester: N (Section X)" — section selection is mandatory before import (23–35 pages per department: CSE 24 / EEE 35 / CE 23 / TE 31 / MPE 24; continuation pages exist — CSE's 24 pages carry 21 section pages plus 3 continuation pages; AU2-13/AU2-24…AU2-31).
- Grid: 12 slots × 50 minutes, 08:00 AM–06:00 PM; rows = days, **SUN first**.
- Cells: course code + room number + teacher name (synthetic names only).
- The corpus is **text-extractable by construction**, matching the verified property of the CSE/EEE/CE publications (aust-context-r2.md §Lead desk pass 2, conclusion 1: text extraction suffices; photos/screenshots and Bangla notices remain untested — this corpus deliberately does not claim to cover them).

**Baseline set.** Three synthetic sections modeled on the verified publication pattern, each ~24 pages of sections is overkill for fixtures — spec: one full synthetic department document (multiple section pages, so section-selection is exercised) plus two single-section extracts at different years/semesters (1st-year sparse, 3rd-year crowded), covering: an empty day, a full day (6–7 occupied slots), back-to-back slots, single morning class, and a Thursday-heavy pattern. Every fixture carries a provenance note naming the evidence ID it models.

**Edge-case fixtures (each named, each mapping to documented reality or documented failure modes):**

| ID | Fixture | Models | Evidence |
|---|---|---|---|
| E1 | Overlapping classes: two courses in the same slot, one flagged as a make-up; also a course that legitimately appears at two times with two teachers (two entries, not one merged entry) | Multi-occurrence and conflict display; review complaints about needing duplicate entries for the same class at two times/two teachers | RR2-51; J5 (BD-13–18 as cited in strategy-validation-r2.md §3 OP-02) |
| E2 | Lab spanning consecutive periods (e.g. 09:00–11:50 across 3 slots, distinct room prefix) with an adjacent lecture to distinguish | Lab/lecture distinction that reviewers report mixing up (near-miss lecture-hall anecdote on the closest comparator) | RR2-05 |
| E3 | One-day cancellation: a single occurrence removed with an explicit reason, series otherwise intact | Single-instance cancellation requested since 2019; effective-dated revision-prone BD formats | RR2-32; RR-03 as cited in strategy-validation-r2.md §3 OP-02 |
| E4 | Exam week: class slots suspended; exam entries in the per-program exam format (Date / Day / Course No / Course Name, fixed room+time header), one of which is superseded by a revised notice | Exam routines as scanned per-program PDFs; revision by fresh notices; university-wide exam windows | AU2-16; AU2-17; AU2-11; J6 |
| E5 | Stale document: IUMS stamp one term old; term label ≠ current term | TE publishes Fall 2025 while current term is Spring 2026 | AU2-30 |
| E6 | Wrong-department document: page heading names a different programme than the department source it came from | MPE's page serves a Spring 2022 routine headed Civil Engineering | AU2-31 |
| E7 | Wrong-typed document: a prospectus where a routine should be; plus an image-only PDF (0 extractable characters) | ARCH's routine page serves a 2013 prospectus; Feb 2025 image PDF with no text layer | AU2-32; AU2-22; AU2-14 |
| E8 | No published source: department routine page body empty | SoB and Ed publish nothing | AU2-14 |
| E9 | University-closed days: holidays, one-day closures, Saturday make-up days applied to a week | AUST announces closures/suspensions as ad-hoc notices, not a subscribable feed | AU2-12 |
| E10 | Term boundary: term validity ends mid-week; new term's document (new IUMS stamp, new sections) arrives; one-week gap with no schedule | Per-term routine refresh; semester-transition friction (re-auth/logout complaints on a comparator) | J4; RR2-14 |
| E11 | Mid-semester start: attendance history predating first app use, partially unknown | Mid-semester install wanting attendance backfill | RR2-28 |
| E12 | Mixed-script stress variant: Bangla text in course title/teacher name fields within an otherwise English+numeric grid | Bangla/English mixed-content readiness floor (OP-09); real routines are predominantly English+numeric with Bangla mainly in bus names and notices — so this variant is labeled a synthetic stress case beyond verified routine content, not a claim about routine documents | OP-09 verdict (strategy-validation-r2.md §3); BD-18 as cited there; aust-context-r2.md corpus-level implication |

**Corpus rules.** (1) Synthetic names/codes/rooms only; no reproduction of any real AUST document. (2) Fixtures are data definitions (structured schedule + document stub), so they drive both UI prototypes and import-review tests. (3) E5–E8 exist to force **error-state designs** (§7): import must surface the document's own stamp, term and programme heading, and treat stale / wrong-department / wrong-typed / absent sources as explicit errors, never silent imports (aust-context-r2.md conclusion 2). (4) The corpus does not cover photographed routines, screenshots or OCR — out of scope of this brief (A-7). (5) When owner-supplied redacted samples arrive, fixtures are re-validated against them and drift is recorded.

---

## 6. Task scripts for later usability testing — **UNEXECUTED PROTOCOLS**

> **Status: none of these has ever been run. Zero student participants exist; the owner has not authorized recruitment (phase2-synthesis.md header/§5). These scripts are drafts for a future owner-approved study.** Target scale when authorized: 6–10 AUST students per session, per the OP-01 falsifier design (strategy-validation-r2.md §3 OP-01(c)); think-aloud; consent per the consolidated AUST study protocol (`student-validation-protocol.md`); include screen-reader and large-text variants (OP-09 floor) and a low-end Android device (BD-02 context as cited in strategy-validation OP-04(c)); no IUMS credentials are ever requested or handled (aust-context-r2.md IUMS boundary). Each script runs identically across D1/D2/D3 at matched fidelity, always with the no-mascot control first (§3.1).

**Shared measures (all scripts):** time-to-completion; error count and type (wrong answer, wrong target, silent acceptance); comprehension (participant's own explanation of what happened and why); recovery without help; observed confusion points; participant-reported calm/confidence, never recorded as evidence of product calm without the behavioral measures. Comparator baseline: the same task on the participant's current tool (photo/PDF/CR-shared artifact), per the OP-01 falsifier — success is measured *relative to that baseline*, not against an invented absolute number.

| # | Script (draft wording for the moderator) | Setup (fixtures) | Success measures | Failure signals |
|---|---|---|---|---|
| T1 | "It's 10:20 AM on a Sunday [synthetic clock]. When and where is your next class?" Then, unprompted follow-up probe: "What else do you have today / this Thursday?" | Baseline crowded section; repeat on E3 (post-cancellation) and E4 (exam week) | Time to a correct, complete answer (room + time); probe answered correctly; no wrong-room/wrong-time errors; answer correct after cancellation and during exam week | Slower or more errors than the participant's current tool; stale answer after E3; blank/confusing surface on E4; probe unanswerable (D1 risk) or lost in density (D2 risk) |
| T2 | "Here's your department's routine PDF. Get your section's schedule into the app, then fix this row — the room is wrong." (One row is deliberately mis-imported: wrong room; one is mis-read: wrong slot.) | Synthetic IUMS-format text PDF (multi-section, so section selection is required); a seeded import with 2 wrong rows | Both wrong rows *caught* and corrected; **zero silently accepted wrong rows** (the 0-wrong-date bar from strategy-validation-r2.md §3 OP-02(c)); time; participant can state what will and won't be imported | Any wrong row saved without review; section mis-selected; participant cannot tell reviewed from unreviewed rows; correction destroys the series (E-classes of the J5/RR2-32 failure) |
| T3 | "Mark today's attendance. One class you don't remember attending. One was cancelled." | Baseline day + one unmarked-memory class + one cancelled class (E3) | The unknown class is left **unrecorded** (not forced present/absent — OP-03 state model: present/absent/excused/cancelled/unrecorded); the cancelled class is not counted as a choice the user must make; undo used at least once when the moderator asks to change a mark; time | Forced binary choice on the unknown class; cancelled class presented as present/absent; no undo; mark applied to the wrong class (state confusion, RR2-51 family) |
| T4 | "How many classes count toward your attendance percentage in this course? Where does the number you're comparing against come from?" | After T3, a course with a mix of present/absent/unrecorded/cancelled | Participant can explain the **denominator** (what's counted, what's excluded, what's still unknown); participant correctly identifies the threshold as *self-entered*, not an official university rule (AU2-01/02 conflict; OP-03(d): self-entered target with explicit source and uncertainty) | Any participant leaves believing the app states official AUST policy; denominator unexplainable; cancelled or unrecorded classes silently counted (R-D3c) |
| T5 | "You were away for a week and didn't open the app. Open it now and get your records up to date." | Fixture with a 5–7 day gap: unmarked classes, one cancellation that happened during the gap, one upcoming exam (E4) | Participant discovers the recovery path unaided; backfills or explicitly leaves unrecorded without distress; no data overwritten or lost; time; participant's own words contain no reported shame/guilt language (J9: recover without shame; AM-10-style reset-without-shame is the *hypothesis*, the measure is the test) | Blank/blank-slate treatment of the gap; streak/guilt copy surfaces; backfill impossible (RR2-28 failure); recovery requires help; data integrity errors |

**Not in this set:** mascot preference tasks (§3.2 — separate track, matched, only after owner approval); alarm/widget reliability tests (engineering benches, not usability scripts — TF-18–TF-29 govern those; device-matrix per TF-26/TF-12 §12.3). Any task script revision after pilot runs is logged; results are reported with n, method and limitations, or marked missing validation (DESIGN.md exploration step 3).

---

## 7. Acceptance criteria for G2 artifacts

A G2 artifact (concept, flow set, prototype, mascot exploration, report) is acceptable only if all of the following hold. Anything failing a criterion is revised or the gap is explicitly marked, never silently waived.

1. **Originality — no competitor cloning.** No screen, layout, mascot, wording or visual system may imitate a recognizable proprietary interface or clone a competitor screen (DESIGN.md; discovery-synthesis.md design exploration brief). Each concept carries an **originality audit row**: nearest documented comparator (e.g. ClassCue RE-D13/RE2-D01+, Notice RE2-D15 — including its advertised pigeon mascot "Pidgie", VarsityKotha RE-D06/AU-07, PreConnect RE-D05, Schedo RE-D09, MyStudyLife RE-D02, Structured AM-03) and the deliberate difference from it. Comparator mechanisms are cited as advertised/untested. Distinct visual system and voice, not superficial recoloring (DESIGN.md).
2. **Accessibility.** Contrast consistent with current accessibility guidance (numeric targets are later token work, per DESIGN.md step 5 — not set here); semantic labels, focus order and screen-reader behavior verified on core flows; large-text reflow at platform font scaling; reduced-motion versions of every animated state; no color-only status encoding (shape + text labels); accessible touch targets; evaluation on at least one low-end Android device; results with observed output or clearly marked missing validation (DESIGN.md inclusive principles; AH-07: muted palette alone does not imply accessibility; AR-08 pale-color readability complaint).
3. **Empty, error, loading and offline states are required content.** Every core surface ships designs for: no schedule yet (first run), empty day, import error states E5–E8 (stale / wrong-department / wrong-typed / no source), offline behavior, and permission-denied states (notification permission default-off on Android 13+, TF-23). A concept whose states are not designed is incomplete (DESIGN.md principles; aust-context conclusion 2).
4. **Trust behavior.** Uncertain imports shown for review, never silently committed; uncertain or conflicting facts (attendance threshold) displayed with source and uncertainty; no overclaims about alarms ("guaranteed" notifications are a non-goal — strategy-validation-r2.md §7).
5. **Bangla/English mixed-content readiness.** Fixtures E12 render correctly (mixed script, mixed date conventions); no assumption of a Bangla UI default (preference unverified — OP-09(b)); the Bangla OCR gap (TF-03: ML Kit v2 supports no Bangla; Tesseract quality untested) is documented wherever import is discussed, and no artifact promises Bangla OCR.
6. **Calm discipline.** One primary action where appropriate; no feature-catalog home (anti-pattern AR-01/RR2-62); no decorative badges or meaningless copy; no dark patterns of any kind (§8); notification/motion control in user hands (DESIGN.md principles).
7. **v1-preservation compliance.** §4 satisfied in every concept, with the returning-v1-user walkthrough included and module placement marked provisional pending E-4.
8. **Traceability.** Every element maps to an evidence ID from the frozen 2026-12-29 base or is labeled an **unvalidated design hypothesis**; the direction-comparison decision matrix cites task results (or marked missing validation); no invented user preferences, personas, quotes or satisfaction claims (AGENTS.md anti-fabrication; strategy-validation-r2.md self-audit model).
9. **Process.** Three substantially distinct directions compared at matched fidelity; independent review (reviewers never approve their own work); artifacts live under docs/design/ per START_HERE.md; no product code, no dependency changes, no numeric design tokens. Finalization of any concept requires the Excellent gate and explicit owner sign-off (DESIGN.md gate evidence; AGENTS.md).

---

## 8. Explicit non-goals

- **No final UI, no visual design selection, no design tokens** — this brief and the G2 work it frames produce *research directions and evidence*, not a chosen design (DESIGN.md: do not finalize a concept until the Excellent audit and owner sign-off).
- **No numeric design decisions** — colors, fonts, spacing, radius, motion values are deferred to the token phase after concept selection.
- **No brand or name lock** — no app naming, no brand identity decisions.
- **No mascot selection** — no mascot concepts, names or visuals exist in this brief; the mascot is an optional later sub-track under §3's protocol; the no-character alternative stays first-class.
- **No dashboard-everything** — no feature-catalog home, no module-per-card architecture, no aggregate-stats-first surface (§4; DESIGN.md "A dashboard is not a warehouse").
- **No dark-pattern engagement mechanics** — no streaks, guilt, shame copy, leaderboards, competitive minutes, punitive points, parasocial pressure, session-extension tricks or paywalled daily basics (strategy-validation-r2.md §7; AR-05/06/08, AR-13, AH-05; paywall irritants RR2-30/34/38/55/67, round-1 RR-01/12).
- **No competitor cloning or imitation**, and no copying of any documented comparator's mascot (including Notice's advertised pigeon, RE2-D15).
- **No student-validation claims** — zero participants exist; no usability, preference or calm assertions may appear without observed, logged results.
- **No design acceptance or gate scoring by this brief**; no G2 start — this file is preparation only and confers no approval to begin design execution.
- **Not decided here (owner decisions, listed so G2 does not drift into them):** MVP direction (A/B/C), attendance threshold handling beyond "self-entered target", Bangla UI default, v1 module prominence, mascot existence, student recruitment, OCR/import scope.

---

## Self-audit (author's, not independent acceptance)

- **No new evidence created.** Every evidence ID cited exists in the files listed under Inputs; round-1 IDs cited only as they appear quoted in the round-2 files read (e.g. AU-04/05/06, RR-03, RR-12, BD-13–18, BD-A05, BD-08, BD-02, RE-D13/D05/D06/D02/D09, GR-05/07/08). No user preferences, personas, frequencies or quotes were invented; all JTBD/OP items are labeled unvalidated where used. Competitor statements carry advertised/untested qualifiers; Notice's pigeon mascot is cited from RE2-D15/phase2-synthesis.md §2.3 as an advertised listing claim.
- **Read-only except this file.** No git commands run, no product code touched, no other file created or modified. Nothing here starts G2, scores a gate, or approves scope.
- **Known limits of this brief:** the three directions are analyst constructions grounded in desk evidence — their relative value is unknowable until the owner authorizes the studies in §6; the corpus (§5) is synthetic and unvalidated against real redacted documents; task scripts are unexecuted drafts and will need piloting before any results are cited.

