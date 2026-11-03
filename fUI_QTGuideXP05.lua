local addonName, ns = ...

-- Auto-generated split from fr0z3nUI_QuestTracker_DB2.lua on 20260121_173032
-- Expansion DB05 (Mists of Pandaria)

ns.rules = ns.rules or {}

local EXPANSION_ID = 5
local EXPANSION_NAME = "Mists of Pandaria"

local Y, N = true, false
local M = "mustHave"

-- Currency gates (optional):
--   item.currencyID = { currencyID, required }
-- Amount sources (Retail):
--   Character amount: C_CurrencyInfo.GetCurrencyInfo(id).quantity
--   Warband total: C_CurrencyInfo.GetAccountCharacterCurrencyData(id)
--     (requires RequestCurrencyDataForAccountCharacters() to be called earlier)
--   Transferability: C_CurrencyInfo.GetCurrencyInfo(id).isAccountTransferable
-- Notes:
--   If isAccountTransferable is true, the tracker gates using the warband total (falls back to a cached
--   account saved-variable snapshot if the live data isn't available yet).
-- Placeholders usable in itemInfo/textInfo/spellInfo:
--   {currency:name} {currency:req} {currency:char} {currency:wb} {currency} (gate amount)
-- Shorthand (DB convenience):
--   %p  -> {progress}
--   $rq -> {currency:req}
--   $nm -> {currency:name}
--   $hv -> {currency} (gate/have amount)
--   $ga -> {currency} (gate/have amount)
--   $cc -> {currency:char}
--   $wb -> {currency:wb}


-- item.required tuple keys:
--   item.required = { count, hideWhenAcquired, autoBuyEnabled, autoBuyMax }
local REQ_COUNT, REQ_HIDE, REQ_BUY_ON, REQ_BUY_MAX = 1, 2, 3, 4

local bakedRules = {


--	Alliance																																																																		--	zygor = { "Guide\\Title", zygorTT, zygorX , zygorStep }
	{key="XP05:QA-29562",	questID = 29562, prereq = {47189,},	label = "05 1A Jade Forest", faction = "A",	mapID = {"MoP","CAP",},		frameID = "list1", hideDone = true, questInfo = "Mists of Pandaria\n + Warboard: Jade Forest\n + Jade Forest (Zygor)\n - Do \"Jail Break\"", 		zygor = {"LEVELING\\Pandaria (10-70)\\The Jade Forest (10-70)",0,1,1},				pad = 2, },
	{key="XP05:QA-30515",	questID = 30515, prereq = {29562,}, label = "05 2A Kun-Lai",     faction = "A",	mapID = {"MoP","CAP",},		frameID = "list1", hideDone = true, questInfo = "Mists of Pandaria\n + Kun-Lai Summit (Zygor)\n - Quest Until\n   \"Challenge Accepted\"",			zygor = {"LEVELING\\Pandaria (10-70)\\Kun-Lai Summit (20-70)",0,1,{8,{30506,46}}},	pad = 2, playerLevel = {">=",20}, },
--	Horde
	{key="XP05:QH-29822",	questID = 29822, prereq = {47514,}, label = "05 1H Jade Forest", faction = "H",	mapID = {"MoP","CAP",},		frameID = "list1", hideDone = true,	questInfo = "Mists of Pandaria\n + Warboard: Jade Forest\n + Jade Forest (Zygor)\n - Do \"Lay of the Land\"",	zygor = {"LEVELING\\Pandaria (10-70)\\The Jade Forest (10-70)",0,1,1},				pad = 2, },
	{key="XP05:QH-30515",	questID = 30515, prereq = {29822,}, label = "05 2H Kun-Lai",     faction = "H",	mapID = {"MoP","CAP",},		frameID = "list1", hideDone = true, questInfo = "Mists of Pandaria\n + Kun-Lai Summit (Zygor)\n - Quest Until\n   \"Challenge Accepted\"",			zygor = {"LEVELING\\Pandaria (10-70)\\Kun-Lai Summit (20-70)",0,1,{9,{30511,47}}},	pad = 2, playerLevel = {">=",20}, },
--	Neutral																								--	mapIDs: fUI_QTUsage.lua
	{key="XP05:QN-31412",	questID = 31412, prereq = {29562,}, label = "05 Kun-Lai Chest",					mapID = {"381",},           frameID = "list1", hideDone = true, questInfo = "+ Sprites Cloth Chest\n  - Need Steadfast\n  - Tried:\n       DK BL/UH - Strong\n ", }, -- Chest Transmog missing, shows only when on Pandaria
	{key="XP05:QN-33117",	questID = 33117,                    label = "Timeless Isle Celestial",          mapID = {"TI",},            frameID = "list2", hideDone = true, questInfo = "Timeless Celestials",                                                                  aura = { spellID = 335151, eventActive = true, mustHave = true, rememberWeekly = true }, },   -- Shows During MoP Timewalking or on Timeless Isle
	{key="XP05:QN-33209",	questID = 33209,                    label = "Timeless Isle Chest Low",          mapID = {"TI",},            frameID = "list2", hideDone = true, questInfo = "Timeless Chest Low",                                                                   aura = { spellID = 335151, eventActive = true, mustHave = true, rememberWeekly = true }, },
	{key="XP05:QN-33208",	questID = 33208,                    label = "Timeless Isle Chest Mid",          mapID = {"TI",},            frameID = "list2", hideDone = true, questInfo = "Timeless Chest Mid",                                                                   aura = { spellID = 335151, eventActive = true, mustHave = true, rememberWeekly = true }, },
	{key="XP05:QN-33210",	questID = 33210,                    label = "Timeless Isle Chest Top",          mapID = {"TI",},            frameID = "list2", hideDone = true, questInfo = "Timeless Chest Top",                                                                   aura = { spellID = 335151, eventActive = true, mustHave = true, rememberWeekly = true }, },
	{key="XP05:QN-33118",	questID = 33118,                    label = "Timeless Isle Ordos",              mapID = {"TI",},            frameID = "list2", hideDone = true, questInfo = "Timeless Ordos",                                                                       aura = { spellID = 335151, eventActive = true, mustHave = true, rememberWeekly = true }, },
	{key="XP05:IT-103678",										label = "Time-Lost Artifact",               mapID = {"TI",},            frameID = "list2", hideDone = true, textInfo  = "Time-Lost Artifact\n - Timeless Coins: $hv / $rq\n - Emperor Shaohao: {rep:have}",     aura = { spellID = 335151, eventActive = true, mustHave = true, rememberWeekly = true }, currencyID = { 777, 7500, Y }, repDisplay = { factionID = 1492, minStanding = 6 }, complete = { any = { { itemIDs = { 103678, 219222 }, includeBank = true }, }, }, }, -- Shows when on Timeless Isle, Do during Pandaria Timewalking Week Only





}


bakedRules = ns.GuideHelpers.ExpandQuestGroups(bakedRules)
for i = 1, #bakedRules do
  local r = bakedRules[i]
	if type(r) == "table" and not r.questGroup then
    ns.GuideHelpers.NormalizeRule(r, EXPANSION_ID, EXPANSION_NAME)
    ns.rules[#ns.rules + 1] = r
  end
end
