# Strategy validation round 2 — opportunity stress-test and MVP alternatives (not a scope decision)

**Date:** 2026-12-29 (Asia/Dhaka). **Author:** Research Agent E (product strategy / opportunity validation), G1 round 2. **Status:** desk analysis only; PLANNING / DRAFT. This file challenges the round-1 opportunity set; it approves nothing, scores no gate, and does not finalize or recommend any MVP scope. Every strategic choice remains the owner's.

## 1. Purpose and method

- Stress-test hypotheses OP-01..OP-10 from discovery-synthesis.md against the full round-1 evidence base: direct-market.md (RE-D01–D13, RE-DG01–05, RE-DR01–15), adjacent-market.md (AM-01–13, AG-01–14, AR-01–11/13, AH-01–09), bangladesh-students.md (BD-01–20, BD-A01–05), aust-policy-crosscheck.md (AU-01–09), growth-and-review-evidence.md (GR-01–10, RR-01–12), plus START_HERE.md, RESEARCH.md, GROWTH.md, STATUS.md.
- For each hypothesis: (a) supporting round-1 evidence, (b) contradicting/weakening evidence, (c) the sharpest falsifier — the cheapest observation that would kill it, (d) verdict (STRENGTHEN / WEAKEN / SPLIT / MERGE / DEMOTE) with rationale. Verdicts reclassify research priorities; they do not authorize or delete work.
- New web evidence: none. Websearch was attempted for the specific gap "how Bangladeshi students actually share class routines (messaging groups)" and failed — provider returned HTTP 402 payment error, and a fallback search-engine fetch was bot-blocked (2026-12-29). All claims below rest on round-1 files; anything unsupported is marked UNKNOWN.
- Anti-fabrication: zero student participants exist; no invented quotes, personas, metrics or frequencies. All frequency claims are hypotheses pending primary research (bangladesh-students.md; STATUS.md G1 CONDITIONAL).

## 2. Verdict summary

| ID | Sharpest challenge | Verdict |
|---|---|---|
| OP-01 | Incumbents converge on the same daily job; only execution (no account, no ads, no CR dependence) may be left | **STRENGTHEN** (as core job; differentiation narrowed) |
| OP-02 | Import is commoditized (ClassCue/MyStudyLife/Schedo); exception/term semantics are the real evidence-backed pain | **SPLIT** (manual core strengthen; OCR import demote) |
| OP-03 | AUST policy self-conflicts (70% vs 60%), so eligibility claims are unsafe; state model and undo are well-evidenced | **SPLIT** (state model strengthen; eligibility demote) |
| OP-04 | Reliability is a quality bar, not a user outcome no one offers | **MERGE** (into OP-01/02 acceptance criteria) |
| OP-05 | No evidence any v1 user exists; v1's own content has a policy error | **DEMOTE** (to migration obligation) |
| OP-06 | Duplicates VarsityKotha at AUST, but CR distribution is the only evidence-backed low-cost channel | **STRENGTHEN** (as pilot experiment, conditional on CR willingness) |
| OP-07 | No public route data; demand unmeasured; niche frequency | **DEMOTE** (post-MVP optional) |
| OP-08 | Adjacent category evidence; own synthesis forbids mascot-required inference | **DEMOTE** (to G2 design variable, no-character control) |
| OP-09 | A floor requirement across all jobs, not a standalone outcome | **MERGE** (cross-cutting acceptance criteria) |
| OP-10 | Free-core friction evidence is real; growth-at-scale transferability is explicitly caveated | **SPLIT** (free core strengthen; organic-growth claim weaken) |

## 3. Per-hypothesis challenge

