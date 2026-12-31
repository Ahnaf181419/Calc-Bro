# G2 design exploration — independent audit (Agent G)

**Date:** 2027-01-01 (Asia/Dhaka). **Auditor role:** Agent G, independent critical auditor; separate AI session context, not a human reviewer. **Independence limitation:** I authored none of the four G2 artifacts (produced 2026-12-31 by separate design agents); my independence is a separate model context, not a different human or institutional reviewer. **Scope:** `docs/design/2026-12-31/d1-next-event-concept.md`, `d2-timeline-concept.md`, `d3-context-first-concept.md`, `mascot-exploration.md`, audited against `docs/planning/G2_RESEARCH_BRIEF.md` (requirements, corpus, scripts T1–T5, acceptance), `docs/planning/DECISIONS.md` D-009…D-018, and the frozen 2026-12-29 evidence registers. Read-only; this is the only repo file created/modified; no git commands. **This is not design acceptance, not a gate score; G2 remains open pending student validation and owner sign-off; no gate is promoted.**

**Overall verdict (short):** all three concept specs and the mascot exploration are **USABLE AFTER CORRECTIONS** — comprehensively specified, strongly compliance- and assumption-disciplined, with no Critical/High findings; corrections are citation/precision fixes (2 Medium, 7 Low). No fabricated participants, results or preferences were found. Zero student participants exist; all concepts are unvalidated desk specifications.

---

## 1. Requirements-coverage table (G2 brief ten required elements)

Elements: (1) concept/hypothesis; (2) IA; (3) flows incl. first-run import + returning-v1-user walkthrough; (4) states incl. E5–E8 import errors; (5) non-display discipline; (6) provisional module placement; (7) accessibility; (8) falsification hooks vs T1–T5; (9) originality statement; (10) open questions.

| Element | D1 next-event | D2 timeline | D3 context-first |
|---|---|---|---|
| 1 Concept + hypothesis | Present (§1, hypothesis quoted from brief; evidence anchors) | Present (§1; risks R-D2a–d named) | Present (§1; three-moment assumption prominently labelled; risks R-D3a–e) |
| 2 IA | Present (§2: one top-level Home; depth ladder; screen inventory) | Present (§2: one spine at day/week/term zooms; Timeline+Modules+Settings) | Present (§2: Today context surface; Library; modes; navigation rules; privacy floor) |
| 3 Flows: first-run import + manual + returning v1 | Present (§3a both paths equal-billing; document facts, section pick, row review, confirm; §3e full returning-v1 walkthrough) | Present (§3a import + manual grid; §3e returning-v1 walkthrough, v1 schedule empty-state handled) | Present (§3a import + manual; **weak:** manual path saves one class without term-validity handling — see G2A-07; §3f returning-v1 walkthrough) |
| 4 States incl. E5–E8 | Present (§4: full empty/loading/error table; E5 blocking + override open; E6/E7a/E7b/E8; offline normal) | Present (§4: all states incl. E5–E8; **weak:** E5 allows "import anyway" with marker — divergence to label/hypothesis, G2A-06; module-empty state not a table row) | Present (§4: all states incl. E5–E8; **weak:** E5 allows explicit acknowledged override; module-empty state not a table row) |
| 5 Non-display discipline | Present (§5 explicit list; no dashboard/stats/mascot) | Present (§5 + clutter budget cap) | Present (§5 12-item list incl. no commute/location/notifications beyond user-set) |
| 6 Provisional module placement | Present (§6 table, every row PROVISIONAL pending E-4) | Present (§6 table PROVISIONAL; Modules grouping labelled hypothesis) | Present (§6 table PROVISIONAL; Library single path) |
| 7 Accessibility | Present (§7: contrast/tokens deferred, screen-reader label, shape+text, large text, reduced motion, mixed script, low-end) | Present (§7: list-mode equivalent for reader, no parallax, large-text reflow, mixed script, low-end) | Present (§7: reduced motion, linear narration, large text, mixed script, low-end, unexecuted stated) |
| 8 Falsification hooks T1–T5 | Present (§8 table all T1–T5 + E-corpus + OP-01 observation) | Present (§8 table all T1–T5 + corpus/observation/engineering hooks) | Present (§8 table all T1–T5 + standing D3 falsifiers) |
| 9 Originality statement | Present (§9 comparator row + drawn-from-evidence/invented lists + no-cloning) | Present (§9 multi-comparator table, deliberate differences) | Present (§9 multi-comparator table, advertised/untested qualifiers) |
| 10 Open questions | Present (§10 12 questions incl. T1/E4/E5/T5) | Present (§10 11 questions) | Present (§10 15 questions, rhythm assumptions first) |

