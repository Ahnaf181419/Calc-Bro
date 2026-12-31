# StudyBro 2.0 — Owner decision package (Workstream W1)

**Date:** 2026-12-29. **Phase:** PLANNING / DRAFT. **Prepared by:** workstream W1 (owner decision package), planning branch `studybro-v2-planning`.
**This file prepares decisions; it approves nothing.** No option below is recommended, pre-selected or treated as accepted. Every "Proposed" item mirrors `docs/planning/DECISIONS.md` and stays unapproved until the owner answers. Honesty constraints carried through from the research: all competitor claims are publisher claims, untested; AUST adoption of any competitor is UNKNOWN; zero student participants exist; all audits were performed by separate AI contexts, not human reviewers; round-2 evidence is provisional (D-013) and G1 remains CONDITIONAL.

## How to answer

Reply per decision ID (OD-01…OD-10), one line each, e.g.:
- `OD-01: approve` / `OD-01: reject` / `OD-01: defer until <event>`
- `OD-05: choose A|B|C` or `OD-05: defer until falsifiers run`
- `OD-09: grant` / `OD-09: deny`
- `OD-10: will supply samples / sketch / both / neither`

A non-answer leaves the item in its current state (listed per block under "not deciding"). Nothing downstream is authorized by this document; approvals here only resolve the open questions recorded in `docs/planning/DECISIONS.md` and `docs/planning/STATUS.md`.

## Summary table

| ID | Decision (one line) | Maps to | Status | Urgency |
|---|---|---|---|---|
| OD-01 | No official AUST attendance preset or eligibility claim; attendance targets user-entered | D-009 | Proposed, awaiting approval | Blocking later (G2 attendance design) |
| OD-02 | Relabel v1's 3.50 "Dean's List" chart line as a user-set goal (official threshold 3.750) | D-010 | Proposed, awaiting approval; implementation via a later approved issue | Quality-of-life now; required before any v1 re-release |
| OD-03 | No launch-critical OCR/import promise until a device test on real AUST routines | D-011 | Proposed, awaiting approval | Blocking later (OD-05 scope, G3 OCR ADR) |
| OD-04 | Differentiate on demonstrated execution, ads posture, v1 breadth, import trustworthiness, accessibility — not mechanism novelty | D-012 | Proposed, awaiting approval | Blocking later (G2 positioning, G4 plan) |
| OD-05 | MVP direction: Alternative A / B / C (presented with falsifiers, no recommendation) | — (new) | Open owner choice | Blocking now (G2/G4 scoping) |
| OD-06 | Request written AUST policy confirmation (Controller/Registrar) vs keep attendance user-entered forever | — (new) | Open owner choice; contact is owner-only (planning excludes outreach) | Blocking later; long institutional lead time |
| OD-07 | Student recruitment timing: what authorization unlocks; what stays blocked until Excellent | D-008 constraint | Owner-confirmed "not now"; timing open | Blocking later (G1 Excellent, G5) — longest lead time |
| OD-08 | v1 Flutter foundation: confirm now vs treat as G3 decision | D-006 | Proposed (D-006); final call is G3 | Blocking later (G3) |
| OD-09 | Permission for the lead to pin an older Flutter SDK to reproduce the failing test (environment only, no code change) | — (new) | Permission request | Quality-of-life now; unblocks G0 test attribution |
| OD-10 | Owner artifacts: redacted real AUST routine/exam samples; original app sketch | — (new) | Artifact request (both missing) | Blocking later (corpus test, G2 fidelity); low owner effort |

## Approval record (2026-12-31)

Owner instruction: **"ALL APPROVED."** Recorded as follows: OD-01…OD-04 **approved** (policies locked — see DECISIONS.md D-009…D-012); OD-06 **approved** (AUST confirmation request authorized; owner sends it); OD-07 **approved** (recruitment AUTHORIZED — D-014; owner-side execution per student-validation-protocol.md day-1 checklist); OD-08 **approved** (v1 foundation confirmed — D-015); OD-09 **moot** (the failing test was fixed in a4bbee9; suite 156/0); OD-10 acknowledged (artifacts still to be supplied by the owner). **OD-05 (MVP direction): RESOLVED 2026-12-31 — owner delegated the choice ("go with the best suitable for user option"); Alternative B selected on evidence (DECISIONS.md D-018). All ten decisions are now answered; G2 entry criteria are met.**

