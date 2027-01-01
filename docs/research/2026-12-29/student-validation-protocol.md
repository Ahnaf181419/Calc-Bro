# Student validation protocol (W3) — consent-based AUST student validation, ready to execute pending owner authorisation

**Date:** 2026-12-29 (Asia/Dhaka). **Author:** Workstream W3 (student validation protocol), StudyBro 2.0 planning phase. **Status:** PROTOCOL DRAFT — PLANNING / DRAFT, NOT EXECUTED. **Participant count as of this date: 0.** No student has been recruited, contacted, screened, interviewed, observed or surveyed for StudyBro. Nothing in this document is a result: it contains only plans, questions, tasks and measures — no participant data, quotes, personas, frequencies or usability numbers, and none may be implied in any status or gate update (per [RESEARCH.md](../../planning/RESEARCH.md): "never claim unperformed research").

This file consolidates the draft protocol fragments already in the repo into ONE executable protocol: the interview guide, survey and usability drafts in [bangladesh-students.md](bangladesh-students.md) (§ "Primary student research protocol" onward) and the six consent-research additions in [aust-context-r2.md](aust-context-r2.md) (§ "Proposed future consent-based student research protocol updates"). It supersedes nothing silently; where the drafts disagree with this protocol the discrepancy is flagged inline for owner sign-off (see §2.1). It is consistent with the consent/anonymity rules in [RESEARCH.md](../../planning/RESEARCH.md) (§ University student discovery) and [GROWTH.md](../../planning/GROWTH.md) (§ Pilot and acquisition experiments, § Measurement without undermining trust). Hypotheses and falsifiers cited as OP-01..OP-10 come from [strategy-validation-r2.md](strategy-validation-r2.md); desk-evidence IDs (BD-, BD-A, AU2-, RE-, GR-) are used only as cited in the files above. The SV-## evidence-row scheme for future findings is defined in §9; **no SV rows exist yet**. The optional 5-minute broader survey drafted in bangladesh-students.md (§ "Short survey") is intentionally not duplicated here: it is a directional *follow-up* to the interviews, run only if the owner separately approves it and the interview round justifies it; its wording rules (both languages, no identifiers, n/N reporting) bind unchanged.

## 1. Purpose and prerequisites

### 1.1 Purpose

G1 desk research closed with zero student participants, leaving a set of questions only real AUST students can answer (strategy-validation-r2.md §8 blocker table; phase2-synthesis.md §5 lists "zero student validation" as an unresolved G1 item). This protocol closes those gaps with the smallest honest study:

| Open question (all currently UNKNOWN/unverified) | Answered by | Status anchor |
|---|---|---|
| How students currently find their next class/room, how fast and how reliably | Interview §4.A; observation §5 Task 1 | OP-01 / J1; current-tool usage UNKNOWN (strategy-validation-r2.md §5) |
| How routines actually circulate (CR-shared photos, Messenger/WhatsApp groups, department pages, IUMS) — messaging-group workflows have no desk evidence at all | Interview §4.C; observation §5 Task 2 | strategy-validation-r2.md §5 channels table (AUST CR behaviour UNKNOWN; messaging channels UNKNOWN) |
| Whether attendance tracking is comprehensible as a user-set target, given AUST's own published 70% vs 60% conflict | Interview §4.D; usability §6 denominator task | AU2-01/AU2-02 conflict documented in aust-context-r2.md § "Policy conflict resolution" |
| Whether manual entry or import matters to students | Interview §4.B/§4.C; observation §5 Task 3 | OP-02 SPLIT verdict (strategy-validation-r2.md §3) |
| Language preference, Bangla vs English | Interview §4.F | OP-09 (Bangla UI preference unverified) |
| Device/connectivity constraints in daily practice | Interview §4.G; screening §2.2 | BD-01/BD-02 are household-level national data; student-level practice unmeasured |

This protocol deliberately does **not** attempt: market sizing, retention or growth measurement (GROWTH.md forbids unverifiable claims), or v1 usage facts (owner data plus a G0 walkthrough, per strategy-validation-r2.md §8). Its findings feed the OP-01..OP-10 falsifiers (§9.3).

### 1.2 Prerequisites (all must hold before ANY outreach)