### OP-01 — find today's next class, time, room and changes instantly
- **(a) Support:** PreConnect today-snapshot with cache-first local data and "ease of finding information" reviews (RE-D05, RE-DR13/14); VarsityKotha next-class countdown + offline widget (RE-D06); DIU Campus Schedule today view (RE-D10); AH-01 calm-day agenda; AUST publishes routine/calendar so a personal copy is feasible (BD-A04, AU-01/02); phone-first context (BD-01/02).
- **(b) Weaken:** The job is already served by at least three incumbents, two AUST-adjacent: ClassCue lists AUST and advertises on-device scanning, section schedules, attendance, sharing, no account (RE-D13); VarsityKotha keeps an explicit AUST page with section routines (RE-D06, AU-07). The feature is table stakes. What may actually be left: no AUST email-domain verification (VarsityKotha gates by domain, AU-07), no AdMob ads (ClassCue privacy, RE-D13), no dependence on a CR having set up the section (RE-D06 model), and survival when the source feed rots (RE-D11). No evidence any AUST student finds current tools slow or painful — zero participants (bangladesh-students.md).
- **(c) Falsifier:** Timed observation of 6–10 AUST students retrieving next class/room with their current tool (gallery photo, CR-shared routine, existing app): if median ≈ ≤10s (AH-01 threshold), near-zero errors and stated satisfaction, the daily surface is parity, not value — OP-01 survives only as table stakes and strategy must differentiate elsewhere (setup cost, trust, breadth).
- **(d) Verdict: STRENGTHEN** as the core daily job (incumbent convergence validates the job exists) while narrowing claimed differentiation to execution: no account/verification, no ads, CR-independent, offline. Discovery-synthesis's own framing ("possible differentiation to test") is correct; this challenge confirms it and sharpens it.

### OP-02 — create/edit schedule once, optional verified import, one-time exception, term validity
- **(a) Support:** Recurrence/exception complaints are among the clearest round-1 signals (RR-03 one-date cancellation instead of deleting the series; RE-DR02 alternate-day/off-day arrangements; RE-DR09 term/holiday flexibility); BD routine formats are effective-dated, revision-prone, grid/row/mixed-script varied (BD-13–18); AH-02; manual-repetitive-entry pain (AR-03, RR-12).
- **(b) Weaken:** Photo/schedule import is commoditized — MyStudyLife (RE-D02, GR-05), Schedo (RE-D09), ClassCue on-device ML Kit (RE-D13) — so import cannot be the pitch. Zero import-accuracy evidence exists anywhere in round 1 (all listing claims untested, direct-market.md). Bangla/mixed-script OCR feasibility UNKNOWN. And VarsityKotha's CR model (RE-D06) suggests many students may never need personal import at all if the routine arrives socially.
- **(c) Falsifier:** Two-part: (i) the corpus test on ≥20 consented redacted BD examples (bangladesh-students.md corpus plan; 0 silently accepted wrong date/time bar) — any silent wrong date surviving review kills the import path; (ii) interviews where students with CR access never choose personal entry → import demand is niche.
- **(d) Verdict: SPLIT.** Manual one-time entry + exceptions + term validity: STRENGTHEN (RR-03, RE-DR02/09, BD-14–18). OCR/AI import: DEMOTE to optional post-core experiment (commoditized, accuracy unproven, must not gate core per discovery-synthesis OP-02).

### OP-03 — record and correct attendance; distinguish unknown/excused/cancelled
- **(a) Support:** Real stakes at AUST (70% attendance for exam eligibility, AU-04, BD-A01, BD-A03 recent BBA briefing); comparator failure patterns define the design space (ClassMate: unmarked becomes absent, deletion cascades, fixed 75% target — RE-D12 and r02 note; Attendance Manager per-course thresholds — RE-D04; Atten bilingual exceptions — RE-D07); Schedo attendance+import traction (GR-08); AH-04.
- **(b) Weaken:** Official AUST policy is internally contradictory (AU-04 70% vs AU-05 60%; BD-A01 vs BD-A02), so any default preset is unsafe; ClassCue already ships attendance for AUST-listed sections (RE-D13); self-logging labor tolerance is explicitly unknown (bangladesh-students.md "daily self-report labor"); "safe bunk" positioning is off-limits (GR-08 implication; discovery-synthesis OP-03).
- **(c) Falsifier:** Observation/interviews where students already track attendance to their own satisfaction (notebook, register photos, spreadsheets — which one is UNKNOWN) and reject per-class app logging as more work than value (≥6 of 8–10) → only the calculator/forecast survives, not the log.
- **(d) Verdict: SPLIT.** State model (present/absent/excused/cancelled/unrecorded, undo, per-course self-entered target): STRENGTHEN. Official-eligibility/forecast framing: DEMOTE to self-entered target with explicit source and uncertainty (AU-04/AU-05 conflict; bangladesh-students.md AUST consequence note).

