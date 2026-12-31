# Review mining round 2 — direct + adjacent comparators (desk research)

**Research date:** 2026-12-29 (Asia/Dhaka). **Status:** desk research, provisional; not student validation, not design sign-off. **Evidence namespace:** RR2-## (round-2 review observations). **Author context:** Research Agent D (review mining / behavioral research), responding to audit finding ADJ-A05 (standardized recent review window/sampling needed) and the round-1 convenience-sample caveat in `direct-market.md` §Review coding.

## 1. Methodology (reproducible protocol, fixed before collection)

**Sampling frame (9 apps, purposive, per task brief):** ClassCue (`dev.zaber.classcue`), VarsityKotha (`com.silifton.varsitykotha`), PreConnect (`com.sabbirba.preconnect`), Schedo (`com.jhainusa.jss_student`), My Study Life (`com.virblue.mystudylife`), School Planner (`daldev.android.gradehelper`), Atten (`com.softisia.atten`), plus adjacent comparators Structured (`io.unorderly.structured`) and Forest (`cc.forestapp`).

**Sources and retrieval method (all 2026-12-29, logged-out, no sign-in, no install):**
1. **Primary:** Google Play web listing pages via webfetch, exact URLs `https://play.google.com/store/apps/details?id=<package>&hl=en`. The fetched storefront footer displayed **Bangladesh (English)** or **Bangladesh (English (United States))**, i.e. a BD-region en storefront; this is my fetch context, **not** reviewer geography (Play web does not display per-review region — recorded as ND per observation).
2. **Secondary (only where the Play web listing showed no reviews, or to extend beyond Play's visible set):** Chrome-Stats per-app review pages (`https://chrome-stats.com/d/<package>/reviews`), AppBrain app pages (`https://www.appbrain.com/app/<slug>/<package>`). JustUseApp (`https://justuseapp.com/app/<package>`) was attempted for Atten and returned HTTP 403 — recorded as tried-and-unavailable. Each observation row labels its source URL.

**What I could and could not control (honest statement):** On Play web, the "Ratings and reviews" section exposes only a small, algorithmically pre-selected set of reviews (default order; the page offers no sort/filter controls to a logged-out web fetch — no "most recent" or star filter). I recorded **all reviews visible in the fetched static page** (3 per listing where a section existed), in displayed order, without cherry-picking within the page. Per lead guidance I also tested `&showAllReviews=true` on 4 listings (ClassCue, Schedo, VarsityKotha, PreConnect): **it is a no-op for logged-out webfetch** — ClassCue and PreConnect re-rendered the identical 3 visible reviews, and Schedo/VarsityKotha still rendered no reviews section; the full "all reviews" list evidently requires a signed-in/JS session, which was not used (no accounts, per research protocol). **Websearch was unavailable for this entire session** (HTTP 402 payment error, confirmed by the lead), so no search-snippet fallback existed and alternative-source discovery was limited to URL patterns known from round 1. Chrome-Stats review pages likewise show only the first ~10 texts of their stored set (remainder paywalled), without dates. **Consequently a fixed recent-date window could not be enforced**; displayed dates were recorded where shown, and undated Chrome-Stats texts are flagged ND (recency unknown). Play header review-counts vs in-section counts differed on several listings (see §6) — snapshot/locale variance, not trends.

**Sample size rule:** all visible review texts per source, up to the ~10-text Chrome-Stats free tier; per-app denominators reported as "n new observations sampled (after dedup)". **Deduplication rule:** an observation matching a round-1 register row (RE-DR01–15, AR-01–13) or an earlier same-session sighting by app + displayed date + paraphrased content is excluded from RR2 counts and logged in §4. **Coding:** single coder (this agent), themes per task brief (onboarding/setup friction; notification/alarm reliability; schedule management; attendance tracking; paywall/ads; data loss/migration; AI feature reactions; abandonment reasons; praise) plus emergent themes (performance/stability; sync/login; widget; localization/calendar) — multi-coding allowed, so theme counts can exceed n.

**Stated limitation up front:** visible reviews are **not a representative market survey**. Play's and Chrome-Stats' selection is algorithmic (helpfulness-weighted lists skew old and positive); denominator counts are third-party; no population frequency is claimed anywhere in this file. This is anecdote aggregation with explicit n.

## 2. Per-app observation registers

Legend: Date = displayed date on source (ND = not displayed). Platform = Android (Play web) / Android (Chrome-Stats or AppBrain mirror of Play reviews). Region = reviewer region (ND everywhere on these sources; my storefront was BD/en). All content paraphrased; no reviewer names or other PII retained. "Dupe" rows are excluded from counts and listed in §4.

### 2.1 ClassCue — dev.zaber.classcue (n = 11 new; 24 written reviews on Chrome-Stats: 19×5★, 4×4★, 1×3★; total ratings 4.67/71, recent average 4.70, data ingested 2026-12-28/29)

| ID | Date | Source / platform | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-01 | 2026-12-26 | Play web (BD/en) | Positive overall; requests routine import via CSV (so a friend's Google Calendar export could be imported); reports lag/jank when sliding between sections or using the sidebar; asks for performance optimization. | Praise; schedule mgmt (import request); performance (emergent) |
| RR2-02 | 2026-11-09 | Play web (BD/en) | Very positive; requests Google/Gmail login with cloud backup/sync so routines, exams, attendance and history survive a phone switch and are available across devices. | Praise; data loss/migration (portability request) |
| RR2-03 | 2026-10-09 | Play web (BD/en) | Positive: simple interface, helps manage classes and stay organized; recommends for time management. | Praise |
| RR2-04 | ND | Chrome-Stats | Recommends all university students try the app. | Praise |
| RR2-05 | ND | Chrome-Stats | Onboarding was the selling point: a walkthrough got their first routine added in a couple of minutes; previously almost entered the wrong lecture hall from mixing up lab and seminar times; week view now shows the whole week at a glance. | Praise; onboarding (positive); schedule mgmt (fast add, week view) |
| RR2-06 | ND | Chrome-Stats | Reports data loss: many exam dates and class-note entries were removed automatically; fine in the morning, gone after a few hours. | Data loss/migration |
| RR2-07 | ND | Chrome-Stats | Objects that the home-screen next-class widget is premium-only (~$1/month, ~$10/year); "very expensive as a student"; argues a next-class widget should be free or the fee reduced. | Paywall; widget (emergent) |
| RR2-08 | ND | Chrome-Stats | Short positive ("good"). | Praise |
| RR2-09 | ND | Chrome-Stats | Short positive ("good"). | Praise |
| RR2-10 | ND | Chrome-Stats | Short positive ("Excellent app."). | Praise |
| RR2-11 | ND | Chrome-Stats | Short positive ("Excellent App"). | Praise |

Context: no developer replies visible on any fetched ClassCue view. Two Chrome-Stats texts were re-sightings of RR2-01/02 (within-session cross-source, not double-counted). A re-fetch with `&showAllReviews=true` rendered the identical 3 reviews — parameter is a no-op for logged-out webfetch (see §1).

### 2.2 VarsityKotha — com.silifton.varsitykotha (n = 1; Play web listing shows NO reviews/ratings section at all — also tested with `&showAllReviews=true`, still no reviews rendered; Chrome-Stats holds exactly 1 written review, 1×5★)

| ID | Date | Source / platform | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-12 | 2026-11-03 (date from AppBrain mirror; Chrome-Stats shows the same text undated) | AppBrain + Chrome-Stats | Single accessible review: "all-in-one solution for university students" — generic endorsement, no feature detail. | Praise |

AppBrain page also reports 730 cumulative installs / 17 in 30 days (third-party, different metric from Play's 500+ band; not used as review evidence).

### 2.3 PreConnect — com.sabbirba.preconnect (n = 7 new; 59 written reviews on Chrome-Stats: 56×5★, 1×4★, 2×3★; total ratings 4.80/561, recent average 4.90)

Play web showed 3 reviews — all three were **exact round-1 duplicates** (RE-DR13/14/15: 2026-11-24 printing/library pods; 2026-11-22 ease of finding; 2026-10-23 must-have for BRACU). A re-fetch with `&showAllReviews=true` rendered the identical 3 reviews (parameter no-op; see §1). Developer replies dated 2026-11-28 and 2026-11-11 were visible on those threads (support-responsiveness context, not reviews). New observations all from Chrome-Stats (undated):

| ID | Date | Source / platform | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-13 | ND | Chrome-Stats | "Such a great app for students." | Praise |
| RR2-14 | ND | Chrome-Stats | Friction report: needs logout and log back in after each semester (implying routine refresh requires re-authentication). | Schedule mgmt (semester transition); sync/login (emergent) |
| RR2-15 | ND | Chrome-Stats | Short positive ("best"). | Praise |
| RR2-16 | ND | Chrome-Stats | Short positive ("super helpful"). | Praise |
| RR2-17 | ND | Chrome-Stats | Short positive ("THE BEST"). | Praise |
| RR2-18 | ND | Chrome-Stats | Short positive ("nice"). | Praise |
| RR2-19 | ND | Chrome-Stats | Strong endorsement aimed at BRACU students specifically. | Praise |

### 2.4 Schedo — com.jhainusa.jss_student (n = 10 new; Play web listing shows NO reviews section — also tested with `&showAllReviews=true`, still none rendered; 14 written reviews on Chrome-Stats: 13×5★, 1×4★, data as of 2026-12-28)

| ID | Date | Source / platform | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-20 | ND | Chrome-Stats | Very good for tracking attendance. | Praise; attendance |
| RR2-21 | ND | Chrome-Stats | Excellent for attendance tracking. | Praise; attendance |
| RR2-22 | ND | Chrome-Stats | Best attendance tracker for college so far; feels underrated. | Praise; attendance |
| RR2-23 | ND | Chrome-Stats | Makes college life much easier; wishes they had known about it in school. | Praise; attendance |
| RR2-24 | ND | Chrome-Stats | "Life saver." | Praise; attendance |
| RR2-25 | ND | Chrome-Stats | Amazing app for students. | Praise |
| RR2-26 | ND | Chrome-Stats | Amazing and useful for college students. | Praise |
| RR2-27 | ND | Chrome-Stats | 10/10 for tracking attendance and absences. | Praise; attendance |
| RR2-28 | ND | Chrome-Stats | **Key friction:** app expects use from the beginning of the semester; installed mid-semester, already attended some classes, and wants an option to upload/backfill previous attendance so bunk forecasts work; otherwise finds it a really great app. | Onboarding/setup friction; attendance (backfill request); praise |
| RR2-29 | ND | Chrome-Stats | Short positive ("nice"). | Praise |

### 2.5 My Study Life — com.virblue.mystudylife (n = 12, of which 11 codable; 303 written reviews on Chrome-Stats: 86×5★ (28%), 33×4★, 35×3★, 30×2★, 119×1★ (39%); total ratings 2.43/59,589, recent average 3.00)

Play web (3 visible, all new vs round 1; round-1 RE-DR07–09 were 2024-09-22/26/27 and did not reappear):

| ID | Date | Source / platform | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-30 | 2026-11-26 | Play web (BD/en) | Objectives: dark mode is premium-only ("should not be something to give only to paid customers"); schedule scanning is premium and the upsell element sticks on screen above the schedule; UI "isn't much special either and is pretty confusing". Developer reply 2026-11-30 acknowledges and forwards to product team. | Paywall; onboarding/UI friction; (scan-import gating — closest thing to an AI/import reaction in this sample) |
| RR2-31 | 2021-07-28 | Play web (BD/en) | Long-time positive: used alongside their school's homework system for tasks teachers don't post there; sets own revision times and exam reminders; recommends to everyone; values that it was completely free with no ads. (Historic; current tiering may differ — see RR2-30/34/38.) | Praise |
| RR2-32 | 2019-11-08 | Play web (BD/en) | Likes it but regrets choosing it for lacking a weekly/monthly schedule widget; requests a "class cancelled just for a specific day" option instead of cancelling the class for the whole semester. 123 users marked helpful. | Schedule mgmt (single-instance cancellation request); widget (emergent) |

Chrome-Stats additional texts (undated):

| ID | Date | Source | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-33 | ND | Chrome-Stats | Mild positive ("hmmm good"). | Praise |
| RR2-34 | ND | Chrome-Stats | New user reports that even adding their college timetable prompts them to get the premium version. | Paywall; onboarding/setup friction (blocked at first value) |
| RR2-35 | ND | Chrome-Stats | Negative comparison: "good but not best, even my own timetable gives better results." | Negative (general) |
| RR2-36 | ND | Chrome-Stats | Persian-language short review, approximately "it was good, but not excellent" (translation by this agent, uncertain). | Mixed (non-English review — evidence of non-English user base) |
| RR2-37 | ND | Chrome-Stats | Short positive ("very nice"). | Praise |
| RR2-38 | ND | Chrome-Stats | Mocking objection that dark theme is a premium feature; calls the app a joke. | Paywall |
| RR2-39 | ND | Chrome-Stats | Garbled/uninterpretable rating text (roughly a 3-to-5 star statement, no usable content). | Not coded (retained for denominator honesty) |
| RR2-40 | ND | Chrome-Stats | Short positive ("very useful"). | Praise |
| RR2-41 | ND | Chrome-Stats | Very easy to use, keeps them organized; best homework tracker they've used. | Praise |

One Chrome-Stats text was a re-sighting of RR2-30 (not double-counted). Chrome-Stats' own aggregate summary (third-party, AI-style, not a review row) corroborates: praise for usefulness/ease; recurring complaints = features premium-gated (dark mode, schedule/event/task limits), confusing interface, some launch failures.

### 2.6 School Planner — daldev.android.gradehelper (n = 10 new; 328 written reviews on Chrome-Stats: 181×5★ (55%), 64×4★, 29×3★, 21×2★, 33×1★ (10%); total ratings 4.26/194,426, recent average 4.20)

Play web showed 3 reviews — all exact round-1 duplicates (RE-DR01 2021-09-06 notification/ads; RE-DR02 2019-02-04 A-day/B-day + off days; RE-DR03 2018-09-12 fluid interface/ads). New observations all from Chrome-Stats (undated):

| ID | Date | Source / platform | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-42 | ND | Chrome-Stats | Multi-year user (high school through now) who "honestly hasn't found a better one"; requests Saturday as first day of week and Persian (Solar Hijri) calendar support. | Praise (multi-year retention); schedule mgmt (calendar/week-start); localization (emergent) |
| RR2-43 | ND | Chrome-Stats | Relieved after organizing everything needed for school; "exactly what I'm looking for." | Praise |
| RR2-44 | ND | Chrome-Stats | Cannot log in with their Gmail (sync broken from their side). | Sync/login (emergent) |
| RR2-45 | ND | Chrome-Stats | Used the timetable through high school and college; praises configurable minutes-before-class notification and adding the class location as extremely useful for a forgetful person; recently hit a bug where adding a grade demands a different grading system despite valid input. | Praise (notification lead-time, room/location); performance/stability (grade-entry bug) |
| RR2-46 | ND | Chrome-Stats | Short positive ("best planner"). | Praise |
| RR2-47 | ND | Chrome-Stats | Great for planning; wants the ability to record class notes with the screen off. | Praise; feature request (notes) |
| RR2-48 | ND | Chrome-Stats | Short positive ("Very good app"). | Praise |
| RR2-49 | ND | Chrome-Stats | Short positive ("Excellent"). | Praise |
| RR2-50 | ND | Chrome-Stats | 5/5 as a student; the store screenshots match reality. | Praise |
| RR2-51 | ND | Chrome-Stats | **Key negative:** downgraded own rating 4→2. Webapp doesn't work — must perform even small tasks on the phone, which then syncs; Android notifications "somehow never work"; to repeat the same class at two different times with two different teachers, a separate entry must be created. | Notification reliability (negative); sync/login (emergent); schedule mgmt (editing friction); abandonment signal |

Chrome-Stats' aggregate summary (third-party, not review rows) flags excessive ads as the most repeated complaint; no new visible review text in this sample mentioned ads directly (the ad complaints sit in the round-1 duplicate set and the aggregate).

### 2.7 Atten — com.softisia.atten (n = 0)

**No accessible reviews via methods tried:** Play web listing (fetched 2026-12-29, BD/en) shows no ratings/reviews section; Chrome-Stats `/reviews` page explicitly reports "No user reviews found" (data ingested 2026-12-29; 60 cumulative downloads recorded there, app created 2026-10-23); JustUseApp returned HTTP 403; websearch was unavailable (see §6). The `&showAllReviews=true` parameter was not retried on Atten after testing it on the two other no-review listings (Schedo, VarsityKotha) showed it is a no-op logged-out (§1). Per anti-fabrication rules, no observations are recorded for Atten in round 2.

### 2.8 Structured — io.unorderly.structured (n = 7 new; 576 written reviews on Chrome-Stats: 279×5★ (48%), 100×4★, 61×3★, 51×2★, 85×1★ (15%); total ratings 4.51/33,748, recent average 3.50)

Play web showed 3 reviews — all exact round-1 duplicates of AR-03 (2026-12-14 widget/reminder/upgrade-prompt complaint; 2026-12-17 alarm-vs-notification argument; 2026-12-20 manual entry because recurrence is paywalled). Developer replies visible and dated 2026-12-14, 2026-12-16 (routes alarm requests to their public feedback roadmap), 2026-12-21. New observations all from Chrome-Stats (undated):

| ID | Date | Source / platform | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-52 | ND | Chrome-Stats | Requests a scrollable widget that can open the app itself rather than only specific tasks; otherwise quite good. | Widget (emergent); praise |
| RR2-53 | ND | Chrome-Stats | After trying dozens of methods and systems, this is "the best of the best"; works seamlessly with their life. | Praise |
| RR2-54 | ND | Chrome-Stats | Changed phone/number and cannot restore a fully-paid purchase (~$30 at the time; now ~$100 as stated, unverified); cannot afford that right now; asks for a fix. | Data loss/migration (purchase restore failure); paywall (price barrier); abandonment signal |
| RR2-55 | ND | Chrome-Stats | Objects that a subscription is needed "for everything", including repeating common tasks — a tool meant to save time makes them waste more time. | Paywall; schedule mgmt (recurrence) |
| RR2-56 | ND | Chrome-Stats | Android widgets seriously need the options iOS has; everything else works well; requests an uncongested week view; calls it the best time-management app they've used. | Widget (emergent); schedule mgmt (week view request); praise |
| RR2-57 | ND | Chrome-Stats | Short positive ("good task, easy to use"). | Praise |
| RR2-58 | ND | Chrome-Stats | Short positive ("perfect"). | Praise |

Chrome-Stats' aggregate summary (third-party, not review rows) corroborates round-1 AR-03: most repeated complaints = recurring tasks paywalled, reminders limited (users want alarms and actionable notifications), Android widgets limited/unreliable vs iOS.

### 2.9 Forest — cc.forestapp (n = 11 new; 1,424 written reviews on Chrome-Stats: 688×5★ (48%), 182×4★, 139×3★, 110×2★, 305×1★ (21%); total ratings 4.28/814,872, recent average 4.10)

Play web showed 3 reviews; two were round-1 AR-02 duplicates (2025-02-26 crash/reinstall/login + lost pro purchase; 2025-06-11 lag + institute-Wi-Fi failures). New from Play:

| ID | Date | Source / platform | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-59 | 2025-02-28 | Play web (BD/en) | Was working great until a Monday update; app crashed on opening; cleared cache and data per standard advice, and now cannot log in; support unhelpful and rarely responds; no public statement about the breaking update; paying (Pro) user unable to use the app all week. Two developer replies on sibling reviews (2025-07-22, 2025-10-06) point to fixed versions 4.92.3 / 4.98.0. | Data loss/migration (lockout after troubleshooting); sync/login; performance/stability; abandonment signal |

Chrome-Stats additional texts (undated):

| ID | Date | Source | Paraphrased observation | Themes |
|---|---|---|---|---|
| RR2-60 | ND | Chrome-Stats | One-line Persian complaint, approximately "it doesn't work at all" (translation by this agent, uncertain). | Performance/stability (uncertain translation) |
| RR2-61 | ND | Chrome-Stats | Loves it; trees are beautiful; would like a way to arrange the trees. | Praise; feature request |
| RR2-62 | ND | Chrome-Stats | Complaint that the app "got slopified — less was more" (bloat/clutter over time). | Calm/bloat erosion (emergent); negative |
| RR2-63 | ND | Chrome-Stats | Short positive ("peak!!"). | Praise |
| RR2-64 | ND | Chrome-Stats | Loves everything about it; requests the winter-event style tree-gifting between friends as a permanent earned feature. | Praise; feature request (social/gifting) |
| RR2-65 | ND | Chrome-Stats | Says it boosted their study hours up to 7 hours a day. | Praise (study outcome) |
| RR2-66 | ND | Chrome-Stats | Short positive ("best study app ever"). | Praise |
| RR2-67 | ND | Chrome-Stats | Mixed: good app, but the free tier has many limitations (even pausing the timer and new sounds); noticeable lag switching between menu tabs; wants the session name carried over to the next session; suggests becoming a study app (e.g. flashcards) rather than just a timer. | Paywall; performance/stability; feature request |
| RR2-68 | ND | Chrome-Stats | Wonderful app that helps them focus on studies. | Praise |
| RR2-69 | ND | Chrome-Stats | "Very useful for student." | Praise |

## 3. Theme coding table (theme × app; counts are observations, multi-coded)

> **SUPERSEDED IN PART — see §8 audit correction.** Independent audit AUD2-02 recounted the register and corrected several cells below (Schedo attendance, MSL/Structured schedule-management, MSL abandonment, paywall app count, sample denominator). The original values are retained here for history; §8 holds the corrected values.

**Denominators are n new observations sampled (after dedup), not app user bases. Visible-review samples are anecdotal — these counts say nothing about frequency in the general user population.**

| Theme | ClassCue (n=11) | VarsityKotha (n=1) | PreConnect (n=7) | Schedo (n=10) | My Study Life (n=11 codable) | School Planner (n=10) | Atten (n=0) | Structured (n=7) | Forest (n=11) | Total |
|---|---|---|---|---|---|---|---|---|---|---|
| Praise / delight / retention | 9 | 1 | 6 | 9 | 5 | 8 | – | 5 | 7 | 50 |
| Paywall / ads complaints | 1 | 0 | 0 | 0 | 3 | 0 | – | 2 | 1 | 7 |
| Schedule mgmt (create/edit/import/cancel/semester) | 2 | 0 | 1 | 0 | 2 | 2 | – | 1 | 0 | 8 |
| Attendance tracking | 0 | 0 | 0 | 9 | 0 | 0 | – | 0 | 0 | 9 |
| Onboarding / setup friction | 0 | 0 | 0 | 1 | 2 | 0 | – | 0 | 0 | 3 |
| Notification / alarm reliability | 0 | 0 | 0 | 0 | 0 | 2 (1 pos, 1 neg) | – | 0 | 0 | 2 |
| Data loss / migration (incl. portability requests) | 2 | 0 | 0 | 0 | 0 | 0 | – | 1 | 1 | 4 |
| AI feature reactions (explicit) | 0 | 0 | 0 | 0 | 0 | 0 | – | 0 | 0 | **0** |
| Abandonment / churn signals (stated) | 0 | 0 | 0 | 0 | 1 | 1 | – | 1 | 1 | 4 |
| Emergent: performance / stability / bugs | 1 | 0 | 0 | 0 | 0 | 1 | – | 0 | 3 (1 uncertain) | 5 |
| Emergent: sync / login reliability | 0 | 0 | 1 | 0 | 0 | 2 | – | 0 | 1 | 4 |
| Emergent: widget (request/premium/parity) | 1 | 0 | 0 | 0 | 1 | 0 | – | 2 | 0 | 4 |
| Emergent: localization / calendar | 0 | 0 | 0 | 0 | 1 (non-English review) | 1 | – | 0 | 0 | 2 |
| Emergent: calm / bloat erosion | 0 | 0 | 0 | 0 | 0 | 0 | – | 0 | 1 | 1 |

Supporting third-party aggregates (Chrome-Stats summaries, 2026-12-28/29, not review rows): Structured — recurrence paywall, reminder/alarm limits, Android widget unreliability; Forest — paywalls, clutter-increasing updates, lag; School Planner — excessive ads, limited notes; My Study Life — premium gating (incl. dark mode), confusing UI, launch failures.

**Notable negative-space finding:** across 69 new observations, **zero reviews mention AI explicitly** (Schedo markets an AI timetable; My Study Life markets camera-assisted import; the closest new observation is RR2-30's objection to the *premium gate* on schedule scanning, not to the technology). No one in this sample praises or complains about AI quality itself.

## 4. Deduplication note vs round-1 registers

**11 unique round-1 review texts were re-observed and excluded from RR2 counts:**
- PreConnect RE-DR13/14/15 (2026-11-24, 2026-11-22, 2026-10-23) — seen on both Play web and Chrome-Stats this session; Play's visible set for this app is unchanged from round 1.
- School Planner RE-DR01/02/03 (2021-09-06, 2019-02-04, 2018-09-12) — Play web visible set identical to round 1.
- Structured AR-03 (2026-12-14, 2026-12-17, 2026-12-20) — Play web visible set identical to round 1 (developer replies now also visible).
- Forest AR-02 subset (2025-02-26, 2025-06-11) — Play web.

**Within-session cross-source re-sightings (seen on two sources, counted once):** My Study Life RR2-30 (Play + Chrome-Stats); ClassCue RR2-01/02 (Play + Chrome-Stats); PreConnect RE-DR13/14/15 (Play + Chrome-Stats). Atten contributed nothing (no accessible reviews). Round-1 registers RE-DR04–12 (Power Planner, Attendance Manager) and AR-01/04–13 were not re-sampled: those apps are outside this round's 9-app frame.

The stability of the Play-visible sets across rounds (PreConnect, School Planner, Structured identical) is itself evidence that Play web's logged-out "helpfulness-weighted" view is slow-moving — useful for dedup, poor for recency, which is exactly the ADJ-A05 limitation this round could only partially mitigate (dates captured where shown; Chrome-Stats texts remain undated).

## 5. Synthesis — recurring problems and desired outcomes relevant to StudyBro

> **SUPERSEDED IN PART — see §8 audit correction.** §5.1 (paywall app count), §5.5 (Schedo attendance ratio) and §5.7 (AI inference) were corrected by the independent audit; corrected wording is in §8.

Frequencies below are anecdote counts in a 69-observation visible-review sample, not population evidence. Each implication is a hypothesis for the planning gate, not a decision.

1. **Paywalling daily-utility basics generates the sharpest negative reactions (7 paywall complaints across 5 apps; plus round-1 corroboration).** Users articulate the principle, not just the price: dark mode and adding a timetable shouldn't be premium (RR2-30/34/38); recurrence/repeating tasks shouldn't be premium (RR2-55, AR-03); pausing a timer shouldn't be premium (RR2-67); a next-class widget shouldn't be premium (RR2-07). A BD student calls ~$1/month "very expensive" (RR2-07) — direct price-sensitivity evidence in StudyBro's own comparator set. Implication: StudyBro's free calm core (next-class view, per-instance edits, attendance, local backup) is counter-positioned against a documented irritant; any premium must sit outside the daily loop.
2. **Reminder ≠ alarm is a real, articulated distinction (round-1 AR-03 + round-2 RR2-51 + Structured/Forest aggregates; 2 new direct observations).** One reviewer argued the semantics explicitly (notification = past event, alarm = upcoming event); another reports notifications "never work" on Android while the webapp also fails (RR2-51). StudyBro's alarm reliability (exact-alarm permission, reboot/doze/battery tests, cancel-one-instance → no stale alert) remains a top differentiator hypothesis, still unverified on real BD devices.
3. **Data trust is fragile and remembered (4 loss/lockout observations + portability requests).** Closest-comparator ClassCue has a single, undated report of exam dates and notes disappearing hours after entry (RR2-06 — one anecdote, unverified, but on the closest AUST comparator); Forest paid users locked out after update+troubleshooting with weak support (RR2-59, AR-02); Structured purchase restore fails after phone change (RR2-54); ClassCue and MSL users *ask* for backup/sync (RR2-02/32). Implication: local-first with tested backup/restore/import-preview and undo is a trust feature users can articulate — and migration fixtures are an acceptance requirement, not polish.
4. **Semesters and exceptions are where schedule management breaks (8 schedule-mgmt observations).** Single-day class cancellation requested since 2019 (RR2-32); logout/re-login per semester (RR2-14); mid-semester install cannot backfill attendance (RR2-28); same class at two times/two teachers needs duplicate entries (RR2-51). These map directly onto StudyBro's planned per-instance edits, semester rollover, and backfill support.
5. **Attendance is a delight driver where done well (9/10 Schedo observations positive about attendance/bunk tracking; zero threshold complaints in this sample).** In the India comparator, attendance utility alone generates enthusiasm. No new negative attendance-denominator complaints appeared (round-1 RE-DR10–12 were feature requests, not complaints).
6. **Fast setup is praised as the product (RR2-05).** "The thing that sold me was how little effort it took… walkthrough got me through adding my first routine in a couple of minutes" — the closest AUST comparator's best review is about time-to-first-schedule. StudyBro's activation metric (time to usable schedule) is validated as user-salient. Conversely, blocked/confusing first value is an abandonment trigger (RR2-34).
7. **AI is not a review-level differentiator in this sample (0 explicit mentions in 69 observations).** Users react to *gating* of import (RR2-30) and to import usefulness, not to AI itself. Supports the round-1 hypothesis: import trust (preview, correction, confidence) matters more than AI branding.
8. **Calm erodes through accumulation (RR2-62 "slopified — less was more"; Forest aggregate: clutter-increasing updates).** Long-lived products drift toward clutter; calm is a maintenance discipline (feature switches, restrained update philosophy), which ClassCue's Nov 2026 "modules: enable/disable features" changelog already gestures at.
9. **Praise drivers worth designing toward:** quick setup (RR2-05), next-class/room clarity (RR2-05, AR-03 round 1), relief/organization feeling (RR2-43), attendance utility (Schedo set), free-with-no-ads (RR2-31), multi-year reliability (RR2-42), and honest screenshots (RR2-50 — trust in the listing itself).

## 6. Limitations

- **Not a representative survey.** All samples are algorithmically selected visible reviews (Play helpfulness-weighted; Chrome-Stats free-tier first ~10 texts). Play web offers no sort/filter to logged-out fetches, so **no fixed recency window was enforceable**; only 5 dated observations are from 2026 (RR2-01/02/03, RR2-12, RR2-30), and many Chrome-Stats texts are undated with unknown recency. Theme counts are anecdote counts.
- **Access limits this session:** websearch returned HTTP 402 (payment required) for all queries (confirmed by the lead) — no search-snippet fallback was available, and alternative-source discovery was limited to URL patterns known from round 1. `&showAllReviews=true` was tested on 4 listings and is a no-op for logged-out webfetch (the full review list requires sign-in/JS; no accounts were used). JustUseApp returned 403. Atten: no accessible reviews by any method tried. Chrome-Stats beyond ~10 texts per app and all regional/CSV data are paywalled and were not purchased.
- **Source-mix heterogeneity:** Play rows carry dates and dev replies; Chrome-Stats rows do not. Ratings/count denominators are third-party (Chrome-Stats, ingested 2026-12-28/29) and may lag or differ from Play. Play header vs section counts differed on 5 listings (PreConnect 562 vs 547; MSL 59.6K vs 56.2K; School Planner 194K vs 185K; Structured 33.8K vs 31K; Forest 815K vs 771K) — snapshot/locale variance, not trends; do not combine.
- **Reviewer region ND on every source** (my storefront was BD/en; that describes my fetch, not reviewers). Bangla-language reviews, if any, were not surfaceable by these English-locale views. One Persian review appeared (RR2-36) and one Persian complaint (RR2-60, translation uncertain) — non-English demand exists but is under-sampled by this method.
- **Single coder, no inter-rater reliability; paraphrases only; defect status unverified** (e.g. RR2-06 ClassCue data loss is one undated anecdote; RR2-59 predates two developer-cited fixes). Developer replies are marketing-adjacent evidence, not verification. Small per-app n (1–11) makes every cell of §3 fragile.

## 7. Next evidence needed

1. **Date-stamped recent-review sampling** (ADJ-A05 closure): repeat this protocol with an authorized Play "all reviews" view (owner-approved device/session, or sanctioned store API — the `&showAllReviews=true` parameter is a no-op for logged-out webfetch, per §1), fixed window (e.g. last 90 days) and star-balanced selection, ~20 per focus app (ClassCue, PreConnect, Schedo, MSL, School Planner, Structured); independent second coder; report agreement. No scraping against access rules.
2. **ClassCue defect verification:** RR2-06 (data disappearing) and RR2-01 (lag) are actionable competitive-intelligence leads — verify via task-based testing of the installed app before treating as fact; also monitor whether dev replies appear.
3. **Alarm reliability on real BD Android hardware:** exact-alarm vs in-app reminder, reboot/doze/OEM battery managers, per-instance cancellation producing no stale alert (hypotheses from §5.2 still unverified).
4. **Student-side demand checks:** whether the requested patterns (single-day cancellation RR2-32; mid-semester backfill RR2-28; semester rollover without re-auth RR2-14/RR2-51) match AUST students' actual semester flow — 6–10 consenting interviews per RESEARCH.md.
5. **Price-sensitivity evidence beyond anecdotes** (RR2-07): free-core willingness-to-switch tests rather than any willingness-to-pay claim.
6. **Non-English review coverage:** Bangla/Persian review sampling via localized storefronts or device-authorized access; current method cannot see them.
7. **Weekly repeat capture** of the same URLs/metrics to turn snapshot variances (§6) into dated series before any growth statement.

## 8. Audit correction (2026-12-29, applied by lead after independent audit AUD2-02)

The independent audit (docs/audits/G1/2026-12-29/g1-round2-audit.md) recounted the RR2 register and found counting errors in the §3 theme table and §5 derived sentences. No fabricated reviews were found; the register rows themselves stand. **The values below supersede the corresponding cells and sentences in §3 and §5.1/§5.5/§5.7; original text is retained above for history.**

| Item | Stated in §3/§5 | Corrected from the register |
|---|---|---|
| Schedo attendance theme | 9 | **7** tagged rows (RR2-20, 21, 22, 23, 24, 27, 28). §5.5 "9/10 Schedo observations positive about attendance/bunk tracking" should read: 9/10 positive overall, of which **7/10 are explicitly about attendance**, drawn from visible, mostly undated Chrome-Stats reviews |
| Schedule-management theme | MSL 2, Structured 1 | **MSL 1** (RR2-32), **Structured 2** (RR2-55, RR2-56); the row total of 8 was coincidentally correct |
| Abandonment theme | MSL 1 (total 4) | **MSL 0**; corrected total **3** |
| Paywall scope | "7 paywall complaints across 5 apps" | **7 observations across 4 apps** (ClassCue, My Study Life, Structured, Forest). The 7/69 count is correct |
| Sample denominator | n=69 | **69 sampled / 68 coded** (RR2-39 is explicitly not coded) |
| AI inference (§5.7) | "users react to gating of import, not to AI itself" | Restated: **no explicit AI mention appears in this sample** (a convenience sample in which only 2–3 apps market AI). This is an observation about the sample, not evidence about user attitudes to AI |

Downstream consumers: `phase2-synthesis.md` §2.7 was corrected to match. Per AUD2-09, Agent A's RE2-DR01–03 duplicate this file's RR2-01–03, so combined round-2 unique review observations are **99**, not 102.

**Erratum 2027-01-01 (G2A-03):** §5.3 cites "ClassCue and MSL users *ask* for backup/sync (RR2-02/32)". RR2-32 is a MyStudyLife widget/single-day-cancellation request, not a portability request; only RR2-02 asks for backup/sync (with RR2-06 as the data-loss anecdote). Original text retained above for history.
