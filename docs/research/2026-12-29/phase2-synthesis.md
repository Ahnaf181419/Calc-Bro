# Phase 2 consolidated synthesis — G1 desk round 2

**Date:** 2026-12-29. **Author:** planning lead (consolidation of six round-2 research artifacts authored by separate agents, plus lead spot-checks). **Status:** provisional desk evidence. **NOT audit-accepted** — the assigned independent auditor (Agent G) terminated on an environment usage limit before writing any artifact; see [g1-round2-lead-spotcheck.md](../../audits/G1/2026-12-29/g1-round2-lead-spotcheck.md). No gate is promoted. No design, architecture, scope or issue is approved. Zero student participants exist; nothing below is user validation.

## 1. Round-2 artifact inventory

| Artifact | Author role | What it established |
|---|---|---|
| [direct-market-r2.md](direct-market-r2.md) | Agent A | ClassCue deep dive (RE2-D01…19 + 33 coded reviews); AustHub post-mortem; new BD comparators incl. **Notice**; global comparators (Smart Timetable, Untis) |
| [adjacent-growth-r2.md](adjacent-growth-r2.md) | Agent B | Study Circle independent recoding (audit item closed); comparable-metric growth ledger incl. Duolingo SEC-filed DAU series; ethical acquisition mechanisms GM-01…09 |
| [aust-context-r2.md](aust-context-r2.md) | Agent C | Attendance 70% vs 60% conflict documented from both official pages; Dean's List 3.750 confirmed; routine/exam/calendar/bus publication formats (AU2-01…21) |
| [review-mining-r2.md](review-mining-r2.md) | Agent D | 69 coded review observations (RR2-01…69) with a reproducible logged-out protocol, dedup vs round 1, theme×app frequency table |
| [strategy-validation-r2.md](strategy-validation-r2.md) | Agent E | OP-01…OP-10 stress-test with verdicts; 10 provisional JTBDs; 7 switching-cost factors; 3 MVP alternatives with falsifiers; 12 evidence-linked non-goals |
| [technical-feasibility.md](technical-feasibility.md) | Agent F | TF-01…48 across OCR, BYOK/keystore, alarms, widgets, iOS, storage, migration, low-end, zero-backend |
| [g0-baseline.md](g0-baseline.md) | Lead | Flutter 3.50.3 analyze (72 info, 0 errors) and test (155 pass / 1 fail) with observed output |

## 2. What round 2 changed versus round 1

