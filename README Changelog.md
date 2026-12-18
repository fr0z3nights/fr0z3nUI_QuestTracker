# fr0z3nUI_QuestTracker — Changelog

Format: `YYYY.MM.DD.NN` (TOC `## Version`) — short summary. Newest at the top.

Discipline: bump TOC `## Version` on every behavior/UI change (sanity check stays meaningful).

## 2026.12.18.03
- Files: `fUI_QTGuideXP12.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`, `README.md`, `README Changelog.md`.
- XP12: replace the duplicate vault-token row with a Great Vault reward-available reminder, retaining the existing token exchange.

## 2026.12.18.02
- Files: `fUI_QTGuide.lua`, `fr0z3nUI_QuestTracker.toc`, `README.md`, `README Changelog.md`.
- Zygor: close a linked guide when any quest in a rule's `questIDs` list is handed in, when no single `questID` is set.

## 2026.12.18.01
- Files: `fUI_QTGuideXP10.lua`, `fr0z3nUI_QuestTracker.toc`, `README Changelog.md`.
- XP10: merge the Memorable Victory reminders into one count-free row shown for either item, without purchasing.

## 2026.11.26.04
- Files: `fUI_QTGuideXP12.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`, `README.md`, `README Changelog.md`.
- XP12: show the Altar visit reminder only when the tree is missing, not when its point data is unavailable.

## 2026.11.26.03
- Files: `fUI_QTGuideXP12.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`, `README.md`, `README Changelog.md`.
- XP12: show a visit reminder when Altar point data is unavailable; a known zero count still hides the row.

## 2026.11.26.02
- Files: `fUI_QTGuideXP12.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`, `README.md`, `README Changelog.md`.
- XP12: hide the Altar of Corrosion row when its unspent point count is zero or unavailable.

## 2026.11.26.01
- Files: `fUI_QTGuideXP12.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`, `README.md`, `README Changelog.md`.
- XP12: Altar of Corrosion displays the current character's unspent tree points in Silvermoon instead of counting an unrelated item; it updates when trait data changes.

## 2026.11.17.02
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuide.lua`, `fUI_QTUsageUIR.lua`, `fUI_QTGuideXP12.lua`, `fr0z3nUI_QuestTracker.toc`, `README Changelog.md`.
- Rules: new optional `copyText` key — left-clicking the tracker row opens a small movable popup with the text prefilled and preselected for Ctrl+C (Esc/Enter closes); hover shows a "Click to copy" tooltip. `copyText` takes priority over a `zygor` click on the same rule; rows with `copyText` are mouse-enabled like Zygor-linked rows.
- Rules: login-time sanity check prints a `Duplicate rule key` warning when two baked rules share a `key` (including `children`/`questGroup` nesting); duplicates silently collide and are easy to create by copy-pasting between rule packs.
- XP12: Thalassian Skeleton Key row is click-to-copy ("Thalassian Skeleton Key").

## 2026.11.17.01
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP12.lua`, `fr0z3nUI_QuestTracker.toc`, `README Changelog.md`.
- Rules: new optional `xclass` gate (string or list, mirrors `class`) that hides a rule for the listed class(es).
- XP12: Thalassian Skeleton Key reminder now hidden for rogues (`xclass = "ROGUE"`); fixed its level gate key (`playerlevel` → `playerLevel`), and renamed its rule key from the copy-paste leftover `XP01:I109076` (colliding with the XP01 Goblin Gliders rule, which made the row show on level 80s) to `XP12:I-260232`.

## 2026.11.04.01
- Files: `fUI_QTGuideHelper.lua`, `fr0z3nUI_QuestTracker.toc`, `README Changelog.md`.
- DelveTier: remove the equipped-item-level-unavailable chat warning; gated rows remain hidden until gear data is available.

## 2026.11.01.01
- Files: `fUI_QTGuideHelper.lua`, `README.md`, `fr0z3nUI_QuestTracker.toc`, `README Changelog.md`.
- Add `%wqt` for the world quest's remaining time: three characters, rounded down, `01M` through `99M` below 100 minutes, then `01H` through `99H` (capped). Unavailable or expired time displays `---`. Uses `C_TaskQuest.GetQuestTimeLeftSeconds` and the existing visible-countdown refresh.

## 2026.10.30.02
- Files: `fr0z3nUI_QuestTracker.lua`, `README.md`, `fr0z3nUI_QuestTracker.toc`, `README Changelog.md`.
- Spell visibility: use `C_SpellBook.IsSpellKnown` before legacy globals, which may be absent on current Retail. This lets the Housing Axe reminder recognize the learned Find Lumber spell without relying on removed APIs.

## 2026.10.30.01
- Files: `fUI_QTGuideXP00.lua`, `fr0z3nUI_QuestTracker.lua`, `README.md`, `fr0z3nUI_QuestTracker.toc`, `README Changelog.md`.
- Housing Axe: hide the reminder when the character knows Find Lumber (1256697), replacing vendor, item-count, and purchase-cache checks. Minimap tracking can remain off without showing the reminder.
- Spell visibility gates now recognize `IsSpellKnownOrOverrides`, retaining existing known-spell fallbacks.

## 2026.10.25.01
- Files: fUI_QTGuide.lua, fr0z3nUI_QuestTracker.toc
- Zygor close-on-turn-in and quest-step jumps now survive `/reload` and relog: the pending action is saved per character and re-armed once Zygor restores its tabs (dropped if that guide tab is no longer open). If the quest was turned in meanwhile, the guide closes on login.

## 2026.10.24.01
- Files: fUI_QTGuide.lua, fUI_QTCoreCmd.lua, README.md, fr0z3nUI_QuestTracker.toc
- Add `/fqt zgxx` to close all open Zygor guide tabs; deferred until combat ends if used in combat.

## 2026.10.21.03
- Files: `fUI_QTGuideHelper.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- DelveTier: quietly keep gated rows hidden until tier requirements arrive through normal delve use; remove the missing-tier-data prompt.

## 2026.10.21.02
- Files: `fUI_QTGuideHelper.lua`, `fr0z3nUI_QuestTracker.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Rules: enforce `DelveTier = N` as a minimum FGO-style recommended tier: highest unlocked native tier whose suggested item level is met by equipped gear. Cache native requirements per character/build for use away from entrances, refresh on gear/delve updates, and hide gated rows with a one-time diagnostic when data is unavailable. Existing Wah'du Tier 8 gates now apply.

