# AutoEnchanter — WoW Forever

[![Latest release](https://img.shields.io/github/v/release/Pircuremix/AutoEnchanter-Forever)](https://github.com/Pircuremix/AutoEnchanter-Forever/releases/latest) [![Lua regression tests](https://github.com/Pircuremix/AutoEnchanter-Forever/actions/workflows/tests.yml/badge.svg)](https://github.com/Pircuremix/AutoEnchanter-Forever/actions/workflows/tests.yml)

A lightweight whitelist-only automatic invitation addon for **World of Warcraft: Forever**, interface 16001. Original author: Sleepy. Source version: **2.0.0**.

[Latest release](https://github.com/Pircuremix/AutoEnchanter-Forever/releases/latest) · [WowUp guide](docs/WOWUP.md) · [Documentation](docs/README.md) · [Changelog](CHANGELOG.md)

## What it does

- Immediately requests a native party invitation when General, Trade, Say or Yell chat matches a saved whitelist phrase after conservative normalization.
- Preserves full Forever character names, native eligibility checks, secret-value safeguards and the seven-second per-player anti-spam cooldown.
- Learns phrases through the native right-click player menu, including while AE is off.
- Starts OFF at each login/reload; zoning does not reset it. Debug mode simulates without inviting.
- No customer tracking, trade accounting, automatic bans, guild whispers, welcomes, raid conversion, custom settings, dashboard or minimap button. No customer tracking hooks or timers.

Matching is normalized exact equality, not a substring or broad fuzzy match. Punctuation, specified filler words, supported aliases and gold amounts are normalized. Distinct enchants and stat amounts remain distinct.

## Install or update

Select Forever in WowUp and import https://github.com/Pircuremix/AutoEnchanter-Forever. Refresh and update; close and restart WoW. Alternatively extract the named release ZIP into Interface/AddOns. Do not install the source archive. Keep the SavedVariables file. If stale old modules remain after manual extraction, replace only the addon installation folder, not WTF.

## Commands

Both /ae and /autoenchanter work.

| Command | Function |
|---|---|
| /ae on or /ae enable | Enable automatic invitations |
| /ae off or /ae disable | Disable automatic invitations |
| /ae add <phrase> | Add whitelist phrase |
| /ae remove <index or phrase> | Remove whitelist phrase |
| /ae list or /ae database | List the saved whitelist in chat |
| /ae test <phrase> | Test matching without inviting |
| /ae debug [on/off] | Toggle or explicitly set simulation mode |
| /ae popup [on/off] | Toggle or explicitly set native right-click whitelist learning |
| /ae status | Current enable, debug, popup, whitelist size and session block state |
| /ae diagnostics or /ae diag | Version and native API availability |
| /ae | Help |

To learn from chat, right-click the player's name and choose Add to Auto Enchanter whitelist. The option uses the most recent eligible cached message from that full name, expires after 15 minutes, and requires popup enabled. Use /ae add if the menu API is unavailable.

## Saved data

The account-wide WTF/Account/<account>/SavedVariables/AutoEnchanter.lua still stores AutoEnchanterDB. Valid whitelist phrases and existing debug/popup preferences are preserved. The enabled field always resets to false at initialization. Old customerLedger and retired feature settings are left intact but are never read or updated by 2.0.0. Old bans do not affect invites. Back up the file before updating; never upload private SavedVariables to GitHub.

## Quick live test

Run /ae diagnostics, /ae list, /ae debug on, /ae on. Test a whitelisted request with a consenting player, then /ae debug off to enable real requests. Verify full names, cooldown, native right-click learning while off, and OFF after /reload. A native call is not confirmation of server delivery; if Blizzard blocks the native invite action, AE stops automatic calls for the session and tells you to use native controls. See [live checklist](docs/verification/LIVE-CHECKLIST.md). Automated tests use mocked APIs, not a real Forever client.
