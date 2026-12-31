# G1 round 2 — findings-resolution ledger (AUD2-01…AUD2-10)

Date: 2026-12-29. Author: planning lead. Source findings: [g1-round2-audit.md](g1-round2-audit.md) (Agent G, independent session). **The diff-scoped re-audit ([g1-round2-reaudit.md](g1-round2-reaudit.md)) has since run and accepted the corrections: 6 closed, 3 partially closed, 1 deliberately open.** The "Status" column below is updated accordingly.

| ID | Severity | Finding (short) | Disposition | Evidence of correction | Status |
|---|---|---|---|---|---|
| AUD2-01 | High | ClassCue publisher claims repeated as verified shipped behaviour ("ships", "verified execution", "iterating fast", "mechanism novelty is dead") | Rewritten as advertised/untested throughout; AUST adoption marked UNKNOWN; "iterating fast" replaced with the dated last-update fact; "v1 breadth" reframed as potential differentiator pending evidence | `phase2-synthesis.md` §2.1 (rewritten); `direct-market-r2.md` audit-correction note; `RISKS.md` R-016 reworded | Corrected — **closed by re-audit** |
| AUD2-02 | Medium | Review theme tally errors (Schedo attendance 9→7, MSL/Structured schedule-mgmt swap, MSL abandonment 1→0, paywall 5→4 apps, n=69 vs 68 coded, AI inference) | Correction section appended to the source artifact; derived synthesis sentence rewritten; cross-artifact duplicate count recorded | `review-mining-r2.md` §8 (new correction table, originals retained); `phase2-synthesis.md` §2.7 rewritten | Corrected — **closed by re-audit** |
| AUD2-03 | High | Six statements stronger than evidence (AustHub cause, AUST "version drift" as fact, zero-backend "confirmed", CR channel effectiveness, Duolingo transfer, Dean's List single-source, attendance/AI generalisations) | Each downgraded to inference with its caveat; Dean's List single-source caveat added; Duolingo monetisation + GM-01 non-transfer caveat added; offline-core restated as capability-documented/device-QA-untested | `phase2-synthesis.md` §2.2, §2.3, §2.5, §2.7, §2.8, §3 (OP-06 row), §4 (offline core) | Corrected — **closed by re-audit** |
| AUD2-04 | Medium | Internal contradictions (privacy item verified vs unverified vs still-open; "v1 breadth" vs OP-05 demotion) | Privacy status reconciled (textual discrepancy documented from both sources; cause unverified); policy text removed from the open-desk-items list; v1-breadth wording reconciled with OP-05 | `phase2-synthesis.md` §2.1, §5(d), §7 | Corrected — **closed by re-audit** |
| AUD2-05 | Medium | strategy-validation not reconciled with concurrent round-2 evidence (OP-07 route data, Notice backend, Bangla OCR, ClassCue) | Dated reconciliation addendum appended; round-1-grounded reasoning preserved rather than silently rewritten; verdicts unchanged except OP-07's stated reason | `strategy-validation-r2.md` round-2 reconciliation addendum | Corrected — **closed by re-audit** |
| AUD2-06 | Medium | g0-baseline test-suite description inaccurate; raw output not retained | Suite list corrected from the actual `test/` inventory; speculative parenthetical removed; raw-output gap stated explicitly | `g0-baseline.md` flutter-test section | Partially corrected — **partially closed by re-audit** (raw output still not retained; requires re-run on pinned toolchain) |
| AUD2-07 | Low | Citation imprecisions in strategy-validation (RE-D11, GR-05, BD-06/07, RE-DR04, OP-05 hypothesis) | Recorded as reading notes in the same addendum | `strategy-validation-r2.md` addendum, final bullet | Corrected — **closed by re-audit** |
| AUD2-08 | Low | Over-strong shorthand in direct-market synthesis; snapshot-date/render variance | Reading rule appended; snapshot-roll note added; same note propagated to synthesis §7 | `direct-market-r2.md` audit-correction note; `phase2-synthesis.md` §7 | Corrected — **closed by re-audit** |
| AUD2-09 | Low | Cross-artifact duplicate reviews not flagged (RE2-DR01–03 = RR2-01–03) | Combined unique count (99, not 102) recorded in both the review artifact and the synthesis | `review-mining-r2.md` §8; `phase2-synthesis.md` §2.7 | Corrected — **closed by re-audit** |
| AUD2-10 | Low | Residual desk gaps (image-only calendar, unopened department routine PDFs, Notice 500, AustHub Wayback, outstanding official docs) | Not fixed this session; carried forward as named open desk items with closing sources | `phase2-synthesis.md` §7; `STATUS.md` immediate next work | **Partially closed after re-audit** — lead desk pass characterised the ARCH/calendar/CSE/exam/bus PDFs and the AustHub domain history (AU2-22…26 + direct-market addendum); residual queue remains (EEE/TE/MPE formats behind JS gates, notice.fit 500, outstanding official docs, owner-supplied samples). Lead-collected, not independently re-verified. |

## Inherent limits (not findings; unchanged by any correction)
Zero recruited student participants (owner-deferred); no hands-on competitor installs or behaviour tests; no device benchmarks for alarms/OCR/widgets on Bangladeshi hardware; no paid longitudinal tracker data; no signed-in Play all-reviews access; no IUMS/institutional login; no human independent reviewer (the auditor is a separate AI context). Per AUDIT_AND_ISSUES.md these cap G1 below Excellent regardless of document quality. **G1 remains CONDITIONAL.**


## Re-audit new findings (NEW-01…03), all fixed in the same revision

| ID | Severity | Finding | Disposition | Status |
|---|---|---|---|---|
| NEW-01 | Medium | `DECISIONS.md` D-012 still read "already shipped by ClassCue / verified execution"; D-013 stale ("audit-accepted until an independent audit exists") | D-012 reworded to "advertises… behaviour untested, AUST adoption UNKNOWN"; D-013 rewritten to record that the audit and re-audit exist while the evidence stays provisional | Fixed |
| NEW-02 | Medium | `STATUS.md` banner still said "NOT AUDIT-ACCEPTED (independent auditor terminated…)" contradicting the audited G1 row; earlier CHANGELOG entry unannotated | Banner rewritten to state audited + re-audit-accepted while G1 remains CONDITIONAL; both superseded CHANGELOG entries annotated | Fixed |
| NEW-03 | Low | Synthesis slips: §1 "69 coded" vs §2.7 "69 sampled / 68 coded"; §5(i) "not reconciled" vs addendum added; Schedo "mostly undated"; §4 conflated `USE_EXACT_ALARM` eligibility with full-screen-intent consent (TF-22) | All four corrected; the alarms bullet now separates the two policy mechanisms per TF-22 | Fixed |

## Closure summary after re-audit
CLOSED 6 (AUD2-03, 04, 05, 07, 08, 09) · PARTIALLY CLOSED 3 (AUD2-01, 02, 06) · NOT CLOSED 1 (AUD2-10, deliberate open desk queue) · NEW findings 3, all fixed. **No gate promoted; G1 remains CONDITIONAL.**

## Scoped audit of lead-collected evidence (2026-12-29)

Auditor: same independent session. Verdict: **usable as provisional desk evidence — minor corrections required**. 23 checks: 16 REPRODUCED, 7 PARTIAL, 0 NOT REPRODUCED (local PDFs matched the cited Drive IDs by MD5; IUMS stamps and terms matched; ARCH Drive file confirmed to be a 2013 prospectus; Wayback, TF-49, TF-50, TF-51 reproduced with notes).

| ID | Severity | Finding | Disposition | Status |
|---|---|---|---|---|
| C-2 | Medium | AU2-33 described EEE PG as "likely a notice, not a full grid" — it is a one-room (4A03) Fall 2025 class-schedule grid | Row rewritten with the observed grid structure | Fixed |
| C-4 | Medium | Synthesis said ARCH's page "serves a 2013 prospectus … no usable current routine at all", omitting the page's second link (Feb 2025 image-only PDF, content unverified) | Both links recorded in AU2-32 and synthesis §7; the image PDF's content stays UNKNOWN | Fixed |
| C-7 | Medium | Bangla-risk narrowing overgeneralised from published department PDFs to "the realistic import corpus" / "text extraction, not OCR" | Scoped to published department PDFs; "narrows but does not close R-015" restored; photos/screenshots and Bangla notices marked untested | Fixed |
| C-1 | Low | Text figures labelled "characters" were `wc -c` bytes | Count note added (byte/char difference <0.2%); labels corrected | Fixed |
| C-3 | Low | MPE-linked PDF is headed **Civil Engineering** Spring 2022 — a wrong-department document on a department routine page | Recorded in AU2-31 and promoted into the import requirement (validate programme heading, not just term) | Fixed |
| C-5 | Low | TF-50 truncated clause continuation (metrics to Google, user-notice responsibility) already covered by TF-04 | Cross-reference added | Fixed |
| C-6 | Low | TF-49 omitted the 4 GB / 30 GB / 34 GB cumulative tiers and the legacy 100 MB APK cap | Added | Fixed |
| C-8 | Low | Stale "re-audit pending" wording in synthesis/STATUS; no inline pointer at direct-market RE2-D01 | G1 rows and synthesis updated; inline pointer added to the RE2-D01 row | Fixed |

Unchanged: TF-52 (Apple/provider key docs) remains honestly UNVERIFIED; the visual Bangla content of the bus PDF and the image-only PDFs was not OCR-read.

## Extension-artifacts audit (2026-12-29)

Auditor: same independent session. Verdicts: all four artifacts **USABLE AFTER CORRECTIONS**; citation checks 17 reproduced / 9 partial / 1 not reproduced; 0 Critical, 0 High, 5 Medium, 4 Low (EXT-01…EXT-09). All dispositions below are lead-applied and recorded; no second re-audit round was run for these wording-level corrections (they are citation/status fixes, not evidence changes) — flagged as residual risk.

| ID | Severity | Finding | Disposition | Status |
|---|---|---|---|---|
| EXT-01 | Medium | OD-07 called the drafted protocol "owner-approved" with 8–12 participants | Reworded: proposed-not-approved (D-008); participant target flagged for owner confirmation (6–10 vs 8–12 vs 6–8 usability), sources read in follow-up | Fixed |
| EXT-02 | Medium | W1 had not read bangladesh-students.md / review-mining-r2.md / audit files | Lead follow-up pass executed: OD-04 gains the RR2-01/06/07 review evidence; OD-05 gains a checked-against note; OD-07 rewritten from the actual protocol texts | Fixed |
| EXT-03 | Low | Quote attribution, "~3 months on the store", "collecting" vs "may collect", advocacy-heavy option-3 phrasing (OD-02/03/04) | All corrected to sourced/neutral wording | Fixed |
| EXT-04 | Medium | ADR-005 option D stated "core scope is fully offline" as fact | Reworded to capability-documented / device-QA-untested per TF-46 | Fixed |
| EXT-05 | Low | Citation precision in W4 (g0-preflight line numbers, START_HERE §N, TF-27/29 attribution, sqflite maturity, "highest-value surface") | All corrected: code-line attribution, unnumbered references replaced, TF citations restored, unsourced claims labelled analyst hypothesis/observation | Fixed |
| EXT-06 | Medium | W2 A-7/§4.4 pre-empted pending OD-02/03/05 decisions | Rewritten as explicitly conditional on the owner decisions | Fixed |
| EXT-07 | Low | W2 cited nonexistent phase2-synthesis §8/§6.4/§6.1/§6.3; page span 24–35 excluded CE's 23 | Citations repointed (student-validation-protocol.md; §6 items); span corrected to 23–35 with continuation-page note | Fixed |
| EXT-08 | Medium | W3 §6/§10 stale "no brief exists"; task duplication vs W2 T4/T5; participant-count conflicts; mascot/bus task placement | §6/§10 rewritten with inline pointers; W2 T1–T5 named as governing task wording; 6–8 (usability) vs 6–10 (interview) vs 8–12 (draft) disambiguated with owner-sign-off flag; mascot moved to the G2 mascot track, bus stays interview-optional | Fixed |
| EXT-09 | Low | Stale "awaits re-audit" wording in synthesis header and STATUS first-action | Both updated to reflect the completed audit chain | Fixed |

Residual risk: these corrections were applied by the lead and not re-audited (wording-level fixes; the auditor's sample verified the underlying facts). G1 remains CONDITIONAL; no gate promoted.

## G2 concepts audit (2027-01-01)

Auditor: same independent session. Verdicts: all four artifacts **USABLE AFTER CORRECTIONS** as provisional concept specifications (not design acceptance). 9 findings: 0 Critical / 0 High / 2 Medium / 7 Low (G2A-01…G2A-09). Citation checks: 22 sampled — 16 reproduced / 2 partial / 4 not reproduced. All corrections applied by the lead; not re-audited (wording/citation precision only, underlying facts verified by the auditor's sample) — residual risk recorded.

| ID | Severity | Finding | Disposition | Status |
|---|---|---|---|---|
| G2A-01 | Medium | All three concepts attributed a "six-state model incl. Late" to D-018/D-009, which do not enumerate states; OP-03 has five; "Late" is a concept proposal | Reworded in D1/D2/D3: D-018 locks "state model with self-entered target"; six states (incl. Late) marked concept-proposed, pending validation | Fixed |
| G2A-02 | Medium | D3 and DECISIONS D-018 cited RR2-12 (a VarsityKotha generic positive review) for the manual-entry switching barrier | Corrected to AR-03/RR-12 in D3 and D-018 (decision substance unchanged) | Fixed |
| G2A-03 | Low | RR2-32 inherited as a portability request (it is widget/single-day-cancellation) | Corrected in D2; dated erratum appended to review-mining-r2.md §8 | Fixed |
| G2A-04 | Low | "TF-12 §12.3" (OpenAI terms) where technical-feasibility §12 item 3 was meant | Corrected in D2 and D3 | Fixed |
| G2A-05 | Low | RR2-07 called ClassCue's "advertised premium" — it is an undated review anecdote | Reworded to review-anecdote precision | Fixed |
| G2A-06 | Low | Stale-document override diverges across concepts (D1 blocks / D2 marker / D3 acknowledged choice) and was unlabelled | Labelled as design hypotheses in D2/D3; divergence recorded in the G2 synthesis comparison matrix | Fixed |
| G2A-07 | Low | D3's manual path saved a class without term-validity handling | Term-validity handling added (user-declared term or explicit "no term set"), covering E10/T4/T5 | Fixed |
| G2A-08 | Low | Mascot: Habitica "XP/death" vs the cited AM-05 row (XP/negative points); AR-01 inference unlabelled; trademark screening gap | Reworded to evidence-backed mechanics; AR-01 labelled as inference; deferral risk stated (nothing externally exposed yet; screening must precede first exposure) | Fixed |
| G2A-09 | Low | "one page per section" stated exactly despite continuation pages; sample qualifier missing on attendance praise | Corrected to "section-keyed pages (a section may span continuation pages)"; sample qualifier added | Fixed |

Gate impact: none — G2 remains open pending the authorized study (D-014) and owner sign-off; no design accepted, no code, no issues.
