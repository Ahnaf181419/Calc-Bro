# Skills and capabilities — research rounds 1–2
2026-12-29 (round 1), 2026-12-29 (round 2, this session). Scope: desk research, repo read, G0 baseline execution and planning documentation only. No external skills downloaded/installed/executed.

| Capability | Status/source | Verification / scope |
|---|---|---|
| Web research | Available (round 1: ChatGPT web search connector; round 2: websearch/webfetch tools) | Searches and original source fetches; links and dated evidence in reports; no private data or paid access |
| GitHub | Connected GitHub plugin (round 1); gh CLI authenticated (round 2) | Read repository/branch/file/PR metadata, planning-branch commits and push; no code or main write |
| Swarm | Available; round 1: three subagents plus lead; round 2: six parallel research subagents + separate independent audit subagent, non-overlapping write paths (see PHASE2_PLAN.md) | Author/reviewer separation per artifact; subagent independence = separate sessions, not distinct human reviewers (recorded limitation); final G1 decision not elevated |
| Flutter/Dart | Round 1: not installed. Round 2: installed at /home/frostflux/development/flutter/bin | G0 baseline (version/pub get/analyze/test) executed this session; read-only with respect to source and dependencies; build artifacts not committed |
| Browser/device testing | Not used | Desk listing inspection is not an installed-app usability test; no hands-on competitor installs |
| Specialist UX/prototyping and architecture skills | Deferred pending relevant gate | Discover official maintained skills before use, record license/version/checksum and review scripts before install; do not install arbitrary skills |
| deep-research skill | Considered, not loaded | Repo's own RESEARCH.md protocol + PHASE2_PLAN.md govern this round (project instructions take precedence); generic narrative-report workflow does not fit the evidence-ledger format |
| Subagent model selection | Available; used on 2026-12-29 | Round-2 research ran on the session default model; that default then hit a 5-hour usage limit, so the independent audit was relaunched on `minimax/DeepSeek-Flash` (owner directed use of remaining MiniMax quota). `minimax/MiniMax-M4-Highspeed` is listed by the models tool but the runtime rejected it ("unknown model", error 2013) — do not rely on it. `minimax/MiniMax-M3.1-Flash` remains an untested fallback. Lesson recorded: agent sessions can be terminated mid-run by usage limits — brief auditors to write output incrementally |
| websearch | Unavailable this session (HTTP 402 billing error, all attempts) | webfetch on direct URLs worked throughout; round-2 methodology notes record the outage and resulting discovery limits |

Cloud capabilities are managed runtime tools, not repo-distributed SKILL.md packages; no external package/version/license claimed. See SKILLS.md governance. No new project skill required for this desk round; use available capabilities and documented manual research procedure.