1. **Owner written authorisation** for recruitment, naming each approved channel and the cohort size. The owner has so far declined recruitment (bangladesh-students.md § "Primary student research protocol"; phase2-synthesis.md §6 item 4). Until that written authorisation exists, this document is dormant and no part of it may be executed.
2. **Participant count stays 0 until a consent record is signed.** A plan existing is not a pilot starting.
3. **Nothing in this document is a result.** Findings exist only as SV evidence rows created after consented sessions (§9.1).
4. §6 (prototype usability) additionally requires G2 prototypes — G2 is NOT STARTED (phase2-synthesis.md §5). §7 requires a separate opt-in. §5 Task 3 requires the synthetic document to be built (§10).
5. Whether AUST requires institutional/ethics approval is **UNKNOWN** (§8.6); the owner must resolve this before outreach.
6. Running this protocol promotes no gate. Results enter the evidence ledger as SV rows and pass through independent audit (AGENTS.md; bangladesh-students.md § "Independent-audit handoff") before any confidence change.

## 2. Recruitment plan

### 2.1 Target cohort

**6–10 diverse, consenting, adult (18+) AUST students** for the interview + observation round (RESEARCH.md: "Start with 6–10 diverse consenting student interviews/usability participants (directional, expand if needed)"). **Discrepancy flag for owner sign-off:** the earlier draft in bangladesh-students.md proposed 8–12 with an additional 5–8 per iteration; this protocol sets 6–10 as the day-1 target per RESEARCH.md and the W3 brief — the owner confirms which number when authorising. Expansion happens only if round-1 findings are contradictory (§9.5).

Diversity matrix (aim to cover; record every shortfall as a reported limitation, not silently):

| Dimension | Target spread | Why / anchor |
|---|---|---|
| Year | 1st–4th; not all one year | term-start vs settled routines differ |
| Department | ≥2 (e.g. CSE + one other that publishes a usable routine, or BBA) | bangladesh-students.md AUST consequence note (CSE plus another available department) |
| Residence | commuters and residential/hostel | OP-07 departure behaviour; BD-19/20 context |
| Gender | mixed, self-described | avoid one-perspective sample |
| Device tier | ≥2 on older/low-storage Androids | BD-02 context; OP-09 low-data floor |
| Language | mixed Bangla/English preference | OP-09; preference UNKNOWN |
| Accessibility | ≥1 daily assistive-tech user (screen reader / large text), invited without any diagnosis question | BD-06/BD-07; bangladesh-students.md recruitment rules |
| Bus riders | ≥2 if feasible | AU2-18/AU2-19 grounding for the transit questions |

### 2.2 Screening questions

Asked only after owner authorises outreach. Recorded without identifiers; no student ID, no section number, no phone number retained.

1. Are you currently enrolled at AUST? Which department and year?
2. Are you 18 or older? (If under 18: do not enrol — a separate consent/ethics process would be required, per bangladesh-students.md.)
3. Where do you live during the semester, and roughly how do you travel to campus?
4. What phone do you use day-to-day (Android/iOS/other), roughly how old is it, and do data or storage run out?
5. Do you prefer Bangla, English, or both for reading class-related things?
6. Do you use any accessibility features on your phone (e.g. screen reader, large text)? Optional to answer; no diagnosis is asked.
7. Are you willing to give about 20–30 minutes, voluntarily and unpaid?

Screening must **not** select on: which tool the student currently uses (would bias §5), tech-savviness, or enthusiasm about apps.

### 2.3 Recruitment channels — the owner approves EACH channel in writing

Default candidate channels (each still requires owner sign-off before use):

- Owner's own introductions (preferred: no campus-permission question raised).
- Individual, personal invitations through people the owner knows — one-to-one only, no broadcast.
- A physical department notice board, only with that department's permission.
- A class representative (CR) approached individually, with owner approval. A CR recruiting classmates must be voluntary and non-coercive; recruits are told they can decline with zero academic or social consequence (bangladesh-students.md: "no coercion from classmates/teachers").

Explicitly forbidden without separate, specific permission:

- **Posting in Messenger/WhatsApp class groups** — no group posting without the group owner's explicit permission AND owner approval (GROWTH.md: "never spam groups", "obtain approval before contacting anyone").
- Any mass message, public social media call, or flyering.

Channel and referrer are recorded per participant in the anonymised recruitment log; the channel mix is reported as a selection-bias limitation (§9.5).

### 2.4 Compensation statement

**None.** Participation is free and voluntary; there is no payment, credit, benefit, or penalty for declining or withdrawing (bangladesh-students.md consent paragraph; GROWTH.md: no spending without owner approval). Participants are told this in writing **before** consenting, so consent is not induced. No feature access, priority or promise is offered in exchange (bangladesh-students.md: "no guarantee of features or incentives"). If the owner later authorises an accommodation (e.g. transport support for an accessibility participant), that is a separate owner decision to record in DECISIONS.md, and the consent form must then disclose it.