## OD-01 — AUST attendance preset (maps to proposed D-009)

- **(a) Question:** Should StudyBro ship no official AUST attendance preset or eligibility claim in any future design, with attendance targets always user-entered and editable?
- **(b) Status:** Proposed, awaiting owner approval (`docs/planning/DECISIONS.md` D-009).
- **(c) Evidence:** Two current official AUST pages conflict verbatim: the Controller of Examinations page requires **70%** class attendance to sit for midterm/final (`docs/research/2026-12-29/aust-context-r2.md` AU2-01) while the Examination & Grading System page rule 23 requires **60%** with a condonation clause (same file, AU2-02); the conflict also spans marks distribution, final duration and improvement limits, and the dedicated Academic Rules page is empty. Both figures were reproduced verbatim by the lead and again by the independent auditor (`docs/research/2026-12-29/phase2-synthesis.md` §2.5). Risks R-012 and R-018 open in `docs/planning/RISKS.md`. Caveat kept: public pages cannot prove which figure is currently authoritative — "older regulation text still circulating" is only the best reading, not a resolution.
- **(d) Options:**
  1. Approve D-009 as proposed — no official preset or eligibility claim anywhere; targets user-entered with a source caveat.
  2. Reject and defer until AUST confirms the figure (couples to OD-06) — leaves designs without any safe default in the meantime.
  3. Approve with a future exception — a preset becomes allowed only if written institutional confirmation later arrives (must be sequenced against OD-06).
- **(e) Downstream:** Approval unblocks G2 attendance-UI design and the OP-03 "state model" workstream (self-entered per-course target; `docs/research/2026-12-29/strategy-validation-r2.md` OP-03 SPLIT verdict) without waiting on an institutional reply. Rejection keeps every attendance design blocked on OD-06.
- **(f) Deciding vs not:** Deciding settles the safety posture at zero cost. Not deciding leaves R-018 open and forces each downstream design to re-derive the same "no safe default" conclusion independently.
- **(g) Urgency:** Blocking later (any attendance design, G2); the approval itself is zero-cost now.

## OD-02 — v1 "Dean's List" 3.50 chart line (maps to proposed D-010)

- **(a) Question:** Should v1's chart line presenting 3.50 as a "Dean's List" threshold be relabelled as a user-set goal, given the official threshold is 3.750?
- **(b) Status:** Proposed, awaiting owner approval (`docs/planning/DECISIONS.md` D-010); implementation is explicitly deferred to a later approved issue — no code change in planning.
- **(c) Evidence:** The only official public statement found (round 1 and round 2) is the Controller of Examinations page: Dean's List of Honor CGPA is **3.750 or above** — a single official source, no competing threshold found on pages fetched (`docs/research/2026-12-29/aust-context-r2.md` AU2-01; `docs/research/2026-12-29/phase2-synthesis.md` §2.5). v1's chart presents 3.50 as a Dean's List line (R-019 in `docs/planning/RISKS.md`; AU-06 as cited in `docs/research/2026-12-29/strategy-validation-r2.md` OP-05). The official figure is a CGPA (degree-level) criterion, not a per-semester line.
- **(d) Options:**
  1. Approve: relabel as a user-set goal in a later approved change; v1 behavior stays untouched during planning (R-019 initial response).
  2. Approve a larger change: remove the line entirely (loses the goal affordance; bigger diff).
  3. Reject: keep the 3.50 label unchanged (the owner judges the documented 3.750 evidence insufficient to change a shipped feature).
- **(e) Downstream:** Approval schedules a small post-gate corrective issue and closes R-019's design half; it also satisfies OP-05's requirement that "preservation must include correction, not just retention" of v1 (`strategy-validation-r2.md` OP-05). It blocks nothing while planning continues.
- **(f) Deciding vs not:** Not deciding leaves a known factual error in shipped v1 content (R-019 High/open). Deciding has no effect on any gate timing.
- **(g) Urgency:** Quality-of-life for planning; blocking before any v1 re-release.

## OD-03 — OCR import promise (maps to proposed D-011)

