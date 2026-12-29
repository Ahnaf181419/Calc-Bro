# Decision log
Append decisions and rejected options with ID, date, approver, status, context/evidence, alternatives, decision, effects, reversal/revisit triggers, applicable gate and ADR link. Owner constraints are not an architecture decision.

| ID | Date | Decision / owner constraint | Status |
|---|---|---|---|
| D-001 | 2026-12-29 | Free app, daily utility and growth first; calm and original student-centered design | Owner confirmed |
| D-002 | 2026-12-29 | Android first, iOS compatibility planned | Owner confirmed |
| D-003 | 2026-12-29 | Bangladesh-first university student launch, later global expansion | Owner confirmed |
| D-004 | 2026-12-29 | Device-local extraction where feasible, no paid backend initially, optional personal API key; research implementation and provider constraints | Owner confirmed direction, implementation TBD |
| D-005 | 2026-12-29 | Plan, research, swarm, audit to Excellent, then owner approval and issue creation | Owner confirmed direction, rubric proposed |
| D-006 | 2026-12-29 | Use existing Flutter repo as candidate foundation; no rewrite or adoption of prior exploratory changes until evidence | Proposed |
| D-007 | 2026-12-29 | Initial cohort AUST; other universities comparator/expansion only | Owner confirmed |
| D-008 | 2026-12-29 | Desk research first; no recruitment currently; primary validation not waived for Excellent | Owner confirmed scope; gate remains open |
| D-009 | 2026-12-29 | No official AUST attendance preset or eligibility claim in any future design; attendance targets are user-entered | **Proposed** — evidence: aust-context-r2.md AU2-01/02 (conflict verified verbatim by lead). Owner approval required |
| D-010 | 2026-12-29 | v1's 3.50 "Dean's List" line should be relabelled as a user-set goal (official threshold 3.750) | **Proposed** — evidence: AU2-01 verified; implementation deferred to an approved issue. Owner approval required |
| D-011 | 2026-12-29 | Do not treat "photo/OCR routine import" as a launch-critical promise until a device test on real AUST routines exists | **Proposed** — evidence: technical-feasibility.md (ML Kit has no Bangla; lead-verified), aust-context-r2.md format heterogeneity. Owner approval required |
| D-012 | 2026-12-29 | Compete on demonstrated execution, ads posture, v1 breadth, import trustworthiness and accessibility rather than mechanism novelty (ClassCue **advertises** OCR/attendance/sharing; behaviour untested, AUST adoption UNKNOWN) | **Proposed** — evidence: direct-market-r2.md; wording corrected after audit AUD2-01. Owner approval required |
| D-013 | 2026-12-29 | Round-2 research artifacts are provisional; they were independently audited (10 findings, corrections applied) and accepted by a diff-scoped re-audit, but remain provisional desk evidence — G1 stays CONDITIONAL | Recorded (updated after the audit and re-audit; no owner action needed) |
 
Do not interpret these as finalized design choices or permission to deploy/spend. Record all later decisions and alternatives.
