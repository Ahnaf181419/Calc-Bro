# StudyBro 2.0 planning status
Updated 2026-12-31. **PLANNING / DRAFT. G0 baseline measured (suite green 156/0 after owner-directed test fix); G1 desk round 2 complete, audited and corrected — G1 remains CONDITIONAL (zero student participants, no hands-on validation, no human reviewer). Owner approved the decision package on 2026-12-31 (D-009…D-012, D-014…D-017): recruitment AUTHORIZED, v1 foundation confirmed, policies locked. MVP direction RESOLVED: Alternative B, owner-delegated (D-018). All decision-package items are answered; G2 entry criteria met. No product implementation started; issue creation still gated on the approved plan.**

## Owner-confirmed constraints
- Free app, daily usefulness, student trust, ease and calmness; growth first.
- Android-first, iOS compatibility planned.
- AUST students initially, then Bangladeshi universities and global expansion; desk research completed. Recruitment AUTHORIZED 2026-12-31 (D-014) — execution is owner-side outreach per student-validation-protocol.md; zero participants until run.
- Local extraction as far as feasible; no paid backend initially; optional user-provided API key.
- Plan and research first, swarm/audit until excellent acceptance then owner sign-off and issue creation.
 
## State
| Gate | Status | Evidence |
|---|---|---|
| G0 baseline | PARTIAL (now measured) | [Repo preflight](../research/2026-12-29/g0-preflight.md); [baseline run](../research/2026-12-29/g0-baseline.md): Flutter 3.50.3, analyze 72 info/0 errors, tests **156 pass / 0 fail** after the owner-directed test fix (stale full_flow test asserted before scrolling to the lazily built semester card; app code unchanged — see baseline addendum); platform builds and device runs still not performed |
| G1 discovery | CONDITIONAL — audited, corrected, re-audited; lead-collected evidence audited and corrected | Round 1 + [round 2 synthesis](../research/2026-12-29/phase2-synthesis.md); six round-2 artifacts; [independent audit](../audits/G1/2026-12-29/g1-round2-audit.md) (10 findings, no fabrication); [re-audit](../audits/G1/2026-12-29/g1-round2-reaudit.md) (corrections accepted); [lead-evidence audit](../audits/G1/2026-12-29/g1-round2-lead-evidence-audit.md) (23 checks, 16 reproduced / 7 partial / 0 failed; 8 corrections applied); [lead spot-check](../audits/G1/2026-12-29/g1-round2-lead-spotcheck.md) is NOT audit evidence; auditor is a separate AI context, not a human reviewer; zero student participants |
| G2 design | IN PROGRESS — concepts specified, audited and corrected; acceptance pending validation | Three IA concept specs + mascot exploration with no-character control under docs/design/2026-12-31/ ([G2 synthesis](../design/2026-12-31/g2-synthesis.md)); [G2 audit](../audits/G2/2027-01-01/g2-concepts-audit.md) — 9 findings, all corrected; no design accepted; zero participants |
| G3 architecture | NOT STARTED — candidate pack + lead recommendation input prepared | [G3_ADR_CANDIDATES.md](G3_ADR_CANDIDATES.md) — 10 candidate ADRs with options and TF/AU2 evidence; [G3_LEAD_RECOMMENDATIONS.md](G3_LEAD_RECOMMENDATIONS.md) — lead input per ADR with decidable-now/blocked split and a correction to the pack's stale test-failure precondition; **nothing decided, no ADR approved** |
| G4 integrated plan | NOT STARTED | AUDIT_AND_ISSUES rubric proposal, not an audit result |
| G5 sign-off | BLOCKED | Research, independent audit, owner acceptance needed |
 
## Existing work
The prior draft PR #1 (studybro-v2) contains exploratory campus planner code and tests, not an approved implementation baseline. Main remains unchanged. Inspect and evaluate, do not merge automatically. v1 APP_GUIDE recovered and committed to planning branch (6eac49a); original image sketch still missing from repo — owner may supply. Round-2 research artifacts land under docs/research/2026-12-29/ (suffix -r2 / phase2 names); audits under docs/audits/G1/2026-12-29/. Findings live under docs/research and audits under docs/audits; planning files link evidence.

## Immediate next work
1. **G2 launched** from G2_RESEARCH_BRIEF.md (entry criteria met: scope approved, MVP direction = B per D-018). Swarm produces the three IA concept specs (D1/D2/D3) plus the mascot exploration with mandatory no-character control, under docs/design/2026-12-31/ — concept specifications, not accepted design. Independent audit follows.
2. **Owner-side execution unlocked by the approvals:** run the student-validation day-1 checklist (channels, consent, Bangla translation — see student-validation-protocol.md §10); send the AUST policy confirmation request (D-016); supply redacted AUST routine/exam samples and the original sketch (OD-10) when available.
3. **Lead-side after OD-05:** launch G2 from G2_RESEARCH_BRIEF.md (entry criteria otherwise met), continue G3 ADR decisions from G3_ADR_CANDIDATES.md, and record validation results as SV-## evidence as they arrive.
G1 stays CONDITIONAL until primary validation runs and is audited. No code, dependency, PR, issue or main changes beyond owner-directed items.