- **(a) Question:** May "photo/OCR routine import" be treated as a launch-critical promise before a device test on real AUST routines exists?
- **(b) Status:** Proposed, awaiting owner approval (`docs/planning/DECISIONS.md` D-011) — the proposal is that it may **not** be.
- **(c) Evidence:** ML Kit Text Recognition v2 documents support for Chinese, Devanagari, Japanese, Korean and Latin — Bangla appears in none of its three language lists (lead-verified against the official pages: `docs/research/2026-12-29/technical-feasibility.md` TF-01, TF-03). Tesseract ships `ben.traineddata` (Bengali) but its quality/latency on real AUST routine photos is undocumented anywhere fetched — untested for this project (TF-06), and the Flutter plugin documents a single language per call, so mixed Bangla+English behavior is UNKNOWN (TF-07). Cloud OCR exists as an accuracy fallback but conflicts with the local-first default (TF-08). AUST sources are heterogeneous: 3+ publication patterns (Drive iframe, direct storage PDF, empty page, broken URL) and two departments publish nothing publicly (`docs/research/2026-12-29/aust-context-r2.md` AU2-14). Narrowing caveat (kept honest): published department routine PDFs are predominantly English + numeric, so text extraction covers those; student photos/screenshots, Bangla notices and image-only documents remain untested (`phase2-synthesis.md` §7). Risk R-015.
- **(d) Options:**
  1. Approve as proposed: OCR import is not launch-critical; manual entry stays primary; English/Latin import may remain a bounded, optional promise.
  2. Approve stricter: no import promise at all (not even text-PDF) until device tests pass.
  3. Reject: keep OCR as a launch promise (the owner judges the documented Bangla/Tesseract evidence insufficient to restrict scope).
