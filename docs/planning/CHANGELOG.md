# Planning changelog
Append-only. Separate from product release changelog in docs/CHANGELOG.md. Record timestamp, author/agent, revision, changed artifact paths, rationale/evidence, status/gate impact and next action. Record rejections and reopened gates, not only successes.

## 2026-12-29 — initial planning charter
- Added draft operating rules, research, design/mascot, architecture/BYOK, ethical growth, skills, audit and issue protocol. Owner confirmed Android-first, Bangladesh-first and local-first with optional personal API key.
- No actual market study, student interviews, design acceptance or architecture acceptance performed. Draft rubric and artifacts require independent execution and owner approval; previous exploratory branch remains separate. No app code or live issues modified by this planning charter.

## 2026-12-29 — discovery round 1 (r01 research, r02 correction)
- Swarm: direct-market, adjacent-market, Bangladesh student researcher; lead complemented growth and AUST policy and inspected v1 source. Cross-audits by other workstreams; lead spot-checked local evidence. Added 7 reports in `docs/research/2026-12-29/` and 4 audit records in `docs/audits/G1/2026-12-29/`.
- 26 listing comparisons, 52 surfaced review anecdotes across market reports (convenience sample), supplementary overlapping reviews, 25 contextual student evidence entries, ten opportunity hypotheses. Corrected omitted ClassCue AUST competitor, rating/metric and reviewer caveats; conflicting AUST policies remain unresolved. User confirmed AUST initial cohort, no recruitment currently.
- G0 partial; G1 CONDITIONAL (not Excellent), no approval or product changes. Next: further desk capture, independent r02 audit and eventual consented student validation. No coding, PR, issue or main changes.

