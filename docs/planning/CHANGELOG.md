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
- Gate impact: G0 PARTIAL (measured); G1 CONDITIONAL (evidence improved, not audit-accepted); G2–G4 not started; G5 blocked. No code, dependency, PR, issue or main changes. Next session must run the independent audit first.