## 3. Consent materials (draft text — English)

> **Update 2027-01-01 (lead):** a machine-drafted Bangla translation of §3.1–3.2 now exists at [consent-bangla-draft.md](consent-bangla-draft.md) with a reviewer checklist. An independent **AI** fidelity review then found 19 defects — including a narrowing of "AUST does not see this study" to "does not see its results" — and all were corrected the same day. **Both passes are AI:** the corrections are themselves unreviewed, the requirement below is unchanged, and the §10 checkbox stays unticked.
>
> **Bangla version: REQUIRED, DOES NOT EXIST YET.** A Bangla translation of §3.1–3.2 must be prepared and reviewed by an independent fluent Bangla reader before any session is offered in Bangla. Until it exists, a session may run with the English form plus a Bangla-fluent facilitator who explains it orally — that fallback is weaker than written consent in the participant's stronger language and must be noted per session. Bangla notices and mixed-language documents are documented realities at Bangladeshi universities (BD-18, BD-A05), so consent must be available in the participant's chosen language, not assumed English. GAP tracked in §10.

### 3.1 Information sheet (draft text, read to/with the participant)

> "You are invited to take part in a voluntary study about how AUST students manage their class schedules, attendance and reminders. The study is run by [owner name], an independent developer, researching a planned free study-companion app. It is **not** a university activity: AUST does not run, approve, or see this study, and nothing here affects your studies, grades, or standing.
>
> What happens: a 20–30 minute conversation and, if you agree, a short observation of you using your own phone the way you normally do. Nothing is installed on your phone.
>
> What we note down: what you tell us and what we see you do; broad facts like your year, department, whether you commute, and what kind of phone you have; and timings of short tasks.
>
> What we never collect: your name, student ID, grades or results, IUMS login or password, home address, location, or any photo of a document that identifies you or anyone else. Any document sample you choose to show us is masked before anything is kept.
>
> You may skip any question, stop at any time, or withdraw afterwards — anything already noted can be struck out on request. There is no payment and no penalty either way.
>
> Notes are stored without your name, using a code, in a private, access-controlled place, and destroyed 90 days after the final report [retention period to be confirmed with the owner before the study starts]. Only anonymised, grouped findings are written up. You can contact [owner contact] to ask anything or to withdraw."

### 3.2 Consent record (form the participant signs — paper or digital)

Fields: pseudonym code (P01…, assigned by the facilitator, never the name); date; place; session parts consented; session language; participant signature; facilitator signature. Each optional line is initialled separately:

- I have read (or had read to me) the information sheet in a language I understand.
- I take part voluntarily, unpaid, and can stop at any time.
- I understand what is collected and what is not collected, as listed.
- *Optional, per document:* I agree to share this specific document sample, shown to me first, with identifying content masked.
- *Optional:* I agree to audio recording of this session only. (Video and screen recording are not planned; any recording beyond this line needs a fresh consent.)
- *Optional:* I agree to be asked about the 1–2 week diary follow-up.

Recording default is **off** — no audio/video by default; recording only with the separate explicit line above (bangladesh-students.md consent paragraph).

### 3.3 Bangla/English facilitation

Session language is the participant's choice (screening §2.2 Q5). The facilitator must be fluent in the session language, or an interpreter joins who signs the same confidentiality terms. Questions may be asked in either language; key factual answers — especially the attendance-percentage belief (§4.D2) — are recorded verbatim in the original language with an English gloss, since the exact number matters to the policy-conflict question.

## 4. Interview guide (20–30 minutes, behaviour-first)

**Order is fixed:** all behaviour questions (A–H) are asked before any concept, capability card or product mention; only §4.I (optional final block) may reference product ideas, and only after A–H are complete (bangladesh-students.md Q9 convention). Interviewer discipline:

- Ask about the **last real occasion**, not habits, ideals or frequency estimates.
- Never name an app, feature, channel or competitor unless the participant names it first.
- Record exact words for beliefs and numbers.
- Do not correct answers during the session (including the attendance figure — see D2 debrief note).
- Probes are open ("then what?", "how did that turn out?"), never leading ("was it hard?", "do you wish an app did this?").

Time budget (indicative, not rigid): warm-up 0–2; A–B 2–10; C–D 10–18; E–G 18–24; H 24–28; optional I 28–30.