- **(e) Downstream:** Shapes OD-05 (Alternative B's optional import component) and any future G3 OCR ADR. Approval keeps MVP options honest while the pivotal device test is outstanding; rejection would commit planning to a feature the evidence cannot support.
- **(f) Deciding vs not:** Not deciding risks a headline promise that later fails a device test — a trust failure of exactly the kind the review evidence warns about. Deciding costs nothing now.
- **(g) Urgency:** Blocking later (OD-05 interplay, G3 ADR set); cheap to approve now.

## OD-04 — Differentiation posture (maps to proposed D-012)

- **(a) Question:** Should StudyBro compete on demonstrated execution, ads posture, v1 breadth, import trustworthiness and accessibility — rather than on mechanism novelty?
- **(b) Status:** Proposed, awaiting owner approval (`docs/planning/DECISIONS.md` D-012; wording corrected after audit finding AUD2-01).
- **(c) Evidence:** ClassCue (ZealTyro, BD; tracker-reported listing creation Oct 2026 — tracker claim, not verified app age) **advertises** essentially the planned local-first core: on-device scan with pre-save review, dated weeks, one-time cancellations and make-ups, odd/even weeks, attendance, one-tap sharing, no account, offline, plus faculty lists for 58 Bangladeshi universities including AUST (`docs/research/2026-12-29/direct-market-r2.md` RE2-D01, RE2-D02). Its free tier runs AdMob (whose policy says AdMob **may collect** advertising ID/IP/device data) while its Play data-safety label says "No data collected" — the discrepancy is documented from both sources, cause unverified (RE2-D04). Its terms disclaim scan accuracy and reminder reliability (RE2-D05). It is early-stage: a single tracker snapshot, ~2.2K cumulative tracker downloads, tracker-reported listing creation Oct 2026 (RE2-D06). v1 breadth (grades/CGPA, focus, spaced repetition, notes, tasks) is a *potential* differentiator — pending v1 baseline and user evidence; OP-05 demoted it to an obligation (`phase2-synthesis.md` §2.1). Caveats kept: all ClassCue claims are publisher claims, untested; AUST adoption is UNKNOWN; ad-free differentiates vs ClassCue specifically but is not unique (BRUR Campus claims ad-free; PreConnect claims no ads — `direct-market-r2.md` synthesis). Risk R-016.
- **(d) Options:**
  1. Approve as proposed: novelty claims are off the table; differentiation must be demonstrated (device-tested quality, verified no-ads, breadth, migration/backup safety, accessibility).
  2. Approve a subset (e.g., only ads posture + trustworthiness; defer the v1-breadth claim until OP-05 evidence exists).
  3. Reject: keep novelty-based positioning (the owner judges the ClassCue market evidence insufficient to change positioning).
- **(e) Downstream:** Feeds G2 positioning language and the G4 integrated plan; determines what the Excellent-gate validation must demonstrate (execution and quality evidence, not mechanism demos).
- **(f) Deciding vs not:** Not deciding leaves the strategy documents internally inconsistent with the market evidence (R-016 High/open) and risks marketing claims that cannot survive scrutiny.
- **(g) Urgency:** Blocking later (G2/G4); directly informs OD-05.
- **(h) Review-evidence addendum (lead follow-up pass, closes EXT-02):** `review-mining-r2.md` adds: RR2-01 (2026-12-26, Play BD) reports lag/jank in the sidebar/section navigation and requests CSV import; RR2-06 (undated, Chrome-Stats) reports exam dates and class-note entries disappearing within hours — a single, unverified data-loss anecdote; RR2-07 (undated, Chrome-Stats) objects that the next-class widget is premium-only (~$1/month) and calls it "very expensive as a student". Anecdotal, mostly undated, non-representative — but they are execution-quality signals on the closest comparator, which is exactly what D-012 proposes to compete on.

## OD-05 — MVP direction (new decision; no recommendation)

- **(a) Question:** Which provisional MVP scope — A, B or C — should guide the next planning round?
- **(b) Status:** Open owner choice. The research presents all three with falsifiers and explicitly chooses no winner: "No winner is chosen or recommended — that is an owner decision" (verbatim, `phase2-synthesis.md` §3; `strategy-validation-r2.md` §6 presents the same three alternatives in its own wording).
- **(c) Evidence and falsifiers** (from `strategy-validation-r2.md` §6, condensed; assumptions are the file's own "unverified"):
  - **Alternative A — "Next-class-first minimal shell around v1":** new offline today/next-class home surface; manual timetable with term validity and one-off exceptions; attendance state model (present/absent/excused/cancelled/unrecorded, undo, self-entered target); retained v1 modules behind progressive disclosure; bilingual content floor. Excludes OCR/import, sharing, bus, mascot, accounts/backend.
    - *Falsifier:* OP-01 timed observation (6–10 AUST students with their current tool) — if median next-class lookup is ≈≤10s with near-zero errors and stated satisfaction, A collapses toward C; if attendance self-logging is rejected as labor, strip to a calculator.
    - *Unverified assumptions:* current lookup is actually slow/painful; students want one app over photo+paper+portal; v1 modules merit prominence; attendance-logging labor is tolerated.
  - **Alternative B — "Setup-cost killer: section sharing + optional local import + attendance core":** A's core plus offline versioned section-template share/import (QR/file, provenance, review-before-apply, stale-detection) and optional device-local photo/PDF import with per-row review, manual fallback first-class.
    - *Falsifiers:* CR interviews — CRs refuse a second channel or recipients distrust peer templates kills the sharing premise; the ≥20-example corpus test producing any silently accepted wrong date/time fails the import bar and the import path must be cut.
    - *Unverified assumptions:* CR willingness; local OCR accuracy on mixed Bangla/English formats (feasibility UNKNOWN — see OD-03); trust transfer from CR to app; owner authorization for redacted samples (OD-10).
  - **Alternative C — "Keep-and-refine v1 only":** v1 module set only; reliability fixes (device-tested reminders/alarms), policy corrections (OD-02), accessibility/bilingual hardening, widget polish; no new modules.
    - *Falsifier:* owner data showing ~no retained v1 users, or no daily-frequency job existing in v1's current form — C would polish a product without a daily job and cannot deliver the calm-daily positioning; strategy must move to A or B.
    - *Unverified assumptions:* v1 has users at all; v1's quality baseline is adequate (G0: 1 failing test unattributed; platform builds not run — `docs/research/2026-12-29/g0-baseline.md`).
- **Lead follow-up pass (closes EXT-02 for OD-05):** checked against `bangladesh-students.md` (protocol prerequisites, 8–12 draft recruitment, 6–8 usability) and the W2/W3 artifacts: the G2 brief targets 6–10 participants, the validation protocol flags the 6–10 vs 8–12 discrepancy for owner sign-off, and its task scripts align with this decision's falsifiers. The MVP falsifier design itself is unchanged.

- **(d) Options:** Choose A, B or C; defer the choice until the top falsifiers run (OP-01 observation and CR interviews both require OD-07 recruitment authorization; the corpus test requires OD-10 samples); or define a sequencing (e.g., C now, A later) — owner's call.
- **(e) Downstream:** Determines G2 design scope and the G3 ADR set (B needs OCR/sharing ADRs; A needs widget/alarm ADRs; C needs reliability-fix ADRs only) and the G4 plan size. Any choice narrows the workstreams from maximum breadth.
- **(f) Deciding vs not:** Deciding focuses all downstream work; not deciding keeps every workstream provisioning for all three scopes at once (the most expensive state). Deferring is legitimate but couples the decision to OD-07/OD-10.
- **(g) Urgency:** Blocking now for G2/G4 scoping (planning level only — no implementation is authorized by this choice).

## OD-06 — AUST policy confirmation (new decision)

- **(a) Question:** Should the owner request written confirmation of the attendance/assessment rules from the Office of the Controller of Examinations or the Registrar (or Academic Council records), or should attendance remain user-entered forever?
- **(b) Status:** Open owner choice. Institutional outreach is an owner action only — the planning phase explicitly excludes outreach (`docs/planning/PHASE2_PLAN.md` scope: "no … outreach"); the validation blocker is listed as "Current official/department confirmation via owner" (`strategy-validation-r2.md` §8).
- **(c) Evidence:** The conflict is documented, not resolved: 70% (Controller page, AU2-01; recent SoB briefing, AU2-06) vs 60% with condonation (Examination & Grading page rule 23, AU2-02; repeated in the rules PDF AU2-04 and the re-admission form AU2-05) — all in `docs/research/2026-12-29/aust-context-r2.md`. What would close it: written confirmation from the Controller of Examinations or the Registrar (both publish phone extensions and emails), or the current Academic Council-approved regulations (the 46th Academic Council met 16 Nov 2026; its minutes/agenda would be authoritative) — same file, "what would close it" row. Risk R-018 (High/open).
- **(d) Options:**
  1. Request written confirmation now (owner action; institutional response time unknown and not guaranteed).
  2. Keep attendance user-entered forever, never request — D-009 becomes the permanent posture; cheapest, zero dependence on the institution.
  3. Request but decouple: proceed with D-009 regardless; a response only informs an optional future preset (must be sequenced against OD-01's terms).
- **(e) Downstream:** A response could close R-012/R-018 and, if it verifies a figure, could reopen the preset question OD-01 closes — the two decisions interact and the owner should sequence them. No response leaves the conflict in its current documented-not-resolved state, which D-009 already tolerates.
- **(f) Deciding vs not:** Not deciding drifts toward option 2 by default without recording it. Deciding explicitly documents the posture either way.
- **(g) Urgency:** Blocking later; institutional replies have long lead times, so an early request is cheap insurance even if D-009 is approved.

## OD-07 — Student recruitment timing (constrained by owner-confirmed D-008)

- **(a) Question:** When should student recruitment be authorized, given it is the only path to an honest Excellent gate?
- **(b) Status:** Owner-confirmed constraint with open timing: desk research first, no recruitment currently, and primary validation is **not waived** for Excellent (D-008, `docs/planning/DECISIONS.md`).
- **(c) Evidence:** Zero student participants exist; G1 is CONDITIONAL; the auditor is a separate AI context, not a human reviewer (`docs/planning/STATUS.md`; `phase2-synthesis.md` §5). A drafted, consent-based AUST protocol exists but **requires written owner authorization — it is proposed, not approved** (D-008: no recruitment currently). **Participant target is for the owner to confirm when authorising:** the round-1 draft proposed 8–12 interview participants with 6–8 per later usability round (`bangladesh-students.md`, read by the lead in the EXT-02 follow-up pass); the round-2 consolidated protocol proposes 6–10 for the interview+observation round and flags the discrepancy for sign-off (`student-validation-protocol.md` §2.1). The falsifiers that need participants are the OP-01 timed observation (6–10 students), CR willingness interviews, and the corpus/import-accuracy bench (`strategy-validation-r2.md` §9).
- **(d) Options:** Authorize now; authorize at a defined desk milestone (e.g., once the remaining AUD2-10 desk items close); keep deferred (G1 stays CONDITIONAL indefinitely and Excellent is unreachable).
- **(e) Downstream — what authorization unlocks:** running the drafted protocol; the OP-01 observation (decides Alternative A's core premise vs C); CR interviews (decide B's distribution premise); the corpus test (gates any import work); the only route to G1 Excellent and therefore G5. **What remains blocked even after authorization:** issue creation, design acceptance, implementation and release — those wait for the Excellent gate plus owner approval (`STATUS.md` G5; AGENTS.md). Authorization alone passes nothing: validation must run, be audited, and meet the rubric.
- **(f) Deciding vs not:** Not deciding keeps every OD-05 falsifier unrun, so the MVP direction stays permanently provisional and the Excellent gate permanently closed.
- **(g) Urgency:** Blocking later — and it carries the longest lead time in the whole plan (recruitment → validation → audit → gate), so earlier authorization compounds.

## OD-08 — v1 Flutter foundation (maps to proposed D-006)

- **(a) Question:** Is the existing v1 Flutter codebase confirmed as the StudyBro 2.0 foundation, or is that explicitly a G3 architecture decision with the evidence now in hand?
- **(b) Status:** D-006 is Proposed ("use existing Flutter repo as candidate foundation; no rewrite or adoption of prior exploratory changes until evidence" — `docs/planning/DECISIONS.md`); the final call is architectural and belongs to G3.
- **(c) Evidence:** The measured G0 baseline (`docs/research/2026-12-29/g0-baseline.md`): on Flutter 3.50.3, `flutter analyze` reports 72 issues, all info severity, dominated by the `material.dart` deprecation in favor of `material_ui` — a real, non-trivial migration cost to price into G3; `flutter test` is 155 pass / **1 fail** (`test/widget/full_flow_test.dart`, attribution unknown: real regression, toolchain behavior change, or test timing); raw output was not retained. Risk R-020. The prior draft PR #1 is exploratory and must never be merged silently (`PHASE2_PLAN.md` recovery checkpoint; `STATUS.md` existing work). OP-05 demoted v1 preservation to an obligation — no evidence any v1 user exists (`strategy-validation-r2.md` OP-05).
- **(d) Options:**
  1. Keep the v1 Flutter baseline as the foundation (D-006 confirmed; material_ui migration and the failing test become priced G3 items).
  2. Treat it as an open G3 decision (evidence recorded; an ADR decides after G0 completes — platform builds, device run, test attribution via OD-09).
  3. Re-evaluate the platform/framework — no evidence in any file read supports a rewrite, and AGENTS.md forbids unjustified framework rewrites (listed for completeness only).
- **(e) Downstream:** Option 1 settles D-006 and focuses G3 on migration/ADR specifics; option 2 keeps an escape hatch but leaves downstream workstreams assuming continuity anyway. Either way the exploratory PR #1 stays quarantined.
- **(f) Deciding vs not:** Not deciding leaves D-006 proposed — low immediate cost since implementation is gated regardless, but the G3 ADR cannot be drafted against a moving foundation question.
- **(g) Urgency:** Blocking later (G3).

## OD-09 — Pinned-SDK reproduction permission (new; environment only)

- **(a) Question:** May the lead pin an older Flutter SDK to reproduce and attribute v1's failing `full_flow_test` before implementation — an environment change with no code change?
- **(b) Status:** Permission request (planning phase; no product code, no committed dependency changes).
- **(c) Evidence:** The failing test's attribution is unknown and "any implementation phase must begin by reproducing it on a pinned toolchain" (`g0-baseline.md`, flutter test section). R-020's initial response: "Reproduce on a pinned toolchain; price the material_ui migration into G3; no code changes during planning" (`RISKS.md`). Operational caution from the observed run: switching SDKs re-resolves dependencies — the G0 run bumped 7 transitive pins and those regenerated files were **reverted, not committed** (`g0-baseline.md`, pub get section) — so a pinned-SDK reproduction must review and revert the lock diff the same way, and retain raw output this time (the original run did not).
- **(d) Options:**
  1. Grant: pin the SDK, reproduce, retain raw output, revert any lock changes (closes the G0 attribution gap).
  2. Deny: defer reproduction to the implementation phase (leaves the failure unattributed through planning).
  3. Grant with a recording constraint: document exact commands, outputs and SDK version in the research file.
- **(e) Downstream:** Attribution decides whether R-020 is a real v1 regression (fix work in G3) or toolchain/test drift (test-only change) — which materially changes OD-08's evidence base and G3 pricing.
- **(f) Deciding vs not:** Not deciding leaves the G0 baseline "measured but not green, failure unattributed" and any foundation decision partially blind.
- **(g) Urgency:** Quality-of-life now; blocking later for G0 completion and OD-08.

## OD-10 — Owner-supplied artifacts (both currently missing)

- **(a) Question:** Will the owner supply (a) redacted real AUST routine/exam samples and (b) the original app sketch?
- **(b) Status:** Artifact request.
- **(c) Evidence:** The import corpus remains synthetic — owner-supplied redacted samples are the listed closure for the "no redacted AUST routine/exam/transport documents" blocker (`phase2-synthesis.md` §7 still-open desk items; `strategy-validation-r2.md` §8 blockers: "Owner-supplied redacted samples"). The original image sketch is missing from the repo and "owner may supply" (`STATUS.md` existing work; `PHASE2_PLAN.md` recovery checkpoint); the v1 APP_GUIDE.md was recovered and committed, but the sketch was not. G0's still-open gaps include "original design sketch" (`g0-baseline.md`, G0 gate impact).
- **(d) Options:**
  1. Supply both (samples gate the corpus test; sketch informs G2 design fidelity to the original intent).
  2. Supply samples only (corpus test unblocks; G2 works from the recovered APP_GUIDE.md text alone, with fidelity risk).
  3. Supply the sketch only.
  4. Supply neither (the import corpus stays synthetic, so import accuracy stays untestable and OD-05 Alternative B's falsifier cannot run; G2 proceeds text-only).
- **(e) Downstream:** Redacted samples gate the ≥20-example corpus test (Alternative B's import falsifier); the sketch gates faithful G2 design exploration. Neither blocks desk research.
- **(f) Deciding vs not:** Not deciding leaves both blockers open and the import path permanently unvalidatable — but nothing else stalls, since all affected work is already gated behind OD-05/OD-07.
- **(g) Urgency:** Blocking later (corpus test, G2 fidelity); low owner effort.

---

## Carried caveats (apply to every block above)

- All competitor statements (ClassCue, VarsityKotha, Notice, BRUR Campus, PreConnect, AustHub, Untis) are publisher/tracker claims, untested; AUST adoption of any competitor is UNKNOWN.
- Zero student participants exist; nothing in this package is user validation.
- The independent audit and re-audit of round-2 research were performed by a separate AI context, not a human reviewer (limitation recorded in `STATUS.md` and `phase2-synthesis.md`).
- Round-2 research is provisional desk evidence (D-013); G1 remains CONDITIONAL; no gates are passed.
- Where something is genuinely unknown (mixed-script OCR behavior, failing-test attribution, ClassCue data-safety discrepancy cause, AustHub delisting cause, v1 user count), it is stated as unknown above.

## Evidence sources read for this package

`docs/planning/DECISIONS.md`, `docs/planning/STATUS.md`, `docs/planning/RISKS.md`, `docs/planning/PHASE2_PLAN.md`, `docs/research/2026-12-29/phase2-synthesis.md`, `docs/research/2026-12-29/strategy-validation-r2.md`, `docs/research/2026-12-29/technical-feasibility.md`, `docs/research/2026-12-29/g0-baseline.md`, plus targeted verification of evidence IDs in `docs/research/2026-12-29/aust-context-r2.md` (AU2-01/02/04/05/06/14/15/18/19/21) and `docs/research/2026-12-29/direct-market-r2.md` (RE2-D01/02/04/05/06/13/14/19). `docs/research/2026-12-29/bangladesh-students.md` is cited only as referenced in `strategy-validation-r2.md` §8. Audit findings AUD2-01…AUD2-10 are cited as recorded in `phase2-synthesis.md`, `STATUS.md` and `RISKS.md` (R-023).

— Workstream W1, 2026-12-29. One file written; read-only otherwise; no git commands.
