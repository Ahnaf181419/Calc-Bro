# Initial planning risk register (DRAFT)
These are hypotheses or preliminary observations; score impact/likelihood after evidence. Add owner, mitigation, test, status and residual risk; retain history.
| ID | Risk | Initial response | Status |
|---|---|---|---|
| R-001 | User growth claims based on vanity metrics | Dated evidence, unknown labels, no fake MAU | Open |
| R-002 | Visually attractive but cluttered or generic design | Student task testing, distinct concepts, accessibility | Open |
| R-003 | Mascot distracts or creates pressure | Optional; task-interference tests, reduced motion | Open |
| R-004 | BYOK credential exposure/provider charges | Secure storage, consent, provider policy and threat model, manual fallback | Open |
| R-005 | OCR errors create wrong reminders | Explicit review, local validation, uncertain data and dedup | Open |
| R-006 | Existing data lost during upgrade | Versioned copy/rollback, fixture-based migration testing, owner approval | Open |
| R-007 | Android alarms/widgets fail under permissions/battery/reboot restrictions | Official platform documentation, physical device tests, honest fallback | Open |
| R-008 | Premature scaling complexity creates cost/slow launch | Device-local first, evidence-based modular architecture, documented thresholds | Open |
| R-009 | No real student feedback | Recruit with consent or remain provisional; no fake validation | Open |
| R-010 | Unsafe third-party skills/dependencies | Inspect, pin, license, scope, verify before executing | Open |
| R-011 | Unapproved branch merge or issue duplication | Separate planning branch, gate and owner sign-off, dedupe GitHub backlog | Open |

| R-012 | Contradictory AUST attendance, assessment and honor criteria | Verify current program/term and authority; no official eligibility/skip advice or default preset; see AUST cross-check | High/open |
| R-013 | ClassCue and VarsityKotha overlap AUST scope; differentiation not demonstrated | Compare actual daily workflows, accuracy, privacy, accessibility, migration and user preference, not feature count | High/open |
| R-014 | Unrepresentative review selection and incompatible growth sources | Dated comparable snapshots, region and package IDs, independent sampling, mark missing or excluded data | Open |

## Round-2 additions (2026-12-29, evidence-linked; severity unratified pending independent audit)
| ID | Risk | Initial response | Status |
|---|---|---|---|
| R-015 | **Bangla on-device OCR has no documented ML Kit path** (lead-verified against the official v2 page); headline "photo import" would rest on untested Tesseract quality | Treat English/Latin import as the only documented on-device path; no launch-critical OCR promise until a device test on real AUST routines; manual entry remains the primary path | High/open |
| R-016 | ClassCue **advertises** the planned local-first stack for 58 BD universities incl. AUST (listing/site text verified; behaviour untested; AUST adoption UNKNOWN) — advertised-mechanism overlap removes novelty as a differentiator | Compete on demonstrated execution, ads posture, v1 breadth, import trustworthiness and accessibility; stop claiming novelty for OCR/attendance/sharing | High/open |
| R-017 | Campus-specific apps rot when their data feed stops (AustHub delisted, last update 2020, own description admits broken CGPA data; **delisting cause UNKNOWN** — consistent with the risk, not proof) | User-editable offline routine with effective dates/version, backup/restore, no dependency on an institutional feed for core value | Open |
| R-018 | AUST policy pages conflict (70% vs 60% attendance, marks, exam duration, improvement limits — both verified verbatim); academic rules page is empty | No official attendance preset or eligibility claim; attendance targets are user-entered and editable; request written Controller/Registrar confirmation | High/open |
| R-019 | v1 chart presents 3.50 as a Dean's List line while the official threshold is 3.750 (verified) | Relabel as a user-set goal in a later approved change; do not silently alter v1 behavior during planning | High/open |
| R-020 | v1 baseline is not green: `full_flow_test.dart` fails (155 pass / 1 fail) and v1 imports a freshly deprecated `material.dart` surface | Reproduce on a pinned toolchain; price the material_ui migration into G3; no code changes during planning | Open |
| R-021 | Exact alarms: OS revokes permission and force-stops the app; reboots cancel alarms; OEM background kills are unfixable at plugin level | User-granted permission with consent, boot receiver + persisted IDs, honest fallback (reminder vs alarm semantics), device testing before any promise | Open |
| R-022 | BYOK keys could leak via Android Auto Backup or restore orphaned; provider retention terms differ (Gemini unpaid tier uses content for improvement) | Keystore-backed storage with backup exclusion, explicit consent + fee disclosure, provider legal review before selection | Open |
| R-023 | Round-2 research was un-audited until the independent audit landed (2026-12-29, 10 findings: 2 High / 4 Medium / 4 Low, no fabrication); corrections applied to synthesis and source artifacts, **diff-scoped re-audit still pending** | Run the diff-scoped re-audit before any gate promotion or owner package; do not treat the lead spot-check file as audit evidence | High/open |
| R-024 | AUST schedule sources are heterogeneous (text PDF / image PDF / empty pages / 500 errors) and exam routines are noisy scanned notices | Per-department, review-first, version-aware import; tolerate absence; never present imported data as authoritative | Open |
