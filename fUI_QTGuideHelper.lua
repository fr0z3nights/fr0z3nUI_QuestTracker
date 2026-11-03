local addonName, ns = ...

ns.GuideHelpers = ns.GuideHelpers or {}

do
  local reported = {}

  local function Report(message)
    if reported[message] then return end
    reported[message] = true
    ns.Print("DelveTier: " .. message)
  end

  local function GetRecommendedDelveTier()
    local _, ch = ns.NormalizeSV()
    local _, build = GetBuildInfo()
    local cache = ch.cache.delveTierRequirements
    if type(cache) ~= "table" or cache.build ~= build then
      cache = { build = build }
      ch.cache.delveTierRequirements = cache
    end

    if C_DelvesUI and type(C_DelvesUI.GetDelveEntranceTiers) == "function" then
      local ok, infos = pcall(C_DelvesUI.GetDelveEntranceTiers)
      if ok and type(infos) == "table" then
        local tiers = {}
        for _, info in ipairs(infos) do
          if type(info) == "table" then
            local tier, itemLevel = tonumber(info.tier), tonumber(info.suggestedILvl)
            if tier and tier > 0 and itemLevel and itemLevel > 0
                and type(info.unlocked) == "boolean" then
              tiers[#tiers + 1] = { tier = tier, suggestedILvl = itemLevel, unlocked = info.unlocked }
            end
          end
        end
        if #tiers > 0 then cache.tiers = tiers end
      elseif not ok then
        Report("could not read entrance tiers: " .. tostring(infos))
      end
    end

    if type(cache.tiers) ~= "table" or not cache.tiers[1] then
      return nil
    end
    if type(GetAverageItemLevel) ~= "function" then
      Report("equipped item-level API unavailable; gated rows remain hidden.")
      return nil
    end
    local ok, _, equippedItemLevel = pcall(GetAverageItemLevel)
    equippedItemLevel = ok and tonumber(equippedItemLevel) or nil
    if not equippedItemLevel or equippedItemLevel <= 0 then
      Report("equipped item level unavailable; gated rows remain hidden until gear data is available.")
      return nil
    end

    local recommended = 0
    for _, info in ipairs(cache.tiers) do
      if info.unlocked == true and equippedItemLevel >= info.suggestedILvl and info.tier > recommended then
        recommended = info.tier
      end
    end
    return recommended
  end

  function ns.GuideHelpers.IsDelveTierGateMet(rule, ctx)
    if rule.DelveTier == nil then return true end
    local want = tonumber(rule.DelveTier)
    if not want or want <= 0 or want % 1 ~= 0 then
      Report("invalid minimum tier on rule " .. tostring(rule.key or rule.label) .. "; row hidden.")
      return false
    end
    local have
    if type(ctx) == "table" then
      if not ctx.delveTierChecked then
        ctx.recommendedDelveTier = GetRecommendedDelveTier()
        ctx.delveTierChecked = true
      end
      have = ctx.recommendedDelveTier
    else
      have = GetRecommendedDelveTier()
    end
    return have ~= nil and have >= want
  end
end

local realmHourOffset
local worldQuestTimeApiNotice = false

local function GetWorldQuestTimeText(owner)
  local rule = type(owner) == "table" and owner.rule
  local questID = type(rule) == "table" and type(rule.wqID) == "table" and tonumber(rule.wqID[1])
  if not questID or questID <= 0 then return "---" end
  if not (C_TaskQuest and type(C_TaskQuest.GetQuestTimeLeftSeconds) == "function") then
    if not worldQuestTimeApiNotice then
      worldQuestTimeApiNotice = true
      print("[FQT] World quest time API unavailable; %wqt displays ---.")
    end
    return "---"
  end
  local seconds = C_TaskQuest.GetQuestTimeLeftSeconds(questID)
  if type(issecretvalue) == "function" and issecretvalue(seconds) then return "---" end
  if type(seconds) ~= "number" or seconds <= 0 then return "---" end
  local minutes = seconds / 60
  if minutes < 100 then
    return string.format("%02dM", math.max(1, math.floor(minutes)))
  end
  return string.format("%02dH", math.min(99, math.floor(minutes / 60)))
end

function ns.GuideHelpers.ApplyClockCountdowns(text, owners, owner)
  if type(text) ~= "string" then return text, false end
  local hasWorldQuestTime = text:find("%wqt", 1, true) ~= nil
  if hasWorldQuestTime then
    text = text:gsub("%%wqt", GetWorldQuestTimeText(owner))
  end
  if not text:find("%cdhr", 1, true) and not text:find("%cdtp", 1, true) then
    return text, hasWorldQuestTime
  end

  local serverTime = GetServerTime()
  if realmHourOffset == nil then
    local _, minute = GetGameTime()
    -- Time zones use quarter-hour offsets; rounding ignores clock rollover skew.
    realmHourOffset = math.floor((minute * 60 - serverTime % 3600) / 900 + 0.5) * 900
  end
  local secondsIntoHour = (serverTime + realmHourOffset) % 3600
  local replacements = {}
  for token, target in pairs({ cdhr = 0, cdtp = 600 }) do
    if text:find("%" .. token, 1, true) then
      if owners[token] == nil then owners[token] = owner end
      local remaining = (target - secondsIntoHour) % 3600
      if remaining == 0 then remaining = 3600 end
      replacements[token] = owners[token] == owner
        and string.format("%dm %02ds", math.floor(remaining / 60), remaining % 60) or ""
    end
  end

  local lines = {}
  local prefix = ""
  for rawLine in (text .. "\n"):gmatch("(.-)\n") do
    local line = rawLine
    local hadToken = line:find("%cdhr", 1, true) or line:find("%cdtp", 1, true)
    line = line:gsub("%%cdhr", replacements.cdhr or "")
    line = line:gsub("%%cdtp", replacements.cdtp or "")
    local visible = line:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("\194\160", " ")
    if hadToken and not visible:find("%S") then
      local colors = line:gsub("[ \t\194\160]", "")
      if #lines > 0 then
        lines[#lines] = lines[#lines] .. colors
      else
        prefix = prefix .. colors
      end
    else
      lines[#lines + 1] = prefix .. line
      prefix = ""
    end
  end
  return table.concat(lines, "\n") .. prefix, true
end

local Y, N = true, false
local REQ_BUY_ON, REQ_BUY_MAX = 3, 4

-- Inline icon texture helper for questInfo/textInfo/spellInfo strings.
-- Usage: ns.GuideHelpers.Icon("Interface\\MoneyFrame\\UI-GoldIcon") or the GOLD_ICON shorthand below.
function ns.GuideHelpers.Icon(path, size)
  size = tonumber(size) or 0
  return "|T" .. tostring(path) .. ":" .. tostring(size) .. "|t"
end

ns.GuideHelpers.GOLD_ICON = ns.GuideHelpers.Icon("Interface\\MoneyFrame\\UI-GoldIcon")

function ns.GuideHelpers.NormalizeRule(rule, expansionID, expansionName)
  if type(rule) ~= "table" then return false end

  if rule._expansionID == nil then rule._expansionID = expansionID end
  if rule._expansionName == nil then rule._expansionName = expansionName end
  if rule.restedOnly == nil then
    if rule.resting ~= nil then
      rule.restedOnly = rule.resting and true or false
    elseif rule.rested ~= nil then
      rule.restedOnly = rule.rested and true or false
    end
  end
  if rule.questXY == nil and tonumber(rule.questID) and rule.qXept == nil then
    rule.qXept = "N"
  end
  if type(rule.key) == "string" then
    rule.key = rule.key:gsub("^custom:", "db:")
  end

  -- DB shorthand: sortGO = { sortGroup, sortOrder }
  if type(rule.sortGO) == "table" then
    if rule.sortGroup == nil then rule.sortGroup = rule.sortGO[1] end
    if rule.sortOrder == nil then rule.sortOrder = tonumber(rule.sortGO[2]) end
  end

  if type(rule.item) == "table" and rule.item.itemID then
    local required = rule.item.required
    local buyOn, buyMax
    if type(required) == "table" then
      buyOn = (required[REQ_BUY_ON] == Y) and Y or N
      buyMax = tonumber(required[REQ_BUY_MAX]) or 0
      if buyMax < 0 then buyMax = 0 end
    end

    if type(rule.item.buy) ~= "table" then
      rule.item.buy = { enabled = N, max = 0 }
    end
    if buyOn ~= nil then
      rule.item.buy.enabled = buyOn
      rule.item.buy.max = buyMax or 0
    else
      if rule.item.buy.enabled ~= Y then rule.item.buy.enabled = N end
      local maxQty = tonumber(rule.item.buy.max) or 0
      if maxQty < 0 then maxQty = 0 end
      rule.item.buy.max = maxQty
    end
  end

  if type(rule.mapID) == "table" and type(ns.ExpandMapIDs) == "function" then
    rule.mapID = ns.ExpandMapIDs(rule.mapID)
  end

  return true
end

function ns.GuideHelpers.NormalizeRules(rules, expansionID, expansionName)
  if type(rules) ~= "table" then return rules end
  for i = 1, #rules do
    ns.GuideHelpers.NormalizeRule(rules[i], expansionID, expansionName)
  end
  return rules
end

function ns.GuideHelpers.ExpandQuestGroups(rules)
  if type(rules) ~= "table" then return rules end

  local expanded = {}
  local groupedQuestIDs = {}
  for _, rule in ipairs(rules) do
    if type(rule) == "table" and type(rule.questGroup) == "table" then
      local group = rule.questGroup
      local questIDs = group.questIDs or {}
      for _, questID in ipairs(questIDs) do
        groupedQuestIDs[tonumber(questID)] = true
      end

      local status = group.status
      status.questIDs = questIDs
      status._fromQuestGroup = true
      local completeAny = {}
      for _, questID in ipairs(questIDs) do
        completeAny[#completeAny + 1] = { questID = questID }
      end
      status.complete = { any = completeAny }
      status.completeMode = "replace"
      status.hideIfAnyQuestInLog = true
      expanded[#expanded + 1] = status

      for _, child in ipairs(group.children or {}) do
        child.questIDs = questIDs
        child.hideIfAnyQuestCompleted = true
        child.XDone = nil
        child._fromQuestGroup = true
        expanded[#expanded + 1] = child
      end
    else
      expanded[#expanded + 1] = rule
    end
  end

  if next(groupedQuestIDs) then
    local filtered = {}
    for _, rule in ipairs(expanded) do
      if not (type(rule) == "table" and groupedQuestIDs[tonumber(rule.questID)] and rule._fromQuestGroup ~= true) then
        filtered[#filtered + 1] = rule
      end
    end
    expanded = filtered
  end

  return expanded
end
