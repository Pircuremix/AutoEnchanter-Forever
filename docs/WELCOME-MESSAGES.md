> Historical reference only: describes pre-2.0.0 functionality removed by owner request. See [current documentation](README.md).

# Welcome message templates — 1.6.5

Open /ae settings, edit Welcome message, click placeholder buttons to insert at the cursor, and Save or press Enter. The shared native addon settings canvas has the same controls.

| Token | Value |
|---|---|
| {CUSTOMER} | Full name recorded from the customer's original chat message |
| {MARKER} | Native raid icon token {rt1} through {rt8} from actual current player mark |
| {MARKER_NAME} | English name: Star, Circle, Diamond, Triangle, Moon, Square, Cross, Skull |
| {PLAYER} | Your character name from UnitName |
| {ZONE} | Current zone |
| {ENCHANTING} | Your current character's native clickable Enchanting profession hyperlink |

Example: `/ae message Hey {CUSTOMER}, find me at {MARKER}. Please open trade when you're ready.`

Tokens are case-insensitive and require braces; plain words remain literal. Old lowercase templates still work. Unknown tokens, including native raid icon tokens, remain unchanged. Substitution is single-pass, not script execution. Saved and expanded messages must each be single-line, at most 255 bytes and free of control characters. Invalid expanded output is skipped rather than truncated. Empty text suppresses welcome.

After observed acceptance (and any existing raid conversion wait), Group:SendWelcome reads your actual manually assigned marker through GetRaidTargetIndex. Automatic marking was removed in 1.6.5 because the native operation is restricted on Forever and repeated live tests failed. Set an icon through WoW's normal player portrait controls or keybindings. If nil/zero, use (no marker); if unavailable, secret, error or invalid index, use (marker unavailable). Never claim an unobserved mark. Native chat receives the numeric token, not texture markup. No marker-related delay or extra work before InviteUnit.

Settings preview uses unsaved edit text, sample name Example Customer, and current actual marker, updating on text edits and visible RAID_TARGET_UPDATE. /ae preview [customer name] uses the saved template and optionally a supplied sample name. Both are local only; native ReplaceIconAndGroupExpressions renders icons where available, otherwise shows the raw token. Preview never sends chat, marks, invites, or changes settings. Normal guild whisper is independent and unchanged.

Live test: set a welcome with CUSTOMER/MARKER/MARKER_NAME, preview, then invite a consenting customer with a manually assigned Star. Confirm actual icon in PARTY; manually change to Skull and invite another, confirm Skull remains. Remove mark manually: verify fallback. AE starts OFF on login/reload; enable explicitly before testing. Confirm RAID routing after conversion. Native marker rendering may differ by client/chat settings; mock tests verify outgoing token only.

## Enchanting profession link (1.6.4)

Example: `/ae message Hey {CUSTOMER}, here's my {ENCHANTING}. Find me at {MARKER} and open trade when ready.` Use the ENCHANTING insertion button or type the token. The native player spellbook link is generated from the current character's Enchanting primary profession (skill line 333), not a saved or fabricated hyperlink. If the spellbook API cannot provide it, only a verified own, non-guild, non-linked, stable Enchanting profession window can supply a fallback. Open your own Enchanting window and use /ae preview to check. If no native link can be read, use [Enchanting link unavailable]; do not send another player's or a different profession's link. The full raw expanded message still must fit 255 bytes; shorten the text if needed. Preview may display the hyperlink label, but actual clickability must be verified by a receiving player in PARTY/RAID. No profession window opened automatically; no saved link cache, no work before invite, and no change to guild whisper.
