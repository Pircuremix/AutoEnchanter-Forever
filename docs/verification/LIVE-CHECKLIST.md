# Live acceptance checklist — v2.0.0

Pending live client verification. Back up SavedVariables; use consenting players.

| Test | Expected |
|---|---|
| Install via WowUp, restart, /ae diagnostics | Version 2.0.0 |
| /ae status and /ae list | OFF, existing whitelist preserved |
| /ae debug on, /ae on, matching request | Simulation only |
| /ae debug off, matching request in General/Trade/Say/Yell | Native invite to full name |
| Nonmatching request or different stat/slot | No invite |
| Repeat within seven seconds | Suppressed |
| Already in own group, full party, permission denied | No invite |
| /ae off, right-click eligible chat name | Add to whitelist works, no invite |
| /ae database | Whitelist list, no GUI |
| Old customer ban, matching request | Old ban does not suppress invite |
| Manual invite or completed trade | No history/automatic messages or group automation |
| /reload after /ae on | OFF; whitelist retained |
| Zone after /ae on | Remains ON |

Report exact redacted error and /ae diagnostics output if something fails. Do not publish SavedVariables. Automated checks are mocked, not live proof.