### OP-04 — trust reminder, actual alarm, and widget state
- **(a) Support:** Cross-category complaint evidence (RR-10 incorrect widget time, RR-11 wants a "true alarm", AR-03 widget/notification discrepancies, AR-05 battery-settings failures, RE-DR01/07/10); competitors disclaim reliability in terms (ClassCue, RE-D13) or claim untested reboot persistence (ClassMate, RE-D12) — a real trust gap; AH-03.
- **(b) Weaken:** This is an engineering quality bar, not a user outcome no one offers; no device test exists (discovery-synthesis OP-04); no evidence students select planners on alarm reliability.
- **(c) Falsifier:** Bench tests on representative low-end Androids (BD-02 device context) where battery optimization/Doze defeats in-app alarms and no honest mitigation reaches target reliability → the promise must be re-worded as a limited reminder; OP-04 fails as a differentiator and becomes a truthfulness constraint.
- **(d) Verdict: MERGE** into OP-01/OP-02 acceptance criteria as a reliability gate with device-test evidence; not a standalone user-facing opportunity.

### OP-05 — preserve v1 grades/exams/focus/notes/tasks with progressive disclosure
- **(a) Support:** Migration/data-loss pain at the closest global comparator (RE-DR07/08/09); the v1 modules exist (START_HERE baseline; repository); owner constraint that v1 is not disposable (START_HERE, AGENTS.md).
- **(b) Weaken:** No evidence any v1 user exists — user count, package, feedback are explicitly unresolved owner questions (START_HERE "Questions to resolve"). Grades/CGPA space is mature and crowded (RE-D01/03, RE-D08). AU-06 shows v1's own content is suspect (3.50 Dean's List line vs official 3.750), so preservation must include correction, not just retention. Module use is term-frequency, weakly fitting a "daily companion".
- **(c) Falsifier:** Owner data shows ~zero retained v1 users AND pilot students show no grades-module intent beyond existing tools → preservation matters only for data export/integrity, not feature prominence.
- **(d) Verdict: DEMOTE** from opportunity to retention/migration obligation: keep data and access, fix policy errors (AU-06), but module prominence decisions wait for v1 baseline evidence (G0 builds/tests not yet run, STATUS.md).

