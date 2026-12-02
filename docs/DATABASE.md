# SavedVariables — 2.0.0

Account-wide AutoEnchanterDB remains in WTF/Account/<account>/SavedVariables/AutoEnchanter.lua, not the addon source file under Interface/AddOns.

Active fields:
- whitelist: ordered array of original phrases; normalized lookup rebuilt in memory.
- enabled: always false on initialization; changed by slash commands for the session.
- debug: saved boolean; default true for a new installation.
- popupEnabled: saved boolean; default true.

No tracking database is initialized. All other keys, including old customerLedger, are preserved as dormant data without inspection or changes. Old restrictions do not affect matching. Back up SavedVariables with WoW closed. To retain only whitelist and basic preferences, manually remove old keys from a backup copy if desired; no automatic deletion.

For previous ledger schema documentation see [v1.6.5 DATABASE.md](https://github.com/Pircuremix/AutoEnchanter-Forever/blob/v1.6.5/docs/DATABASE.md).
