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
| D-009 | 2026-12-29 | No official AUST attendance preset or eligibility claim in any future design; attendance targets are user-entered | **Owner approved 2026-12-31** — evidence: aust-context-r2.md AU2-01/02 (conflict verified verbatim by lead and independently audited) |
| D-010 | 2026-12-29 | v1's 3.50 "Dean's List" line should be relabelled as a user-set goal (official threshold 3.750) | **Owner approved 2026-12-31** — evidence: AU2-01 (single official source: 3.750). Relabel queued as the first implementation-slice candidate (D-017) |
| D-011 | 2026-12-29 | Do not treat "photo/OCR routine import" as a launch-critical promise until a device test on real AUST routines exists | **Owner approved 2026-12-31** — evidence: technical-feasibility.md (ML Kit has no Bangla; lead-verified), aust-context-r2.md format heterogeneity |
| D-012 | 2026-12-29 | Compete on demonstrated execution, ads posture, v1 breadth, import trustworthiness and accessibility rather than mechanism novelty (ClassCue **advertises** OCR/attendance/sharing; behaviour untested, AUST adoption UNKNOWN) | **Owner approved 2026-12-31** — evidence: direct-market-r2.md; wording corrected after audit AUD2-01 |
| D-013 | 2026-12-29 | Round-2 research artifacts are provisional; they were independently audited (10 findings, corrections applied) and accepted by a diff-scoped re-audit, but remain provisional desk evidence — G1 stays CONDITIONAL | Recorded (updated after the audit and re-audit; no owner action needed) |
 
Do not interpret these as finalized design choices or permission to deploy/spend. Record all later decisions and alternatives.
| D-013 | 2026-12-29 | Round-2 research artifacts are provisional; they were independently audited (10 findings, corrections applied) and accepted by a diff-scoped re-audit, but remain provisional desk evidence — G1 stays CONDITIONAL | Recorded (updated after the audit and re-audit; no owner action needed) |
| D-014 | 2026-12-31 | **Student recruitment AUTHORIZED** (supersedes D-008's "no recruitment currently"). Protocol: `student-validation-protocol.md` (consent-gated, 6–10 vs 8–12 target to be settled at authorisation; Bangla consent translation still a gap). Execution is owner-side outreach per the protocol's day-1 checklist — no participant may be contacted until the owner runs that checklist | Owner approved (ALL APPROVED instruction); execution pending owner action |
| D-015 | 2026-12-31 | v1 Flutter codebase confirmed as the StudyBro 2.0 foundation (elevates D-006 from Proposed); `material.dart`→`material_ui` deprecation cost to be priced in G3 ADR-010; baseline suite is green (156/0, a4bbee9) | Owner approved (ALL APPROVED instruction) |
| D-016 | 2026-12-31 | Owner to request written AUST attendance/assessment policy confirmation from the Controller of Examinations/Registrar (or Academic Council records) — the only desk-unreachable resolution of the 70%/60% conflict. Until answered, D-009 governs (user-entered targets, no preset) | Owner approved (ALL APPROVED instruction); request pending owner action |
| D-017 | 2026-12-31 | The v1 3.50 "Dean's List" relabel (D-010) is approved for implementation as a small, evidence-verified correction — queued for the implementation phase (or on explicit owner instruction to do it now) | Owner approved (ALL APPROVED instruction); implementation queued |
