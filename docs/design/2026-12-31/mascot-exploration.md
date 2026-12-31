# G2 mascot exploration — three original concept briefs and the mandatory no-mascot control (DRAFT, PLANNING)

**Date:** 2026-12-31 (Asia/Dhaka). **Author:** G2 mascot-exploration subagent, spawned by the planning session, under AGENTS.md planning rules. **Status:** DRAFT text-only concept briefs for owner review — no selection, no acceptance, no gate scoring.

**What this file is:** three substantially distinct, text-only mascot concept briefs (object-companion, abstract-visual, ambient presence), the mandatory no-character control specification, and an evaluation plan — the deliverable set required by the G2 mascot protocol (docs/planning/G2_RESEARCH_BRIEF.md §3) and DESIGN.md "Mascot / brand exploration" (at least 3 distinct original concepts plus a no-character alternative).

**What this file is not:** validation or design acceptance. Zero student participants exist at time of writing (D-014 authorizes recruitment; owner-side outreach has not been run). Per the G2 brief's anti-fabrication rule, no concept below may be described as student-preferred, warm, or calming without observed test evidence (G2_RESEARCH_BRIEF.md §3.2) — intended effects are therefore written as hypotheses. No visuals exist: image generation was out of scope for this agent. No code, no dependency changes, no design tokens, no numeric motion/color/type values (G2 brief §8).

**Gate note.** This file is produced inside the parent session's G2 exploration. Whether the G2 brief's entry criteria (E-1 owner scope approval, E-3 brief acceptance) cover this sub-track is for the parent session and owner to confirm; mascot existence itself remains an owner decision (G2 brief §8, "Not decided here"). Nothing here starts implementation or confers acceptance.

**Inputs consumed:** docs/planning/G2_RESEARCH_BRIEF.md (§3 mascot protocol, §5 corpus, §6 task scripts, §7 acceptance, §8 non-goals); docs/planning/DESIGN.md (product intent, design principles, mascot protocol, gate evidence); docs/planning/DECISIONS.md (D-009…D-018); docs/research/2026-12-29/adjacent-market.md (AM/AR/AH IDs and the anti-patterns section); docs/research/2026-12-29/strategy-validation-r2.md (OP-08, §4 JTBDs, §5, §7); docs/research/2026-12-29/phase2-synthesis.md (§2.3, §3, §4, §5). Round-1 IDs (BD-01/02/05, BD-08, BD-A04, AU2-13/AU2-24, RE2-D15, TF-23/TF-27/TF-28) are cited only as they appear quoted in those files. Standing qualifier inherited: every comparator statement is advertised/untested (adjacent-market.md protocol; G2 brief preamble, "What this file is").

**Framing inherited, not decided here:** MVP direction = Alternative B (D-018, owner-delegated: next-class daily core + text-PDF IUMS-grid import with review-before-save + manual entry always first-class + attendance state model + v1 modules behind progressive disclosure, on the confirmed v1 Flutter foundation per D-015). Every companion concept below is an overlay on that shell. Attendance targets remain user-entered (D-009), so no companion state may ever imply an official attendance meaning.

**Repo footprint:** one file created (this one); read-only otherwise; no git commands; no images.

---

## 1. Design constraints (evidence-derived)

These constraints bind all three concepts and the eventual implementation. Each is traceable; none is a style opinion.

