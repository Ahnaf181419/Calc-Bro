# Phase 2 research plan — desk round 2 (G1 continuation)

Date: 2026-12-29. Status: IN EXECUTION. Scope: second desk-research round, independent re-audit, planning-branch documentation only. No product code, dependencies, migrations, issues, outreach, spending or design acceptance. Owner constraints in STATUS.md and DECISIONS.md (D-001..D-008) remain binding.

## Recovery checkpoint (verified this session)
- Branch `studybro-v2-planning` = `main` (cf2797e) + planning commits; exploratory `studybro-v2` (PR #1, OPEN, single commit c95ca5d) still divergent — never merge silently. The handoff's "two unique commits, one behind exploratory" remains true; no newer work existed at session start.
- v1 `docs/APP_GUIDE.md` recovered and committed to the planning branch (commit 6eac49a). Original image sketch still missing (not in repo); flagged in STATUS.md.
- Flutter/Dart SDK is NOW available in this workspace (`/home/frostflux/development/flutter/bin`), unlike the round-1 environment. G0 build/analyze/test baseline is being executed this session (read-only; no dependency changes; artifacts not committed).
- Toolchain verified: git, gh CLI (authenticated), web search/fetch, six parallel research subagents + separate audit subagent, file tooling.

## Round-2 research questions (from round-1 audit ledger)
1. ClassCue, AustHub and other AUST-specific alternatives never deeply investigated (AD-D01, handoff §9).
2. AUST attendance 70% vs 60% and Dean's List 3.75 vs 3.50 policy conflict (HIGH, open).
3. No comparable-metric growth evidence; Study Circle row not independently recoded (ADJ-A02/A03).
4. Review sampling not systematic (ADJ-A05; direct-market audit §4).
5. Opportunity hypotheses OP-01..OP-10 never challenged against the full evidence base.
6. Technical feasibility of local OCR (Bangla), BYOK, exact alarms, widgets, migration never grounded in current official documentation.
7. G0 build/test baseline never executed (now running).

## Agent assignments (non-overlapping write paths)

| Agent | Workstream | Output file (only allowed write) | Evidence IDs |
|---|---|---|---|
| A | Direct market intelligence round 2 (ClassCue, AustHub, overlooked BD/global comparators) | docs/research/2026-12-29/direct-market-r2.md | RE2-Dxx |
| B | Adjacent market + comparable-metric growth, Study Circle recoding, ethical acquisition | docs/research/2026-12-29/adjacent-growth-r2.md | AM2-/AG2- |
| C | AUST policy conflict resolution, calendar/routine/exam/transport formats, IUMS | docs/research/2026-12-29/aust-context-r2.md | AU2-xx |
| D | Review mining with reproducible methodology, theme coding, dedup vs round 1 | docs/research/2026-12-29/review-mining-r2.md | RR2-xx |
| E | Opportunity hypothesis challenge, JTBD, switching costs, provisional MVP alternatives | docs/research/2026-12-29/strategy-validation-r2.md | (cites OP-/RE-/AM-...) |
| F | Technical feasibility: OCR, BYOK+keystore, alarms, widgets, iOS, storage, migration, low-end | docs/research/2026-12-29/technical-feasibility.md | TF-xx |
| G (after A–F) | Independent critical audit of round-2 artifacts; source spot-checks; severity ratings | docs/audits/G1/2026-12-29/g1-round2-audit.md | AUD2-xx |
| Lead | Plan, coordination, G0 baseline, synthesis, ledger, STATUS/CHANGELOG/RISKS updates, commits | docs/research/2026-12-29/phase2-synthesis.md + planning files | — |

Independence: Agent G is a separate subagent that authored none of the round-2 research; the lead did not author research reports. Agent authorship is per-artifact; each agent reviews only others' outputs. Genuine independence of subagent sessions is claimed only as separate contexts, not as different human reviewers — recorded as a limitation.

## Anti-fabrication rules (binding on all agents)
Every factual claim carries a source URL + retrieval date; inaccessible data is ND/UNVERIFIED, never estimated; marketing claims are labeled claims; store install bands are cumulative downloads, not users or growth; reviews are paraphrased anecdotes, not population evidence; no invented metrics, quotes, interviews or personas; unknowns stay explicit.

## Gate impact
This round can at most move G1 from CONDITIONAL to a higher desk-evidence confidence. G1 Excellent is impossible this round by definition: zero recruited student participants (owner declined recruitment), no hands-on app installation tests. G0 may move PARTIAL → measured baseline once the Flutter run completes. No other gates change. Implementation remains blocked pending owner approval of an audited plan.

## Session continuation
If this session ends before completion, the next lead should: check `git log studybro-v2-planning` and docs/planning/STATUS.md for the last verified checkpoint; verify which round-2 files exist under docs/research/2026-12-29/; re-read AUDIT_AND_ISSUES.md; finish any missing agent outputs or re-brief fresh agents for them; then run the independent audit, synthesis, ledger updates and commits. Do not re-run completed workstreams.

## Extension (2026-12-29, owner-directed): prepare-everything swarm
After the desk loop reached its ceiling, the owner directed the swarm to "complete all" remaining preparable work. Four additional workstreams, same rules (non-overlapping write paths, anti-fabrication, proposals only — no owner decisions taken):

| Agent | Workstream | Output file |
|---|---|---|
| W1 | Owner decision package (10 consolidated decisions with evidence/options/unblocks) | docs/planning/OWNER_DECISION_PACKAGE.md |
| W2 | G2 design research brief (3 IA directions + no-mascot control + synthetic corpus spec + task scripts) | docs/planning/G2_RESEARCH_BRIEF.md |
| W3 | Student validation protocol (consent, recruitment, interview/usability/diary, ethics — zero recruitment now) | docs/research/2026-12-29/student-validation-protocol.md |
| W4 | G3 ADR candidate research pack (10 candidate ADRs with options/evidence, no choices made) | docs/planning/G3_ADR_CANDIDATES.md |

These artifacts are then independently audited (same auditor session), corrected, and committed. They prepare G2/G3/primary-validation to start the moment the owner authorises; they do not start them.
