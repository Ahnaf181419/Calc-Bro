# Adjacent market + growth research — round 2: Study Circle recoding, comparable-metric growth cases, ethical acquisition mechanisms

**Research date:** 2026-12-29 (Asia/Dhaka). **Status:** desk research, draft; not student validation, not design sign-off, not an approved growth plan. **Evidence namespaces:** AG2-## (growth round 2), AM2-## (new adjacent comparators), GM-## (growth-mechanism evidence), SG-## (synthesis hypotheses). Round-1 IDs (AM/AG/AR/GR) are referenced, not re-verified unless stated. **Scope:** this file is the only repo file created/modified by this agent.

## 1. Purpose, method, limitations

**Purpose.** Round-2 remediation of audit findings ADJ-A02 (no comparable dated growth evidence) and ADJ-A03 (metric terminology; Study Circle row never independently recoded) from `docs/audits/G1/2026-12-29/audit-adjacent-market.md`, per the round-1 r02 note that Study Circle "remains provisionally verified only at the lead chart level, not independently recoded as a full listing/review row."

**Method.** Desk research only. Every evidence row below comes from a page fetched this session (retrieval 2026-12-29 unless stated); source URL + observation date recorded per row. No app installed, no account created, no payment made, no protected content copied, no reviewer names or verbatim review text stored (developer replies paraphrased).

**Tool limitation (material, disclosed):** the websearch tool failed with an HTTP 402 payment error on every attempt this session, so no search-engine discovery was possible. Discovery was limited to URLs known from round-1 ledgers and URLs derivable from fetched pages (e.g., SEC EDGAR filing indexes). Consequences: Duolingo's IR site (investors.duolingo.com) returned HTTP 403, so its shareholder letters were retrieved as SEC-filed 8-K exhibits (EX-99.2) from EDGAR — the same documents in filed form. No new Finch evidence was accessible (no press page resolves; Finch pages not re-fetched; round-1 GR-01/GR-06/AG-01/AG-13 stand unchanged). A Google Play help-center article on store-listing localization could not be located without search; the official `developer.android.com` marketing-tools index was fetched instead. Remaining gaps are listed in §7.

**Terminology discipline (per ADJ-A03).**
- **Install counter** = cumulative Google Play installs figure recorded by a tracker from the public listing (a stepwise cumulative value, not a per-day download count).
- **Install-band milestone crossing** = tracker-recorded date the cumulative band (50K/100K/500K…) changed; may lag the actual crossing.
- **Rating-count series** = tracker-recorded count of Play ratings; ratings are not necessarily written reviews.
- **Rating-volume proxy (30d/60d %)** = AndroidRank's share of all ratings recorded in the last 30/60 days; a proxy for rating velocity, **not** installs, not users, not user growth.
- AndroidRank's "installs (estimated)" values are **not used** anywhere in this report.
- Company-reported DAU/MAU follow the filer's quoted definitions; Duolingo itself states its metrics are internally measured and "not validated by an independent third party."

Nothing here proves what Bangladeshi students will do. No "fastest-growing" ranking is asserted anywhere below; growth descriptions are metric-specific and source-specific.

## 2. Study Circle independent recoding (resolves the round-1 audit item)

Package `info.cat_techs.pomo`, "Study Circle - The Focus App", CAT Techs. All rows fetched 2026-12-29; tracker "as of" dates recorded where the page states them.

