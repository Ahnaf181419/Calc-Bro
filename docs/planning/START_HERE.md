# StudyBro 2.0 — Codex mission and execution map (DRAFT)

**Planning brief, not approval to implement.** Start from the existing Calc-Bro/StudyBro project. The existing v1 is not disposable; its current workflows may contain valuable solutions. Re-audit the repository and previous draft PR before decisions. The desired outcome is a free, unusually calm and original academic companion for university students. Do not aim for feature parity with competitors.

## Owner requirements
- Android first, preserve iOS compatibility; Bangladeshi university students first, then global expansion (owner confirmed 2026-12-29).
- Device-local extraction wherever feasible, no paid backend initially; optional bring-your-own API key for AI (owner confirmed). Manual import/edit always works without a key; disclose any third-party fees.
- Free for users. User acquisition, organic growth, practical daily use and trust first.
- Ease, clarity, emotional connection and distinctive design; no overwhelming dashboards or mandatory gamification; design for real student contexts, not generic productivity.
- Investigate leading and demonstrably growing apps on Google Play and the web, including free, paid, freemium and adjacent experiences; use inspiration, never clone.
- Integrate the original new feature plan with v1; retain, fix, remove, rebuild or defer features based on evidence. Baseline includes grades/CGPA, exams/syllabus/reminders, focus timer, spaced repetition, tasks, timetable, notes and exports; proposed new scope includes image-based class/exam import, widgets, smart alarms, bus/transport, attendance, academic calendar, and an original companion/mascot.
- Design and architecture must work for a small launch and support growth toward millions without expensive overengineering.
- Keep plans, rules, logs, decisions, audit evidence, skills and tasks readily usable by any developer or agent. Make plans before code, swarm researchers and reviewers, require excellent audit acceptance, then create GitHub issues.

## Questions to resolve (do not treat assumptions as decisions)
- Pilot university cohort(s) within Bangladesh, target languages (Bangla/English), and accessibility needs.
- Maximum sustainable monthly spend (proposed zero paid backend initially); permissible local OCR/AI and BYOK providers, provider policy/security and data handling; confirm import limits and any future optional cost. Unlimited manual entry/edit is a requirement.
- What does free mean long-term? No app fee or paid tier; recommendation: no ads or invasive tracking by default; owner decides any future funding model. Third-party BYOK charges are distinct and must be disclosed.
- Existing app user count, published package identifiers, known bugs, app screenshots/brand assets, actual user feedback, and backups.
- Scope of routine parsing (image/PDF/handwritten or printed), import frequency, correction quota, supported formats, bus route data and ownership, holidays/exceptions, alarms vs reminders, mascot taste and user opt-out.
- Recruiting real student testers, accessibility testers, legal/privacy constraints, release criteria and infrastructure budget.
Ask only material, consolidated questions; continue independent work with explicitly labeled assumptions. Do not choose backend/provider, spend, anonymized telemetry, or final design until approved.

## First session prompt
> You are the StudyBro 2.0 planning lead. Read AGENTS.md, all docs/planning files, the actual repository and the previous draft PR. Confirm project/tool/skill access, run a read-only preflight, and update STATUS.md with sources and unresolved questions. Keep all work in PLANNING. Delegate separate workstreams and independent auditors. Start with the research and existing-app audit; do not modify product code, install unreviewed skills, create issues or finalize designs. Show a short plan, identify inputs required from me, then produce evidence-linked planning artifacts in the designated folders and iterate audits. Use the Excellent gate and stop for my explicit acceptance before implementation/backlog publication. Do not fabricate evidence or rating.

## Workstreams and ordering
| Gate | Output | Owner(s) |
|---|---|---|
| G0 baseline | repository inventory, user-data and release constraints, build/test baseline, existing UX walkthrough, skill registry | technical lead and QA |
| G1 discovery | competitor evidence, user research, opportunity map, journeys, MVP and acquisition hypotheses | market and student researchers |
| G2 product/design | PRD, 3 distinct concepts, flow and navigation options, original mascot, prototypes, usability and accessibility evidence, design system | product/UX/visual/accessibility |
| G3 architecture | architecture alternatives, ADRs, phased migration, privacy/security, scaling/cost model, release strategy | architecture/platform/security |
| G4 integrated plan | dependency graph, phased roadmap, acceptance criteria matrix, risks, independent audit of integrated revisions | lead and independent audit panel |
| G5 owner sign-off | owner explicitly accepts final revision; then create deduplicated granular issues from approved map | lead |
| Implementation | issue-scoped PRs, independent verification, release gates, real device testing | assigned owners; separate reviewers |

Discovery and G3 preliminary research can run in parallel, but G2/G3 cannot be finally accepted until dependencies and requirements are grounded. Re-open affected gates after substantive changes. If missing evidence blocks a gate, report the blocker and propose a concrete test; do not loop indefinitely or inflate scores.

## Repository organization
Keep Flutter folders and existing docs in place during planning. Proposed structure:
- /AGENTS.md durable coding/agent rules
- /docs/planning/ START_HERE, STATUS, RESEARCH, DESIGN, ARCHITECTURE, GROWTH, AUDIT_AND_ISSUES, SKILLS, CHANGELOG, DECISIONS, RISKS (this kit)
- /docs/research/ dated evidence ledger, competitor snapshots (only permitted materials), reviews, interview/test anonymized synthesis, jobs-to-be-done
- /docs/product/ PRD, personas based on evidence, requirements/traceability, feature inventory and priorities, scope/non-goals, launch metrics
- /docs/design/ explorations, flows, prototype links, design tokens, component spec, mascot briefs and asset provenance, accessibility and usability reports
- /docs/architecture/ ADRs, diagrams, module map, data/schema and migration, threat model, cost/load model, platform capability matrix
- /docs/audits/ dated gate scorecards, independent findings, retest evidence; never overwrite history
- /docs/implementation/ approved phased plan, dependency graph, issue manifest and handoffs
- /.agents/skills/ project-scoped reviewed skills (only when needed and supported), see SKILLS.md
- /lib, /test, /integration_test, platform directories: live existing code; no reorganizing without ADR.
Do not create dozens of empty placeholder files: create artifacts when meaningful; maintain a short index in STATUS.md with actual paths, revision and gate state. Root should remain minimal.

## Acceptance
The final plan must explain which features remain or change, who benefits and why, how calm UX is proven, how the mascot fits or is excluded, how free sustainable usage and ethical user acquisition are maintained, what architecture supports growth, how v1 users/data survive, how reliability and accessibility are tested, and a dependency-aware implementation plan. Every material decision traces to evidence and a corresponding acceptance criterion. See AUDIT_AND_ISSUES.md for non-negotiable release of planning gate.
