# Architecture — 2.0.0

One runtime Lua file, AutoEnchanter/AutoEnchanter.lua, plus TOC and icon. No libraries, customer modules, custom GUI, recurring polling, hooks or timers. The native right-click menu integration is retained.

## Flow
- ADDON_LOADED binds AutoEnchanterDB, preserves valid whitelist phrases and existing boolean debug/popup preferences, sets enabled=false, rebuilds normalized hash lookup.
- PLAYER_LOGIN initializes full-name/GUID identity and modern menus; PLAYER_ENTERING_WORLD refreshes identity only.
- CHAT_MSG_CHANNEL accepts stable zone IDs 1/2 (General/Trade); SAY/YELL also accepted. Secret values guarded before access. Filter self, normalize exact phrase, hash lookup, seven-second name cooldown, native group eligibility checks, C_PartyInfo.InviteUnit(raw author). No new work in pre-invite path for retired features.
- After the call, bounded ephemeral caches support learning (2048 names, 900 seconds) and anti-spam. Neither is saved. No customer history or timing measurements.
- ADDON_ACTION_BLOCKED/FORBIDDEN for this addon and an invite action latch automatic calls off for this session. No retry or bypass. Void native call is not delivery proof.

## Persistence
Active fields: whitelist array, enabled, debug, popupEnabled. Existing unknown keys including customerLedger are preserved without inspection or modification. Old bans and all group/business settings are inert. Do not import a player's personal SavedVariables into the repository.

## Validation
scripts/test.sh runs the current core suite on Lua 5.1/5.4. scripts/package.sh validates all Lua files listed in TOC, ZIP and Forever metadata. Retired modules and their suites remain available in tag v1.6.5; no longer part of runtime or current tests. Historical test counts are not comparable to this smaller feature set.