**A. Recent real behaviour (the core)**
- A1. "Think of the last time you needed to know your next class — the time or the room. Where were you, and what exactly did you do?" Probes: "then what?"; "how did that work out?"; "roughly how long did it take?"
- A2. "And the last time you were on campus between two classes — how did you know where to go next?"
- A3. "When did a lookup last go wrong — wrong room, wrong time, a change you missed? What happened then?"

**B. Current tools and workarounds**
- B1. "Today, what do you use to keep track of classes? Show me, without anything personal on screen, if you're comfortable." (bangladesh-students.md Q6)
- B2. "What have you tried and stopped using? Why did you stop?"
- B3. "When your system is wrong or out of date, what do you do?"
- B4. "Is there anything you'd never replace with an app? Why?"

**C. Routine circulation in their section (channels — desk status UNKNOWN)**
- C1. "How did this semester's routine reach you? Who shared it, and in what form?" Probe chain: "where did they get it?"; "where does the official version live?"; "do you keep your own copy?"
- C2. "Has your section's routine changed this semester — rooms, teachers, added or dropped classes, cancellations? How did you find out each time?"
- C3. "What does your class representative do to keep the section informed?" (OP-06 evidence; do not suggest any tool.)
- C4. Only if IUMS comes up, else after C1: "You use IUMS for results [BD-A05] — does it also show your routine or notices?" (IUMS student-facing capabilities are UNKNOWN — AU2-20; this is a factual question, not a product prompt.)
- C5. "What do you call the current term/semester?" (semester-label check, aust-context-r2.md addition 5; AUST labels run a year behind calendar time — AU2-11/AU2-12.)

**D. Attendance practices and rule understanding (policy-conflict salience)**
- D1. "Do you keep track of your attendance in any way? How, exactly?" (The method is UNKNOWN — notebook, register photos, spreadsheets are hypotheses, strategy-validation-r2.md OP-03.)
- D2. "What attendance percentage does your department require to sit for finals?" **Record verbatim. Do not confirm, deny, or mention 70 or 60 first** (aust-context-r2.md addition 3). Probes: "where did you learn that?"; "is it per course?"
- D3. "What happens with attendance when a class is cancelled, or a teacher doesn't take a class?" (state-model evidence: cancelled/unknown classes — OP-03.)
- D4. "When you're unsure whether you've crossed a line, what do you do?"
- Debrief note: after D is fully answered, the facilitator **may** (outside the data) tell the participant that AUST's own pages currently state both 70% and 60% (AU2-01/AU2-02), as a factual courtesy. Anything said after this prompt is debrief, not answer data, and is logged separately.

**E. Reminder/alarm habits and failures**
- E1. "What reminders or alarms do you set for classes? Which do you actually keep on?"
- E2. "When did a reminder or alarm last fail you — arrived late, or not at all? What did you do?"
- E3. "Which notifications have you turned OFF on your phone, and why?" (bangladesh-students.md Q8.)
- E4. "If you miss a few days of keeping track of something, how do you catch up?" (J9 recovery.)

**F. Language preference**
- F1. "Which language are your university notices in — and which do you actually read them in?"
- F2. "If a study app existed, which language should it use? Is that the same choice for numbers and dates?" (Bangla digits appear in notices — BD-18; preference UNKNOWN, OP-09.)

**G. Device/data constraints**
- G1. "Tell me about your phone — its age, storage, battery on a class day."
- G2. "What happens when you run out of data mid-day? Which things stop working?"
- G3. "What happens to your class materials when you change phones — where do they live?" (portability/backup — J10.)

**H. Change wish (open)**
- H1. "If you could change ONE thing about how you manage classes, attendance and exams, what would it be?"
- H2. "What should I have asked that I didn't?" (bangladesh-students.md Q10.)

**I. Optional final block — neutral capability cards (only if owner approved; separate consent not required but separate labelling is)**
Randomized cards: next-class view; routine review/import; attendance; exams/deadlines; study tools; transport; optional character/mascot. "Which two would you try first? Which would you hide? Why?" Plus the BYOK question, never asking for a key: "Would you ever use an optional feature that sends a document to a cloud service you choose, at your cost? Why or why not?" (adapted from bangladesh-students.md Q9.) Card answers are **preference data, weaker than behaviour**, and are weighted accordingly (§9.4).

Notes are coded per the bangladesh-students.md analysis categories (behaviour / trigger / workaround / failure / cost / solution) — see §9.2.

## 5. Contextual task observation script (watch, don't ask)