- **C-1 — Appropriate for university students; no infantilization.** The requirement is DESIGN.md's ("resonate with university students without infantilizing them"). Evidence context: the one university-user datapoint in the review sample engaged Finch for "everyday time/basic task management" — the utility, not the pet (inference from AR-01's "useful for everyday time/basic task management" — one anecdote, labelled inference); Finch's companion-attachment evidence sits in the self-care category, not academic tools, and adjacent-market's own synthesis states "no mascot requirement should be inferred from Finch success" (AM-01; strategy-validation-r2.md §3 OP-08(b)). Zero Bangladeshi student preference evidence exists (OP-08(b); phase2-synthesis.md §5: G1 CONDITIONAL, zero participants). Implication: any presence must be utility-anchored and adult in register; cuteness-led design is unevidenced for this audience.
- **C-2 — Gentle encouragement only.** Warmth and tone without parasocial pressure, punitive reminders, public score or competition (DESIGN.md principles: "no parasocial pressure, punitive reminders"; AH-05). Feedback is sparse, reversible, and tied to meaningful actions only (AH-05).
- **C-3 — Optional and hideable; hiding loses zero function.** Users can hide/disable the mascot entirely; hiding must not remove any functionality (DESIGN.md; G2 brief §3.1.3). Forcing a mood/mascot interaction to see the next class is a documented anti-pattern (AR-01; adjacent-market §4 anti-patterns), and mascot-gating core utility is a non-goal (strategy-validation-r2.md §7).
- **C-4 — Never blocks; never animates during task completion; reduced-motion default-respecting.** The mascot must never slow a core task or invade screens (DESIGN.md; G2 brief §3.1.2); every animated state needs a reduced-motion/static fallback (DESIGN.md; G2 brief §3.2), and the default experience must respect the OS reduced-motion setting rather than assume motion is allowed. The companion is not a notification agent: it never emits notifications (agent's reading of DESIGN.md's "notification/privacy-quiet mode" pose — a state the companion shows when the user mutes things, not a channel it speaks on; avoids reminder-pain evidence AR-03/AR-05 and the Android 13+ notification-permission default-off reality, TF-23 as cited in G2 brief §7).
- **C-5 — No resource economies, leaderboards, guilt, punitive streaks.** Anti-patterns: cognitive overhead of visual metaphors, forced high-stimulation motion, score guilt, compulsory competition (AR-05/06/08); rankings and competitive minutes (AR-13). Non-goals: streaks, guilt, leaderboards, competitive minutes, punitive points (strategy-validation-r2.md §7; AH-05). DESIGN.md permits XP only if optional, idempotent and derived from meaningful achievements, with a no-gamification alternative designed in parallel; these concepts take the stronger path and contain no XP, progression, or economy at all (§5).
- **C-6 — Offline and cheap to render.** Low-end Android and data costs mean the app must be small and fully offline or it loses to paper/photo by default (BD-01/02/05 as cited in strategy-validation-r2.md §5 item 6); original optimized vector assets with battery/frame/asset-size budgets and offline operation (DESIGN.md; G2 brief §3.2). Concretely: static states plus at most a couple of short cross-fades; no physics engine, no particle systems, no continuous animation loop. Android widgets are native RemoteViews with a ≥30-minute periodic floor — any widget presence must be a static raster snapshot (TF-27/TF-28 as cited in G2 brief §2.1; phase2-synthesis.md §4).
- **C-7 — Complete no-character mode with zero functional loss.** The no-character alternative is a first-class deliverable, not a fallback (G2 brief §3.1.4; DESIGN.md). Specified in §2 below; every usability task that runs with a mascot runs matched without it (G2 brief §3.1.1–3.1.2).
- **C-8 — Originality bar raised by the market.** Bird/pigeon-class concepts and any near-"friendly class pigeon" framing are excluded (G2 brief §3.2), because the BD comparator Notice already advertises "Pidgie, our friendly class pigeon" (RE2-D15 as quoted in G2 brief §3; phase2-synthesis.md §2.3: a mascot is not novel in this market). No cloning of any known character or distinctive comparator element (DESIGN.md; G2 brief §7.1, §8).
- **C-9 — Named comparator mechanics are off-limits as core mechanics.** Finch's pet-care loop (companion wellbeing contingent on task completion — AM-01), Forest's growth tree (visual growth representing focus sessions — AM-02), Habitica's XP/negative-points economy (AM-05; the cited row records RPG resources and negative-points friction, not HP/death mechanics), WaterDo's poppable task bubbles (AM-08). All three concepts below derive state from the schedule and the clock, never from the user's performance.
- **C-10 — No validation claims.** Zero participants exist; no preference, warmth, or calmness assertions are permitted; blinded preference and matched-task testing happen only after owner-authorized execution (D-014; G2 brief §3.2 validation row). The mascot sub-track is also the first thing cut under time/budget pressure, with the cut recorded (G2 brief §3.2).