1. **The "local-first routine app" space at AUST is occupied and moving.** ClassCue (ZealTyro, Bangladesh) ships the exact stack round 1 hypothesised as differentiating: on-device photo/text routine extraction with pre-save review, dated weeks, one-time cancellations and make-ups, odd/even weeks, exam periods, attendance, one-tap sharing, no account, offline, plus ready-made faculty lists for **58 Bangladeshi universities including AUST** (lead-verified). It is early-stage (1K+ band, 71 reviews, updated 2026-11-27) but iterating fast. Its privacy policy (lead-verified) confirms it already requests **exact-alarm and start-on-boot permissions** — i.e. the reboot-persistent reminder path is taken — and discloses AdMob collection of advertising ID/IP/device data while its Play data-safety label says "No data collected". **Mechanism novelty is gone; remaining differentiation is verified execution, zero ads, and v1 breadth** (grades/CGPA, focus, spaced repetition, notes, tasks — none of which ClassCue advertises).
2. **The prior AUST app died of maintenance failure.** AustHub (AppHouseBD) is delisted from Play (404), last updated Oct 2020, domain parked; its own archived description admits the CGPA calculator broke from missing course data. This is direct evidence for the round-1 risk that campus-specific apps rot when their data feed stops.
3. **A mascot is no longer novel in this market.** The BD comparator **Notice** ships a routine/notice/chat app with a pigeon mascot. Combined with adjacent evidence, OP-08 stays demoted to a G2 design variable with a mandatory no-character control.
4. **The headline OCR feature has a documented technical gap.** ML Kit Text Recognition v2 supports Chinese, Devanagari, Japanese, Korean and Latin — **Bangla is absent** (lead-verified against the official page). On-device English import is feasible; Bangla import rests on untested Tesseract quality; cloud OCR would break the local-first constraint. "Photo import" must not be a launch-critical promise until a device test on real AUST routines exists.
5. **The AUST policy conflict is version drift, not a program split — and it is real.** Two current official pages conflict on attendance (70% vs 60% with condonation), marks distribution (10/20/20/50 vs 30/70), final duration (2:30 vs 3 hours) and improvement limits (8/10 vs 4/5); the dedicated Academic Rules page is empty ("Updated content is coming soon"); the current-term eligibility notice restates neither figure. Both figures were reproduced verbatim by the lead. **No official attendance preset may be shipped.** Dean's List of Honor is 3.750 (lead-verified); v1's 3.50 chart line is not an official threshold and must be relabelled as a user-set goal, never as an honor.
6. **AUST schedule sources are heterogeneous and partly machine-hostile.** The CSE routine is an IUMS-generated text PDF grid (Sunday-first, 50-minute slots, one page per section) — the best-case import source; ARCH is an image PDF; SoB/Ed publish nothing; CE's canonical URL returns 500; exam routines are scanned notice PDFs with noisy OCR digits and get revised by fresh notices; the academic calendar is a scanner-produced image PDF with no text layer; official bus routes exist only inside scanned 2025 notices with Bangla bus names. Import must be per-department, review-first, tolerant of absence, and version-aware.
7. **Review evidence sharpened the failure modes that matter.** Paywalling daily-utility basics is the sharpest irritant (7 of 69 observations); data-trust failures appear even in well-liked apps (one unverified anecdote of ClassCue data disappearing; paid lockout and restore failures elsewhere); schedule management breaks at semester edges (single-day cancellation requested since 2019); users explicitly distinguish reminders from alarms. **Zero of 69 observations mention AI** — users react to gating, not to AI. Attendance is a delight driver. Non-representative sample; anecdotal counts only.
8. **Growth evidence is now metric-disciplined, not rank-chasing.** Duolingo's DAU series is SEC-filed and comparable (Q4'24 40.5M → Q3'26 64.9M); Study Circle's install-band milestones are dated on one tracker (50K→100K→500K) with retention/revenue still UNKNOWN; Duolingo's filed statement that word of mouth is its primary growth driver is the strongest documented support for an organic, no-ads approach. No Bangladesh-specific active-user or retention dataset exists.
9. **The v1 baseline now has measured evidence.** Flutter 3.50.3: analyze reports 72 info-level issues and zero errors/warnings (dominated by the new `material.dart` → `material_ui` deprecation); tests are 155 pass / **1 fail** (`full_flow_test.dart` navigation). Baseline is not green and the failure is unattributed.

## 3. Opportunity hypothesis disposition (from Agent E; research priorities, not approvals)

| ID | Verdict | One-line reason |
|---|---|---|
| OP-01 next class instantly | **STRENGTHEN** (differentiation narrowed) | Incumbents converge on this job; only execution, no-account/no-ads/no-CR-dependence may remain |
| OP-02 schedule once + import | **SPLIT** | Manual entry + exceptions/term validity are evidence-backed; OCR import is commoditised with zero accuracy evidence |
| OP-03 attendance clarity | **SPLIT** | State model (unknown/cancelled/excused) is strong; official eligibility is unsafe given the verified policy conflict |
| OP-04 reminders/alarms/widgets trust | **MERGE** | A quality bar for OP-01/02, not a standalone outcome |
| OP-05 preserve v1 features | **DEMOTE** | An obligation, not an opportunity; no evidence any v1 user exists, and v1 carries a policy error |
| OP-06 sanitized section sharing | **STRENGTHEN (pilot only)** | The only evidence-backed low-cost acquisition channel (CR pattern), conditional on CR willingness; Notice and VarsityKotha already do it |
| OP-07 campus transit | **DEMOTE** | No stable official route page; scanned 2025 notices only; demand unmeasured |
| OP-08 mascot | **DEMOTE** | Design variable with mandatory no-character control; Notice already ships a mascot |
| OP-09 accessible/bilingual/low-data | **MERGE** | Cross-cutting acceptance floor, not a feature |
| OP-10 free + organic growth | **SPLIT** | Free core is well supported by paywall-friction evidence; growth-at-scale transferability is weak (one campus-comparable signal) |

Three MVP alternatives were produced (A: next-class shell around v1; B: setup-cost killer with section sharing; C: refine v1 only), each with explicit falsifiers. **No winner is chosen or recommended — that is an owner decision.**

## 4. Technical constraints that bound any later plan (Agent F, official docs)