## 2026.10.21.01
- Files: `fUI_QTGuideEvent.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Calendar holidays: stop suppressing names ending in "End" or "Ends" on Wednesdays, which incorrectly hid Hallow's End while active. Continue checking today's calendar entries and their start/end times; retain the Timewalking-specific stale-entry handling.

## 2026.10.18.02
- Files: `fUI_QTUsageUIR.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- List entries: explicit `pad = 0` removes the normal gap and frame-wide list spacing after that entry. Omitted and nonzero padding retain existing behaviour; frame margins are unchanged.

## 2026.10.18.01
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP12.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Add grouped `hideQID = {{q1,q2},{q3,q4}}`: require at least one completed quest in every group before hiding. Preserve flat-list any-match behaviour, account completion support, and world-quest gold exceptions.
- Keep Fungal Strider instructions visible until both seat groups are complete; give the instructions a distinct key instead of sharing the right-seat row's key.

## 2026.10.16.01
- Zygor auto-close: also check the pending quest's completion flag on quest-log updates, covering event quests that finish without a turn-in event. The check is independent of POI/row visibility and still defers closure until combat ends.

## 2026.10.15.07
- Auto-buy: respect the merchant's per-request stack limit when splitting purchases. Token exchanges for non-stackable items now send separate purchases instead of one invalid multi-item request.

## 2026.10.15.06
- Add `item.showCountItemID` to select a display-only count source. Great Vault now shows the owned 269862 token quantity without a denominator, while still buying 263934 at two tokens per item.

## 2026.10.15.05
- Hourly countdowns: derive minutes and seconds from one server timestamp to prevent minute jumps when the realm-clock minute and server-clock seconds roll over out of sync. Preserve realm-hour alignment using a one-time time-zone offset.

## 2026.10.15.04
- Files: `fUI_QTGuideHelper.lua`, `fUI_QTUsageUIR.lua`, `fr0z3nUI_QuestTracker.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Add `%cdhr` (next top of the realm-clock hour) and `%cdtp` (next ten past the hour) countdowns, refreshed every second while displayed. Each token appears only on its first displayed entry per frame; duplicate timer-only lines are removed, including after sorting and scrolling.

## 2026.10.15.03
- Files: `fUI_QTCoreCmd.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Add `/fqt zgp` to print the active Zygor guide path as a quoted, escaped Lua string; report missing Zygor or no active guide without changing Zygor files.

## 2026.10.15.02
- Files: `fUI_QTItemBuy.lua`, `fUI_QTGuideXP12.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Great Vault: exchange two item 269862 tokens for each item 263934, buying all affordable units rather than maintaining one owned item. Add `item.buy.spendItem` with shared merchant-session token reservations to prevent duplicate purchases during delayed bag updates.

## 2026.10.15.01
- Files: `fr0z3nUI_QuestTracker.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Item API compatibility: prefer `C_Item.GetItemInfo` in the item-name fallback when `GetItemNameByID` has no cached result; retain legacy fallback and existing protected-call handling.

## 2026.10.10.04
- Files: `fUI_QTGuide.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: defer quest-driven tab closure during combat lockdown until PLAYER_REGEN_ENABLED; retain matching-title closure for active/inactive tabs and existing pending-action replacement behavior.

## 2026.10.10.03
- Files: `fUI_QTQuest.lua`, `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP12.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Harandar Abundance: gate on current Herbalism Grotto event POI 8527 on map 2413 instead of inactive world quest 91302; track weekly quest 89507 for log checks, progress, and completion.
- Rules: add `eventPOI = { areaPoiID, mapID }` and refresh on `AREA_POIS_UPDATED`.

## 2026.10.10.02
- Files: `fUI_QTGuide.lua`, `fUI_QTGuideXP05.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: move quest-step actions to the step slot as `{ startingStep, { questID, step }, ... }`; keep zygorX numeric and independent of skips. Update the combined Kun-Lai Alliance row.

## 2026.10.10.01
- Files: `fUI_QTGuide.lua`, `fUI_QTGuideXP05.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: allow quest-step action lists in zygorX, with closure on the rule's questID; honor completed actions when loading and update active or inactive open tabs on turn-in.
- Kun-Lai Alliance: combine the two rows under quest 30515, starting at step 8, skipping to 46 after quest 30506, and closing after quest 30515.

## 2026.10.09.07
- Files: `fUI_QTGuide.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: resolve unique normalized full-path matches after exact lookup fails; report corrections and ambiguity while preserving step and tab-close settings.

## 2026.10.09.06
- Files: `fUI_QTGuide.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: support standalone `zygorX = 1` for automatic world-quest links, tracking the resolved zone guide and `wqID[1]` for tab closure on turn-in.

## 2026.10.09.05
- Files: `fUI_QTGuide.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: close the matching guide tab on quest turn-in whether active or inactive; leave an unrelated active guide alone.

## 2026.10.09.04
- Files: `fUI_QTGuide.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: correct `zygorX = 1` to remove the matching active guide tab on quest turn-in instead of hiding the viewer.

## 2026.10.09.03
- Files: `fUI_QTGuide.lua`, `fUI_QTGuideXP05.lua`, `fUI_QTGuideXP06.lua`, `fUI_QTGuideXP12.lua`, `fUI_QTGuideXPEV.lua`, `fUI_QTGuideXPWK.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: extend tuples to `{ guide, tooltip, close, step }`, preserving existing steps and defaulting close to off.
- Zygor: opt in with close = 1 to hide the clicked guide on its quest's turn-in, only if that guide is still active; enabled for Tarr the Terrible.

## 2026.10.09.02
- Files: `fUI_QTGuideXP05.lua`, `fUI_QTGuideXP12.lua`, `fUI_QTGuideXPWK.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: migrate all guide-link rules to `zygor = { guide, tooltip, step }`, preserving existing steps and keeping hover tooltips disabled.

## 2026.10.09.01
- Files: `fUI_QTGuide.lua`, `fUI_QTGuideXPEV.lua`, `fUI_QTGuideXP01.lua`, `fr0z3nUI_QuestTracker.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: support packed `zygor = { guide, tooltip, step }` details while retaining legacy fields; tooltip display is opt-in with `zygorTT = 1`.
- Battle pet trainers: consolidate faction-specific Outland guide links into one rule per quest, selecting the step for the player's faction.

## 2026.10.08.06
- Files: `fr0z3nUI_QuestTracker.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- World quest rewards: right-align `%wqg` and `{wqGold}` values in a minimum four-character field.

## 2026.10.08.05
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP12.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- World quests: support alternate `questInfoUwqGold` text when a completed `hideQID` is overridden by the `uwqGold` threshold.
- Zul'Aman: show the fixed 1784-gold text before tracking completion and the actual reward text when the 500-gold exception applies.

