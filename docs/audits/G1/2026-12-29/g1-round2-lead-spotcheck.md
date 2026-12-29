# G1 round 2 — lead verification spot-check (NOT an independent audit)

Date: 2026-12-29. Author: planning lead. **This file is not an independent audit and does not satisfy AUDIT_AND_ISSUES.md.** It exists because the assigned independent auditor (Agent G, separate session) terminated with an environment usage-limit error ("Usage limit reached for 5 hour", reset 2026-12-29 18:52:56) before writing any artifact. No `g1-round2-audit.md` exists. Per AGENTS.md, the delegation failure is recorded rather than papered over, and no independence is claimed.

## What the lead actually verified (webfetch, 2026-12-29)

| # | Claim under test | Source fetched | Result |
|---|---|---|---|
| LS2-01 | ML Kit Text Recognition v2 has no Bangla script support (Agent F, TF-OCR rows) | https://developers.google.com/ml-kit/vision/text-recognition/v2 | **REPRODUCED.** Page states recognition of "any Chinese, Devanagari, Japanese, Korean and Latin character set"; Bangla appears nowhere in the capability lists. |
| LS2-02 | AUST Controller of Examinations requires 70% attendance for midterm/final eligibility (Agent C, AU2-01) | https://www.aust.edu/administration/offices/office_of_the_controller_of_examinations | **REPRODUCED verbatim:** "All students are required 70% class attendance in each course to sit for the Semester Midterm and the Final Examination." Same page: marks 10/20/20/50, final duration 2:30 hours, improvement limit 8 (4-yr) / 10 (5-yr). |
| LS2-03 | AUST Dean's List of Honor threshold is CGPA 3.750 (Agent C, AU2-01; v1 app shows 3.50) | same page as LS2-02 | **REPRODUCED verbatim:** "The CGPA for enrollment in the Dean's List of Honor is 3.750 or above." v1's 3.50 chart line is not an official honor threshold. |
| LS2-04 | AUST Examination & Grading System page requires 60% attendance with condonation (Agent C, AU2-02) — i.e. the two official pages genuinely conflict | https://aust.edu/academics/examincation_and_grading_system | **REPRODUCED verbatim:** "The students of all bachelor degree programs are required to attend 60% of the classes held in each course of a semester… the authority of the University may condone the shortage". Same page: marks 30/70, final duration 3 hours, improvement limit 4 (4-yr) / 5 (5-yr). **The policy conflict is real, not an artifact of misreading.** |
| LS2-05 | ClassCue listing values (Agent A RE2- / Agent D RR2-): 4.7★, 71 reviews, 1K+ band, updated Nov 27 2026, ads + IAP | https://play.google.com/store/apps/details?id=dev.zaber.classcue | **REPRODUCED** (fetched by the lead before Agent A reported). Visible reviews dated Dec 26 / Nov 9 / Oct 9, 2026 also match the RR2 register. |
| LS2-06 | ClassCue advertises on-device scanning, no account, offline, and an AUST faculty list (Agent A) | https://classcue.zealtyro.com/ | **REPRODUCED.** Site lists 58 Bangladesh universities including AUST for ready-made faculty lists; claims "Photos never leave your phone", no account, offline, and "uses the phone's own alarm system". These are publisher claims, not tested behavior. |
| LS2-07 | ClassCue privacy policy discloses AdMob collection while Play data-safety says "No data collected" (Agent A flagged discrepancy) | **not fetched** | **NOT VERIFIED by the lead.** The lead directly observed the tension (Play listing shows "Contains ads" alongside data-safety "No data collected"), but the privacy-policy text itself was not read. Remains an open verification item. |

Verification coverage is deliberately small (7 items, 6 fetched). It confirms the round's three highest-stakes claims (Bangla-OCR gap, both AUST policy figures, competitor listing values) and does not constitute the systematic source re-verification Agent G was assigned to perform.

## Honest limitations of this file
- Author is the lead who also coordinated the research agents — not independent, and it must not be cited as audit acceptance.
- Sample-based: no verification of the remaining ~150 round-2 evidence rows.
- websearch was unavailable all session (HTTP 402); verification limited to direct-URL fetching.

## Disposition
Round 2 research artifacts are **committed and usable as provisional desk evidence**, but **not audit-accepted**. The next session must run the independent audit (Agent G brief is reproducible from this file plus PHASE2_PLAN.md) before any gate promotion or synthesis-dependent decision. G1 remains CONDITIONAL.