**Weak elements summary:** D3 manual first-run term validity absent (G2A-07); D2/D3 allow explicit stale-document override without labelling it as a tested hypothesis and diverge from D1's blocking default (G2A-06); D2/D3 state table omits a module-empty state row (minor, implied in §3e/§4 prose); all three repeat "one page per section" as exact though CSE is 24 pp / 21 section headings + 3 continuation pages (G2A-09). No required element is missing from any concept.

---

## 2. Locked-decision compliance (D-009…D-018)

| Decision | D1 | D2 | D3 | Mascot | Result |
|---|---|---|---|---|---|
| D-009 no official attendance preset/eligibility; self-entered target | §3d.6 explicit conflict 70/60, self-entered, no side, no bunk; §4.3/§7 | §3d.4 per-course target "set by you", 70/60 uncertainty, no preset/eligibility | §2.3/§3d/§5.5 no percentage/target on Today; S5 self-entered target with uncertainty; D-016 marked pending | §1 framing: "Attendance targets remain user-entered (D-009); no companion state may imply official meaning" | **PASS** all four |
| D-010/D-017 3.50 line = user-set goal, never honor | §3e.4 "your goal", never Dean's List/honor; §6 table | §3e.3 user-set goal, 3.750 single source flagged; §6 table | §3f.4 user's goal, never honor; §6 table | n/a | **PASS** all |
| D-011 no launch-critical OCR promise; photo/OCR deferred | §3a.5 "no OCR… photo/scan out of scope per D-011"; error state "Photo import isn't supported yet"; no OCR promise | §3a document check; §4 "Photo/OCR explicitly out of scope (D-011)"; originality "photo/OCR-first (D-011)" | §4 E7 "photo/OCR import is deferred scope (D-011)"; §5/§7 no OCR | n/a | **PASS** all |
| D-012 execution/ads-posture/breadth, not novelty | §9 "Deliberately non-novel… execution promises (free, no ads, offline…)" | §9 "differentiation by demonstrated execution…" | §5 no AI branding; §9 no ads, text-PDF-first; no novelty claims | comparative mechanism exclusions | **PASS** all |
| D-015 v1 Flutter foundation; modules retained/progressive disclosure | §3e, §6 all v1 modules reachable via Tools, placement provisional, data intact | §3e, §6 S8 Modules, v1 data populated, no orphan | §3f, §6 Library single path; data intact; baseline green noted | control shell includes v1 modules behind disclosure | **PASS** all |
| D-018 MVP = Alt B: text-PDF IUMS import + review-before-save; manual first-class; sharing staged pilot NOT first-run; photo/OCR deferred; attendance state model/self-entered; v1 progressive disclosure | §3a import review-before-save; equal-billing manual; sharing "deliberately absent from all first-run core flows and from the home"; photo/OCR out; attendance states + self-entered target | §3a same; "Section-template sharing is absent from first-run"; manual grid; photo/OCR deferred; attendance states/self-target | §3a import+manual; "No section sharing anywhere in first-run flows"; manual first-class; photo/OCR deferred; attendance state model; Library | §1/§2 control shell mirrors Alt B; text-PDF import; no sharing mention in first-run control | **PASS** — but all three attribute a "six-state model incl. Late" to D-018/D-009; D-018 does not enumerate states and OP-03's model is present/absent/excused/cancelled/unrecorded (G2A-01) |
| No skip-encouraging copy | §3d.6 explicitly forbids "safe to skip"/bunk calculus | §3d.4/§5.5 no safe-to-skip | §5.5 no unsafe skipping; §9 "no bunk-forecast" | none | **PASS** all |
| No invented commute/travel planning (time-until-event only) | Countdown to start / rest of today only; no commute/departure content | time-until header only; no transport | §2.3 explicit boundary; §5.1 "no travel estimates, leave by, prep-time defaults, transport"; §3b time-until only | "anchors the app to the physical day — the same clock that governs 'when to leave'" is descriptive only, no feature | **PASS** all (no travel planning anywhere) |
| No guilt/streak/punitive mascot mechanics | none; anti-engagement list | none; no streak/guilt copy | §3d guilt explicitly absent; no streaks/leaderboards | C-2/C-5: no XP/progression/economy, no decay/death/guilt; hideable | **PASS** all |
| No destructive migration language | export-first, keys retained, failure blocking | export-first, old term retained, export offered | export-first, non-destructive, never overwrite | control/recovery no data loss | **PASS** all |

