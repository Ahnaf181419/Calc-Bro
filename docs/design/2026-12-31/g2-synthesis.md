# G2 design exploration — lead consolidation and comparison matrix

**Date:** 2027-01-01. **Author:** planning lead. **Status:** three IA concept specifications + mascot exploration with mandatory no-character control, **independently audited** ([g2-concepts-audit.md](../../audits/G2/2027-01-01/g2-concepts-audit.md): 0 Critical / 0 High / 2 Medium / 7 Low; all nine corrections applied) — **not design acceptance**. G2 remains open pending the authorized validation study (D-014) and owner sign-off. Zero student participants; every T1–T5 protocol is unexecuted; the corpus is synthetic.

## 1. The three concepts and what each bets on

| Concept | Core bet | Evidence anchor | Its own kill condition |
|---|---|---|---|
| **D1 — next-event home** ([spec](d1-next-event-concept.md)) | One question, one object: "what is happening now/next" (course, countdown, room, teacher, change flag); everything else deliberately hidden, tasks included | OP-01/J1/AH-01; the brief's D1 hypothesis | If students already find their next class in ≲10 s with their current artifact and near-zero errors, the home adds no measurable value (collapses toward table stakes) |
| **D2 — timeline spine** ([spec](d2-timeline-concept.md)) | The day/week/term as one chronological structure matching the IUMS grid students already read; "now" pinned in a persistent header so the core job survives the richer surface | AU2-13/AU2-24 grid; RR2-32/14/51 exception pain; AM-03 as advertised precedent | Density: if the spine renders as clutter (the brief's R-D2a), the week-echo and term-map must go; if freshness cannot be engineered honestly, the widget shrinks to the now-answer |
| **D3 — context-first companion** ([spec](d3-context-first-concept.md)) | A capped set (≤3) of time-sensitive attention items derived from local facts only, each with a plain-language "why shown" rule; modes follow the clock, never the user's performance | OP-01/J1; AR-05/06/08, AR-13, AH-05 for guilt-free return | Its context-rhythm layer (morning/gap/evening) rests on **zero usage evidence** — if the study shows ad-hoc opening, D3 collapses toward D1 + attention items |

## 2. The locked core all three must share (audit-verified)

Next-class-first daily value; text-PDF IUMS import with review-before-save and nothing stored before confirmation; **manual entry first-class** (never second-class); attendance as a state model with a **self-entered** target and visible policy uncertainty (D-009); grades line as user-set goal (D-010); no OCR/photo import in first-run flows (D-011); sharing absent from first-run (D-018); v1 modules behind progressive disclosure, placement provisional (D-015); no account, no network dependence, offline as normal; accessibility floors (no colour-only states, screen-reader narration, large text, reduced motion, mixed Bangla/English content).

## 3. Divergences to test (the comparison matrix's real content)

| # | Question | D1 | D2 | D3 | What the study must measure |
|---|---|---|---|---|---|
| 1 | Stale source document (E5) | Blocks; override left open | Allows import with a persistent "stale" marker (hypothesis) | Allows an explicit acknowledged choice that sets term validity (hypothesis) | Comprehension and trust after the choice; never-silent compliance; which behaviour users understand |
| 2 | Term validity for **manual** entry | Required (user-declared term) | Required | Deferred with an explicit "no term set" state (corrected after G2A-07) | Whether deferral produces term-boundary confusion (E10, T4/T5) |
| 3 | Where the day lives | Hidden behind one gesture (rest-of-today) | Day list first, week echo, bounded term map | ≤3 attention items with "why shown" rules | Time-to-next-class; whether hidden content is missed or welcome |
| 4 | Tasks on the daily surface | Excluded even when relevant | On the spine with deadlines | Inside the ≤3 cap, time-sensitive only | Whether task presence adds value or noise (T1 calm measures) |
| 5 | Context assumptions | None | None | Morning/gap/evening modes (unverified) | Whether opening patterns match the assumed rhythm at all |

## 4. Matched-fidelity comparison plan

T1–T5 run **identically** across D1/D2/D3 at matched fidelity, always with the **no-mascot control first**; the participant's current tool is the baseline for every time measure. Measures: time-to-next-class (median + range), error counts, import-correction accuracy with the **0-silently-accepted-wrong-row** bar, attendance denominator comprehension, missed-week recovery without help, observed confusion points, and calm only as behaviourally anchored (never self-report alone). 6–10 participants is directional, not statistical; report every frequency as n/N.

## 5. Mascot track

Three non-animal concepts — **term-bookmark** (object), **day-strip** (abstract visual echoing the 12×50-min grid), **day-window** (ambient presence) — plus the mandatory no-character control with zero functional loss. Kill criteria: any concept that adds task time or reduces perceived calm versus control on matched tasks dies; hide-rate is a signal, not a goal. Originality bar: Finch's care loop, Forest's growth, Habitica's XP/negative-points, WaterDo's bubbles and Notice's pigeon are all excluded as mechanics or form. Trademark/domain screening is deferred and must precede the first external exposure.

## 6. What remains unvalidated (inherent, not fixable by editing)

Zero participants; synthetic corpus (no redacted real AUST documents yet — OD-10); no device or accessibility testing; no real import-accuracy bench; auditor is an AI context, not a human reviewer. These cap G2 below acceptance regardless of specification quality.

## 7. Next actions

1. **Owner:** run the recruitment day-1 checklist (`student-validation-protocol.md` §10) — the critical path.
2. **Lead/UX:** build the three concepts to matched fidelity as testable prototypes (not production code), then run T1–T5 with the no-mascot control.
3. **After the study:** record SV-## evidence rows, re-audit, and bring an acceptance candidate to the owner. No design, architecture or implementation is approved until then.