Runs after the interview (same session or a second one, by participant choice), on the participant's own phone, in their normal environment. The facilitator says only the task line and post-task clarifiers; during a task all help requests are refused with "just do what you'd normally do". **Failure is data.** Never demonstrate, never hint at a faster path.

### Task 1 — Next-class lookup (the OP-01 falsifier observation)

Setup: participant as they normally are (standing between classes is realistic if feasible), phone in its normal state.
Instruction: "In a moment I'll ask you for your next class — the time, the room, and what it is. Use whatever you'd normally use. Ready? Go."
Facilitator records silently:
- tools/steps in order (gallery photo, messaging group, PDF, IUMS, app, memory, asks a friend…)
- time in seconds from "go" to a confident answer (stopwatch)
- errors: wrong page, stale photo, wrong section page, scroll-hunting, retry
- workarounds: asking someone, checking multiple sources, giving up
- final confidence: "how sure are you?" (1–5)
- if the answer is "I already know it by heart" — record that as a valid finding (memory is the incumbent), then ask them to verify it the way they would if unsure, and time that too.
Post-task, only: "what made that easy or hard?"

### Task 2 — Information source walk (aust-context-r2.md addition 1)

Instruction: "Show me — don't send it — where your current routine, or your last exam notice, lives on your phone or online."
Record: the system it lives in (IUMS, Drive link, gallery, messaging group, notice-board photo, paper), visible staleness, retrieval time. With the per-document optional consent (§3.2): capture a **masked** sample — teacher names, roll/section identifiers and anything personal covered before capture — for the synthetic import corpus (bangladesh-students.md corpus plan: ≥20 examples target; synthetic-first).
**IUMS boundary (aust-context-r2.md addition 6):** if the participant opens IUMS, everything on screen is sensitive. Never request credentials; never photograph unmasked; redact before any note leaves the session, or decline the sample.

### Task 3 — Scanned-document comprehension (aust-context-r2.md addition 2)

Material: a study-made synthetic scanned-style routine/exam document, built in advance, with **no real names or PII**.