**Other locked-scope checks:** no accounts/sign-in in any concept (pass); no ads/paywalled daily core (pass); no backend/network core (pass); no design tokens or visuals (pass); no selected concept/mascot (pass); no student-validation claims (all state zero participants and unexecuted protocols — pass); no gate scoring/acceptance (pass).

---

## 3. Citation-verification table

| # | Citation (artifact) | Check against source | Result | Detail |
|---|---|---|---|---|
| C-1 | D1 J1 anchors: RE-D05/D06/D10, RE-DR14, AH-01, BD-A04 (strategy §4) | Read strategy-validation-r2 §4 J1 row and round-1 files | REPRODUCED | Exactly matches J1 anchor list. |
| C-2 | D1 RR2-32, RR2-51, RR2-28, RR2-14, RR2-05, RR2-62; RR-03/RR-10 cited via strategy | Read review-mining-r2 register rows | REPRODUCED | All rows exist and say what is claimed (single-day cancel, duplicate entries, backfill, rollover re-auth, walkthrough/lab-seminar near-miss, slopified). |
| C-3 | D1 AU2-13/24/30/31/32/22/14/12; TF-27/28/46/23/40/41/03 | Read aust-context, technical-feasibility, prior PDF audit | REPRODUCED | Timestamps/terms/types match; TF grid/widget/permission/migration rows match. |
| C-4 | D1/D2/D3 D-018 "six-state model (present/absent/late/excused/cancelled/unrecorded)", "'Late' added per D-018 wording" (D1 §3d.2/§9; D2 §3d.1/§9; D3 S5) | Read DECISIONS D-018/D-009; OP-03 state model in strategy | **NOT REPRODUCED** | D-018 and D-009 do not enumerate attendance states and do not mention "Late"; OP-03's state model is present/absent/excused/cancelled/unrecorded. "Late" is a concept proposal, not a locked decision. |
| C-5 | D1 §9 "RR2-07 is ClassCue's advertised premium" | Read review-mining RR2-07 | PARTIAL | RR2-07 is one undated Chrome-Stats user review reporting the next-class widget is premium-only (~$1/mo, ~$10/yr), not a publisher advertisement/listing fact. |
| C-6 | D1 OP-01/02/03/04/05/06/09 verdicts, JTBDs J1/J2/J3/J4/J6/J9, AH-01/05/07, AR-01/05/08/13, GR-08 | Read strategy-validation, adjacent-market | REPRODUCED | IDs exist and claims align; frequencies labelled hypotheses. |
| C-7 | D2 AU2-13/24/30/31/32/22/14/12/16/17/11; page counts "CSE 24 / EEE 35 / CE 23 / TE 31 / MPE 24" | Read aust-context rows + prior PDF audit | REPRODUCED | Page counts exact; stamps/terms/error cases match. |
| C-8 | D2 RR2-05/56/62/14/28/51/32/55/06; AR-03; AM-03; AM-01-08 family | Read review-mining, adjacent-market | REPRODUCED | Rows/claims present (RR2-55 paywall, RR2-56 uncongested week view, RR2-06 unverified anecdote). |
| C-9 | D2 §3e.5 "portability requests RR2-02/32 as cited in review-mining-r2.md §5.3" | Read RR2-02 and RR2-32 rows; review-mining §5.3 | **NOT REPRODUCED** | RR2-02 requests cloud backup/sync; RR2-32 is MyStudyLife 2019 widget/single-day-cancellation review — no portability request. The underlying review-mining §5.3 sentence repeats this error. |
| C-10 | D2 §8 engineering hook and D3 §10 #14: "TF-26/TF-12 §12.3" (D3 attributes it to "G2 brief §6 note") | Read TF-12 row and technical-feasibility §12; G2 brief §6 | **NOT REPRODUCED** | TF-12 is OpenAI API data-usage terms, not a device-matrix note; the intended reference is technical-feasibility §12 item 3 (exact-alarm reliability unknown). G2 brief §6 does not contain the phrase. |
| C-11 | D3 §3a.2 "manual-entry cost is the #1 documented switching barrier, AR-03/RR2-12" (D-018 also carries RR2-12) | Read review-mining RR2-12; round-1 RR-12; strategy §5 item 1 | **NOT REPRODUCED** | RR2-12 is VarsityKotha's single generic "all-in-one solution" review; the manual-entry/switching-cost evidence is AR-03 plus round-1 RR-12 (Structured recurring paywall/manual repetitive entry). D-018's citation has the same typo. |
| C-12 | D3 §9 Schedo "attendance/bunk tracking delight (7 of 10 sampled reviews explicitly about attendance — review-mining §5.5, corrected §8)" | Read review-mining §5.5 + §8 | REPRODUCED | Corrected §8 states Schedo attendance 7/10 explicitly about attendance (9/10 positive overall); correction applied correctly. |
| C-13 | D3 RR2-05, RR2-06, RR2-14, RR2-28, RR2-30/56, AU2-01/02/13/24/27–32/22/14/15/18/19, D-016, TF-46, OP-01/02/03/05/07/09 | Read sources | REPRODUCED | All exist and match claims (including route data only in scanned notices, 70/60 conflict, term/format facts). |
| C-14 | D3 J3 anchors AU-04, BD-09–12, RE-D04/07/12, GR-08; J6 BD-17/RE-D05; J9 BD-08/AM-10/AR-07; RE-DR08, AM-07 | Read strategy §4 and round-1 files | REPRODUCED | Matches strategy §4 anchor rows. |
| C-15 | Mascot AM-01/02/05/08/07/10, AR-01/03/05/07/08/11/13, AH-05, RE2-D15, OP-08, TF-23/27/28, AU2-13/24, BD-01/02/05/08/BD-A04 | Read adjacent-market, strategy, aust-context, TF | PARTIAL | All IDs exist and most claims match; **"Habitica's XP/death economy (AM-05)"** — AM-05 row describes RPG resources/optional rewards and AR-05 notes negative points; no "death/HP" mechanic is recorded in the cited row; **"the utility, not the pet (AR-01)"** adds an unlabelled interpretation to AR-01's "useful for everyday time/basic task management". |
| C-16 | Mascot DESIGN.md quotes: "resonate with university students without infantilizing them"; "no parasocial pressure, punitive reminders"; "in a hallway, on a bus, sleepy before the first class"; "notification/privacy-quiet mode" | Read DESIGN.md lines 4/16/26/29 | REPRODUCED | Quotes and required exploration criteria match. |
| C-17 | D1/D2/D3 widget/offline claims (TF-27/28/32/46; TF-46 untested device QA) | Read TF rows and synthesis §4 | REPRODUCED | Concepts retain "untested until device QA" and RemoteViews/30-min floor constraints. |
| C-18 | D2 TF-32 WidgetKit timelines; D2 AU2-15 sitemap/no bus page via D3 | Read TF-32, aust-context AU2-15 | REPRODUCED | Matches. |
| C-19 | D1/D2/D3 governing direction descriptions (G2 brief §2.1/§2.2/§2.3 quotes) | Read G2_RESEARCH_BRIEF §§2.1–2.3 | REPRODUCED | Quotes and hypotheses align with brief; D-018 framing notes correctly acknowledge the brief predates D-018. |
| C-20 | D1/D2/D3 D-003/D-007/D-004/D-014/D-015 references (AUST default, local-only, recruitment authorized not executed, 156/0 baseline) | Read DECISIONS D-004/D-007/D-014/D-015 | REPRODUCED | All match; D-014 execution pending owner accurately stated. |
| C-21 | Mascot protocol citations to G2 brief §3 (control-first, matched pairs, validation, anti-fabrication) and DESIGN.md ≥3 concepts + no-character | Read G2 brief §3 and DESIGN.md | REPRODUCED | Protocol structure matches the brief. |
| C-22 | D1/D2/D3 "one page per section" / 23–35 page spans (AU2-13/AU2-24) | Prior independent PDF audit | REPRODUCED (with precision note) | Spans correct (CE 23 to EEE 35); "one page per section" approximate — CSE 24 pp / 21 section headings + 3 continuation pages (G2A-09). |