## 2026.10.08.04
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP12.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- World quests: use `uwqGold` as the confirmed minimum reward required to override a completed `hideQID`.
- Zul'Aman: quest 92123 uses `uwqGold = 500`; removed the separate override flag.

## 2026.10.08.03
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP12.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- World quests: support scalar `hideQID` and opt-in account completion checks.
- Zul'Aman: keep quest 92123 visible after tracking quest 92128 only when its gold reward is at least 500.

## 2026.10.08.02
- Files: `fUI_QTGuide.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: show a hidden viewer before loading clicked explicit or world-quest links; leave an already-shown viewer alone.

## 2026.10.08.01
- Files: `fUI_QTGuide.lua`, `fr0z3nUI_QuestTracker.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: automatically link `wqID` rows to their quest-specific zone-guide steps through Zygor's world-quest loader; preserve explicit guide overrides.

## 2026.10.07.07
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXPWK.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Timeless Isle: require quest 93612 or 45563 in the log for the jump reminder; hide after quest 33231, while owning either teleport item in bags, or on map 554.
- Rules: add shared `hideMapID` location exclusions.

## 2026.10.07.06
- Files: `fUI_QTGuide.lua`, `fr0z3nUI_QuestTracker.lua`, `fUI_QTUsageUIR.lua`, `fUI_QTGuideXP05.lua`, `README.md`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Zygor: add shared `zygor`/`zygorStep` links for clickable list/bar rows and link both Kun-Lai entries.
- Zygor: suppress general guide-eligibility warnings by default, with account-wide `/fqtzygor bypass on|off`; leave Zygor source and saved approvals unchanged.

## 2026.10.07.05
- Files: `fUI_QTGuideXP12.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Abundance: prefer questInfo for the currency-only token reminder instead of its label.

## 2026.10.07.04
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP12.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Currency text: add shared `$caN` shorthand for `{currency:above:N}` and use `$ca6` in the Abundance reminder.

## 2026.10.07.03
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP12.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Currency text: add `{currency:above:N}` and show the number of tokens above 6 in the Abundance reminder.

## 2026.10.07.02
- Files: `fUI_QTGuideXP12.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Abundance: hide the token reminder when quest 89507 is picked up or completed.

## 2026.10.07.01
- Files: `fUI_QTGuideXP12.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Abundance: show the missing-quest reminder at 6 or fewer currency 3465, the token reminder above 6 regardless of quest pickup, and quest progress while in the log.

## 2026.10.05.02
- Files: `fr0z3nUI_QuestTracker.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Lists: accept `list = "btm"` as an alias for `"bottom"`.

## 2026.10.05.01
- Files: `fr0z3nUI_QuestTracker.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Lists: recognize `list = "bottom"` after unmarked entries regardless of file or saved frame order; retain `"last"` compatibility.

## 2026.10.02.04
- Files: `fUI_QTQuest.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Garrison cache: print `[FQT] Cache Looted, Count Reset` when a cache loot is recorded.

## 2026.10.02.03
- Files: `fUI_QTQuest.lua`, `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP06.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Rules: added the `$wgcs` / `{garrisonCache}` placeholder, showing an estimated "Cache N" from this character's last recorded garrison cache loot (1 per 10 min, capped at 500).

## 2026.10.02.02
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXPWK.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Rules: when several rules share one `itemCD` itemID, only the first matching rule prints the countdown; the rest drop the line.

## 2026.10.02.01
- Files: `fUI_QTItem.lua`, `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXPWK.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Rules: added the `itemCD` field and the `%icd` / `{itemCD}` placeholder, showing an item's remaining cooldown in info text.

## 2026.10.01.04
- Files: `fUI_QTUsageUIR.lua`, `fUI_QTGuideXPWK.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Rules: added a per-rule `pad` field that inserts extra space after a single list row, on top of the frame-wide Usage tab Pad.

## 2026.10.01.03
- Files: `fUI_QTGuideHelper.lua`, `fUI_QTGuideXPWK.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Rules: added the `sortGO = { sortGroup, sortOrder }` DB shorthand (expanded during rule normalization) and converted the Timewalking rows to it.

## 2026.10.01.02
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideHelper.lua`, `fUI_QTGuideXP12.lua`, `fUI_QTGuideXPWK.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Rules: renamed the `showXWhenComplete` rule field to `XDone`.

## 2026.10.01.01
- Files: `fUI_QTQuest.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- World quests: `wqGold` gate now hides active world quests that have no money reward, by using `HaveQuestRewardData` to tell a confirmed 0 gold from reward data that simply isn't cached yet.

## 2026.09.29.01
- Files: `fUI_QTQuest.lua`, `fr0z3nUI_QuestTracker.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Performance: memoize quest state, title, and world quest lookups per frame so a full refresh stops re-querying the same quest IDs and tripping "script ran too long".

## 2026.09.27.01
- Files: `fr0z3nUI_QuestTracker.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Location gates: hide map-bound rules when the current map is unavailable, preventing zone-specific world quests from appearing in housing.

## 2026.09.17.04
- Files: `fUI_QTItemBuy.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- AutoBuy: use the engine's actual `BuildRuleStatus` dependency so `showIf` reputation and prerequisite gates are enforced during merchant planning.

