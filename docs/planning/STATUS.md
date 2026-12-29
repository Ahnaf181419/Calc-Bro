# StudyBro 2.0 planning status
Updated 2026-12-29 (session 2). **PLANNING / DRAFT. G0 preflight and G1 desk round 1 complete in scope; G1 desk round 2 IN EXECUTION (six research workstreams + independent audit; see PHASE2_PLAN.md). No gates passed. No product architecture/design finalized. No issue creation approved until final gate.**

## Owner-confirmed constraints
- Free app, daily usefulness, student trust, ease and calmness; growth first.
- Android-first, iOS compatibility planned.
- AUST students initially, then Bangladeshi universities and global expansion; owner requested desk research now, no recruitment currently.
- Local extraction as far as feasible; no paid backend initially; optional user-provided API key.
- Plan and research first, swarm/audit until excellent acceptance then owner sign-off and issue creation.
 
## State
| Gate | Status | Evidence |
|---|---|---|
| G0 baseline | PARTIAL (now measured) | [Repo preflight](../research/2026-12-29/g0-preflight.md); [baseline run](../research/2026-12-29/g0-baseline.md): Flutter 3.50.3, analyze 72 info/0 errors, tests 155 pass / 1 fail (full_flow_test) — failure unattributed, open; platform builds and device runs still not performed |
| G1 discovery | CONDITIONAL / OPEN | [Round 1](../research/2026-12-29/discovery-synthesis.md); [audit](../audits/G1/2026-12-29/g1-round1-audit.md); no actual AUST participant validation |
| G2 design | NOT STARTED | DESIGN protocol only, no finalized visuals or mascot |
| G3 architecture | NOT STARTED | ARCHITECTURE protocol only, no ADR approved |
| G4 integrated plan | NOT STARTED | AUDIT_AND_ISSUES rubric proposal, not an audit result |
| G5 sign-off | BLOCKED | Research, independent audit, owner acceptance needed |
 
## Existing work
The prior draft PR #1 (studybro-v2) contains exploratory campus planner code and tests, not an approved implementation baseline. Main remains unchanged. Inspect and evaluate, do not merge automatically. v1 APP_GUIDE recovered and committed to planning branch (6eac49a); original image sketch still missing from repo — owner may supply. Round-2 research artifacts land under docs/research/2026-12-29/ (suffix -r2 / phase2 names); audits under docs/audits/G1/2026-12-29/. Findings live under docs/research and audits under docs/audits; planning files link evidence.

## Immediate next work
Lead: round 2 in execution — agents A (direct market r2: ClassCue/AustHub/overlooked comparators), B (adjacent + comparable-metric growth, Study Circle recoding), C (AUST policy conflicts + routine/exam/transport formats), D (systematic review mining), E (opportunity-hypothesis challenge + MVP alternatives), F (technical feasibility: OCR/BYOK/alarms/widgets/migration), then independent auditor G, consolidated phase2 synthesis, ledger and planning updates. G0 Flutter baseline executed this session (results recorded when complete). After that: re-audit loop per PHASE2_PLAN.md; no Excellent gate until primary student validation and owner approval. No app source change, PR/issue creation or design acceptance.
