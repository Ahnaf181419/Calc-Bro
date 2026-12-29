# StudyBro — repository instructions for humans and coding agents

## Mission and non-negotiables
Build an original, calm, delightful, useful daily companion for university students. Launch Android first (keep iOS compatibility planned), prioritize Bangladeshi university students before global expansion, and prefer device-local document extraction with optional user-supplied API credentials. No paid backend is planned at launch. The product is free; prioritize repeat use, trust, and student value over monetization, engagement tricks, feature count, or speculative infrastructure. Preserve offline access, privacy, user agency, data integrity, and accessible experiences. Aim for a product that can serve millions while keeping it practical for 10–15 users. This is an independent design, not a clone.

## Read before acting
1. Read this file, applicable nested AGENTS.md, README, existing docs and code; inspect git status, branch, build tools, and existing issues.
2. Read docs/planning/START_HERE.md, STATUS.md, RESEARCH.md, DESIGN.md, ARCHITECTURE.md, GROWTH.md, AUDIT_AND_ISSUES.md, SKILLS.md and relevant approved artifacts. Read the supplied original app sketch and APP_GUIDE.md if accessible; request them if missing.
3. Discover tools, skills and constraints; read the relevant SKILL.md before use. Run no untrusted downloaded script. Maintain the skill registry.
4. Check STATUS.md. The initial status is PLANNING / DRAFT. No product implementation, dependency changes, schema migrations, deployment, issue creation, or release changes until the corresponding gate and owner approval. Research/prototype artifacts may be created in planning directories or isolated prototype branches, not shipped product code.
5. The existing studybro-v2 draft PR #1 is exploratory, not an approved redesign. Audit it; adopt, revise or discard individual changes on evidence. Never silently merge it or modify main.

## Agent collaboration
Use swarm/parallel agents where supported: research, student UX/interaction, visual/mascot identity, architecture, privacy/security, accessibility/QA, and an independent critical audit. Assign one accountable lead, a specific brief, artifact path, inputs and output schema per agent; isolate work in worktrees/branches or non-overlapping files. Never let several agents edit the same file. Reviewers must not approve their own work. If agent delegation is unavailable, document that and perform sequential role-separated reviews; do not claim independence that did not occur. Do not invent evidence, tool capabilities, user research or audits.

## Planning and decision hygiene
- Use evidence IDs and traceability from user problem -> requirement -> design -> ADR -> acceptance tests -> issue -> PR.
- Keep research sources dated, factual findings separate from inference, and decisions with alternatives, why, tradeoffs and owner sign-off. Mark unknowns / assumptions / provisional proposals. Ask the owner when a product, privacy, budget, platform or strategy decision matters.
- Do not finalize plans until the Excellent acceptance gate in AUDIT_AND_ISSUES.md is met independently and the owner explicitly approves the reviewed revision. Scores without reproducible evidence do not count.
- Keep planning changelog, decision log, risk register, audit reports and status current; never erase rejected alternatives or unresolved risks. Commit at coherent checkpoints; never push directly to main, force-push, merge, deploy, release, spend money or expose user data without appropriate authorization.
- Reuse sound existing code; rebuild components only when evidence and migration plan justify it. No unjustified framework rewrite. Never overwrite, delete or migrate existing user data destructively.

## Development when authorized
Flutter / Dart, Provider, GoRouter and JSON SharedPreferences currently exist. Confirm actual repo and supported toolchain first. Keep feature code consistent with existing layers; evolve boundaries via approved ADR. Follow accessibility, localization, low-end-device and performance budgets; secure secrets server-side only; no unnecessary tracking, advertising, sign-up or internet dependency. Keep imports and IDs stable where compatible.
- Baseline: flutter --version; flutter pub get; flutter analyze; flutter test; platform build(s) as supported; git diff --check. Record exact commands/results, tool versions and unavailable validation. Do not say tests passed without observed output. Do not change dependency versions merely to hide baseline failures.
- Each issue gets a scoped branch, red/green tests where applicable, safe migrations/rollback, screenshots or recordings for UI, and independent code review. Update changelog/docs; link acceptance evidence and issue. No unrelated changes, binary build products, secret material, or generated clutter in Git.
- No automatic merge or publication. Owner approves release, migration and production costs.
