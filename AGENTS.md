# Maintainer and AI contributor instructions

Read README.md, docs/ARCHITECTURE.md, docs/DATABASE.md, API-AUDIT.md, docs/WOWUP.md and latest release/verification records. Inspect the actual branch and source, not old chat summaries.

## Current scope (2.0.0)
The owner explicitly simplified AE to whitelist-only automatic invites. Do not restore business tracking, trade/acceptance hooks, guild automation, welcome messages, blacklist policies, raid conversion, performance counters, custom GUI or minimap button without explicit approval. Preserve the native right-click whitelist action, slash commands and account-wide whitelist.
- Normalized exact matching; no broad fuzzy/substring matching.
- Fast event-driven native invite with full name, secret-value checks, party eligibility and seven-second anti-spam. Do not bypass native restrictions or confirm/retry blocked actions.
- OFF at each login/reload; zoning preserves state. Debug simulates. Learning works while off.
- Preserve valid existing whitelist and debug/popup preferences. Leave unknown legacy SavedVariables fields intact and unused; no customer ledger reads/writes.
- Never publish real player data or SavedVariables. No redistribution license without owner approval.

## Release workflow
1. Stage complete changes on a branch, including TOC and tests in the same buildable commit. Check actual Forever APIs if changing them.
2. Run bash scripts/test.sh 5.1, bash scripts/test.sh 5.4 and bash scripts/package.sh locally if available or in branch CI. Inspect results. Do not disable validation.
3. Bump TOC and runtime version strings, update README, architecture, changelog, relevant docs, and docs/releases/vX.Y.Z.md plus index. Historical notes remain unchanged.
4. Promote only after successful branch checks. Verify publication workflow and uploaded ZIP/release.json before claiming published.
5. Add post-release verification under docs/verification/ with tested commit, CI links, exact counts, assets, resolved failures and outstanding live verification. No mock-as-live claims. Documentation-only commits need no version bump.

Previous versions and their historical source/test suites remain available by tag. Historical documents are not current implementation requirements.