- **OCR:** on-device Latin/English is documented and feasible; **Bangla has no documented ML Kit path**; Tesseract Bangla quality on real routines is completely untested; cloud OCR violates the local-first default.
- **BYOK:** feasible and backend-free; keys need Keystore-backed storage **with Android Auto Backup exclusion** (otherwise keys leak or restore orphaned); Gemini unpaid tier uses content for improvement with human review, OpenAI keeps 30-day abuse logs, Anthropic states no training — all require disclosure and consent; "consumer use" clauses need legal review before any provider is chosen.
- **Alarms:** the OS guarantees only timing primitives — revoking `SCHEDULE_EXACT_ALARM` force-stops the app and drops alarms; reboots cancel everything; auto-granted exact/full-screen permissions are a Play-review risk for a timetable app; v1's in-memory IDs, hard-coded Dhaka timezone and missing boot receiver are confirmed gaps; OEM background kills cannot be fixed at plugin level.
- **Widgets:** Android requires native RemoteViews (Flutter UI cannot render in widgets) with a ≥30-minute periodic floor — freshness needs per-class alarms plus persisted state snapshots; iOS WidgetKit timelines fit timetables within a ~40–70 reload/day budget.
- **Data/migration:** drift provides versioned migrations and generated tests; no official guidance prescribes a SharedPreferences→SQLite strategy, so a custom ADR is required; migration tests must cover backup-restore and reinstall states.
- **Offline core:** every core feature (schedules, attendance, reminders, widgets, grades, notes, tasks, focus) runs on local data and OS facilities — **zero paid backend is confirmed feasible for the core scope**; backend only becomes necessary for live sharing or push-refreshed widgets.

## 5. Gate status and blockers

| Gate | Status after round 2 | Why |
|---|---|---|
| G0 baseline | PARTIAL (measured) | Analyze/test executed with observed output; 1 failing test unattributed; no platform build, device run or migration fixtures |
| G1 discovery | **CONDITIONAL — evidence improved, not audit-accepted** | Six desk artifacts + lead spot-checks; independent audit missing; zero student participants |
| G2 design | NOT STARTED | No concepts, no mascot exploration, no usability evidence |
| G3 architecture | NOT STARTED (feasibility inputs exist) | TF evidence is input to a future ADR, not an ADR |
| G4 integrated plan | NOT STARTED | Rubric unapplied |
| G5 sign-off | BLOCKED | Requires Excellent gate + owner approval |

**Unresolved items (lead-listed; severity unratified pending independent audit):** (a) no independent audit of round 2; (b) AUST attendance/assessment policy conflict unresolved — needs Controller/Registrar confirmation or Academic Council records; (c) Bangla OCR capability gap; (d) ClassCue privacy-policy-vs-data-safety discrepancy unverified by the lead; (e) zero student validation; (f) v1 baseline test failure unattributed; (g) no Bangladesh-specific active-user/retention dataset; (h) unverified messaging-group workflow claims (websearch outage).

## 6. Owner decisions this round surfaces (no action taken without approval)
1. Whether to pursue a **non-OCR, manual-first** MVP given the Bangla OCR gap and the AUST format heterogeneity (or accept English-only import as a bounded promise).
2. Whether the **v1 3.50 "Dean's List" line** should be relabelled as a personal goal in a later approved change (evidence supports it; implementation requires approval).
3. Whether to request **written AUST policy confirmation** (Controller/Registrar) or keep attendance as purely user-entered targets.
4. Whether and when to authorise **student recruitment** (the only path to an honest Excellent gate).
5. Whether to keep the **v1 Flutter baseline** as the foundation given the material_ui deprecation cost and the failing test (a G3 question, evidence now in hand).

## 7. Remaining desk-research tasks and next-session continuation
- **First action next session:** run the independent round-2 audit (Agent G) — brief reproducible from PHASE2_PLAN.md and the lead spot-check file; severity ratings, source re-verification sample, coverage check, verdict. Nothing downstream should be treated as accepted until it exists.
- Then: re-audit any corrected artifacts; update this synthesis and the findings-resolution ledger; update STATUS/CHANGELOG/RISKS/DECISIONS.
- Still-open desk items: ClassCue privacy policy text; redacted real AUST routine/exam samples from the owner (import corpus remains synthetic); Chrome-Stats/AppBrain same-metric recapture; messaging-group workflow evidence (blocked by the search outage); v1 test-failure reproduction on a pinned toolchain.
- Environment notes for the next session: websearch was unavailable (HTTP 402) all session — webfetch on direct URLs works; subagent usage limits can terminate an agent mid-run, so instruct auditors to write incrementally.