## 2026.09.12.02
- Files: `fUI_QTGuideXP00.lua` through `fUI_QTGuideXP12.lua`, `fUI_QTGuideXPEV.lua`, `fUI_QTGuideXPWK.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Guide DB: define `local M = "mustHave"` in all guide database files for consistent shorthand support across rule packs.

## 2026.09.12.01
- Files: `fUI_QTGuideXP00.lua`, `README Changelog.md`, `fr0z3nUI_QuestTracker.toc`.
- Guide DB: add `cachePurchased = Y`, `cachePurchasedFromBag = N`, and `knownTooltip = Y` (plus `{ hasFindFish = true }` completion) to `XP12:PFindFish` so AutoBuy detects known vendor tooltips and cached purchases.

## 2026.04.10.06
- Files: `fUI_QTGuideXP10.lua`, `fUI_QTGuideXP11.lua`, `fUI_QTGuideXP12.lua`, `fr0z3nUI_QuestTracker.toc`.
- Guide DB: profession reminders now use profession skillLineID gates and include all primary professions + Cooking/Fishing (XP10/XP11 converted; XP12 added using XP11 placeholder `locationID`).

## 2026.04.10.05
- Files: `fUI_QTGuideXP09.lua`, `fr0z3nUI_QuestTracker.toc`.
- Guide DB (Shadowlands): remove `hideWhenCompleted` override from profession reminders (use default behavior).

## 2026.04.10.03
- Files: `fUI_QTGuideXP09.lua`, `fr0z3nUI_QuestTracker.toc`.
- Guide DB (Shadowlands): profession reminders now use profession skillLineID gates (`profSID` + `xprofSID`) instead of `spellKnown`/`notSpellKnown`.

## 2026.04.10.04
- Files: `fUI_QTGuideXP09.lua`, `fr0z3nUI_QuestTracker.toc`.
- Guide DB (Shadowlands): add missing primary profession reminders (Alchemy/Blacksmithing/Enchanting/Inscription/Jewelcrafting/Leatherworking); exclude Archaeology.

## 2026.04.10.02
- Files: `fUI_QTGuideXP05.lua`, `fUI_QTGuideXP06.lua`, `fUI_QTGuideXP07.lua`, `fUI_QTGuideXP08.lua`, `fUI_QTGuideXP09.lua`, `fUI_QTGuideXP10.lua`, `fUI_QTGuideXP11.lua`, `fUI_QTGuideXPEV.lua`, `fr0z3nUI_QuestTracker.toc`.
- Guide DB: normalize quest-rule keys to pack-identifying tails (XP04-style) to prevent cross-pack collisions.
- Note: any per-rule settings keyed by the old quest-rule keys will reset for these entries.

## 2026.04.10.01
- Files: `fUI_QTGuideXP05.lua`, `fUI_QTGuideXP08.lua`, `fUI_QTGuideXP09.lua`, `fUI_QTGuideXP10.lua`, `fr0z3nUI_QuestTracker.toc`.
- Guide DB: normalize profession spell-rule keys to expansion-unique tails (XP04-style) to prevent cross-pack key collisions.
- Note: any per-rule settings keyed by the old spell-rule keys will reset for these entries.

## 2026.04.09.33
- Files: `fUI_QTCoreUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Rename: `fUI_QTCore.lua` → `fUI_QTCoreUI.lua`.

## 2026.04.09.32
- Files: `fUI_QTCoreCmd.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Rename: `fUI_QTCommands.lua` → `fUI_QTCoreCmd.lua`.

## 2026.04.09.31
- Files: `fUI_QTCoreUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- UI: move the XQuest tab before the XRules tab.

## 2026.04.09.30
- Files: `fUI_QTUsageUIR.lua`, `fr0z3nUI_QuestTracker.toc`.
- Rename: `fUI_QTRenderUI.lua` → `fUI_QTUsageUIR.lua` (load order updated; behavior unchanged).

## 2026.04.09.29
- Files: `fUI_QTItem.lua`, `fUI_QTItemUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Rename: module filenames `...Items...` → `...Item...` (load order updated; behavior unchanged).

## 2026.04.09.28
- Files: `fUI_QTUsageUX.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Refactor: move the tracker frame system (frame create/position/vis-link/interactivity helpers) into `fUI_QTUsageUX.lua`; core now delegates via `ns.TrackerFrames.*`.

## 2026.04.09.27
- Files: `fUI_QTRenderUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Fix: edit mode list rows are now explicitly shown when populated (regression after renderer split where rows 4+ could stay hidden even with text).

## 2026.04.09.26
- Files: `fUI_QTRenderUI.lua`, `fUI_QTCoreCmd.lua`, `fr0z3nUI_QuestTracker.toc`.
- Debug: extend `/fqt framedebug` with list layout diagnostics (count/visibleRows/offset/maxOffset/range + frame size/wheel state) to pinpoint edit-mode list clipping/scroll issues.

## 2026.04.09.25
- Files: `fUI_QTRenderUI.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Fix: restore pre-split edit-mode list sizing/ordering: lists respect `maxHeight` again in edit mode (prevents clipped/partially visible lists) and render top-to-bottom within the frame.

## 2026.04.09.22
- Files: `fUI_QTRenderUI.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Refactor: move heavy list/bar rendering (and bar "List" inspector) out of the core file into the Render UI module; core delegates via `ns.Render.*` and exposes a small deps shim.

## 2026.04.09.23
- Files: `fUI_QTRenderUI.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Fix: in edit mode, lists no longer respect `maxHeight` (so the full list is visible while editing); out of edit mode behavior unchanged.

