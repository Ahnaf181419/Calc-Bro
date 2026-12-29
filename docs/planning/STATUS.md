# StudyBro 2.0 planning status
Updated 2026-12-29 (session 2, end of round 2). **PLANNING / DRAFT. G0 baseline measured; G1 desk round 2 RESEARCH COMPLETE, INDEPENDENTLY AUDITED (10 findings, corrections applied) and ACCEPTED BY RE-AUDIT — but G1 remains CONDITIONAL (zero student participants, no hands-on validation, no human reviewer). No gates passed. No product architecture/design finalized. No issue creation approved until final gate.**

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
| G1 discovery | CONDITIONAL — audited, corrected, re-audited; lead-collected evidence audited and corrected | Round 1 + [round 2 synthesis](../research/2026-12-29/phase2-synthesis.md); six round-2 artifacts; [independent audit](../audits/G1/2026-12-29/g1-round2-audit.md) (10 findings, no fabrication); [re-audit](../audits/G1/2026-12-29/g1-round2-reaudit.md) (corrections accepted); [lead-evidence audit](../audits/G1/2026-12-29/g1-round2-lead-evidence-audit.md) (23 checks, 16 reproduced / 7 partial / 0 failed; 8 corrections applied); [lead spot-check](../audits/G1/2026-12-29/g1-round2-lead-spotcheck.md) is NOT audit evidence; auditor is a separate AI context, not a human reviewer; zero student participants |
| G2 design | NOT STARTED | DESIGN protocol only, no finalized visuals or mascot |
| G3 architecture | NOT STARTED | ARCHITECTURE protocol only, no ADR approved |
| G4 integrated plan | NOT STARTED | AUDIT_AND_ISSUES rubric proposal, not an audit result |
| G5 sign-off | BLOCKED | Research, independent audit, owner acceptance needed |
 
## Existing work
The prior draft PR #1 (studybro-v2) contains exploratory campus planner code and tests, not an approved implementation baseline. Main remains unchanged. Inspect and evaluate, do not merge automatically. v1 APP_GUIDE recovered and committed to planning branch (6eac49a); original image sketch still missing from repo — owner may supply. Round-2 research artifacts land under docs/research/2026-12-29/ (suffix -r2 / phase2 names); audits under docs/audits/G1/2026-12-29/. Findings live under docs/research and audits under docs/audits; planning files link evidence.

## Immediate next work
**First action: diff-scoped re-audit of the corrected round-2 revision** (Agent G, same brief as g1-round2-audit.md §7) to confirm AUD2-01…AUD2-10 are closed. Nothing downstream is accepted until that re-audit exists.
Then: correct anything it finds; close the AUD2-10 desk items (OCR-capable fetch of the Spring 2026 calendar image PDF; open EEE/TE/MPE/CE/ARCH routine PDFs; retry Notice site; AustHub Wayback capture; outstanding official docs listed in technical-feasibility.md); update the findings-resolution ledger; refresh STATUS/CHANGELOG.
Open HIGH items: AUST attendance/assessment policy conflict (needs Controller/Registrar or Academic Council records); Bangla OCR capability gap; zero student validation (owner-declined recruitment). Owner decisions listed in phase2-synthesis.md §6.
Environment notes: websearch unavailable this session (HTTP 402; webfetch works); subagent usage limits can kill an agent mid-run — brief auditors to write incrementally; `minimax/MiniMax-M4-Highspeed` is rejected by the runtime (use `minimax/DeepSeek-Flash`). No app source change, PR/issue creation or design acceptance.