## 2026-12-29 — session 2: recovery, G0 baseline, phase 2 launch
- Verified branch topology (planning = main + 2 commits; exploratory PR #1 unchanged, OPEN) and committed recovered v1 APP_GUIDE.md (6eac49a). Original image sketch still missing.
- G0: Flutter SDK 3.50.3 now available; ran pub get/analyze/test with observed output (analyze 72 info-level issues incl. material.dart deprecation; tests 155 pass/1 fail). Tool-regenerated files reverted, not committed. See [g0-baseline.md](../research/2026-12-29/g0-baseline.md).
- Phase 2 desk round launched per [PHASE2_PLAN.md](PHASE2_PLAN.md): six research workstreams (direct-market r2, adjacent/growth r2, AUST context r2, review mining r2, strategy validation, technical feasibility) as parallel agents with non-overlapping write paths, followed by an independent audit agent. No code changes; G1 remains CONDITIONAL pending their artifacts and re-audit.

## 2026-12-29 — session 2: round-2 research complete; independent audit BLOCKED
- Six round-2 artifacts committed (d575616): direct-market-r2, adjacent-growth-r2, aust-context-r2, review-mining-r2, strategy-validation-r2, technical-feasibility. Key findings: ClassCue already ships the planned local-first stack for 58 BD universities incl. AUST; AustHub is delisted (maintenance failure); ML Kit has no Bangla script support (lead-verified); AUST 70% vs 60% attendance conflict verified verbatim on both official pages; Dean's List is 3.750 (v1 shows 3.50); paywalling daily basics is the top review irritant and zero of 69 observations mention AI; zero-paid-backend confirmed feasible for the core scope.
- Independent auditor (Agent G) terminated with an environment usage-limit error before writing any artifact — **no independent audit of round 2 exists**. Lead performed 7 spot-checks (6 fetched, 1 not verified) recorded in [g1-round2-lead-spotcheck.md](../audits/G1/2026-12-29/g1-round2-lead-spotcheck.md); this is explicitly not audit acceptance.
- Lead consolidation written: [phase2-synthesis.md](../research/2026-12-29/phase2-synthesis.md). RISKS.md gained R-015..R-024; DECISIONS.md gained proposed D-009..D-013 (owner approval required).
- Gate impact: G0 PARTIAL (measured); G1 CONDITIONAL (evidence improved, not audit-accepted); G2–G4 not started; G5 blocked. No code, dependency, PR, issue or main changes. Next session must run the independent audit first. *(Superseded by the two entries below: the independent audit ran, corrections were applied, and the re-audit accepted them.)*

## 2026-12-29 — session 2: independent audit completed, corrections applied
- Independent audit delivered ([g1-round2-audit.md](../audits/G1/2026-12-29/g1-round2-audit.md), Agent G on `minimax/DeepSeek-Flash` after the default model hit a usage limit and `MiniMax-M4-Highspeed` was rejected by the runtime). Verdict: acceptable for continued provisional desk research AFTER required corrections; `phase2-synthesis.md` required correction before use. 10 findings (2 High / 4 Medium / 4 Low); **no fabrication found**; every sampled factual claim reproduced.
- Corrections applied and recorded in [g1-round2-resolution-ledger.md](../audits/G1/2026-12-29/g1-round2-resolution-ledger.md): publisher claims reworded as advertised/untested (AUD2-01), six overreach statements downgraded (AUD2-03), review tally errors corrected in the source artifact (AUD2-02), internal status contradictions resolved (AUD2-04), strategy file reconciled with concurrent round-2 evidence (AUD2-05/07), g0-baseline suite description fixed (AUD2-06, raw output still not retained), duplicate-review and snapshot-variance notes added (AUD2-08/09). AUD2-10 residual desk gaps carried forward.
- Gate impact: G1 remains CONDITIONAL — audited and corrected, **diff-scoped re-audit pending**. Excellent remains unreachable (zero participants, no hands-on validation, no human reviewer). No code, dependency, PR, issue or main changes. *(The re-audit has since run and accepted the corrections — see the next entry.)*

## 2026-12-29 — session 2: diff-scoped re-audit accepted; residual slips fixed
- Re-audit delivered ([g1-round2-reaudit.md](../audits/G1/2026-12-29/g1-round2-reaudit.md), same independent auditor session): **CORRECTIONS ACCEPTED — corrected revision usable as provisional desk evidence.** Closure: 6 closed, 3 partially closed (AUD2-01 wording in DECISIONS/direct-market row, AUD2-02 inline erratum pointers, AUD2-06 raw tool output not retained), 1 deliberately open (AUD2-10 desk queue). Spot-checks of the rewritten claims all reproduced against source artifacts. No numeric gate score assigned; G1 stays CONDITIONAL.
- Three new findings from the re-audit fixed in this revision: DECISIONS.md D-012/D-013 stale wording (NEW-01), STATUS.md banner contradicting the audited G1 row (NEW-02), and synthesis/internal-count slips — "69 coded" → 69 sampled / 68 coded, §5(i) reconciliation status, Schedo reviews undated, and the §4 conflation of `USE_EXACT_ALARM` eligibility with full-screen-intent consent (NEW-03, per TF-22).
- Gate impact: unchanged — G1 CONDITIONAL (audited and corrected, but zero participants, no hands-on validation, no human reviewer). No code, dependency, PR, issue or main changes.

## 2026-12-29 — session 2: lead-collected desk evidence audited and corrected
- Lead desk passes closed most of AUD2-10: AUST document-format verification (AU2-22…26), a full department routine corpus map (AU2-27…34), AustHub domain history, and Play/ML Kit/sqflite doc gaps (TF-49…52).
- Scoped independent audit of that lead-collected evidence ([g1-round2-lead-evidence-audit.md](../audits/G1/2026-12-29/g1-round2-lead-evidence-audit.md)): **usable as provisional desk evidence — minor corrections required**; 23 checks, 16 reproduced / 7 partial / 0 failed. All 8 corrections applied (0 High, 3 Medium, 5 Low), including a **wrong-department document** finding (MPE's routine page serves a Civil Engineering Spring 2022 schedule) and a narrowing of the Bangla-OCR risk claim to published department PDFs.
- Gate impact: unchanged — G1 CONDITIONAL (zero participants, no hands-on validation, no human reviewer). No code, dependency, PR, issue or main changes.

## 2026-12-29 — session 2: prepare-everything swarm, audited and corrected
- Owner directed the swarm to complete all remaining preparable work. Four artifacts produced and committed (376fa21): [OWNER_DECISION_PACKAGE.md](OWNER_DECISION_PACKAGE.md) (OD-01…OD-10), [G2_RESEARCH_BRIEF.md](G2_RESEARCH_BRIEF.md) (3 IA directions, no-mascot control, synthetic IUMS corpus, unexecuted task scripts), [student-validation-protocol.md](../research/2026-12-29/student-validation-protocol.md) (consent-gated, zero recruitment) and [G3_ADR_CANDIDATES.md](G3_ADR_CANDIDATES.md) (10 candidate ADRs, nothing decided).
- Independent audit ([g1-extension-artifacts-audit.md](../audits/G1/2026-12-29/g1-extension-artifacts-audit.md)): all four USABLE AFTER CORRECTIONS; 9 findings (0 Critical / 0 High / 5 Medium / 4 Low); citation checks 17/9/1. All corrections applied and recorded in the resolution ledger, including a lead follow-up pass closing W1's read-gap (OD-04 review evidence, OD-05 alignment, OD-07 protocol status).
- Gate impact: unchanged — G1 CONDITIONAL. The session has reached its desk ceiling: owner decisions (OD-01…OD-10) and primary student validation are the only paths forward. No code, dependency, PR, issue or main changes.

## 2026-12-29 — session 2: owner-directed test fix (test code only)
- Fixed the one failing baseline test (`full_flow_test.dart` "add semester then tap to navigate to detail"): it asserted `find.text('Sem 1')` before scrolling, but the Semesters section renders at the bottom of a lazily built ListView and only becomes instantiated once scrolled into view (the app worked; the test was stale). Replaced the early assert with `scrollUntilVisible`.
- Observed: full suite now 156 pass / 0 fail. No app source, dependency or schema changes; G0 baseline record and STATUS updated accordingly. No gates promoted.

## 2026-12-31 — owner approves the decision package
- Owner instruction "ALL APPROVED" recorded for the decision package: D-009…D-012 marked Owner approved; new decisions D-014 (student recruitment AUTHORIZED, superseding D-008; owner-side execution per protocol), D-015 (v1 Flutter foundation confirmed; material_ui cost to G3), D-016 (AUST written policy confirmation to be requested by owner), D-017 (3.50 relabel approved, queued for implementation).
- OD-09 (pinned-SDK test reproduction) is moot: the failing test was fixed in a4bbee9 (suite 156/0). OD-10 artifacts remain pending from the owner.
- **OD-05 (MVP direction A/B/C) cannot be "all approved" — mutually exclusive options; answer requested.** It is the last open decision gating G2. Gate impact: G1 still CONDITIONAL; no implementation started.

## 2026-12-31 — MVP direction resolved; G2 launched
- Owner delegated the OD-05 choice ("go with the best suitable for user option"); lead selected **Alternative B** on evidence (DECISIONS.md D-018): A's next-class core + text-PDF IUMS import (review-before-save, manual first-class), sharing as a staged pilot, OCR deferred, v1 modules behind progressive disclosure. Falsifiers preserved; final scope subject to the authorized validation study.
- G2 entry criteria met; design exploration launched per G2_RESEARCH_BRIEF.md (three IA concept specs + mascot exploration with no-character control, docs/design/2026-12-31/). No design acceptance, no code, no gates promoted.

## 2027-01-01 — G2 design exploration delivered, audited and corrected
- Four artifacts committed (ce58dc9): three IA concept specifications (D1 next-event home, D2 timeline spine, D3 context-first companion) plus mascot exploration with the mandatory no-character control — all within locked D-009…D-018.
- Independent audit ([g2-concepts-audit.md](../audits/G2/2027-01-01/g2-concepts-audit.md)): all four USABLE AFTER CORRECTIONS; 9 findings (0 Critical / 0 High / 2 Medium / 7 Low); all corrected and recorded in the resolution ledger.
- Lead consolidation written: [g2-synthesis.md](../design/2026-12-31/g2-synthesis.md) — the three bets, the shared locked core, five divergences to test (stale-document policy, manual term validity, where the day lives, tasks on the daily surface, context assumptions), the matched-fidelity T1–T5 plan, and mascot kill criteria.
- Gate impact: G2 IN PROGRESS (concepts specified; acceptance still requires the authorized student study D-014 and owner sign-off). No design accepted, no code, no issues, no gates promoted.

## 2027-01-01 — Bangla consent draft prepared (day-1 gap, half closed)
- Added [consent-bangla-draft.md](../research/2026-12-29/consent-bangla-draft.md): machine-drafted Bangla translation of the §3.1 information sheet and §3.2 consent record, with a five-point reviewer checklist (meaning of the four load-bearing commitments, term choices, digit convention, placeholders, register).
- Protocol §3 and §10 updated to point at the draft while keeping the gap open: the translation is **unreviewed**, the §10 checkbox stays unticked, and the reviewer must not be the session facilitator. No outreach, no participant, no gate change.

## 2027-01-01 — Baseline synthetic routine fixture built (§5 Task 3 unblocked)
- Added `docs/research/corpus/make_synthetic_routine.py` + [README.md](../research/corpus/README.md): a dependency-free generator producing a 5-page synthetic IUMS-style routine (stamp as data, section pages + one continuation page, 12 × 50-min slots, SUN-first, all five required day patterns). Verified: Ghostscript renders all pages, `pdftotext` extracts the full grid, no non-synthetic names. Generated PDFs are gitignored; the generator is the committed artifact.
- Protocol §5 Task 3 and §10 updated. Scope limit recorded: this fixture has a clean text layer, so Task 3 measures grid comprehension, **not** OCR value — the noisy scanned-exam variant is still unbuilt, as are edge fixtures E1–E12 and the single-section extracts.
- No participant, no outreach, no gate change.

## 2027-01-01 — G3 lead recommendation input prepared (no decisions)
- Added [G3_LEAD_RECOMMENDATIONS.md](G3_LEAD_RECOMMENDATIONS.md): per-ADR lead recommendation with accepted tradeoff and flip conditions, a decidable-now vs blocked table, a suggested decision order, and an explicit statement that nothing is decided.
- Recorded a correction to the G3 pack's evidence base: the `full_flow_test` failure it treats as an open precondition (ADR-009) and as a verification objection (ADR-010) was fixed in `a4bbee9`; suite is 156 pass / 0 fail.
- G3 remains NOT STARTED. No ADR approved, no dependency, no migration, no spike authorised, no issue created.

## 2027-01-01 — Bangla consent draft corrected after independent AI fidelity review
- Independent AI review of `consent-bangla-draft.md` against the English §3.1–3.2: no sentence missing, **19 defects** (meaning shifts, additions, unnatural phrasing). Most serious: "AUST does not see this study" had been narrowed to "does not see its results", and three word choices (`স্বেচ্ছাসেবী`, `পরিচালক`, the narrowing) drifted toward an institutional/official tone.
- All 19 corrected in the draft, with a corrections table and an expanded reviewer checklist (institutional-tone drift, term choices, digit convention with the deliberate Latin `P01` exception, fillable placeholders, one open question on how "initialled" should read in Bangla).
- Verified the two English-side questions the reviewer raised: the English says "can be struck out" and "written up", so those were Bangla drift — **no English change needed**.
- Gap status unchanged: AI review does not satisfy the independent fluent human Bangla reader requirement; corrections are themselves unreviewed; §10 checkbox stays unticked. No participant, no outreach.

## 2027-01-01 — Scanned-exam fixtures built; Task 3 can now probe OCR value
- Added `docs/research/corpus/make_synthetic_exam_scan.py` (Pillow + numpy): renders an exam-routine table as a degraded scan (skew, sensor noise, uneven brightness, blur) and emits two variants — `exam-scan-noisy-textlayer.pdf` (models AU2-25: scanner text layer exists, date digits unreliable) and `exam-scan-image-only.pdf` (models AU2-22 / fixture E7: 0 extractable characters). Verified: 1 page A4 each, render correctly, noisy layer extracts with corrupted dates, image-only yields no text.
- Caught and fixed a rule violation during the build: the first draft used the real room number from AU2-16; it is now synthetic (`X-501`).
- Limits recorded: the OCR corruption is hand-authored (fixed confusion map, seeded), not sampled from real scans, so parser accuracy against it measures invented noise; 5 of 7 date rows corrupt and 2 clean, which is the real hazard. Photos, screenshots and Bangla notices remain out of scope (A-7); edge fixtures E1–E12 remain unbuilt.
- Protocol §5 Task 3 and §10 updated. No participant, no outreach, no gate change.

