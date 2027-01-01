# G3 lead recommendation input — for owner decision

**Status: LEAD INPUT ONLY — nothing here is decided.** Prepared 2027-01-01 by the planning lead, as [G3_ADR_CANDIDATES.md](G3_ADR_CANDIDATES.md) requests ("Lead recommendation input required" on ADR-001/002/003/004/005/006/007/008/010). The owner decides each ADR. No technology is chosen, no code is written, no gate is promoted, no issue is created. G3 remains **NOT STARTED**.

## 0. Correction to the pack's evidence base (read this first)

The pack (and g0-baseline) treats the failing `full_flow_test` as an open precondition for ADR-009 and as a reason to distrust "tests green" under ADR-010. **It is resolved:** the stale assertion was fixed owner-directed in `a4bbee9` and the suite is now **156 pass / 0 fail**. Two consequences: ADR-009's precondition is met, and one of ADR-010's objections to "migrate now" is gone. The remaining ADR-010 objections stand.

## 1. What the owner can decide now vs. what is blocked

| ADR | Decidable now? | Why |
|---|---|---|
| 002 schedule model | **Yes** | Evidence is publication format + review pain, not student validation |
| 003 alarm permission tier | **Yes** (tier choice) | Platform/policy facts; only the *tiering* refinement needs device tests |
| 004 import pipeline | **Ratify** | Substantively settled already by D-018; the ADR records it rather than re-deciding |
| 005 BYOK | **Yes, as a scoping call** | The open items are legal review and unfetched provider guidance — both long-lead |
| 007 state management | **Yes** | Burden of proof sits on changing; no pain is evidenced |
| 008 module code shape | **Yes** (shape only) | Which modules recede is a G2/validation question, not an architecture one |
| 009 migration strategy | **Yes** | Precondition now met (§0) |
| 010 material_ui | **Yes** | Cost/benefit is toolchain facts, not user evidence |
| 001 data store | **Direction only** | Package choice needs a spike; real v1 data volumes are unknown |
| 006 widget architecture | **Direction only** | Depends on ADR-003; device tests and G2 launch-inclusion are open |

## 2. Recommendations

**ADR-002 → Option A** (weekly template + term bounds + dated exception overrides).
It matches how AUST actually publishes (weekly grid + notice-driven exceptions, AU2-24 + AU2-12/17), maps onto v1's `dayOfWeek`/`isRecurring` for the smallest migration, and keeps manual entry easy — which D-018 makes first-class. Option B makes a routine edit a mass row update and turns manual entry into weeks of dated rows; Option C puts the "never auto-overwrite user-edited events" rule exactly where its merge logic is riskiest. Accepted tradeoff: an occurrence engine (template ∩ term − exceptions) must be written, shared and tested. Term bounds stay user-entered until the calendar is verified (AU2-23).

**ADR-003 → Option A** (`SCHEDULE_EXACT_ALARM` package), with Option C's tiering deferred.
Option B risks the release itself on an unverifiable Play classification ("calendar applications with event notifications" — knowable only at submission). Option A fixes all four verified v1 defects and handles the revoke lifecycle. Accepted tradeoff: two consent steps, and reminders degrade to ≤1-hour-late inexact when exact is denied (TF-18) — so the UI must say so rather than imply precision. Do not adopt C's three tiers until device tests show `setAlarmClock` battery cost is acceptable on the 1 GB floor.

**ADR-004 → Option A, as a ratification of D-018.**
D-018 already locked text-PDF-first with review-before-save, photo/OCR deferred. The ADR's remaining job is to write down the contract the pack lists as required regardless of option (provenance, stale/wrong-department/wrong-typed error states, term picker keyed to the label, no auto-overwrite, atomic commit) — not to reopen the choice.

**ADR-005 → Option D for launch** (defer BYOK), with Option A's consent architecture specified now so it is ready when it ships.
This is the one place the lead recommends *removing* scope. The unresolved items are legal, not engineering: the consumer-use clauses (TF-09, TF-13), the assumption that no provider prohibits BYOK in a third-party app, and unfetched key-restriction guidance (TF-52). The core product is offline-feasible at capability level (TF-46), so BYOK is not on the launch critical path — but deferral is a scoping decision only the owner can make (START_HERE §7).

**ADR-006 → Option A** (persisted snapshot + app-driven updates + per-class-boundary alarms), launch inclusion decided after G2.
Option B's 30-minute floor is structural, not patchable — a next-class widget that can be 30 minutes wrong fails the job it exists for. Accepted tradeoff: freshness rides on ADR-003's exact alarms, so a denied permission must degrade to a visibly stale widget with a "last updated" line, never a silently wrong one.

**ADR-007 → Option A** (keep Provider).
No evidence of pain exists; the baseline is green. Any migration proposal must first document reproduced pain. Settle the pack's design note separately: boot rescheduling, permission-state handling and widget snapshot writes must run at service/repository level, independent of the state library.

**ADR-008 → Option A** (layer-preserving module map + one shared event engine + a written allowed/forbidden-import rule).
Option B reorganizes the tree with no evidenced pain; Option C guarantees duplicate truth sources, which ARCHITECTURE.md prohibits. The written import rule is the cheap part that makes A's boundaries real. What recedes behind progressive disclosure stays a G2 decision.

**ADR-009 → Option A** (export-first + dual-read + idempotent marker migration).
The verified silent-corrupt-`[]`-then-overwrite path makes a rollback artifact necessary, not nice-to-have. Two separate owner calls inside it: deleting v1 keys after verification (AGENTS.md), and fixing `clearAllData()`'s omitted keys — which deletes *more* data and is therefore a product change.

**ADR-010 → Option B** (defer and pin on Flutter 3.50.3 + material.dart), plus a time-boxed spike before the next deliberate Flutter upgrade.
All 72 analyzer issues are info-level with zero errors and zero warnings; the migration is a whole-tree diff whose API/theme deltas are entirely UNVERIFIED in this pack. Deferring costs nothing today and the debt is priced. The spike is what converts the UNVERIFIED into a decision — without it, "migrate now" is a bet on unknown deltas.

**ADR-001 → SQLite direction (Options B/C), package choice deferred to a spike.**
The direction is clear from the pack's own evidence: no cross-entity transactions, whole-collection rewrites, a verified data-loss shape, and relational growth from dated exceptions, attendance-by-date, an alarm registry and import staging. Staying on JSON-in-SharedPreferences means hand-rolling transactions and migrations — which is Option C's exact failure mode. But **do not pick the package on this pack**: the sqflite page was never fully fetched (TF-51 is version-only) and drift's evidence is its own docs. Spike first: drift on the pinned toolchain, lockfile-drift impact, reinstall-after-uninstall behaviour, and real v1 data volumes from a device. If the spike fails, Option D (flags stay in preferences) is the fallback.

## 3. Suggested decision order

1. **Now, no dependencies:** ADR-007, ADR-010, ADR-005 (scoping), ADR-009.
2. **The spine:** ADR-001 direction → ADR-002 → ADR-003 tier → ADR-006 direction.
3. **Ratify:** ADR-004 as D-018's record.
4. **Spikes, in parallel with the validation study:** ADR-001 package, ADR-010 deltas, ADR-006 device behaviour.

## 4. What these recommendations do not do

They do not decide anything, do not start G3, and do not authorise a spike, a dependency, a migration or an issue. They are the lead's input so the owner can decide with the tradeoffs in one place. Several remain revisable if student validation contradicts their assumptions — most obviously ADR-006's launch inclusion and ADR-008's disclosure shape.