**Checks: 22 — REPRODUCED 16, PARTIAL 2, NOT REPRODUCED 4.**

---

## 4. Concept-distinctness assessment

- **D1 — next-event-focused home:** one top-level screen; home is a single next-event object; "rest of today" is one gesture; week view is two gestures; depth is via a single Tools level. Strong single-object discipline (even relevant tasks are hidden).
- **D2 — timeline-oriented:** home is the day spine (chronological list) with a persistent now header, a week "echo" as a zoom level, and a term map; two surfaces (Timeline, Modules). Distinct from D1 by making the day list and week structure the primary object rather than hidden behind a single card.
- **D3 — context-first companion:** home is a hard-capped (≤3) attention-item composition driven by derived clock modes (before/between/after/quiet/recovery) with why-lines; Week is one gesture; all modules via one Library surface. Distinct by bounded situation logic and mode layer rather than a single fixed object (D1) or a chronological spine (D2).
- **Substantially different?** Yes. All three necessarily share D-018's next-class-first core and D-009/D-010/D-018 surface constraints, but the IA roots differ: single object (D1) vs chronological spine (D2) vs bounded attention/mode composition (D3). D1 and D2 overlap most (D2 embeds D1's answer as a header; D1 keeps a "rest of today" list one gesture away), and D3's mode layer may collapse toward D1 if its rhythm assumption fails — both are openly acknowledged in the files (§1 D3, D2 §2.3). Comparison at matched fidelity is feasible: all three use the same T1–T5 scripts/fixtures, no-character control first, and each maps its own failure signals; no concept defines a private script that would make comparison unfair. D3's clock-mode layer is a comparison variable that all arms must expose identically for T1 fairness (noted as open question).
- **Verdict:** distinct and honestly testable; no "three skins of one layout" finding.