### OP-06 — optional offline share/import of a clean section template
- **(a) Support:** CR-mediated distribution is demonstrated as a pattern (VarsityKotha: CR sets routine once, everyone receives it, plus cancellation alerts — RE-D06; Class Organizer's CR-feed history — RE-D11); PreConnect QR sharing (RE-D05); the only campus-comparable organic traction case (PreConnect, one campus, +37.4%/86d cumulative proxy — GR-07, RE-DG01); GROWTH.md pilot design.
- **(b) Weaken:** It duplicates a live AUST competitor (VarsityKotha, AU-07) — though that competitor's AUST traction is unproven (0/10 verified ratings on its AUST page, AU-07). Trust, consent and stale-template risks are unmeasured (OP-06 row in discovery-synthesis). Cold-start: value materializes only when a CR adopts. Students may treat the official PDF as source of truth (BD-A04).
- **(c) Falsifier:** CR interviews (bangladesh-students.md "ask class representatives later") where CRs already maintain VarsityKotha/notice channels and refuse a second system, or recipients reject peer-shared templates as unofficial → OP-06 dies as an acquisition lever and setup cost must be solved individually (OP-02).
- **(d) Verdict: STRENGTHEN** as the highest-leverage *pilot experiment* for setup cost and acquisition — the only evidence-backed low-cost channel (RE-D05/06/11, GR-07) — conditional on CR willingness, and backend-free (QR/file) per GROWTH.md.

### OP-07 — optional campus transit / commute planning
- **(a) Support:** AUST bus service exists (AU-03, 2025 launch); peer institutions publish transport pages (BD-19/20); PreConnect integrates bus routes (RE-D05).
- **(b) Weaken:** No public AUST route data (AU-03 proves existence, not routes/times); BRACU's detailed schedule sits behind a G Suite login (BD-19) — data access is the structural blocker; demand unmeasured and flagged possibly niche (bangladesh-students.md; discovery-synthesis OP-07); no live-ETA evidence anywhere (BD-19/20 caveats).
- **(c) Falsifier:** Commuter interviews where the departure decision is simply "class time minus fixed travel" with no route lookup (bangladesh-students.md JTBD row) → no daily job; and/or no lawful AUST route data obtainable → cannot ship regardless of demand.
- **(d) Verdict: DEMOTE** to post-MVP optional module, blocked on both data access and demonstrated commuter demand.

### OP-08 — gentle original mascot with no-character option
- **(a) Support:** Finch shows companion attachment at scale (AM-01, GR-06 ~2M daily via word of mouth, AR-01 university-reviewer anecdote); optional-reward patterns exist (AM-05/08); AH-05.
- **(b) Weaken:** Adjacent-market's own synthesis: "no mascot requirement should be inferred from Finch success" (self-care category, not academic). Mascot-gating-core is a listed anti-pattern (adjacent-market anti-patterns; AR-01 shop clutter, RR-05 sponsored-theme refund complaint). Zero Bangladeshi student preference evidence. v1 has no mascot (START_HERE baseline).
- **(c) Falsifier:** The matched-task test already specified in OP-08: mascot variants add task time or reduce perceived calm vs the no-character control → ship off by default or not at all.
- **(d) Verdict: DEMOTE** from product opportunity to G2 design-exploration variable with a mandatory no-character control; never gates core utility (AH-05, adjacent anti-patterns).

### OP-09 — accessible, bilingual, low-data interactions with portable records
- **(a) Support:** Phone-first nation (BD-01: 97% mobile ownership, 6.1% computer; BD-02: 72.4% smartphone households); students with disabilities in Bangladeshi HE use Android devices (BD-06/07); Bangla notices with mixed dates exist (BD-18, BD-A05); Atten proves full bilingual implementation (RE-D07); Loop proves free offline + export at scale (AM-07); readability complaint precedent (AR-08).
- **(b) Weaken:** Bangla *UI* preference is unverified (AUST publishes English policy pages, AU-04/05, and Bangla notices, BD-A05 — preference UNKNOWN); accessibility is a floor, and no round-1 evidence shows it as an acquisition differentiator (ClassCue's accessibility is untested/unknown, RE-D13).
- **(c) Falsifier:** Pilot tasks where TalkBack/large-text/low-end-device flows fail, or mixed-script input breaks → floor not met (a quality failure, not hypothesis death); or AUST students reject a Bangla UI and mixed-script handling goes unused → reduce bilingual scope to notice-reading.
- **(d) Verdict: MERGE** into every job's acceptance criteria as a cross-cutting floor: accessibility, bilingual content handling, low-data behavior, and export/portability (the latter a hard requirement per RE-DR08 data-loss and AM-07 export precedent). Not a standalone user outcome.

### OP-10 — useful free product with ethical organic growth
- **(a) Support:** Competitor monetization friction creates switch space (MyStudyLife scan paywall + promo clutter, RR-01; Structured recurring paywall, RR-12; Finch sponsored-themes complaint, RR-05; upgrade prompts, AR-03); free-core strategy at scale (GR-02); Finch word-of-mouth (GR-06); affordability context (BD-05 data costs); PreConnect no-ads positioning (RE-D05).
- **(b) Weaken:** Free is an owner constraint, not an evidence-derived discovery. The growth cases are explicitly non-transferable (GR-01 category difference; GR-04 short iOS event spike; GR-05 no acceleration evidence). Only GR-07 is campus-comparable, and it is a tiny-base, single-campus, BRACU-specific, open-source proxy. Willingness to switch *because free* is unmeasured (discovery-synthesis: do not presume).
- **(c) Falsifier:** Pilot cohort where students satisfied with a free incumbent (gallery photo, VarsityKotha, ClassCue) show no switching intent at zero price → "free" alone does not move anyone; the growth thesis then rests entirely on setup-cost and execution superiority.
- **(d) Verdict: SPLIT.** Free/no-paywall/no-ads core: STRENGTHEN (friction + affordability evidence; owner mandate). Organic growth at scale: WEAKEN — treat as UNKNOWN until conserved pilot retention evidence exists (GR caveats; discovery-synthesis growth paragraph).

## 4. Provisional jobs-to-be-done (all unvalidated; no interviews exist)

Frequency is a hypothesis. Best evidence anchor given; none is observed behavior.

| # | Candidate job (formulated, not a quote) | Frequency hypothesis | Best evidence anchor |
|---|---|---|---|
| J1 | Find my next class — time, room, section — right now | Multiple times daily | RE-D05/06/10, RE-DR14, AH-01, BD-A04 |
| J2 | Know a class was cancelled/moved/rescheduled before I leave for it | Weekly–irregular, spikes at term start/exam periods | RE-D06, BD-14/17/18, bangladesh-students.md JTBD table |
| J3 | Record attendance per course and know where I stand vs the bar | After class / weekly | AU-04, BD-09–12, RE-D04/07/12, GR-08 |
| J4 | Get my new term routine into a usable personal form | Per term + on each revision | BD-13–18, AR-03, RR-12 |
| J5 | Change one occurrence without breaking the whole term template | Weekly–irregular | RR-03, RE-DR02/09, BD-14 |
| J6 | See what is coming (exams/deadlines) and choose the next action | Weekly, spiking before midterms/finals | BD-17, RE-D05 (exam rooms), START_HERE v1 baseline |
| J7 | Decide when to leave / which transport option is actually available | Daily for commuters; niche-flagged | AU-03, BD-19/20 |
| J8 | Check results / CGPA standing | Per term | BD-A05 (IUMS), AU-06, RE-D08 |
| J9 | Recover after missing days without shame or lost data | Occasional | BD-08, AM-10, AR-07 |
| J10 | Get my records out (and back in) safely | Rare but critical | RE-DR08, AM-07 |

## 5. Current workflows and switching costs

### What students use today (per round-1 evidence; gaps marked UNKNOWN)

| Current tool/workflow | Evidence | Confidence |
|---|---|---|
| Official department routine pages / iframes (AUST CSE routine, academic calendar) | BD-A04, AU-01/02 | Strong (page existence); usage UNKNOWN |
| Institutional portals with PDF download (BUBT selector; NDUB Ramadan PDF; VU grid; FIU rows) | BD-13–16 | Strong (format existence); usage UNKNOWN |
| IUMS for approved results | BD-A05 | Strong (stated by AUST Controller) |
| Bangla notice pages (DU restart changes; AAUB exam cover) | BD-18, BD-A05 | Strong (publication); reception workflow UNKNOWN |
| CR-mediated routine distribution | RE-D06 (VarsityKotha model), RE-D11 | Strong as a product pattern; AUST CR behavior UNKNOWN |
| Existing apps: ClassCue (AUST-listed), VarsityKotha (AUST page), PreConnect (BRACU), DIU pair | RE-D13, AU-07, RE-D05, RE-D10/11 | Listing existence strong; AUST adoption unproven (AU-07: 0/10 verified ratings) |
| Phone-gallery photo of the routine | Implied by import pitches built around photographed/printed schedules (RE-D09, RE-D13) | Weak/indirect; direct observation UNKNOWN |
| Messenger/WhatsApp class groups | None in round-1 files; named only as a validation question (bangladesh-students.md "Channels used (portal, PDF, photo, messaging)") | **UNKNOWN** — websearch unavailable this round (HTTP 402, 2026-12-29) |
| Google Sheets / paper notebooks | None in round-1 files; interview protocol asks (bangladesh-students.md Q2/Q6) | **UNKNOWN** |

### Why switching to any app is hard (analytical, anchored)

1. **Data-entry cost.** The schedule must be re-created by hand; manual repetitive entry is a documented churn driver (AR-03 "manual repetitive data entry perceived as defeating the schedule's purpose"; RR-12). The incumbent artifact (photo/PDF) costs zero.
2. **Zero-maintenance incumbent.** A gallery photo or official PDF needs no upkeep; RE-D11 shows what happens when an app's routine feed rots — students burned by stale data rationally prefer static artifacts.
3. **Social coordination.** Under the CR model one person's effort serves the whole section (RE-D06); an individual app adds a parallel system the group derives no benefit from — a cold-start problem (OP-06).
4. **Trust in unofficial sources.** PreConnect is explicitly unofficial (RE-D05); ClassCue collects AdMob device/diagnostic data and disclaims reminder reliability (RE-D13); AustHub's history of missing department data (AU-08). Official channels (BD-A04, BD-A05) carry institutional authority a third-party app cannot claim; positioning must be coexistence (BD-13 implication).
5. **Verification friction is double-edged.** VarsityKotha's AUST email-domain gate (AU-07) is friction a no-account app avoids — but it is also a trust signal; an anonymous app must earn trust by other means (provenance, offline behavior, export).
6. **Device and data constraints.** Low-end Android and data costs (BD-01/02/05) mean the app must be small and fully offline or it loses to paper/photo by default.
7. **Institutional coupling.** Results live in IUMS (BD-A05); schedules live in department pages (BD-A04). The app is a personal copy, never the authority — any UI implying otherwise damages trust.

## 6. Provisional MVP alternative scopes (presented, not recommended)

No winner is chosen here; falsification evidence and owner decision come first.

### Alternative A — "Next-class-first minimal shell around v1"
- **Include:** new offline today/next-class home surface (widget-capable, no account); manual timetable with term validity and one-off exceptions; attendance state model (present/absent/excused/cancelled/unrecorded, undo, per-course self-entered target with source caveat); retained v1 modules (grades/CGPA with the AU-06 Dean's List configuration corrected, exams, tasks, notes, focus timer, spaced repetition, exports) behind progressive disclosure; bilingual content handling (OP-09 floor).
- **Exclude:** OCR/AI import including BYOK; section-template sharing; bus/commute; mascot; accounts/backend; academic-calendar auto-import; community anything.
- **Rationale:** OP-01 strengthened as the incumbent-validated daily job; OP-02 manual core and OP-03 state model strengthened; OP-05 demoted to obligation (retain, don't lead); OP-07/08 demoted. Lowest new-risk path to a "calm daily companion" with v1 as depth.
- **Falsification:** the OP-01 observation study — if current tools give ≤10s median next-class lookup with satisfaction (n=6–10), the shell adds no value and A collapses toward C; if attendance self-logging is rejected as labor, strip to a calculator.
- **Unverified assumptions:** current lookup is actually slow/painful; students want one app rather than photo+paper+portal; v1 modules merit retained prominence; attendance logging labor is tolerated.

### Alternative B — "Setup-cost killer: section sharing + optional local import + attendance core"
- **Include:** Alternative A core, plus offline versioned section-template share/import (QR/file, provenance, review-before-apply, stale-detection) and optional device-local photo/PDF routine import with per-row review, manual fallback always first-class.
- **Exclude:** mascot; bus; BYOK cloud AI; accounts; any hosted backend or community; grades-first positioning (v1 grades retained but secondary).
- **Rationale:** setup/entry pain is the strongest churn evidence (AR-03, RR-12); CR/shared distribution is the only evidence-backed traction pattern (RE-D05/06/11, GR-07); ClassCue's execution gaps (AdMob collection, disclaimer-heavy terms, RE-D13) and VarsityKotha's verification friction (AU-07) leave a specific opening: no-account, no-ads, editable, honest.
- **Falsification:** CR interviews — CRs refuse a second channel or recipients distrust peer templates → sharing premise dies; the ≥20-example corpus test (bangladesh-students.md plan) produces any silently accepted wrong date/time → the import path fails its 0-wrong-date bar and must be cut.
- **Unverified assumptions:** CR willingness; local OCR accuracy on mixed Bangla/English grid/row formats (BD-14–18 — feasibility UNKNOWN); trust transfer from CR to app; owner authorization for redacted samples and corpus.

### Alternative C — "Keep-and-refine v1 only"
- **Include:** v1 module set only; reliability fixes (device-tested reminders/alarms per OP-04 gate), policy corrections (AU-06), accessibility/bilingual hardening, widget polish; no new modules.
- **Rationale:** zero round-1 evidence that any new module's demand exceeds v1's; OP-05 demotion; RE-D11/AU-08 caution that maintained-data features rot; smallest diff, fastest path to real users.
- **Falsification:** owner data shows ~no retained v1 users, or no daily-frequency job exists in v1's current form (G0 UX walkthrough unanswered) → "refine only" polishes a product without a daily job and cannot deliver the calm-daily positioning; strategy must move to A or B.
- **Unverified assumptions:** v1 has users at all; v1's quality baseline is adequate (G0 builds/tests not yet run, STATUS.md).

## 7. Non-goals (round-1 anti-patterns; evidence-linked)

| Non-goal | Evidence |
|---|---|
| "Safe bunk"/skip-encouragement attendance framing | GR-08 implication note; discovery-synthesis OP-03 |
| Chat, classifieds, blood donation, teacher/course ratings, community feeds | RE-D06/08; AH-09 caution; discovery-synthesis |
| Accounts, mandatory email verification, sign-in for core value | START_HERE owner constraints; AU-07 contrast; AM-07/10 comparators |
| Ads, paid tiers, paid backend at launch | AGENTS.md; START_HERE; discovery-synthesis blockers; RE-D13 AdMob caution |
| Streaks, guilt, leaderboards, competitive minutes, punitive points | AR-05/06/08, AR-13, AH-05; GROWTH.md |
| Institutional scraping, login bypass, IUMS integration | BD-13 implication; BD-A05; AGENTS.md |
| Live bus ETA/GPS promises | BD-19/20, AU-03 |
| Official exam-eligibility or Dean's List badges/presets | AU-04/05/06 conflict; BD-A01/02 |
| Mascot or mood interaction gating core utility | adjacent-market anti-patterns; AR-01, RR-05 |
| Cloud upload of documents or BYOK as a requirement | START_HERE owner constraints; AH-08; RE-DR04 (AI must be opt-in) |
| Hosted sync/community backend at launch | GROWTH.md; AR-07, RR-07 (server-outage anecdotes) |
| Alarm/reminder overclaims ("guaranteed" notifications) | RR-10/11, AR-03, RE-D13 terms disclaimer |

## 8. Validation blockers and what closes them

| Blocker | Evidence of the gap | What closes it |
|---|---|---|
| Zero student participants (owner declined recruitment) | bangladesh-students.md header; STATUS.md G1 CONDITIONAL | Owner-approved 8–12-person AUST protocol already drafted in bangladesh-students.md |
| No v1 usage facts (users, package, feedback) | START_HERE "Questions to resolve"; STATUS.md G0 PARTIAL | Owner data + G0 UX walkthrough of the live app |
| No redacted AUST routine/exam/transport documents | AU-01; discovery-synthesis next-round #1 | Owner-supplied redacted samples |
| AUST attendance policy conflict (70% vs 60%) unresolved | AU-04 vs AU-05; BD-A01 vs BD-A02 | Current official/department confirmation via owner |
| No device alarm/reminder reliability evidence | discovery-synthesis OP-04; AR-03/05 | Bench tests on representative low-end Androids (BD-02 context) |
| No parser/OCR corpus; import accuracy UNKNOWN | bangladesh-students.md corpus plan | ≥20-example consented redacted corpus with field-level scoring |
| No CR/class-representative input | OP-06 row; RE-D06 model untested at AUST | CR interviews (bangladesh-students.md "ask class representatives later") |
| Messaging-channel workflow evidence missing; websearch failed this round (HTTP 402, 2026-12-29) | bangladesh-students.md "channels used" validation question | Targeted desk round when search access is restored, or interviews |
| No DAU/retention for relevant comparators (proxies only) | GR-07/08, RE-DG01/02 caveats | Weekly same-metric recapture + conserved pilot cohort retention |

## 9. Next evidence needed (priority order)

1. **OP-01 timed observation of current next-class lookup** (existing tools, 6–10 students) — decides Alternative A's core premise vs C.
2. **CR willingness interviews** — decides Alternative B's distribution premise.
3. **Owner inputs:** v1 usage data, package identifiers, redacted AUST documents, current policy confirmation (START_HERE unresolved questions).
4. **Corpus build + import accuracy bench** (mixed Bangla/English, grid and row formats) — gates any import work.
5. **Device alarm/Doze/battery bench on low-end Android** — gates OP-04 acceptance criteria.
6. **Weekly same-metric market recapture** (PreConnect, Schedo, ClassCue, VarsityKotha) per RE-DG01/02 method.
7. **Messaging-channel desk evidence** when websearch access is available.
8. **G0 completion:** v1 UX walkthrough, builds/tests (STATUS.md) — precedes any v1-prominence decision.

## Self-audit (not independent acceptance)

- No new evidence was created: every ID cited was verified against the round-1 files; no interviews, quotes, personas, usage counts or growth claims were invented. Verdicts are analyst judgments offered for owner decision, not gate scores or scope approvals.
- Websearch and search-engine fetch failed (HTTP 402 payment; bot challenge) on 2026-12-29; the messaging-group workflow gap and any other web-dependent claim remain UNKNOWN rather than asserted.
- Limitations inherited from round 1 unchanged: zero participants, listing claims untested, growth proxies cumulative-only, AUST policy conflict open, v1 baseline unverified. No repo file other than this one was created or modified; no git commands run.

## Round-2 reconciliation addendum (2026-12-29, applied by lead after independent audit AUD2-05/AUD2-07)

This file was authored against the round-1 evidence base before the concurrent round-2 artifacts existed. The verdicts below are **not silently rewritten**; this addendum records which statements round 2 supersedes and which verdicts still stand.

- **OP-07 (superseded statement):** the round-1-grounded line "No public AUST route data" is **incorrect after round 2**. AU2-18/AU2-19 document published BMC notices (Oct–Nov 2025) containing route stop lists, two daily waves and the Tk 2,000/semester fee, as scanned PDFs with Bangla bus names. The DEMOTE verdict still stands, but on revised grounds: data exists only inside dated scanned notices with no stable page (AU2-15: no bus page in the sitemap), current-term validity is UNKNOWN, and demand remains unmeasured.
- **OP-06 (premise needs restating):** round-2 RE2-D15 records that the BD comparator Notice advertises a networked CR-room/chat backend. The "sharing without a live backend" premise remains valid as a *StudyBro design choice*, but it is no longer an uncontested local norm; effectiveness of CR-mediated distribution remains unmeasured (see AUD2-03).
- **OP-02 / OP-10 (rationale updated, verdicts unchanged):** both predate the documented Bangla OCR gap (technical-feasibility.md, ML Kit v2 supports no Bangla) and the ClassCue deep dive (direct-market-r2.md). OP-02's SPLIT verdict is reinforced — import is both commoditised *and* technically constrained for Bangla. OP-10's free-core half is unchanged.
- **Citation imprecisions flagged by the audit (AUD2-07), corrected here as reading notes:** RE-D11 does not mention a CR feed; GR-05 is a scale claim only and should not be cited for MyStudyLife import; of BD-06/BD-07 only BD-06 reports Android phone use; RE-DR04 is one reviewer's preference for opt-in AI, not an evidenced requirement; and OP-05's "module use is term-frequency" is an unflagged analyst hypothesis.