> **Update 2027-01-01 (lead):** both halves now exist — a clean-text routine grid and a scanned-style exam document with a hand-authored noisy OCR text layer, plus an image-only variant. Generators, provenance and limits at [../corpus/README.md](../corpus/README.md). Task 3 can now probe the OCR-value question, but the noise is **invented, not sampled from real scans**, so a result measures friction with a plausible scan, not with AUST's actual scanner output. Real-document validation stays open (OD-10).
Instruction: "Find your section's room [or: exam seat] in this document, on your phone."
Record: time; zoom/pinch behaviour; whether they invoke any OCR or translation app; errors; give-up. Purpose: measures whether OCR-grade import addresses a real friction (feeds OP-02's import half — desk status: import accuracy entirely untested).

### Observation record (one row per task)

Pseudonym | task | date | tools/steps in order | time (s) | errors (count + type) | workarounds | confidence 1–5 | key remarks verbatim (non-identifying) | consent scope used.

## 6. Later prototype usability protocol (GATED — not runnable now)

**Runs only after G2 produces prototype(s).** G2 is NOT STARTED (phase2-synthesis.md §5), but `docs/planning/G2_RESEARCH_BRIEF.md` now **exists** (see the reconciliation note at the end of this file). **Task-script wording is governed by the G2 brief's T1–T5**; this section binds measures, consent and participant policy, referencing rather than duplicating. Where earlier drafts of this section listed mascot-variant gates or bus tasks, those live elsewhere: mascot preference testing belongs to the G2 brief's separate mascot track (never inside usability task timing), and bus/transport remains an optional interview-guide topic. The 6–8 figure below is the **later-round usability** target; the interview+observation round target is 6–10 (§2.1), with the 8–12 draft discrepancy flagged for owner sign-off.

Participants: 6–8 consenting adults per initial round (bangladesh-students.md usability section), recruited through the same owner-approved channels and consent process as §2–§3, with fresh consent per round (returning participants allowed but recorded).

Base task list (already specified in bangladesh-students.md § "Usability protocol"): cold start with no sign-in to next-class; two-section routine import with a deliberately uncertain date/time; changed/cancelled class updated for one occurrence while the recurring template is retained; attendance mark + estimate vs policy explanation; exam inspection, reminder mute, mascot dismissal; optional bus info; offline repeat; TalkBack/large-text/reduced-motion checks. Two W3 additions below.

**W3 addition 1 — missed-week recovery task:** "You haven't opened the app for a week; get back to trusting what today shows." Measures: time, errors, whether they trust the displayed state, data intactness. Maps to J9 / OP-01.
**W3 addition 2 — attendance denominator comprehension task:** after marking several classes, ask: "how does the app compute your percentage — what counts in the total?" Then: "set your own attendance target and tell me whose number that is." Pass requires understanding that (a) the denominator is the app's recorded classes, not an official count, and (b) the target is user-set, not official — mandatory given the AU2-01/AU2-02 conflict (OP-03: eligibility framing demoted to self-entered target).

Measures and proposed gates (from bangladesh-students.md; adjust only BEFORE testing, with owner sign-off; **never lowered after observing results** — explicit rule there):
- time-to-next-class (cold start, post-setup): target median ≤10 s — the threshold used in the OP-01 falsifier (strategy-validation-r2.md §3, OP-01)
- import correction accuracy: detection of planted uncertainty; **0 silently accepted wrong date/time** in the scenario
- attendance denominator comprehension: ≥80% pass (aligned with the bangladesh-students comprehension gates)
- missed-week recovery: no data loss, no wrong-state trust (W3-proposed target; owner sets the number pre-test)
- unassisted completion ≥80% on core tasks; perceived calm/confidence 1–5 per task; mascot variant must not degrade time or calm vs the no-character control (OP-08)
- accessibility: no blocker for a participant's supported assistive setup

Think-aloud consent: a separate explicit opt-in at consent (§3.2 recording line covers audio; think-aloud itself is prompted, not recorded, unless that line is ticked). Participants may decline think-aloud and still take part (silent observation then). Prompts are neutral: "keep telling me what you're looking at" — never feature names.

Accessibility checks (mandatory every round, not optional): ≥1 session on a participant's own assistive setup (TalkBack / large text) if such a participant is recruited; facilitator verifies contrast of core screens against WCAG AA; reduced-motion setting exercised; airplane-mode repeat of the core tasks (offline floor, OP-09). Failures are recorded as findings (SV rows), not as GitHub issues, until the owner approves an implementation plan (bangladesh-students.md rule).

## 7. Optional diary study template (1–2 weeks, opt-in, anonymised)

Offered at the end of a completed session, never as a condition of participation. The participant keeps a simple daily card on paper or in their own notes app — nothing is installed (no product exists). Target effort: ≤2 minutes/day.

Daily card (one line each):
1. Date. Did you look up your next class today? How many times, and what did you use?
2. Time it took: under 10s / 10–30s / 31–60s / over a minute / didn't check.
3. Any change or cancellation today? How did you find out?
4. Did you record attendance? How much friction (1–5)?
5. Did any reminder/alarm fire? Useful or not?
6. Notices seen today: Bangla, English, or both?

Return: the participant photographs their own cards with anything identifying removed, or reads entries aloud; the facilitator stores anonymised text only. The participant may skip any day or stop entirely.
Analysis: aggregate only — lookup frequency as n/N days, changes per participant-week, friction median and range, reminder usefulness counts; no extrapolation. The report must state the response rate and which days are missing. Retention and anonymisation follow §8.

## 8. Data handling and ethics

1. **Anonymisation scheme.** P01…P10+ pseudonyms assigned at consent (bangladesh-students.md). The pseudonym↔identity key is kept only by the facilitator (owner), stored separately from all notes, and destroyed at the retention deadline. Notes carry broad characteristics only (year band, department, commute type, device tier, language preference) — never name, student ID, or a section number that could combine to identify. Verbatim remarks are checked for identifying content before storage; teacher names from public documents are not reproduced in study notes (aust-context-r2.md convention).
2. **Storage.** Anonymised notes, consent records and masked samples live in an owner-approved, access-controlled location — NOT the public GitHub repo (bangladesh-students.md).
3. **Retention.** Proposed 90 days after the final report, to be confirmed with the owner **before** the study starts (bangladesh-students.md). At the deadline: notes, key and samples are destroyed; anonymised aggregate observations (SV rows) may be retained. No personal schedules are retained beyond the study — only masked format samples covered by per-document consent.
4. **Hard prohibitions, binding on every session** (RESEARCH.md, GROWTH.md, aust-context-r2.md):
   - no IUMS credentials, no login bypass, no institutional scraping (aust-context-r2.md IUMS boundary; strategy-validation-r2.md non-goals)
   - no grades/GPA values, no results screens
   - no location, no precise addresses
   - no schedule images with identifying content; masked samples only, per-document consent
   - no personal API keys (GROWTH.md measurement rules)
   - no health or diagnosis questions (bangladesh-students.md)
   - no audio/video recording by default — separate explicit consent each time
5. **Bangla/English facilitation.** Per §3.3: session in the participant's chosen language; fluent facilitator or a bound interpreter.
6. **IRB-equivalent review — UNKNOWN.** Whether AUST requires formal institutional/ethics approval for a non-interventional, voluntary, product-discovery study of adult students is unknown: nobody at AUST has been asked (zero contacts to date). The owner must determine this **before** any outreach (§10). If formal approval is required, recruitment waits for it.
7. **Minors.** No under-18 enrollment (bangladesh-students.md; screening §2.2 Q2).
8. **Voluntariness.** No coercion via classmates, CRs or teachers (§2.3); unpaid and penalty-free (§2.4); this is product discovery, not a university assessment (§3.1).

## 9. Analysis plan

### 9.1 SV evidence rows

This protocol defines the **SV-##** ID family for student-validation evidence (checked 2026-12-29, repo-wide: no SV-prefixed IDs exist anywhere else; the only occurrences are this file's scheme definition, and zero SV evidence rows exist). One row per observation cluster, following the RESEARCH.md evidence-ledger conventions:

`SV-## | date | pseudonym + session type (interview / observation / usability / diary) | observed statement (verbatim where consented, else paraphrase — marked) | fact vs inference | limitation | linked hypothesis (OP-## and/or J#) | follow-up`

Rules: no SV row may exist before a signed consent record for that session; zero SV rows exist as of 2026-12-29; SV rows carry no participant identifiers beyond the pseudonym.

### 9.2 Coding

Categories: behaviour / trigger / workaround / failure / cost / solution (bangladesh-students.md analysis section). Where feasible, a second coder independently codes the de-identified notes; disagreements are logged, not averaged away (AGENTS.md: reviewers must not approve their own work). Hypotheses and falsifiers are cited from [strategy-validation-r2.md](strategy-validation-r2.md) §2–3 and §8.

### 9.3 Hypothesis mapping and falsifiers

| Hypothesis (strategy-validation-r2.md) | Protocol source | Falsifier / decision rule (per strategy-validation-r2.md §3) | Notes |
|---|---|---|---|
| OP-01 next class instantly | §4.A; §5 Task 1 | If median ≈ ≤10 s with near-zero errors and stated satisfaction across 6–10 students → the daily surface is parity, not value; differentiate on setup cost, trust, breadth | medians from 6–10 are directional |
| OP-02 manual vs import | §4.B, §4.C; §5 Tasks 2–3; §6 import task | Students with CR access never choose personal entry → import demand is niche; import accuracy is separately governed by the ≥20-example corpus test (bangladesh-students.md) | corpus plan referenced, not duplicated |
| OP-03 attendance | §4.D; §6 denominator task | ≥6 of 8–10 reject per-class logging as more work than value → only the calculator/forecast survives, not the log | D2 verbatim beliefs measure the real-world salience of the AU2-01/AU2-02 70/60 conflict |
| OP-04 reminder reliability | §4.E; §7 card 5 | Merged into OP-01/02 acceptance criteria; its device bench test (Doze/battery) is separate from this protocol | — |
| OP-05 v1 modules | §4.H (indirect only) | Decided primarily by owner v1 data + G0, not this protocol | — |
| OP-06 section sharing | §4.C | CRs refuse a second system, or recipients reject peer-shared templates as unofficial → dies as an acquisition lever; setup cost must be solved individually | direct CR interviews are a separate, explicitly owner-approved extension (bangladesh-students.md "ask class representatives later") |
| OP-07 campus transit | §2.1 bus riders; §4 departure probes if raised | The departure decision is simply "class time minus fixed travel" with no route lookup → no daily job | AU2-18/19 grounding |
| OP-08 mascot | §6 matched-task with no-character control | Mascot variants add task time or reduce perceived calm vs control → off by default or dropped | G2 design variable; not tested in this round's interviews |
| OP-09 bilingual / accessible / low-data | §4.F, §4.G; §6 accessibility checks | TalkBack/large-text/low-end failures → floor not met (quality failure, not hypothesis death); students reject a Bangla UI → bilingual scope reduces to notice-reading | — |
| OP-10 free + organic growth | §4.B, §4.I; §7 | Students satisfied with a free incumbent (photo, existing app) show no switching intent at zero price → "free" alone moves no one; the growth thesis rests on setup cost and execution | growth-at-scale transferability stays UNKNOWN regardless of this protocol |

### 9.4 Evidence weighting

Behavioural observation (§5) outranks interview self-report (§4), which outranks card preference (§4.I). Every SV row states its evidence type. Card rankings are preference data only and never cited as behaviour.

### 9.5 Sample-size honesty

6–10 is **directional, not statistical** (RESEARCH.md). Report every frequency as n/N in this sample; no campus-wide or national extrapolation (RESEARCH.md: "Do not generalize from one institution"); no percentages without denominators (bangladesh-students.md survey rules); task times as median + range. Expand by 5–8 per iteration (bangladesh-students.md) only when findings contradict, and state the reason. Every report states the recruitment-channel mix and selection bias (§2.3) as a limitation.

### 9.6 Recording results

Findings are written to a post-execution file (`docs/research/<run-date>/student-validation-findings.md`) holding SV rows, the consent-process description, participant count, and limitations — mirroring the bangladesh-students.md reporting rule. Gate impact flows only through independent audit (AGENTS.md; bangladesh-students.md audit handoff); until real validation exists, G1 remains CONDITIONAL (phase2-synthesis.md §5), and missing validation caps gate confidence below Excellent (RESEARCH.md).

## 10. Execution checklist (everything true on day 1 — before ANY outreach)

Owner and authorisation:
- [ ] Written owner authorisation to recruit: cohort size confirmed (**6–10 per this protocol vs 8–12 per the earlier bangladesh-students.md draft — owner picks one**), approved channels listed by name, session language policy, whether §4.I cards and §7 diary are in round 1
- [ ] AUST institutional-approval question answered — currently UNKNOWN (§8.6)
- [ ] Retention period confirmed in writing (proposed: 90 days)
- [ ] Storage location named and access-controlled, off the public repo (§8.2)

Consent materials:
- [ ] English information sheet + consent record final-reviewed by someone other than the author (AGENTS.md reviewer rule)
- [ ] **Bangla consent translation prepared AND reviewed by an independent Bangla reader — still a GAP** (§3). Draft prepared 2027-01-01 at [consent-bangla-draft.md](consent-bangla-draft.md); the independent-reader review half is outstanding, and the reviewer must not be the session facilitator

Scripts and materials:
- [ ] Interview guide (§4) printed; facilitator rehearsed in non-leading, last-occasion technique
- [ ] Observation record form (§5) and stopwatch ready
- [ ] Synthetic scanned-style document built for §5 Task 3 — no real names/PII. **Built 2027-01-01:** clean-text routine grid, scanned exam with noisy OCR text layer, and image-only variant ([../corpus/README.md](../corpus/README.md), reproducible generators, verified). Noise is hand-authored, not sampled from real scans
- [ ] Capability cards prepared in randomised order (only if §4.I approved)
- [ ] Diary card template prepared (only if §7 approved)

Facilitation and tooling:
- [ ] Facilitator (and backup) named; Bangla/English fluency confirmed, or interpreter signed to the same confidentiality terms
- [ ] Pseudonym assignment sheet and a separate, access-controlled location for the pseudonym↔identity key
- [ ] Redaction tooling for document samples (masking happens before any capture leaves the session)
- [ ] Withdrawal contact (owner) printed on every consent form
- [ ] Anonymised recruitment log template ready (channel + referrer, no identifiers)

Explicitly NOT runnable on day 1:
- [ ] §6 prototype usability — blocked: G2 prototypes do not exist (G2 NOT STARTED, phase2-synthesis.md §5); `G2_RESEARCH_BRIEF.md` exists — §6 is reconciled with its T1–T5 (see reconciliation note); usability rounds start only after G2 concepts and owner authorisation
- [ ] §5 Task 3 — blocked until the synthetic document is built; §5 Task 2 samples — blocked until per-document consent wording is owner-approved

Standing rules on every page of execution material: **zero participants exist until a consent record is signed; nothing is a result until an SV row exists with a signed consent behind it; no outreach without the owner's written authorisation.**



## Reconciliation note (lead, 2026-12-29)
§6 was drafted in parallel with Workstream W2 and states "G2 NOT STARTED; no G2_RESEARCH_BRIEF.md found". That statement is stale: `docs/planning/G2_RESEARCH_BRIEF.md` exists since W2 completed (three IA direction briefs, corpus spec, task scripts T1–T5). The usability protocol's gated status is unchanged (blocked until the owner authorises G2 and recruitment), but the G2 brief is now the reference for task scripts and the synthetic corpus; the two documents should be read together. Recorded here rather than silently edited.