---

## 5. Mascot-protocol assessment

- **Three genuinely distinct non-animal concepts:** M-A term-bookmark (object/place-in-term), M-B day-strip (abstract data-mark echoing the IUMS day), M-C day-window (ambient clock light). No animals, no pigeon-class similarity; spectrum object → data-mark → environment. **PASS.**
- **Mandatory no-character control:** §2 specifies the complete Alternative-B shell with zero companion elements, control-first always, matched-pair testing on T1–T5, hide-rate signal, zero functional loss, default OFF unless evidence says otherwise. **PASS.**
- **Originality paragraphs / closest competitor risk:** each concept explicitly names Finch (AM-01), Forest (AM-02), Habitica (AM-05/AR-05), WaterDo (AM-08), Notice/Pidgie (RE2-D15), and adds concept-specific closest risks (reading-tracker bookmark semantics; Structured timeline/progress-bar; Forest scenery/weather apps). Bird/pigeon exclusion explicit. **PASS** with citation precision note G2A-08 (Habitica "death" not in cited row; AR-01 gloss).
- **Kill criteria:** §4 lists five criteria (OP-08 falsifier for all three, no preference without penalty, hide-rate signal, originality screening failure, owner decision) with no invented numeric threshold; first-cut rule recorded. **PASS.**
- **No images generated:** text-only; no image files under `docs/design/2026-12-31/` (directory contains four .md files); stated in file. **PASS.**
- **Hideable / never task-gating:** C-3, C-4, §2.1, §3.1–3.3(e), §5; never notification agent; no shame/decay/streak. **PASS.**
- **Gaps:** G2 brief §3.2 lists "Preliminary trademark/domain screening (not legal clearance) per concept"; the file explicitly says screening is NOT performed and defers it. Acceptable as an open gap only if recorded as an owner-approved deferral; otherwise a protocol item is missing (G2A-08). Working labels are placeholders (no naming decision) — good.