---

## 2. The mandatory NO-MASCOT CONTROL specification

### 2.1 What the app looks like with the character fully off

The control is the complete Alternative-B shell (D-018) with zero companion elements — designed, built and testable on its own before any overlay exists (G2 brief §3.1.1):

- **Home:** the next-class answer (course, time, room, section, change/cancellation state), today's remaining sequence, empty-day and no-schedule-yet states as first-class content. No character, no companion mark, no ambient tint, no mascot-voice microcopy. All copy is plain schedule language — identical in the mascot variants minus the single companion line.
- **Everything else unchanged:** text-PDF import with review-before-save and error states (E5–E8), attendance state model (present/absent/excused/cancelled/unrecorded, undo, self-entered target per D-009), exam/cancellation surfaces, v1 modules behind progressive disclosure (D-015/D-018), exports, widgets answering the same next-event payload.
- **Recovery path unchanged:** the missed-week flow (task T5, G2 brief §6) is complete in the control — the "welcome back" plain copy line belongs to the recovery content, not to any character.
- **Accessibility floor unaffected:** screen-reader users get the identical control experience; in mascot variants, companion elements must be either purely decorative (excluded from the accessibility tree) or carry a text alternative — never extra focus stops on a task path (G2 brief §7.2).
- **Settings:** in the study control there is no companion row at all. If any concept ever ships, the shipped default is OFF unless evidence says otherwise (G2 brief §3.1.2 falsifier outcome), and a single Display toggle turns it on/off — the off state is byte-for-byte the control experience.

### 2.2 How concepts are compared WITH vs WITHOUT the character

Protocol inherited from the G2 brief mascot protocol (§3.1) and task scripts (§6); all currently UNEXECUTED:

1. **Control first, always.** Every concept, prototype and usability task runs first in the no-character configuration; mascot variants are overlays on an already-complete, already-testable design (G2 brief §3.1.1).
2. **Matched pairs.** Every usability task run with a mascot present runs with it absent — same fixture, same task, same script (G2 brief §3.1.2). Base battery: T1–T5 from G2 brief §6, including the missed-week recovery task T5 (the compassionate-return test: participant language must contain no shame/guilt wording).
3. **Measures (G2 brief §6 shared measures):** time-to-completion; error count and type; comprehension (participant's own explanation); recovery without help; observed confusion; participant-reported calm/confidence — never recorded as evidence of product calm without the behavioral measures.
4. **Decision rule (OP-08 falsifier, strategy-validation-r2.md §3 OP-08(c)):** if mascot variants add task time or reduce perceived calm versus the control, the concept ships off by default or not at all.
5. **Preference is never measured by aesthetics alone** (G2 brief §3.1.2); blinded preference where possible (DESIGN.md evaluation criteria).
6. **Hide-rate as a signal:** participants are told once that the companion can be hidden and shown the single toggle; whether and when they hide it is a behavioral signal (see §4).

---

## 3. Three original mascot concept briefs (text only)

Three deliberately distant directions on the presence spectrum — **an object** (a companion you own), **a data-mark** (the day as a small abstraction), **an environment** (ambient light, not a being) — plus the no-character control (§2). None is an animal, none shares a mechanic with another, and none derives state from user performance (C-9).

Working labels ("the term-bookmark", "the day-strip", "the day-window") are placeholders only: **no naming decision is made here, and preliminary trademark/domain screening has NOT been performed** — it is required per concept before any external exposure (G2 brief §3.2) and is listed as a gap. Nothing is externally exposed in this phase (no store listing, no marketing, no public artifact), so the deferral carries no present risk; screening must precede the first external exposure. Silhouettes, proportions, palettes, pose sheets and name candidates are the later visual-exploration step (DESIGN.md §Mascot); this file deliberately contains none.

### 3.1 Concept M-A — "the term-bookmark" (object-companion)

**(a) Core idea and why it fits AUST student life.** A flat, ribbon-bookmark-like object that lives in the home's margin. Its entire semantic is **"where you are"** — position in the term — never "how you are doing". It is the one mature, familiar object of anyone who keeps a term's worth of material, mapped onto the app's documented jobs: locating (J1 next class now; J6 what's coming) and maintaining a personal, dated, revision-prone copy of the term (J4; BD-A04 as cited in strategy-validation-r2.md §5; the effective-dated, revision-prone formats behind G2 brief §5's corpus, e.g. E4 exam-week revision, E10 term boundary). A bookmark holds a place; it never grades the reader. Position derives from the calendar and the schedule only — it cannot be earned, grown, spent, or lost.
*Assumption A-1 (labeled):* that a bookmark-type object resonates with AUST students is an unvalidated design hypothesis — grounded in the job (personal copy of the term), not in any observed preference; the strategy-validation §5 evidence for paper/photo incumbents is weak-to-unknown.

**(b) Personality — 3 adjectives:** steady, quiet, literal. **Anti-personality (never):** needy or attention-seeking (no hunger/energy states — the explicit anti-Finch line, AM-01); celebratory or disappointed about the user's behavior; cute, voiced, or chatty; blocking or interrupting; decaying, "dying", or wilting (no loss mechanics — anti-Habitica-negative-points/anti-plant, AM-05/AM-02).

**(c) What it does on a normal day (sparse, reversible, meaningful-action-tied only).** It sits in the margin at today; moves once at day rollover; in the evening, when the schedule itself says no classes remain, it rests flat (the "completion/rest" pose is a **schedule fact** — "done for today" — not a reaction to attendance marking). At most one state change per app open; nothing on attendance marks, nothing on import rows, nothing while any task is in flight; no sound; no haptics. All feedback is reversible because there is nothing accumulated to reverse — state is a function of (date, clock, schedule).

**(d) What it does after a missed week (compassionate return).** The bookmark is exactly where the student left it: no dust, no sad expression, no reset penalty — an explicit rejection of pet/plant decay mechanics (AM-01 pet energy; AM-02 tree). The recovery experience is carried by plain content, not the object: one line — "You're back. Next: ⟨course⟩, ⟨day/time⟩, ⟨room⟩." — then the T5 recovery path (backfill or leave unrecorded, no data loss). Evidence anchors for the pattern: Loop's compassionate return after a gap (AM-07, hypothesis as listed; AR-07 — missed days recordable without shame signals), Microsoft To Do's daily reset without deleting unfinished tasks (AM-10), Daylio's history-plus-optional-notes without forced emotion categories (AR-11), and J9 — recover after missing days without shame or lost data (BD-08, AM-10, AR-07 as cited in strategy-validation-r2.md §4).

**(e) Where it lives and how it hides.** Surface 1: the home margin. Optional surface 2: a static corner mark in the widget raster (RemoteViews-safe per TF-27/TF-28 as cited in G2 brief §2.1). Hides via one Settings → Display toggle; the widget raster simply omits the mark. Hiding removes zero function (C-3) — the object carries no information the home's content does not already state.

**(f) Motion budget (reduced-motion variant).** Two state transitions maximum (day rollover, evening rest), each a single interruptible cross-fade; never during task completion; no loops, no ambient animation. Reduced-motion (OS setting): instant static state swap — and the default experience is the reduced-motion experience except for those two fades. Durations/curves are deliberately unspecified: numeric motion values are deferred to the token phase (G2 brief §8).

**(g) Originality check.** *Finch (AM-01):* no pet, no needs, no wellbeing contingent on goals — the student owes the object nothing, and it never asks (anti-Finch loop). *Forest (AM-02):* nothing grows or accumulates across sessions; position is calendar, not effort; there is nothing to lose. *Habitica (AM-05):* no XP, negative points, avatars, or economies. *WaterDo (AM-08):* not a task object — it cannot be popped, cleared, or collected. *Notice (RE2-D15):* not an animal, not a character, no name or framing anywhere near "friendly class pigeon" — the bird/pigeon-class exclusion (G2 brief §3.2) is satisfied structurally. **Closest risk:** reading-tracker "pages read / behind on your book" semantics — a bookmark in a book you are behind on can imply guilt. **Differentiation:** no counts, no percent, no filled-vs-total, no history view — the mark shows exactly one fact (today) and never compares it to anything.

**(h) Lightweight rendering note.** One vector object, ~5 static states (at-day, rollover, rest, empty-day/quiet, hidden), 1–2 theme-aware colors plus a black/white variant for contrast testing; simple enough to stay recognizable at 24–48 dp (DESIGN.md evaluation criterion). No physics engine, no particle system, no runtime animation beyond the two cross-fades; widget variant is a pre-rendered raster. Assets bundled; fully offline; negligible size.

### 3.2 Concept M-B — "the day-strip" (abstract-visual)

**(a) Core idea and why it fits AUST student life.** The companion is the day itself, abstracted: a short row of tick marks echoing the verified IUMS day grid — 12 periods × 50 minutes, 08:00–18:00, Sunday-first (AU2-13/AU2-24 as cited in G2 brief §5). Occupied periods read as solid ticks, the current period as an emphasized tick, past periods dim, free periods hollow. It has no face, no name, no personality shell — it is a glanceable echo of the day's *shape*, which is precisely the AUST student's documented concern: what is next (J1), what changed (J2), what is coming (J6). A day of 6–7 occupied slots (G2 brief §5 baseline fixtures) becomes one glanceable rhythm instead of a dense list scan — the tiny-abstraction answer to the density risk the G2 brief polices hardest in the timeline direction (R-D2a). **Structural rule:** the strip is a *redundant echo* — every fact it shows is already fully present in the adjacent plain list, so hiding it loses zero information (C-3; G2 brief §3.1.3). State derives from (schedule, clock) only: ticks dim as time passes whether or not the student attended; a cancelled occurrence (E3) reads hollow because the list itself says cancelled (J2) — **never** because the user did something.

**(b) Personality — 3 adjectives:** rhythmic, plain, self-effacing. **Anti-personality (never):** narrates or speaks; reacts to the user; signals approval, disappointment, or progress; animates on events; becomes a game board (poppable/scored elements — anti-WaterDo, AM-08); turns into a streak display.

**(c) What it does on a normal day.** A static display with one state refresh per period boundary (a swap, not an animation). Sparse, reversible, meaningful-action-tied only (AH-05): nothing on attendance marks, nothing on import review, nothing on task completion. Empty day and exam week (E4): the strip collapses to a simple hollow outline; the text label next to it carries the meaning (no color-only status — shape plus text per G2 brief §7.2).

**(d) What it does after a missed week.** The strip shows only the *current* day and has no memory: a gap is invisible by construction — there is nothing accumulated to compare against, so it cannot express a streak, a break, or a deficit. Recovery is carried by the plain recovery content and T5 path, per the same compassionate-return anchors as §3.1(d) (AM-07, AM-10, AR-07, AR-11, J9).

**(e) Where it lives and how it hides.** Surface 1: the home header strip. Optional surface 2: the widget body — the RemoteViews snapshot is naturally a raster of the same strip (TF-27/TF-28 as cited in G2 brief §2.1). Hides via one Settings → Display toggle; the list below carries all information.

**(f) Motion budget (reduced-motion variant).** None by default: this concept is a state display, not an animation — its default experience *is* the reduced-motion variant (DESIGN.md reduced-motion fallback satisfied structurally). Optionally a single cross-fade on the period-boundary refresh only when the OS allows motion; duration deferred to the token phase (G2 brief §8). Never animates during task completion (C-4).

**(g) Originality check.** *Finch (AM-01):* no character and no attachment object of any kind. *Forest (AM-02):* nothing grows; nothing represents focus sessions. *Habitica (AM-05):* the crucial distance from XP/HP bars — fullness here is the timetable's own fact, set at term start by the schedule, not earned by behavior; dimming is time passing, not progress scored. *WaterDo (AM-08):* ticks are periods, not tasks — they cannot be popped, cleared, or rewarded. *Notice (RE2-D15):* no animal, no character. **Closest risk:** Structured's chronological/timeline aesthetic (AM-03). **Differentiation:** the strip is not a timeline UI — no labels, no scroll, no interaction, no planning function; it is a 24–48 dp ambient echo of the day. Second named risk: any progress-bar reading; prevented by the rule that no state is behavior-derived (a) and no counts exist anywhere. *Assumption A-2 (labeled):* small-size legibility of 12 ticks is unvalidated; at <48 dp the mark must degrade to a simplified 3–4-tick glyph — recognition at 24–48 dp is a DESIGN.md evaluation criterion to be tested, not assumed.

**(h) Lightweight rendering note.** Pure vector shapes; composition is a deterministic function of (schedule, clock); a handful of primitive states; no animation system, no physics; widget-safe raster; bundled and offline; trivial asset size. State count is data-derived (the 12-slot grid), not a visual token decision.

### 3.3 Concept M-C — "the day-window" (ambient presence)

**(a) Core idea and why it fits AUST student life.** A small framed corner pane — a "window" — whose light reflects the time of day (dawn, morning, midday, late afternoon, evening, night) and nothing else. It is a place, not a being: the presence of an outside in the corner of the schedule. Grounding: the AUST class day spans the full daylight arc — 12 periods, 08:00–18:00 (AU2-13/AU2-24 as cited in G2 brief §5) — and the product is designed for students "in a hallway, on a bus, sleepy before the first class" (DESIGN.md product intent). The window anchors the app to the physical day — the same clock that governs "when to leave" — rather than to screen engagement, a quiet counter-signal to session-extension dark patterns (G2 brief §8; strategy-validation-r2.md §7). It is the minimal-presence pole of the exploration: it tests whether *any* presence is valued with the least characterization possible, making it the sharpest comparison against the no-character control. States are clock-derived light bands only: no weather metaphor for exam weeks or absences (a storm would be a mood judgment on the student — rejected), no reaction to any user action; "quiet mode" is a flat monochrome pane (DESIGN.md's notification/privacy-quiet pose; the companion itself never notifies — C-4).
*Assumption A-3 (labeled):* that time-of-day light is legible and pleasant for Dhaka users is an unvalidated design hypothesis; no evidence in the base addresses ambient-light preferences.

**(b) Personality — 3 adjectives:** unhurried, impartial, open. **Anti-personality (never):** dramatizes (no storms, no sunset-as-reward); comments on the user or the schedule; reacts to performance or absence; animates while in use; grows beyond its corner; becomes the screen's content.

**(c) What it does on a normal day.** A static light state matching the clock, refreshed a handful of times per day at band boundaries; nothing at task completion, nothing on attendance marks, nothing on import — the only "event" it ever reflects is the day itself (sparse, reversible, meaningful-action-tied per AH-05 — here the meaningful anchor is the daily open, not a task outcome).

**(d) What it does after a missed week.** The window shows the current light: morning is morning. The pane has no memory, so a gap leaves no trace by construction — the explicit contrast with pet/plant decay mechanics (AM-01/AM-02). One plain copy line in the content area ("Welcome back. Next: ⟨course⟩, ⟨time⟩, ⟨room⟩.") opens the same T5 recovery path, anchored on the compassionate-return evidence cited in §3.1(d) (AM-07, AM-10, AR-07, AR-11, J9).

**(e) Where it lives and how it hides.** Surface 1: a home corner. Optional surface 2: the widget's background tint (static, RemoteViews-safe, TF-27/TF-28 as cited in G2 brief §2.1). Hides via one Settings → Display toggle to a flat corner; zero functional loss (C-3).

**(f) Motion budget (reduced-motion variant).** Optionally a single light cross-fade at a band change; reduced-motion: instant swap; never during task completion; no ambient animation loop ever (C-6 battery budget; AR-08's forced-high-stimulation-motion anti-pattern is categorically avoided). Durations deferred to the token phase (G2 brief §8).

**(g) Originality check.** *Finch (AM-01):* no pet, no needs, nothing to keep alive. *Habitica (AM-05):* no economy or avatar. *WaterDo (AM-08):* no interactive objects. *Notice (RE2-D15):* no bird, no character, no name. **Closest risk: Forest (AM-02)** — Forest renders its growing tree inside a scene, so scenery-style ambience is the family this concept could drift toward. **Differentiation:** nothing grows in the window, nothing is earned by focus sessions, no scenes are collected or unlocked, the light is clock-derived only, and it is a corner element — never the content, never a reward, never session-linked. Second resemblance to watch at screening: weather apps render skies, but as forecast *content*; here the sky is a presence, carries no data, and makes no prediction.

**(h) Lightweight rendering note.** Flat tint panes with a flat-step floor for low-end rendering (any gradient treatment is a later visual-token decision); roughly six states (provisional count — a functional spec, not a token); one vector frame; no particles, no skybox, no frame loop; widget variant is a static tint. Offline; negligible cost.

---

## 4. Evaluation plan (UNEXECUTED PROTOCOL)

**Status:** none of this has run. Zero student participants exist; recruitment is authorized (D-014, 2026-12-31) but execution is pending the owner's day-1 outreach checklist. Everything below is a draft protocol in the style of G2 brief §6 and inherits its limitations statement.

**Conditions (four arms, matched fidelity).** No-mascot control (§2) + M-A + M-B + M-C, all overlaid on the *same* Alternative-B shell with the same fixtures (G2 brief §5 corpus) and the same task scripts (T1–T5) — matched-fidelity comparison is a G2 acceptance requirement (§7).

**Participants and setup.** AUST students under the consolidated study protocol (student-validation-protocol.md) with consent; 6–10 per session per G2 brief §6; think-aloud; screen-reader and large-text variants (OP-09 floor); at least one low-end Android device (BD-02 context as cited in G2 brief §6). *Assumption A-4 (labeled):* a four-arm within-participant design (each participant does the battery in the control configuration and with one assigned concept, order rotated to control learning effects, followed by blinded preference across all three) is the working sampling approach; the final design and sample size belong to the study designer, since 6–10 participants cannot cover four arms densely.

**Core battery.** T1–T5 unchanged (G2 brief §6), run control-first per §3.1.1, with the concept overlay present on the matched second pass. The decisive scripts for this track: **T1** (does the presence slow the next-class answer?) and **T5** (missed-week return: the participant's own words must contain no shame/guilt language — the compassionate-return measure behind J9).

**Companion-specific measures, added to the §6 shared measures:**
- **Task time and errors, control vs overlay** on matched tasks (the OP-08 falsifier inputs).
- **Perceived calm/confidence**, self-reported, never cited without the behavioral measures (G2 brief §6).
- **Hide-rate as a signal:** participants are told once that the companion can be hidden and shown the single toggle; early or frequent hiding during tasks is recorded as a behavioral signal of unwanted presence. Field hide-rate post-launch would need local-only counting — a privacy-posture open question for the owner; no tracking is the default (AGENTS.md).
- **Preference AFTER use, never before:** blinded static presentations of the three concepts ranked only after the task battery, weighted against task results — preference is never measured by aesthetics alone (G2 brief §3.1.2; DESIGN.md "low-fidelity task prototypes, not screenshot beauty").
- **Accessibility checks:** recognition at 24–48 dp (DESIGN.md); reduced-motion variants; screen-reader behavior (decorative or text-alternative, never extra focus stops); no color-only status (G2 brief §7.2).

**What kills the mascot track entirely:**
1. **The OP-08 falsifier fires for all three concepts** — each variant adds task time or reduces perceived calm versus the control on matched tasks (strategy-validation-r2.md §3 OP-08(c)) → ship off by default or not at all; the control is the product.
2. **No concept is preferred over the control after use without a task-time or calm penalty** (preference-without-penalty fails).
3. **Hide-rate signal:** early/majority hiding across concepts during the study. No numeric threshold is set — any number would be invented; the signal is directional and reported with n and context.
4. **Originality screening fails for all three** (near a known character or pigeon-class framing — G2 brief §3.2).
5. **Owner decision at any time** — mascot existence is explicitly an owner decision (G2 brief §8).
A single concept failing any test kills only that concept; the track survives while any concept and the budget do. Procedurally, the mascot sub-track is the **first thing cut** under time or budget pressure, and the cut is recorded (G2 brief §3.2).

**Reporting:** results with n, method and limitations, or clearly marked missing validation (G2 brief §7.8); no preference or calm claim without observed data (§3.2 anti-fabrication).

---

## 5. Explicit non-goals

- **No character is selected here.** Three briefs plus the control only; selection requires study results, the Excellent gate and owner sign-off (DESIGN.md gate evidence; phase2-synthesis.md §5: G5 BLOCKED; AGENTS.md).
- **No illustrations exist.** Text only; no images were generated (out of scope by instruction). Silhouettes, palettes, pose sheets, name candidates and preliminary trademark/domain screening are later steps (DESIGN.md §Mascot; G2 brief §3.2) — screening is **not** performed for the working labels used here, which are placeholders.
- **No code, no dependency changes, no design tokens, no numeric motion/color/type values** (G2 brief §8).
- **No cloning of named mascots or their recognizable mechanics** — Finch's pet-care loop, Forest's growth tree, Habitica's XP/negative-points mechanics, WaterDo's bubbles are all excluded as core mechanics (C-9; G2 brief §7.1/§8), and no bird/pigeon-class concept exists here (C-8, RE2-D15).
- **No gamification at all in these concepts:** no XP, streaks, shops, leaderboards, notification-agent behavior. DESIGN.md requires a no-gamification alternative designed in parallel; these three concepts take the no-gamification path entirely, so the parallel alternative *is* the baseline.
- **Nothing ships without student validation and owner approval** (AGENTS.md; D-014 execution pending; G5 sign-off blocked).
- **No mascot preference, warmth, calmness or effectiveness claims** of any kind (G2 brief §3.2 anti-fabrication).

---

## Self-audit (author's, not independent acceptance)

- **No new evidence created.** Every ID cited exists in the files under Inputs; round-1 IDs (BD-01/02/05, BD-08, BD-A04, AU2-13/AU2-24, RE2-D15, TF-23/TF-27/TF-28) are cited only as quoted in the round-2/planning files read. No user preferences, personas, quotes or satisfaction claims were invented; comparator statements carry the advertised/untested qualifier.
- **Assumptions labeled:** A-1 (bookmark resonance), A-2 (tick legibility at 24–48 dp), A-3 (time-of-day light legibility), A-4 (four-arm study design), plus the interpretation note on the "notification/privacy-quiet" pose (C-4). Intended effects are written as hypotheses, not claims.
- **Originality screening not performed** (named as a gap in §3 and §5); the three concepts' distinctness is an analyst construction until reviewed.
- **Read-only except this file.** No git commands, no product code touched, no images generated. Nothing here selects a mascot, starts G2 execution beyond this brief, scores a gate, or approves scope.
- **Known limits:** all three concepts are desk constructions whose value is unknowable until the §4 study runs (owner-gated, D-014); per AGENTS.md, reviewers must not approve their own work — this file awaits independent audit, and every G2 acceptance criterion (G2 brief §7) still applies to any artifact built from it.