## 2026.04.09.24
- Files: `fUI_QTRenderUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Fix: in edit mode, bottom-anchored lists now render upward from the bottom (so the list isn't stuck at the top of a tall frame).

## 2026.04.09.21
- Files: `fUI_QTCommands.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`, `README Changelog.md`.
- Refactor: move the heavy debug command dispatcher (`twdebug/evdebug/framedebug/ruledebug/cache/*clear/debug`) out of the core file into the slash command module; core now exposes small deps hooks for the debug paths (no behavior change).

## 2026.04.09.17
- Files: `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: move main-file profession helpers (skill-line checks, missing primary/secondary slots, TradeSkill-line probe, primary-profession name checks) into the Professions module.

## 2026.04.09.18
- Files: `fUI_QTGuideEvent.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Calendar: move remembered event state (weekly/daily aura remembers, timewalking-kind remember/clear, and once-per-day auto-reset) into the Calendar module; core now calls via `ns.Calendar.*`.

## 2026.04.09.19
- Files: `fUI_QTGuideXP*.lua`, `fUI_QTGuideXPEV.lua`, `fUI_QTGuideXPWK.lua`, `fr0z3nUI_QuestTracker.toc`.
- Guide DB: rename rule pack files to include `Guide` in the filename (was `fUI_QTXP*.lua` / `fUI_QTXPEV.lua` / `fUI_QTXPWK.lua`).

## 2026.04.09.16
- Files: `fUI_QTQuest.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Quest: move quest API wrapper helpers (title/completion/in-log/objective progress) into the Quest feature module; TOC now loads Quest before the main engine.

## 2026.04.09.13
- Files: `fUI_QTUsage.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Usage: unify anchor/grow/link normalization between core and `ns.Usage` (adds `tc/bc` support to `ns.Usage` and makes core prefer the feature module helpers).

## 2026.04.09.14
- Files: `fUI_QTUsageUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Usage UI: update local fallback helpers to match `ns.Usage`/core normalization (supports `tc/bc` + same input sanitization).

## 2026.04.09.15
- Files: `fUI_QTUsage.lua`, `fr0z3nUI_QuestTracker.toc`.
- Layout: merge `ns.frames` defaults into Usage (removes standalone layout file; TOC now loads `fUI_QTUsage.lua` in the “Layout defaults” slot).

## 2026.04.09.12
- Files: `fUI_QTUsage.lua`, `fUI_QTUsageUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Usage: move non-UI helpers into the feature module (`ns.Usage`) and keep UI in `...UI.lua` (FGO-style).

## 2026.04.09.11
- Files: `fUI_QTText.lua`, `fUI_QTTextUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Text: move non-UI helpers into the feature module (`ns.Text`) and keep UI in `...UI.lua` (FGO-style).

## 2026.04.09.10
- Files: `fUI_QTQuest.lua`, `fUI_QTQuestUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Quest: move non-UI helpers into the feature module (`ns.Quest`) and keep UI in `...UI.lua` (FGO-style).

## 2026.04.09.09
- Files: `fUI_QTSpells.lua`, `fUI_QTSpellsUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Spells: move non-UI helpers into the feature module (`ns.Spells`) and keep UI in `...UI.lua` (FGO-style).

## 2026.04.09.06
- Files: `fUI_QTXRules.lua`, `fUI_QTXRulesUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- XRules: move non-UI helpers into the feature module (`ns.XRules`) and keep UI in `...UI.lua` (FGO-style).

## 2026.04.09.20
- Files: `fUI_QTGuideGold.lua`, `fUI_QTItemBuy.lua`, `fUI_QTGuideEvent.lua`, `fUI_QTTextColor.lua`, `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.toc`.
- Rename: Currency → GuideGold, Merchant → ItemBuy, Calendar → GuideEvent, RGBPicker → TextColor, Professions → GuideProfs (TOC updated; exports stay under the same `ns.*` tables/functions).

## 2026.04.09.07
- Files: `fUI_QTGuide.lua`, `fUI_QTGuideUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Guide: move more non-UI helpers into the feature module (`ns.Guide`) and keep UI in `...UI.lua` (FGO-style).

## 2026.04.09.08
- Files: `fUI_QTItem.lua`, `fUI_QTItemUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- Items: move non-UI helpers into the feature module (`ns.Items`) and keep UI in `...UI.lua` (FGO-style).

## 2026.04.08.45
- Hotfix: restore additional core helper functions that were present in the backup but missing after the split/consolidation pass (UI settings, window position save/restore, frame scroll offsets, item/location/player-level gates, quest completion/objectives)
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`


# 2026.04.08.46
- Files: `fUI_QTXQuest.lua` (was `fUI_QTQuestX.lua`), `fUI_QTTracker.lua` (was `fUI_QTRules.lua`), `fr0z3nUI_QuestTracker.toc`.
- Rename files to match canonical naming: QuestX → XQuest, Rules → Tracker.

# 2026.04.08.47
- Files: `fUI_QTCodex.lua` (was `fUI_QTTracker.lua`), `fUI_QTOptions.lua`, `fUI_QTXRules.lua`, `fr0z3nUI_QuestTracker.toc`.
- Rename Tracking/Tracker to Codex (file + tab label + related UI hints).

# 2026.04.09.01
- Files: `fUI_QTUsage.lua` (was `fUI_QTFrames.lua`), `fUI_QTOptions.lua`, `fr0z3nUI_QuestTracker.toc`.
- Rename UI/Frames to Usage (file + tab label).

# 2026.04.09.02
- Files: `fUI_QTGuide.lua` (was `fUI_QTCodex.lua`), `fUI_QTOptions.lua`, `fUI_QTXRules.lua`, `fr0z3nUI_QuestTracker.toc`.
- Rename Codex to Guide (file + tab label + related UI hints).

# 2026.04.09.03
- Files: `fr0z3nUI_QuestTracker.toc`, `fUI_QT*UI.lua`, and the corresponding `fUI_QT*.lua` feature files.
- Split tabs into Feature + UI files (FGO-style `...UI.lua` naming). No behavior change intended.

# 2026.04.09.04
- Files: `fUI_QTCore.lua` (was `fUI_QTOptions.lua`), `fr0z3nUI_QuestTracker.toc`.
- Rename options shell to Core.

# 2026.04.09.05
- Files: `fUI_QTXQuest.lua`, `fUI_QTXQuestUI.lua`, `fr0z3nUI_QuestTracker.toc`.
- XQuest: move non-UI helpers into the feature module (`ns.XQuest`) and keep UI in `...UI.lua` (FGO-style).
## 2026.04.08.44
- Hotfix: restore missing `IsQuestInLog()` quest-log helper used by in-log gating (prevents nil-call during refresh)
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`

## 2026.04.08.43
- Hotfix: restore missing `RuleKey()` implementation used for disable/toggle and stable rule identification (prevents nil-call in rule rendering)
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`

## 2026.04.08.42
- Hotfix: restore missing rule-disable helpers (`IsRuleDisabled`, `ToggleRuleDisabled`, and scope helpers) to prevent nil-call errors during refresh/render
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`

## 2026.04.08.41
- Hotfix: restore missing core accessors (`GetCustomRules/GetCustomFrames` + `GetEffectiveRules/GetEffectiveFrames`) to prevent nil-call errors after the split/consolidation pass
- Exports: re-exposed via `ns.*` and added global aliases for legacy module call sites
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`

# 2026.04.08.35
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTQuestEvents.lua`, `fr0z3nUI_QuestTracker.toc`.
- Refactor: QUEST_DETAIL auto-accept and quest-log-driven QuestX abandon triggers moved into `fUI_QTQuestEvents.lua`; core `ns._OnEvent` delegates.
- Bumped TOC version to 2026.04.08.35.


## 2026.04.08.36
- Refactor: delegate CURRENCY_DISPLAY_UPDATE into fUI_QTGuideGold.lua (ns.Currency.OnCurrencyDisplayUpdate)
- Core: expose warband currency wrappers on ns (RequestWarbandCurrencyData / RefreshWarbandCurrencyCacheForAllKnownCurrencies / WarbandCurrencyInvalidate)

## 2026.04.08.37
- Refactor: move interactivity/combat-lockdown handling into fUI_QTInteractivity.lua
- Events: delegate MODIFIER_STATE_CHANGED and pending PLAYER_REGEN_ENABLED apply into ns.Interactivity

## 2026.04.08.38
- Refactor: move full warband-currency cache/request/refresh helpers into fUI_QTGuideGold.lua (core now calls ns exports)

## 2026.04.08.39
- Refactor: consolidate tiny shim modules (events/quest-events/interactivity) back into core to match the split style used in other fr0z3nUI addons

## 2026.04.08.40
- Hotfix: restore missing NormalizeSV initializer to prevent nil-call errors during login/refresh
# 2026.04.08.34
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideEvent.lua`, `fr0z3nUI_QuestTracker.toc`.
- Refactor: CALENDAR_UPDATE_* event debounce moved into the calendar module (`ns.Calendar.OnCalendarUpdate`); core `ns._OnEvent` delegates.
- Bumped TOC version to 2026.04.08.34.

# 2026.04.08.33
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTItemBuy.lua`, `fr0z3nUI_QuestTracker.toc`.
- Refactor: MERCHANT_* event handling moved into the merchant module (`ns.Merchant.OnMerchantShow/OnMerchantUpdate/OnMerchantClosed`); core `ns._OnEvent` delegates.
- Bumped TOC version to 2026.04.08.33.

# 2026.04.08.32
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTCommands.lua`, `fUI_QTEvents.lua`, `fr0z3nUI_QuestTracker.toc`.
- Refactor: `/fqt` slash registration is now module-owned (`fUI_QTCommands.lua`). Core exposes a deps shim + `DispatchDebugCommand` for the remaining heavy debug subcommands.
- Refactor: event wiring (RegisterEvent list + SetScript hookup) moved into `fUI_QTEvents.lua`; core keeps the actual handler as `ns._OnEvent`.
- Bumped TOC version to 2026.04.08.32.

# 2026.04.08.31
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Commands: `/fqt evdebug` and `/fqt twdebug` no longer report `TW_MATCH` for day-events that are `ENDED` / `activeNow=false` (still listed for visibility, but not counted as matches).
- Bumped TOC version to 2026.04.08.31.

# 2026.04.08.30
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Timewalking (aura gate): don’t let `rememberWeekly` override a definitive live calendar `false` (only fall back to remembered weekly state when the calendar is unavailable/unknown).
- Bumped TOC version to 2026.04.08.30.

# 2026.04.08.29
- Files: `fUI_QTGuideEvent.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Calendar (weekly/bonus events): treat a calendar day-event as active only when `startTime/endTime` bounds (when provided by the API) indicate it’s active *now*; avoids matching next week’s instance and avoids stale post-reset matches.
- Commands: `/fqt evdebug` now prints `startEpoch`, `endEpoch`, and `activeNow`.
- Bumped TOC version to 2026.04.08.29.

# 2026.04.08.28
- Files: `fUI_QTGuideEvent.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Calendar (weekly/bonus events): skip calendar day-events that have an explicit `endTime` in the past (prevents stale Timewalking matches after reset even when the title doesn’t include `End/Ends`).
- Commands: `/fqt evdebug` now shows `endEpoch` + `ENDED` for day-events.
- Bumped TOC version to 2026.04.08.28.

# 2026.04.08.27
- Files: `fUI_QTGuideEvent.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Calendar (weekly/bonus events): Wednesday stale-event suppression now applies to the holiday name too (not just the title), so `"Timewalking Dungeon Event"` + holiday name `"... Ends"` won’t match.
- Commands: `/fqt evdebug` and `/fqt twdebug` now indicate when suppression came from title vs holiday name.
- Bumped TOC version to 2026.04.08.27.

# 2026.04.08.26
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Commands: `/fqt evdebug` and `/fqt twdebug` now print match flags (title vs holidayText) and `End/Ends` suppression status instead of the long holiday descriptions.
- Bumped TOC version to 2026.04.08.26.

# 2026.04.08.25
- Files: `fUI_QTGuideEvent.lua`, `fr0z3nUI_QuestTracker.toc`.
- Calendar (weekly/bonus events): on local Wednesday, ignore stale entries whose titles end with `End` or `Ends`.
- Bumped TOC version to 2026.04.08.25.

# 2026.04.08.24
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideEvent.lua`, `fr0z3nUI_QuestTracker.toc`.
- Refactor: complete the calendar/timewalking split by removing the legacy in-file calendar subsystem (main file now relies on the calendar module exports).
- Commands: `/fqt twdebug` and `/fqt evdebug` now use `ns.Calendar.*` and `ns.GetCalendarDebugEvents`.
- Bumped TOC version to 2026.04.08.24.

# 2026.04.08.23
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Calendar (weekly/bonus events): ignore stale Wednesday entries with titles ending in `Ends` (e.g. `Timewalking Dungeon Event Ends`) so they don’t keep weekly events “active” past the Tuesday reset due to timezone drift.
- Bumped TOC version to 2026.04.08.23.

# 2026.04.08.22
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Commands: `/fqt prof <profession>##` messaging now reflects double-digit tier range `01-12`.
- Bumped TOC version to 2026.04.08.22.

# 2026.04.08.21
- Files: `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: embed Zygor-derived tier categoryIDs + Zygor tier skillLineIDs as module-owned reference data (`ZYGOR_TIER_CATEGORYIDS_BY_PROFKEY`), and fill missing Battle tier skillLineIDs for Alchemy/Inscription/Jewelcrafting.
- Bumped TOC version to 2026.04.08.21.

# 2026.04.08.20
- Files: `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: expand `TIERS_BY_PROFKEY` beyond Mining (XP05-08 where known) and add `BASE_SKILLLINE_BY_PROFKEY` so the professions module owns tier/base IDs.
- Commands: generalize `/fqt prof <profession>` and `/fqt prof <profession>##` to use the module table (keeps debug tooling and rule data in one place).
- Bumped TOC version to 2026.04.08.20.

# 2026.04.08.19
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: fix `GetProfessionInfo()` skillLineID reads when called via `pcall` (the `pcall` success flag shifts return positions). This restores correct `profSID` detection for primaries like Mining/Tailoring when `GetProfessions()` shows them.
- Bumped TOC version to 2026.04.08.19.

# 2026.04.08.18
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: fix `profSID` gating so a transient cache-backed `false` no longer blocks the authoritative `GetProfessions()` fallback (also avoids nil-hole truncation when scanning indices).
- Bumped TOC version to 2026.04.08.18.

# 2026.04.08.17
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Commands: add `/fqt prof dmf` to debug DMF profession weeklies (prints profession gate + quest completed/in-log so it’s obvious when entries are hidden due to completion).
- Bumped TOC version to 2026.04.08.17.

# 2026.04.08.16
- Files: `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: add safe targeted `C_TradeSkillUI.GetProfessionInfoBySkillLineID(<id>)` probing to improve primary profession detection without reintroducing the old “enumerate everything” false-positive bug.
- Commands: add `/fqt prof api` to print live `GetProfessions()`/`GetProfessionInfo()` returns plus targeted TradeSkill probes (helps debug per-character detection issues like Mining/Tailoring).
- Bumped TOC version to 2026.04.08.16.

# 2026.04.08.15
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Commands: add `/fqt prof mining` (base Mining) and `/fqt prof mining##` (XP05-08 tier checks) using the same tier IDs as the rule packs.
- Bumped TOC version to 2026.04.08.15.

# 2026.04.08.14
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Commands: add `/fqt prof ...` for profession debugging: `status`, `refresh` (force cache update), `has <skillLineID...>`, and `dump` (cached profession keys).
- Bumped TOC version to 2026.04.08.14.

# 2026.04.08.13
- Files: `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: harden Cooking/Fishing detection during early/odd API states by aliasing + slot-based fallback when `GetProfessionInfo` returns nil/0 skillLineIDs, and add a safe `GetProfessions` fallback in `HasSkillLineID` when the cache isn't populated yet.
- Bumped TOC version to 2026.04.08.13.

# 2026.04.08.12
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Commands: add `/fqt status` (FGO-style) to print version/enabled state plus a short professions-cache summary (including Cooking/Fishing sanity IDs).
- Bumped TOC version to 2026.04.08.12.

# 2026.04.08.11
- Files: `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: fix Cooking/Fishing detection when the client reports modern specialization skillLineIDs (e.g. `2908`/`2911`) by aliasing them to the base profession IDs used by rules (`185`/`356`).
- Bumped TOC version to 2026.04.08.11.

# 2026.04.08.10
- Files: `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: fix cache false-positives by not treating all TradeSkillUI lines as known (only mark a line as known when `GetProfessionInfoBySkillLineID` reports a real learned skill/max level) and invalidate the prior saved cache version.
- Bumped TOC version to 2026.04.08.10.

# 2026.04.08.09
- Files: `fUI_QTGuideXP08.lua`, `fr0z3nUI_QuestTracker.toc`.
- Battle for Azeroth reminders (XP08): moved Horde profession tier reminders next to the Alliance ones and sorted the combined set alphabetically by profession.
- Bumped TOC version to 2026.04.08.09.

# 2026.04.08.08
- Files: `fUI_QTGuideXP08.lua`, `fr0z3nUI_QuestTracker.toc`.
- Battle for Azeroth reminders (XP08): Archaeology now uses `xprofSID = 794` (missing profession) instead of the current tier spell check.
- Bumped TOC version to 2026.04.08.08.

# 2026.04.08.07
- Files: `fUI_QTGuideXP08.lua`, `fr0z3nUI_QuestTracker.toc`.
- Battle for Azeroth reminders (XP08): convert Kul Tiran/Zandalari profession tier checks to `profSID` + tier `xprofSID` (faction-split), leaving Archaeology as a spell-based missing-tier check gated by `profSID`.
- Bumped TOC version to 2026.04.08.07.

# 2026.04.08.04
- Files: `fUI_QTGuideXP05.lua`, `fr0z3nUI_QuestTracker.toc`.
- Pandaria reminders (XP05): add tier reminders for the remaining professions (crafting + cooking/fishing) using base `profSID` plus tier `xprofSID`.

# 2026.04.08.06
- Added XP07 (Legion) profession tier reminders using `profSID` + `xprofSID`.
- Bumped TOC version to 2026.04.08.06.

# 2026.04.08.05
- Added XP06 (Draenor) profession tier reminders using `profSID` + `xprofSID`.
- Bumped TOC version to 2026.04.08.05.

# 2026.04.08.04
- Files: `fUI_QTGuideProfs.lua`, `fUI_QTGuideXP05.lua`, `fr0z3nUI_QuestTracker.toc`.
- Professions: expand cached skillLine detection to include TradeSkillUI skillLineIDs (covers expansion tiers when available).
- Pandaria reminders (XP05): tier gating now uses `xprofSID` (Zygor skillLine IDs) instead of spell-based `notSpellKnown` checks.

# 2026.04.08.02
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP04.lua`, `fUI_QTGuideXP05.lua`, `fr0z3nUI_QuestTracker.toc`.
- Profession reminders: add `xprofSID` gate and use it for XP04 “missing profession” entries.
- Pandaria reminders (XP05): base-profession checks now use `profSID` (cache-backed), while keeping the Pandaria-specific `notSpellKnown` checks.

# 2026.04.08.01
- Files: `fUI_QTGuideProfs.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`, `fUI_QTGuideXPEV.lua`.
- Professions: add a lightweight “known professions” cache (FGO-style) and prefer it for `profSID` gating.
- Darkmoon Faire: weekly profession quests now gate by `profSID` instead of `spellKnownAny` spell lists (more reliable across expansions and profession spell variants).

# 2026.04.07.03
- Files: `fUI_QTGuideXPEV.lua`, `fr0z3nUI_QuestTracker.toc`.
- Fix Lua syntax error in the Darkmoon Faire weekly profession rules (missing closing `}` in the Jewelcrafting rule) that could prevent the addon from loading.

# 2026.04.07.02
- Files: `fUI_QTGuideXPEV.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Darkmoon Faire: pet battle dailies now hide when completed (Jeremy `32175`, Christoph `36471`).
- Darkmoon Faire: weekly profession quests gating restored to `spellKnownAny` spell lists.
- Darkmoon Faire: removed engine special-case that forced all DMF entries to never hide when completed.

# 2026.04.05.01
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTItem.lua`, `fr0z3nUI_QuestTracker.toc`.
- AutoBuy debug: no longer triggers just by holding SHIFT when opening a vendor.
- Items tab: added a bottom-left `Debug` toggle button with tooltip to control AutoBuy debug output.

# 2026.04.04.11
- Files: `fUI_QTQuestX.lua`, `fr0z3nUI_QuestTracker.toc`.
- QuestX: MAP/RESTING scope button now only shows in Auto Abandon (X) mode.

# 2026.04.04.10
- Files: `fUI_QTXRules.lua`, `fr0z3nUI_QuestTracker.toc`.
- XRules list: sort entries alphabetically (by displayed title) within each zone.

# 2026.04.04.09
- Files: `fUI_QTXRules.lua`, `fr0z3nUI_QuestTracker.toc`.
- XRules list: for DB-only entries, prefer the name authored in the addon DB (`__meta.name`); if blank/missing or user-added, fall back to the live quest title/fallback.

# 2026.04.04.08
- Files: `fUI_QTXRules.lua`, `fr0z3nUI_QuestTracker.toc`.
- XRules list: entry rows now show quest title + questID only (removed per-row mode label like `Abandon All Keep`).

# 2026.04.04.07
- Files: `fUI_QTXRules.lua`, `fr0z3nUI_QuestTracker.toc`.
- XRules list: removed quest titles from entry rows (show label + questID only).

# 2026.04.04.06
- Files: `fUI_QTXRules.lua`, `fr0z3nUI_QuestTracker.toc`.
- XRules list: renamed group titles to `Auto Abandon` (XQuest/LQuest), `Auto Accept` (YQuest), and `Abandon All Keep` (KQuest).

# 2026.04.04.05
- Files: `fUI_QTXRulesDB.lua`, `fr0z3nUI_QuestTracker.toc`.
- XQuest DB authoring: renamed Keep helper to `KQuest(...)`; `XQuest(...)` now means Rested-only by default, and `LQuest(...)` is the location-gated helper (optional Rested-only override).

# 2026.04.04.04
- Files: `fUI_QTXRulesDB.lua`, `fr0z3nUI_QuestTracker.toc`.
- XQuest DB: added copy/paste examples for Keep/X/Y; DB-seeded XQuest rules can now optionally carry `locationID`/`restedOnly` gates via `__meta`.

# 2026.04.04.03
- Files: `fUI_QTXRulesDB.lua`, `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- XQuest DB: added explicit X/Y/K scope sets and seed DB-backed QuestX/Y/Keep rules so they show up in XRules and can be toggled/edited.
- Keep List abandon: now ignores disabled Keep rules (so toggling a Keep entry off actually stops protecting that quest).

# 2026.04.04.02
- Files: `fUI_QTXRules.lua`, `fr0z3nUI_QuestTracker.toc`.
- XRules browser: only treat rules as X/Y/Keep when `questXY` is explicitly set, so normal tracking rules (like Timewalking quest trackers) don’t show up under XQuest (Auto Abandon).

# 2026.04.04.01
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`.
- Keep List abandon (`/fqt aaq` / `/fqt aaqs`): normalize `questXY` when building the keep set so older/hand-edited rules like `k` (lowercase) correctly protect kept quests.

# 2026.03.28.01
- Files: `fr0z3nUI_QuestTracker.lua`, `fr0z3nUI_QuestTracker.toc`
- Cache debug: call `C_Item.GetItemCount` with the full argument set for better client/stub compatibility.
- Tooltip formatting: suppress LuaLS false-positives for `string.gsub(..., function)` whitespace preservation helpers.

# 2026.03.19.02
- AutoBuy purchased cache: add `cachePurchasedFromBag=false` option so rules can avoid treating “had it once in bags” as permanently acquired.
- Added `/fqt cache status <itemID>` and `/fqt cache clear <itemID>` to inspect/clear per-character cached purchases.

# 2026.03.19.01
- Files: `fr0z3nUI_QuestTracker.lua`, `fUI_QTGuideXP01.lua`.
- AutoBuy: add optional per-character purchased caching and merchant tooltip “Already known” detection to skip one-time learns.
- Rule (Classic): itemID `253580` (Housing Axe) now caches as purchased/known per character so it won’t be re-bought and will hide even if it’s no longer in bags.

# 2026.03.18.01
- AutoBuy (vendor): fix first-open reliability by retrying when the merchant list reports 0 items (no more needing to reopen the vendor).

# 2026.03.07.04
- XQuest tab: moved MAP/RESTING scope button next to Character and kept it visible (tooltip notes it applies to Auto Abandon).
- XQuest tab: added a bottom-left "Completed" toggle (yellow/grey) to skip completed quests when abandoning.
- XQuest tab: renamed/moved "Abandon" to "Abandon All Quests" (bottom-center) and added tooltip; added bottom-right "Reload UI".

# 2026.03.07.03
- XQuest tab: moved the main X/Y/Keep mode button down so it no longer sits over the tabs.
- XQuest tab: moved Character/Account buttons under the quest info display (quest title), matching the expected flow.

# 2026.03.07.02
- XQuest tab: Character/Account buttons now behave like FAO (left-click add/disable, right-click remove custom) with color-coded state and dynamic tooltips.
- Quest disable: added account-scoped `disabledRules` (Account disables apply to all characters; Character disables apply to just that character).

# 2026.03.07.01
- XQuest tab: restored Trade-style mode/scope button and fixed the QuestID input placeholder overlap (no default "0").
- XQuest tab: moved Character/Account actions into a Trade-style bottom row and shortened labels.
- Keep List abandon: if Keep List is empty, the button now abandons all abandonable quests (with confirmation) instead of doing nothing.

# 2026.03.04.10
- (removed) QuestX protected-quest list system.

# 2026.03.04.09
- (removed) QuestX protected-quest list system.

# 2026.03.04.08
- (removed) QuestX protected-quest list system.

# 2026.03.04.07
- (removed) QuestX protected-quest list system.

# 2026.03.04.06
- QuestX: consolidated QuestX/Y/K helpers into the QuestX UI module.

# 2026.03.04.05
- File naming pass: renamed QuestTracker modules to `fUI_QT*.lua`; core file is now `fr0z3nUI_QuestTracker.lua` (removed “Core”).

# 2026.03.04.03
- Added `fUI_QTXRulesDB.lua` helper module for QuestX/Y/K database helpers (starting with Keep List extraction) and wired it into the Keep List abandon runner.

# 2026.03.04.02
- Keep List abandon: added a confirmation prompt for 2+ quests (SHIFT bypass) and steps abandons with a small delay when timers are available.

# 2026.03.04.01
- Keep List (K): no longer runs automatically; added a manual QuestX tab button to abandon quests using the Keep List.

# 2026.03.03.05
- QuestX auto-abandon: select quests by questID (not log index), and skip quests that `C_QuestLog.CanAbandonQuest(questID)` reports as not abandonable.

# 2026.03.03.04
- QuestX: mode button now cycles 3 modes with clearer labels: Auto Abandon Quest / Auto Accept Quest / Abandon Quests Keep List.
- Keep List mode: adding QuestIDs creates `questXY = "K"` entries.
- QuestX/Y/K remain automation-only and are never staged into list/bar frames.

# 2026.03.03.03
- QuestX tab: removed the List picker UI (QuestX/Y automation rules always target `list1`).
- QuestX/QuestY: rules are now automation-only (no list/bar frame association; no List picker; no `frameID/targets/display`).

# 2026.03.03.02
- QuestX tab: rebuilt UI to match original QuestX × FAO style (centered QuestID input + title preview) and fixed the List selector.
- QuestX tab: added MAP/RESTING scope toggle; MAP uses `locationID` (auto-fills current map if blank) and RESTING uses `restedOnly`.

# 2026.03.01.03
- Options window: default anchor moved to top-left.

# 2026.03.01.02
- Fixed Auto Buy chat output to report actual received quantities and avoid repeated "Bought (Auto)" spam while merchant/bag data settles.
- AutoBuy: treat `BuyMerchantItem` quantity as item count (fixes misleading/spammy bought quantities when vendors update).

# 2026.03.01.01
- Added this changelog file (no functional changes).