---

## 6. Assumption and no-decision discipline

- **Assumption discipline:** D3's three-moment rhythm is prominently labelled ASSUMPTION (largest exposure) with no evidence claims and open questions #1–#4; D1 labels user-declared term; D2 labels zoom-metaphor/manual-grid assumptions; all JTBD frequencies labelled hypotheses; competitor claims carry advertised/untested qualifiers throughout; no invented users/preferences/quotes/usage; no student-validation claims; zero participants stated in all four. Minor glosses in mascot (G2A-08) and D1 RR2-07 label (G2A-05).
- **No-decision discipline:** all three concepts are one-of-three direction specs with "not selected, no design acceptance, no gate scored" status; no visuals, no mockups, no design tokens (numeric values are platform/evidence constraints, proposed caps/thresholds labelled as hypotheses); mascot file selects no character, has no images, defers screening/names; no recruitment executed (D-014 authorized, not run); no implementation or issue creation. **PASS** — no artifact takes an owner or design decision.
- **Inherent limits (not findings):** zero student participants; no usability/Task-script results; no device/accessibility testing; synthetic corpus only; no real AUST redacted samples; this audit is a separate AI context, not a human reviewer. These keep G2 open and block Excellent regardless of document quality.

---

## 7. Findings ledger (G2A-xx)

| ID | Severity | Artifact / location | Finding | Closure criterion | Suggested owner |
|---|---|---|---|---|---|
| G2A-01 | **Medium** | D1 §3d.2/§9; D2 §3d.1/§9; D3 S5/§3c | All three concepts attribute a "six-state model (present/absent/late/excused/cancelled/unrecorded)" and "Late" to D-018/D-009. DECISIONS D-018/D-009 do not enumerate states; OP-03's model is five states (present/absent/excused/cancelled/unrecorded). "Late" is a concept proposal, not a locked decision. | Reword all three: D-018 locks "attendance state model with self-entered target"; list the six states as concept-proposed (Late new, flagged for validation/owner); correct D1 line 108/243, D2 98/195, D3 35/104. | Concept authors / lead |
| G2A-02 | **Medium** | D3 §3a.2; DECISIONS.md D-018 evidence note | D3 (and D-018) cite RR2-12 as evidence for "manual-entry cost is the #1 documented switching barrier". RR2-12 is VarsityKotha's generic "all-in-one solution" review; the real citations are AR-03 (manual repetitive entry) and round-1 RR-12 (Structured recurring-task paywall/manual entry), per strategy §5. | Correct D3 citation to AR-03/RR-12; append a dated correction note to D-018's evidence line (decision substance unchanged) so the owner record is accurate. | Lead + D3 |
| G2A-03 | **Low** | D2 §3e.5 (inherited from review-mining-r2 §5.3) | "portability requests RR2-02/32" — RR2-32 is MyStudyLife widget/single-day-cancellation, not a portability/backup request; only RR2-02 is a backup/sync request. Underlying review-mining §5.3 repeats the error. | Cite RR2-02 (and RR2-06 data-loss) only; correct review-mining §5.3 with a dated erratum note. | D2 + review-mining lead |
| G2A-04 | **Low** | D2 §8 engineering hook; D3 §10 #14 | "device matrix per TF-26/TF-12 §12.3" — TF-12 is OpenAI API data-usage terms; the intended reference is technical-feasibility.md §12 item 3. D3 also attributes it to "G2 brief §6 note", which does not contain it. | Replace TF-12 with "technical-feasibility §12.3"; drop/correct the G2-brief attribution. | D2 + D3 |
| G2A-05 | **Low** | D1 §9 originality row | "RR2-07 is ClassCue's advertised premium" — RR2-07 is one undated user review reporting premium-only next-class widget, not a publisher listing/advertisement; call it a review anecdote (unverified) or cite listing evidence separately. | Reword to review-anecdote precision with advertised/untested distinction. | D1 |
| G2A-06 | **Low** | D2 §4 stale-document row; D3 §4 E5 | D2 allows "import anyway with a persistent stale marker"; D3 allows "explicit, acknowledged choice"; D1 treats E5 as blocking with override open in §10. The brief says stale sources are explicit errors, never silent — these are non-silent, so not a violation, but the divergence is unlabelled as a hypothesis and should be consistent/traceable for T2/E5 comparison. | Label the override as a design hypothesis in D2/D3; record the D1/D2/D3 divergence in the comparison matrix/validation questions; keep "never silent". | D2 + D3 + lead |
| G2A-07 | **Low** | D3 §3a.2 manual first-run path | D3's manual path saves one class without any term declaration/validity handling (D1/D2 require term validity; D-018/evidence treats term validity and term boundary E10 as first-class). The gap risks term-boundary/rollover designs in D3 not covering manually entered classes. | Add term-validity handling to D3 §3a.2/S3 (user-declared term or explicit "no term set" state with deferral), covering E10 and T5/T4 paths. | D3 |
| G2A-08 | **Low** | Mascot §1 C-1, C-9, §3.1(g)/§3.2(g)/§3.3(g), §5 | Two citation/support precision issues: "Habitica's XP/death economy (AM-05)" — the cited row records RPG resources/negative-points friction, not death/HP mechanics; "the utility, not the pet (AR-01)" is an unlabelled inference from AR-01's "useful for everyday time/basic task management". Also G2 brief §3.2 preliminary trademark/domain screening is declared NOT performed (open gap). | Reword to evidence-backed mechanics ("XP/negative points", AR-05/AM-05), label the AR-01 inference, and either record owner-approved deferral of preliminary screening or add a screening step before external exposure. | Mascot author / lead |
| G2A-09 | **Low** | D1 §2.1/§3a; D2 §3a; D3 §2.1/§3a; minor precision | "one page per section" is stated as exact for the corpus; prior PDF verification showed CSE 24 pages contain 21 section headings plus 3 continuation pages (credit-hour/lab continuations). Also minor wording "Attendance/bunk tracking delight" (D3 §9) is a paraphrase of the convenience-sample synthesis; keep sample qualifier. | Change "one page per section" to "section-keyed pages (some sections span continuation pages)"; keep sample qualifier on attendance wording. No design change. | Concept authors |

