# StudyBro 2.0 planning status
Updated 2026-12-29 (session 2, end of round 2). **PLANNING / DRAFT. G0 baseline measured; G1 desk round 2 RESEARCH COMPLETE but NOT AUDIT-ACCEPTED (independent auditor terminated on an environment usage limit). No gates passed. No product architecture/design finalized. No issue creation approved until final gate.**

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
| G1 discovery | CONDITIONAL — evidence improved, NOT audit-accepted | Round 1 + [round 2 synthesis](../research/2026-12-29/phase2-synthesis.md); six round-2 artifacts (direct-market-r2, adjacent-growth-r2, aust-context-r2, review-mining-r2, strategy-validation-r2, technical-feasibility); [lead spot-check](../audits/G1/2026-12-29/g1-round2-lead-spotcheck.md) is NOT an independent audit — Agent G terminated on usage limit; zero student participants |
| G2 design | NOT STARTED | DESIGN protocol only, no finalized visuals or mascot |
| G3 architecture | NOT STARTED | ARCHITECTURE protocol only, no ADR approved |
| G4 integrated plan | NOT STARTED | AUDIT_AND_ISSUES rubric proposal, not an audit result |
| G5 sign-off | BLOCKED | Research, independent audit, owner acceptance needed |
 
## Existing work
The prior draft PR #1 (studybro-v2) contains exploratory campus planner code and tests, not an approved implementation baseline. Main remains unchanged. Inspect and evaluate, do not merge automatically. v1 APP_GUIDE recovered and committed to planning branch (6eac49a); original image sketch still missing from repo — owner may supply. Round-2 research artifacts land under docs/research/2026-12-29/ (suffix -r2 / phase2 names); audits under docs/audits/G1/2026-12-29/. Findings live under docs/research and audits under docs/audits; planning files link evidence.

## Immediate next work
**First action: run the independent round-2 audit (Agent G).** Brief reproducible from PHASE2_PLAN.md + g1-round2-lead-spotcheck.md; it must verify a source sample, check anti-fabrication compliance and evidence traceability, rate findings Critical/High/Medium/Low, and issue a research-quality verdict. Nothing downstream is accepted until it exists.
Then: correct anything the audit finds, re-audit affected artifacts, update the phase2 synthesis and findings-resolution ledger, and continue desk items (ClassCue privacy policy text; owner-supplied redacted AUST routine/exam samples; same-metric tracker recapture; v1 test-failure reproduction on a pinned toolchain).
Open HIGH items: AUST attendance/assessment policy conflict (needs Controller/Registrar or Academic Council records); Bangla OCR capability gap; zero student validation (owner-declined recruitment). Owner decisions listed in phase2-synthesis.md §6.
Environment notes: websearch unavailable this session (HTTP 402; webfetch works); subagent usage limits can kill an agent mid-run — instruct auditors to write incrementally. No app source change, PR/issue creation or design acceptance.