| Field | Observation | Source |
|---|---|---|
| Listing metrics | 500K+ installs; header 4.6★ / 2.21K reviews (device panel separately shows phone 4.5 / 1.94K); "Contains ads · In-app purchases"; storefront served: **Bangladesh (English)** | [Play listing](https://play.google.com/store/apps/details?id=info.cat_techs.pomo) |
| Developer | CAT Techs; Play developer page shows name 花田光, support@cat-techs.info, Japan; website studycircle.online; Chrome-Stats lists publisher country JP | Play listing; [Chrome-Stats](https://chrome-stats.com/d/info.cat_techs.pomo) (ingested 2026-12-28) |
| Current version / update | 6.2.0 (code 84), updated 2026-12-26. What's new: a "Neutral" status added; "in response to user requests, we have introduced a subscription option to hide advertisements… all of Study Circle's features remain available for free, regardless of whether you choose to subscribe" | Play listing; Chrome-Stats |
| Data safety (developer-declared, not independently tested) | No data shared with third parties; "may collect: Location, Personal info and 6 others"; encrypted in transit; deletion requestable | Play listing |
| Release date | 2024-01-29 | [ASO Lab](https://getasolab.com/apps/info.cat_techs.pomo); Chrome-Stats (corroborates round-1 AppAgg) |
| iOS sibling | Study Circle iOS (id6453023919) v6.1.0, 4.69★ (58 ratings) | Chrome-Stats (ingested 2026-12-28) |
| Tracker install counter | 657,381 (both ASO Lab "Google Play install count" and Chrome-Stats "downloads", as of 2026-12-28; both read Play's counter, so this is one Play value recorded twice, not two independent measurements) | ASO Lab; [Chrome-Stats trends](https://chrome-stats.com/d/info.cat_techs.pomo/trends) |
| Short-window install deltas | Chrome-Stats: +5,572 (1-day), +18,481 (1-week, to 2026-12-28). AppBrain: 660K total, ~85K in last 30 days (~2.8K/day). ASO Lab: ≈90,652 last-30-day installs "from 19 days of data". Trackers disagree (≈2.6K–4.8K/day); unverified methodologies; recorded as-is, not reconciled | Chrome-Stats; [AppBrain](https://www.appbrain.com/app/study-circle-the-focus-app/info.cat_techs.pomo); ASO Lab |
| Tracker-recorded install-band milestones | 50K on 2025-11-15 → 100K on 2026-02-01 → 500K on 2026-12-03 (page last updated 2026-12-06) | [AndroidRank](https://www.androidrank.org/application/study_circle_the_focus_app/info.cat_techs.pomo) |
| Rating-count series | ASO Lab: 2,040 (2026-12-09, v6.0.2) → 2,168 (2026-12-26, v6.1.0) → 2,194 (2026-12-28, v6.2.0), +154 in 19 days; Chrome-Stats: +69 ratings/week, +11/day; AndroidRank: 1,998 ratings (page updated 2026-12-06) | ASO Lab; Chrome-Stats; AndroidRank |
| Rating-volume proxy | 16.05% of all ratings in last 30 days; 32.49% in last 60 days (AndroidRank, page updated 2026-12-06) | AndroidRank |
| Average rating | 4.6 (Play header; ASO Lab); 4.61/1,922 (AppBrain); 4.57 (AndroidRank); 4.60 US, country range 4.38 (BR) – 5.00 (FR) (Chrome-Stats) — locale/cache variants per ADJ-A04, not trends | all four sources |
| Rankings | ASO Lab: **#12 Top Free Education, Bangladesh, on 2026-12-29**; #87 Top Free Education Saudi Arabia; tracked since 2025-09-25; appears in 2 Top Free charts. AppBrain: Education Top Free #103 (SA), #197 (IR). Chrome-Stats: overall #83,183 (+1,153/week) | ASO Lab; AppBrain; Chrome-Stats |
| Keyword visibility | Chrome-Stats (2026-12-28): "study" #1 US (165K US Google searches/mo), "study circle" #1 US, 공부 #5, 勉強 #5. ASO Lab: "study" #1 US; "phone lock app for study" #4 UK / #6 US; "focus app" #12 India / #14 UK / #19 US; "imtahan hazirligi" #76 Azerbaijan | Chrome-Stats; ASO Lab |
| Permissions / tech | 27 permissions, 84 libraries (AppBrain); Chrome-Stats flags CAMERA and READ_PHONE_STATE "very high risk", REQUEST_IGNORE_BATTERY_OPTIMIZATIONS moderate, AD_ID + ad-services permissions present | AppBrain; Chrome-Stats |
| Category peers | Play similar apps: YPT (4.4), StudyX (4.3), Focus Friend by Hank Green (4.5), Pomodoro Focus Timer: Balance (4.5); ASO Lab alternatives include BD apps Shikho, KBB, Smart Sohayok | Play listing; ASO Lab |
| Developer portfolio | CAT Techs also publishes "How are you? - Shared Journal" (1K+) and "Breathe - Gameful mindfulness" (1K+) | AppBrain |
| Surfaced reviews (n=5 across sources) | The same three Play reviews as round-1 AR-13 (2026-12-28 missing Ping-screen minutes + developer reply explaining intentional midnight reset; 2026-12-20 server-retry failure + developer reply citing Google's Syria server-access restriction, unverified; 2026-12-20 praise for design/messaging). Newly surfaced: 2026-12-25 2★ — unlimited study-history editing lets people log "500 to 1,000 fake hours" and game leaderboards; 2026-11-18 1★ — duplicate friend accounts and study time recorded lower than actual; 2026-11-30 5★ — rank-competition motivation ("now I am the first one") | Play; [Chrome-Stats reviews](https://chrome-stats.com/d/info.cat_techs.pomo/reviews); AppBrain |

**Resolution of the audit item (ADJ-A02/A03 as applied to Study Circle).**

**Known (documented this session):**
1. Listing facts, model, Dec 26 2026 update notes, developer identity (JP), release 2024-01-29, iOS sibling — all above.
2. Cumulative install counter 657,381 as of 2026-12-28 (one Play value, recorded by two trackers).
3. Tracker-recorded band crossings: 50K (2025-11-15) → 100K (2026-02-01) → 500K (2026-12-03): **100K→500K in ~10 months, 50K→500K in ~12.5 months, same package, same tracker, explicit dates.**
4. Current install-velocity proxies: ~85–90K/30 days (differing windows across trackers); +18,481 in one week.
5. Rating velocity ~8–11 new ratings/day in Dec 2026 (three trackers agree); 30-day rating share 16.05% — for comparison on the same proxy and same page date: Finch 1.45%, Habitica 0.77%, Loop 0.35%, WaterDo 0.06% (§3 table). Percentage velocity is not volume: Finch's absolute rating base (~646K) means its daily rating additions are far larger than Study Circle's.
6. BD chart presence: #12 in Top Free Education (Bangladesh) on 2026-12-29 (ASO Lab). Round-1's capture of the same tracker reported #6 on 2026-12-28 — a one-day change demonstrating chart volatility, not a trend.
7. It is a small/individual-developer product with no company-reported metrics of any kind.

**Unknown (mark ND/UNKNOWN; never estimate):**
- Official first-party installs, downloads, active users (DAU/MAU), retention, churn, revenue: none published; UNKNOWN.
- Geographic split: the 657,381 counter and ~85–90K/30d deltas are global Play values with unspecified scope; keyword ranks span US/UK/India/Azerbaijan; surfaced reviews are global. **Bangladesh-only adoption volume is not measured by any fetched source** (chart rank shows presence, not volume).
- Causality of the Nov 2025→Dec 2026 growth (organic vs ASO vs paid vs viral): no spend or channel data; UNKNOWN.
- Uninstalls, iOS/Android split, review-prompt effects on rating velocity, rating authenticity.

**Growth-evidence status (explicit).** Round-1's "current growth UNKNOWN" is revised to: **cumulative-install growth and rating velocity are documented via consistent third-party tracker records (moderate confidence, single ecosystem: Google Play); active users, retention, revenue, and Bangladesh share remain UNKNOWN.** This is not a "fastest-growing" claim — no comparable longitudinal metric exists across apps on any user-active measure.

## 3. Growth evidence ledger (round 2)

### 3.1 Comparable-metric cases (same metric, same product, explicit dates)

**AG2-01 — Duolingo (company-reported quarterly DAU/MAU; official primary source).**
- **Metric definition (quoted from the letters):** "DAUs are defined as unique users who engage with our Duolingo App or the learning section of our website each calendar day… reported for a measurement period by taking the average of the DAUs for each day." MAUs analogous, monthly. Worldwide, cross-platform (app + website).
- **Sources (SEC 8-K EX-99.2 shareholder letters, all fetched 2026-12-29):** [Q4/FY2025](https://www.sec.gov/Archives/edgar/data/1562088/000162828026012246/q4fy25duolingo12-31x25shar.htm) (filed 2026-02-26); [Q1 2026](https://www.sec.gov/Archives/edgar/data/1562088/000162828026029790/q1fy26duolingo3-31x26share.htm) (filed 2026-05-04); [Q2 2026](https://www.sec.gov/Archives/edgar/data/1562088/000162828026053299/q2fy26duolingo6-30x26share.htm) (filed 2026-08-05); [Q3 2026](https://www.sec.gov/Archives/edgar/data/1562088/000162828026069474/q3fy26duolingo9-30x26share.htm) (filed 2026-11-03). EDGAR used because investors.duolingo.com returns 403; round-1 GR-01 (Q3 2026 IR letter) values match the EDGAR copy exactly.
- **Dated values — DAU (quarter average):** Q4 2024 40.5M → Q1 2025 46.6M → Q2 2025 47.7M → Q3 2025 50.5M → Q4 2025 52.7M → Q1 2026 56.5M → Q2 2026 58.7M → Q3 2026 64.9M. Company-stated YoY: 30% (Q4'25), 21% (Q1'26), 23% (Q2'26), 29% (Q3'26, "accelerated for a second quarter in a row"); prior-year comparisons stated by the company: 49% in Q1 2025 ("Dead Duo" campaign), 51% in Q4 2024, and "from Q2 2022 to Q2 2025, we did not have a single quarter with year-over-year DAU growth below 40%."
- **MAU:** 116.7M (Q4'24) → 130.2M (Q1'25) → 128.3M (Q2'25) → 135.3M (Q3'25) → 133.1M (Q4'25, +14% stated) → 137.8M (Q1'26; % not stated) → 140.6M (Q2'26, +10% stated) → 153.1M (Q3'26, +13% stated). Paid subscribers: 9.5M (Q4'24) → 13.1M (Q3'26). FY2025 revenue $1,037.6M (+39% stated).
- **Region / category:** worldwide (majority of bookings outside the US); mobile language learning / education.
- **Does NOT prove:** anything about Bangladesh (no country split published); anything about student-planner/timetable category; that a free-only product can do this (Duolingo monetizes via ads + subscriptions and describes itself as the top-grossing Education app); retention for other products (though it does self-report CURR 84% — its own next-day retention metric — in Q2 2026); installs or downloads (not reported at all). The filer's own limitation: metrics are internally measured, "not validated by an independent third party."
- **New vs round 1:** Q4 2025, Q1 2026 and Q2 2026 DAU/MAU/subscriber values and full YoY series are new; provenance upgraded to SEC-filed exhibits; growth-attribution language extracted into §4.

**AG2-02 — Study Circle (tracker-recorded cumulative Play install counter; band crossings).** As recoded in §2: 50K 2025-11-15 → 100K 2026-02-01 → 500K 2026-12-03 ([AndroidRank](https://www.androidrank.org/application/study_circle_the_focus_app/info.cat_techs.pomo), page updated 2026-12-06); counter 657,381 on 2026-12-28 (Chrome-Stats/ASO Lab); ~85–90K installs/30d (AppBrain/ASO Lab, differing windows). Region: global Play (BD chart presence only); category: Education / social study timer. **Does NOT prove:** users, active users, retention, revenue, Bangladesh-only volume, or any causal mechanism. Moderate confidence: single ecosystem, tracker-recorded.

**AG2-03 — Loop Habit Tracker (tracker-recorded band crossings; slow-mature organic case).** [AndroidRank](https://www.androidrank.org/application/loop_habit_tracker/org.isoron.uhabits), page updated 2026-12-06, fetched 2026-12-29: 1K 2016-03-28 → 10K 2016-04-20 → 50K 2016-05-22 → 100K 2016-06-18 → 500K 2017-01-21 → 1M 2017-10-14 → 5M 2022-10-01; band still 5M+ on the 2026-12-06 page (no new crossing in 4+ years). Ratings 63,845, avg 4.72; 30d/60d rating-volume proxy 0.35% / 0.72%. (Round-1 AG-07 had only 1M/5M; new: full early-milestone dates and a current dated reading.) Region: global Play; category: Productivity / habit tracking; free, ad-free, GPLv3, no account (round-1 AM-07). **Does NOT prove:** active users, revenue (ad-free by design; no IAP per round-1 listing), retention, or that its growth channel was word of mouth (no developer statement exists — that link is inference, see GM-08).

**AG2-04 — Habitica (tracker-recorded band crossings; fills round-1 AG-05 gap).** [AndroidRank](https://www.androidrank.org/application/habitica_gamify_your_tasks/com.habitrpg.android.habitica), page updated 2026-12-06, fetched 2026-12-29: 50K 2016-02-21 → 100K 2016-03-11 → 500K 2016-12-09 → 1M 2018-02-11 → 5M 2024-05-01. Ratings 76,715, avg 4.61; proxy 0.77% / 1.33%. Same metric and tracker as Study Circle: 1M→5M took ~6.25 years (Habitica) vs 100K→500K in ~10 months (Study Circle) — an order-of-magnitude trajectory contrast within one tracker's methodology. Region: global Play; category: Productivity / gamified habits. **Does NOT prove:** users, active users, revenue, retention, community size off Play.

**AG2-05 — WaterDo (tracker-recorded band crossings; slow-growth comparator, same developer as Forest).** [AndroidRank](https://www.androidrank.org/application/waterdo_to_do_list_schedule/com.seekrtech.waterapp), page updated 2026-12-06, fetched 2026-12-29: 1K 2020-01-18 → 5K 2020-02-01 → 10K 2020-05-12 → 50K 2021-09-15 → 100K 2022-01-01 → 500K 2025-03-01; still 500K+ on the 2026-12-06 page. Ratings 16,395, avg 3.87; proxy **0.06% / 0.29%** — this dated reading replaces nothing and reconciles nothing: the round-1 October WaterDo proxy remains not-reproduced/excluded per ADJ-A03; today's value is simply a new traceable snapshot. 100K→500K in ~3.2 years, by the same developer whose Forest sits at 50M+ (round-1 AG-02; Forest's rating count 814,475 also appears in WaterDo's AndroidRank related-apps list on this page) — a within-developer natural contrast. **Does NOT prove:** users, active users, revenue, retention, or why trajectories differ.

**AG2-06 — MyStudyLife (publisher scale claim; classified as scale, not growth).** [Official media room](https://mystudylife.com/media/), viewed 2026-12-29: "10M+ lifetime users; students in 187 countries, around 1M downloads a year"; "over 1 million new students joining every year"; "50,000+ five-star ratings · 4.5★ on the US App Store"; free to start, premium $6.99/month or $39.99/year; founded 2011; team across UK, Canada, UAE, Pakistan, Bangladesh, Indonesia; localized App Store asset sets for US, UK, AU, CA EN/FR, ES, ES-MX, FR, PT, IN EN/HI, ID, KO and AR; TIME/Statista "World's Top EdTech Companies 2026" list. Round-1 GR-05 recorded the same 10M/1M figures yesterday, so there is **no second dated value — this is not a time series and not a growth rate.** Bangladesh-specific figures UNKNOWN despite the team listing. Self-reported; definitions (lifetime users vs downloads) not specified.

### 3.2 Rating-volume proxy comparison (same tracker, same page date 2026-12-06)

| App | Ratings base (AndroidRank) | 30d share | 60d share | Notes |
|---|---|---|---|---|
| Study Circle | 1,998 | 16.05% | 32.49% | new reading this session |
| Finch | 645,953 (via Habitica related-apps list, same page date) | 1.45% (round-1 AG-01 reading, same page date; not re-fetched) | 3.12% | base observed fresh; percentages round-1 |
| Habitica | 76,715 | 0.77% | 1.33% | new reading |
| Loop | 63,845 | 0.35% | 0.72% | new reading |
| WaterDo | 16,395 | 0.06% | 0.29% | new reading |

These are **rating-velocity proxies, not users and not downloads**. Percentages shrink mechanically as the cumulative base grows; computed absolute additions (~9–11 ratings/day for Study Circle; ~1,450/day for Finch at 1.45% of 645,953) are arithmetic on stated values, still proxies. Do not rank apps by this table.

### 3.3 Deprecation / struggling comparators (survivorship-bias control)

**AM2-01 — StudyStream: Study Together (new adjacent comparator, struggling).** [Play listing](https://play.google.com/store/apps/details?id=live.studystream.app), fetched 2026-12-29, storefront served: Bangladesh (English (United States)): KNOWLEDGE COLLECTIVE LTD (London); Contains ads · In-app purchases; 100K+ downloads; 3.8★ / 3.72K reviews; updated 2026-12-22; Rated 12+. Listing self-claims: "connects you with 270K+ motivated students", "Join 69K+ students who found their study community this month alone" — unverified marketing claims with no date series. Surfaced reviews (Oct 16 / Oct 13 / Nov 9, 2026): crashes when typing messages, registration failures, app stuck demanding an update after updating. Chrome-Stats (2026-12-28, from its alternatives table): 354K downloads, 3.89, 3,722 ratings. Same "study-together" social subcategory as Study Circle but 100K+ band vs 500K+ and 3.8★ vs 4.6★. **Does NOT prove** failure or causation (no series); revenue, retention, active users UNKNOWN (the 270K/69K claims are self-reported and unverified). Hypothesis-level signal: social-study products with ads plus reliability complaints correlate with weak ratings in this sample of two — not a population claim.

**AG2-07 — StudyBlue (deprecated student-study app).** [Wikipedia](https://en.wikipedia.org/wiki/StudyBlue) (page edited 2026-12-11): founded 2009 (renamed from The Class Connection, 2006, by University of Wisconsin–Madison students); flashcards/notes/quizzes for high-school and university students; "acquired by Chegg in 2018 for $20.8 million" (citing EdSurge, 2018-07-03); "discontinued at the end of 2020" (citing StudyBlue Help Center). Live check 2026-12-29: [studyblue.com](https://www.studyblue.com/) resolves to a Chegg "Free Flashcard Maker" page — the brand survives only as a Chegg feature page. **Source tier:** tertiary (Wikipedia) + a live redirect; the cited EdSurge article 404s at the URL reconstructed from the citation, and Chegg's own press release was not fetchable this session — marked as not independently primary-verified. **Does NOT prove:** install/user/revenue history or why it was discontinued (UNKNOWN). Documented lesson only: a widely used student study utility can be acquired and shut down; category demand does not guarantee product longevity.

### 3.4 Separation discipline — measured vs unknown, per case

| Case | Downloads | Installs | Active users | Revenue | Ranking | Retention |
|---|---|---|---|---|---|---|
| Duolingo | UNKNOWN (not reported) | UNKNOWN (not reported) | **MEASURED** (company-reported quarterly DAU/MAU; self-declared, unvalidated externally) | **MEASURED** (SEC-filed revenue/bookings) | claim in letter ("top-grossing Education app"), not independently verified | **PARTIALLY MEASURED** (company-reported CURR 84%) |
| Study Circle | UNKNOWN | tracker-recorded counter + band crossings | UNKNOWN | UNKNOWN | **MEASURED** (dated chart snapshots: BD #12, SA #87) | UNKNOWN |
| Loop | UNKNOWN | tracker-recorded band crossings | UNKNOWN | UNKNOWN (ad-free, no IAP per round-1 listing) | not fetched this session | UNKNOWN |
| Habitica | UNKNOWN | tracker-recorded band crossings | UNKNOWN | UNKNOWN | not fetched this session | UNKNOWN |
| WaterDo | UNKNOWN | tracker-recorded band crossings | UNKNOWN | UNKNOWN (IAP/subscription per round-1) | not fetched this session | UNKNOWN |
| MyStudyLife | publisher-claimed ~1M/year (self-reported, method unstated) | publisher-claimed 10M+ lifetime (self-reported) | UNKNOWN | model known (pricing published); figures UNKNOWN | UNKNOWN | UNKNOWN |
| StudyStream | UNKNOWN | 354K tracker + 100K+ Play band | UNKNOWN (self-claimed 270K+, unverified) | UNKNOWN | UNKNOWN | UNKNOWN |
| StudyBlue | UNKNOWN | UNKNOWN | UNKNOWN | acquisition price $20.8M (secondary-cited) | UNKNOWN | N/A (discontinued end of 2020) |

## 4. Ethical acquisition mechanisms with documented evidence

Mechanisms are listed with their evidence and their fit to StudyBro's constraints (GROWTH.md: no ads, no notification spam, no referral abuse, no dark patterns, no paid installs/reviews, no third-party trackers by default, no paid backend spend at launch).

**GM-01 — Free-experience quality → word of mouth (strongest official evidence).** Duolingo FY2025 letter (EDGAR, fetched 2026-12-29): "Word of mouth has always been our primary growth driver"; the company decided to remove monetization friction ("ad load or subscription upsells… part of the reason our DAU growth has slowed") and estimated it is "investing more than $50M of foregone bookings from friction (or about 5 points of year-over-year bookings growth) into the free user experience to drive word of mouth and user growth." Q2 2026 letter: "the vast majority of our user growth continues to be organic." Fit: fully consistent with no-ads/no-paid; it is a documented strategic bet that frictionlessness drives organic growth. Does NOT prove the same effect for a never-monetized product or in Bangladesh.

**GM-02 — Retention-led product iteration.** Q2 2026 letter: the "Green Machine" (hundreds of small experiments); CURR — "the proportion of 'current user DAUs' who come back the next day" — at an all-time high of 84% (+~1pt YoY); "small improvements in CURR compound into large DAU gains"; "better learning outcomes will lead to more engaged learners, stronger retention, and more word of mouth." Fit: the mechanism is quality measured by retention, not by session length; StudyBro can define an opt-in/anonymous local analog in its metrics dictionary. Does NOT prove StudyBro can replicate the experimentation scale; treat as direction.

**GM-03 — Organic social and creator content.** Q2 2026 letter: Duolingo's own social accounts "surpassed one billion organic impressions each quarter"; it works with "hundreds of creators around the world"; in China, Indonesia and India roughly two-thirds of social impressions come from influencer-generated content. Fit: requires no ads, no user tracking, no spam — but requires sustained content effort and an appealing brand subject. Duolingo also runs performance marketing (explicitly out of scope for StudyBro); do not import that part. Nothing here documents campus-specific channels.

**GM-04 — Opt-in reactivation events (recorded with caution).** Q2 2026 letter: "Streak Revival," a one-time June 2026 event letting eligible learners restore their longest streak by completing three lessons: 15.4M participants, nearly 8M of whom had no active streak. Fit: opt-in and event-based, but built on streak psychology that StudyBro's calm, no-guilt positioning deliberately avoids; recorded as an observed mechanism, not a recommendation.

**GM-05 — Cross-promotion partnerships.** Q3 2026 letter: partnerships with the games Brawl Stars and Eggy Party (mascot featured in-game; rewards for learning) "brought us millions of new and returning users." Also Q4 2025 letter: Chess described by the company as "our fastest-growing subject, which has reached more than seven million DAUs in less than a year" (company's own words about its own subjects). Fit: no ads/spam involved, but requires brand leverage and partners StudyBro lacks at launch; hypothesis-level only.

**GM-06 — Store listing localization + keyword visibility (ASO).** Evidence: (a) MyStudyLife media room (fetched 2026-12-29) ships localized App Store screenshot sets for 12+ locales — a decade-old student-planner business investing in per-market listing assets; (b) Study Circle's keyword ranks (Chrome-Stats 2026-12-28 / ASO Lab): #1 for "study" and "study circle" in the US, "focus app" #12 India — visible organic search discovery with no evidence of paid acquisition; (c) Google's official [marketing-tools page](https://developer.android.com/distribute/marketing-tools) (fetched 2026-12-29): free Play badges "localized for a variety of languages," icon design specifications, and a device art generator. Fit: fully consistent — no spend, no tracking. Does NOT prove localization or keywords cause growth (no experiment data anywhere in these sources); the exact Google Play help article on listing localization could not be located without search this session.

**GM-07 — Share links to Google Play.** Same official page documents "Linking to Google Play" (building links that take users to a published app from browse or search). Fit: directly supports GROWTH.md's planned timetable/template sharing via QR/file/deep link. Caution for the owner decision: Play link mechanisms can carry referrer/attribution parameters; StudyBro's no-tracking default argues for plain links with none.

**GM-08 — Privacy / open-source positioning (indirect, hypothesis).** Loop Habit Tracker: no account, no network, local data, export (round-1 AM-07 listing; Data Safety: no collection/sharing) and 5M+ cumulative installs with 4.72 rating over ~10 years (AG2-03). The mechanism — trust-driven word of mouth — is NOT documented by any developer statement; it is an inference from the coexistence of the architecture and the install history. Consistent with StudyBro's offline-first constraints by construction.

**GM-09 — Store featuring / awards (round-1 evidence, referenced, not re-verified).** GR-04 (Tiimo, RevenueCat case study): award featuring produced short download spikes (~12× as finalist, ~68× as winner) that converted worse than search traffic. Consistent with constraints; un-plannable; do not build a growth plan on it.

**Negative mechanism evidence (documented, to avoid):** monetization friction slowing growth (Duolingo FY2025 letter, GM-01); ads + reliability/registration complaints co-occurring with a 3.8★ rating (AM2-01 StudyStream); competitive-minutes integrity problems — fake 500–1,000-hour leaderboard logs and rank-fight framing (Study Circle reviews, §2); high-risk permissions and declared location/personal-info collection in a fast-growing social-study app (Study Circle data-safety/permissions rows) — which simultaneously shows privacy friction is not what stopped its installs (no causal claim in either direction).

## 5. Synthesis — StudyBro's free/organic growth approach (hypotheses only, not approvals)

| ID | Hypothesis | Evidence | GROWTH.md alignment |
|---|---|---|---|
| SG-01 | A genuinely useful, friction-free core is the growth engine; keep the entire daily core free and ad-free at launch. | GM-01 (Duolingo $50M friction trade), AM2-01 (ads + low rating co-occurrence) | free product; no monetization pressure at launch |
| SG-02 | Measure repeat value, not installs: define an opt-in, local/anonymous retention metric (a CURR-like next-day return among a small opt-in cohort) before launch; label unavailable data rather than proxying it. | GM-02; the §3.4 table (installs ≠ users) | metrics dictionary, no trackers, no fabricated metrics |
| SG-03 | Bangladesh-first listing localization: decide Bangla vs English vs bilingual listing copy and screenshots; do keyword research from legitimate sources; use only official free Play tools (badges, device art, plain links). | GM-06, GM-07; ASO Lab keyword table (India ranks for English "focus app" suggest regional language choice matters) | localized listing copy, actual screenshots, transparent permissions |
| SG-04 | The sharing loop is the acquisition loop: explicit, selected, non-sensitive timetable/template sharing via QR/file/deep link; plain links, no attribution parameters. | GM-07; round-1 AH-09 | share only explicitly selected non-sensitive data |
| SG-05 | Seed via a small opt-in campus cohort (10–15 testers) as the word-of-mouth unit, mirroring the word-of-mouth thesis at StudyBro scale; no ambassador programs, no group spam. | GM-01/GM-03 (word of mouth/organic mechanics at scale); GROWTH.md pilot design | owner-approved outreach only |
| SG-06 | Do NOT copy observed growth mechanics that conflict with the calm positioning: streak-guilt reactivation (GM-04), competitive minutes/leaderboards (Study Circle review evidence), monetization friction (Duolingo), social-backend dependence (Study Circle server reviews; StudyStream crashes; round-1 AR-13/RR-07). | §2, §3.3, GM-01, GM-04 | calm, no-guilt, offline-first |
| SG-07 | Treat tracker milestones/rating velocity only as directional context for competitor monitoring (re-capture monthly, same sources, dated); never as evidence about students or as targets. | §3 discipline; ADJ-A02/A03 | no download-count vanity targets; focus repeat daily utility |

## 6. Explicit unknowns

1. No comparable active-user (DAU/MAU) or retention evidence exists for any student-planner/focus app in this sample except Duolingo (different category, self-reported); all other "growth" rows are install counters, band crossings, or rating proxies.
2. Bangladesh-specific adoption volume for every comparator: UNKNOWN (chart ranks show presence only). No fetched source separates BD installs, and no BD-local longitudinal chart history was accessible.
3. Study Circle's growth cause (organic/ASO/paid/viral), spend, uninstalls, revenue, active users, retention: UNKNOWN; its iOS adoption (58 ratings observed) vs Android is UNKNOWN.
4. MyStudyLife "10M+ lifetime users / ~1M per year" has no time series and unspecified definitions; its Bangladesh figures UNKNOWN.
5. StudyBlue's discontinuation cause and history: UNKNOWN (tertiary source).
6. Finch: no new dated evidence this session (tool/payment constraints); round-1 rows unchanged.
7. The exact official Google Play help article on store-listing localization was not located (no search); the official marketing-tools index stands in as the fetched official source.
8. All Play listing values are single-day snapshots with locale/cache variance (ADJ-A04); all tracker milestone dates may lag actual crossings; rating velocity may reflect review prompts, not users.
9. Nothing in this file validates any product decision for AUST students; that requires the user research still pending (ADJ-A01).

## 7. Next evidence needed (owner-gated)

1. **Longitudinal self-capture:** re-fetch the Study Circle, Loop, Habitica, WaterDo tracker pages on a fixed monthly cadence (same URLs, same storefront) to build an internally consistent dated series; record page "updated" dates.
2. **Bangladesh storefront ground truth:** authorized local Android device or Play Console-equivalent regional data for BD listings/rank history; the third-party BD chart snapshots (ASO Lab #6→#12 in one day) are too volatile alone.
3. **Official docs:** locate (when search is available) the Google Play help article on store-listing localization and Play Academy guidance on ASO; verify store requirements before release per GROWTH.md.
4. **Primary sources for the failure case:** archive/press capture of Chegg's StudyBlue acquisition and discontinuation notices (EdSurge URL 404s; Chegg press release not fetchable).
5. **Developer statements:** CAT Techs (support@cat-techs.info) for any official Study Circle numbers; MyStudyLife press contact (press@mystudylife.com, offered on their media page) for regional/BD figures — email only with owner approval.
6. **Licensed tracker data** (Sensor Tower/AppFigures or similar) only if the owner approves cost and the no-paid-spend constraint is not violated.
7. **User research (ADJ-A01, unchanged):** cohort interviews/diary studies with Bangladeshi university students; hands-on comparator task tests; this desk evidence cannot substitute.
8. **Finch update:** re-attempt Finch official statements and AndroidRank re-reads in a future round when search access is restored.

**Gate status:** desk evidence only; conditional, not Excellent. No user recruitment, no outreach, no code, no issues, no plan approval triggered by this file. Independent re-audit of AG2/AM2/GM rows against the linked sources is recommended before any G2 use.