**Counts:** Critical 0 · High 0 · Medium 2 (G2A-01, G2A-02) · Low 7 (G2A-03…G2A-09). Total 9.

**Inherent desk-research limits (not findings):** zero student participants; all T1–T5 protocols unexecuted; no real-device/accessibility validation; corpus synthetic; no real redacted AUST documents; no human independent reviewer. G2 remains open pending the authorized study (D-014) and owner sign-off.

---

## 8. Verdicts (not design acceptance; no gate score)

| Artifact | Verdict | Rationale |
|---|---|---|
| `d1-next-event-concept.md` | **USABLE AFTER CORRECTIONS** | Complete ten-element coverage; strong D-018/D-009/D-010/D-011 compliance; clear flows/states/walkthrough; fix G2A-01 (state-model attribution), G2A-05 (RR2-07 wording), G2A-09 (page-per-section precision). |
| `d2-timeline-concept.md` | **USABLE AFTER CORRECTIONS** | Complete coverage; genuinely distinct spine IA with density controls; fix G2A-01, G2A-03, G2A-04, G2A-06, G2A-09. |
| `d3-context-first-concept.md` | **USABLE AFTER CORRECTIONS** | Complete coverage; rhythm assumption honestly flagged; strong no-commute boundary; fix G2A-01, G2A-02, G2A-04, G2A-06, G2A-07, G2A-09. |
| `mascot-exploration.md` | **USABLE AFTER CORRECTIONS** | Three distinct non-animal concepts, full no-character control, strong originality/kill criteria, hideable/never-gating; fix G2A-08. |
| **Overall** | **USABLE AFTER CORRECTIONS AS PROVISIONAL CONCEPT SPECIFICATIONS** | No Critical/High findings; no fabricated evidence; minor citation/precision corrections listed above are fixable now. **This audit is not design acceptance, selects no concept or mascot, promotes no gate, and assigns no numeric score. G2 remains open pending student validation (D-014 execution) and owner sign-off; G1 also remains CONDITIONAL; Excellent remains blocked.** |

---

*End of audit. Auditor: Agent G (separate AI session context, not a human reviewer). Read-only; only this file created.*
