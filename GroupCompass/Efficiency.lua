-- Optional, public-data-only upkeep model. No spell is cast by this module.
local _, addon = ...
local efficiency = {}
addon.Efficiency = efficiency
local classSeeds = {
    HUNTER = {13165, 13163, 5118, 13159, 13161, 20043},
    MAGE = {1459, 23028, 168, 7302, 6117, 30482},
    PALADIN = {20154, 21084, 21082, 20164, 20165, 20375, 20166},
    PRIEST = {1243, 21562, 14752, 27681, 976, 27683, 588, 73413},
    DRUID = {1126, 21849, 467, 16864},
    SHAMAN = {324, 974, 52127},
    WARLOCK = {687, 696, 706, 28176},
    WARRIOR = {6673, 469},
    ROGUE = {5171},
}
-- Mutually exclusive or equivalent upkeep spells share one status indicator.
local families = {
    {"Aspect", 13165, 13163, 5118, 13159, 13161, 20043},
    {"Intellect", 1459, 23028}, {"Mage armor", 168, 7302, 6117, 30482},
    {"Seal", 20154, 21084, 21082, 20164, 20165, 20375, 20166},
    {"Fortitude", 1243, 21562}, {"Spirit", 14752, 27681},
    {"Shadow protection", 976, 27683}, {"Inner buff", 588, 73413},
    {"Mark of the Wild", 1126, 21849}, {"Shaman shield", 324, 974, 52127},
    {"Warlock armor", 687, 696, 706, 28176}, {"Shout", 6673, 469},
}
-- The live spellbook supplies IDs/ranks, including Forever's new racial variants.
-- Native localized RACIAL subtext is preferred; names cover client omissions.
local raceNames = {
    Human = {"Will to Survive", "Perception", "Every Man for Himself"},
    Dwarf = {"Stoneform", "Find Treasure"},
    NightElf = {"Elune's Light"},
    Gnome = {"Eureka!", "Escape Artist"},
    Orc = {"Blood Fury", "Shatter Curse"},
    Scourge = {"Will of the Forsaken", "Cannibalize"},
    Tauren = {"War Stomp", "Cultivation", "Plainsrunning"},
    Troll = {"Berserking", "Rapid Regeneration"},
    Skyborne = {"Read Leyline", "Read Ley Line", "Skysight", "Walk on Air"},
}
efficiency.Groups = {{"racials", "Racial abilities"}, {"spells", "Class upkeep (aspect, seal, etc.)"},
    {"weapons", "Weapon enhancements"}, {"xp", "XP & rest"}}
local function public(value) return not (issecretvalue and issecretvalue(value)) end
efficiency.Public = public
local function number(value)
    return public(value) and type(value) == "number" and value == value and math.abs(value) < math.huge
end
efficiency.Number = number
efficiency.Issues = {count = 0}
local function failure(label, message)
    efficiency.Issues.count = efficiency.Issues.count + 1
    efficiency.Issues.last = label
    if public(message) and type(message) == "string" then efficiency.Issues.last = label .. ": " .. message:sub(1, 180) end
end
local function get(fn, ...)
    if type(fn) ~= "function" then return end
    local ok, a, b, c, d, e, f, g, h = pcall(fn, ...)
    if ok then return a, b, c, d, e, f, g, h end
    failure("API call", a)
end
efficiency.Get = get
local function name(id)
    local info = get(C_Spell and C_Spell.GetSpellInfo, id)
    if public(info) and type(info) == "table" and public(info.name) then return info.name, info.iconID end
    local value, _, icon = get(GetSpellInfo, id)
    if public(value) then return value, icon end
end
local function spellbook()
    local result = {}
    if C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines then
        local count = get(C_SpellBook.GetNumSpellBookSkillLines)
        if not number(count) then return result end
        local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player or 0
        for tab = 1, count do
            local line = get(C_SpellBook.GetSpellBookSkillLineInfo, tab)
            if public(line) and type(line) == "table" and number(line.itemIndexOffset) and number(line.numSpellBookItems) then
                for slot = line.itemIndexOffset + 1, line.itemIndexOffset + line.numSpellBookItems do
                    local info = get(C_SpellBook.GetSpellBookItemInfo, slot, bank)
                    if public(info) and type(info) == "table" and number(info.spellID)
                        and public(info.name) and type(info.name) == "string"
                        and public(info.isPassive) and not info.isPassive and public(info.isOffSpec) and not info.isOffSpec then
                        result[#result + 1] = {id = info.spellID, name = info.name, icon = info.iconID, subtext = info.subName}
                    end
                end
            end
        end
    else
        local count = get(GetNumSpellTabs)
        if not number(count) then return result end
        for tab = 1, count do
            local _, _, offset, size = get(GetSpellTabInfo, tab)
            if number(offset) and number(size) then
                for slot = offset + 1, offset + size do
                    local _, id = get(GetSpellBookItemInfo, slot, "spell")
                    local title, icon
                    if number(id) then title, icon = name(id) end
                    if title and get(IsPassiveSpell, id) == false then
                        result[#result + 1] = {id = id, name = title, icon = icon, subtext = get(GetSpellSubtext, id)}
                    end
                end
            end
        end
    end
    return result
end
function efficiency.Discover()
    local _, class = get(UnitClass, "player")
    local _, race = get(UnitRace, "player")
    local wanted, racials, familyNames = {}, {}, {}
    if public(class) then
        for priority, id in ipairs(classSeeds[class] or {}) do local title = name(id); if title then wanted[title] = priority end end
    end
    if public(race) then for _, title in ipairs(raceNames[race] or {}) do racials[title] = true end end
    for _, family in ipairs(families) do
        for i = 2, #family do local title = name(family[i]); if title and wanted[title] then familyNames[title] = family[1] end end
    end
    -- Stealth is not upkeep, including its racial alternative.
    local excluded = {[name(1784) or "Stealth"] = true, [name(20580) or "Shadowmeld"] = true}
    local entries, byName = {}, {}
    for _, spell in ipairs(spellbook()) do
        local racial = public(spell.subtext) and type(RACIAL) == "string" and spell.subtext == RACIAL
        local group = (racial or racials[spell.name]) and "racials"
            or wanted[spell.name] and "spells"
        if group and not excluded[spell.name] then
            local entry = byName[spell.name]
            if entry then entry.id, entry.icon = spell.id, spell.icon
            else
                spell.group, spell.family, spell.priority = group, familyNames[spell.name], wanted[spell.name]
                byName[spell.name] = spell; entries[#entries + 1] = spell
            end
        end
    end
    return entries
end

function efficiency.Slots()
    local slots, grouped = {}, {}
    for _, entry in ipairs(efficiency.Discover()) do
        if entry.group == "spells" and entry.family then
            local slot = grouped[entry.family]
            if not slot then
                slot = {name = entry.family, group = "spells", icon = entry.icon, members = {}}
                grouped[entry.family] = slot; slots[#slots + 1] = slot
            end
            slot.members[#slot.members + 1] = entry
        else slots[#slots + 1] = entry end
    end
    for i, slot in ipairs(slots) do if slot.members and #slot.members == 1 then slots[i] = slot.members[1] end end
    return slots
end

-- Auras can be unreadable in combat. An incomplete scan is not proof of absence.
function efficiency.Auras()
    local result, unknown = {}, false
    local wellFed = name(19705)
    for index = 1, 255 do
        local info
        if C_UnitAuras and C_UnitAuras.GetBuffDataByIndex then
            local ok
            ok, info = pcall(C_UnitAuras.GetBuffDataByIndex, "player", index)
            if not ok then failure("player buff scan", info); unknown = true; break end
        elseif UnitBuff then
            local values = {pcall(UnitBuff, "player", index)}
            if values[1] then
                if not public(values[2]) then unknown = true
                elseif values[2] then info = {name = values[2], icon = values[3], applications = values[4],
                    duration = values[6], expirationTime = values[7], spellId = values[11]} end
            else failure("legacy player buff scan", values[2]); unknown = true end
        else return result, true end
        if not public(info) then unknown = true
        elseif info == nil then break
        elseif type(info) == "table" and public(info.name) and type(info.name) == "string" then
            result[info.name] = info
            -- Some food folds the XP effect into Well Fed instead of exposing a
            -- second aura. Check the actual readable tooltip, not all food buffs.
            if info.name == wellFed then
                local tip = get(C_TooltipInfo and C_TooltipInfo.GetUnitBuff, "player", index)
                local checked = false
                if public(tip) and type(tip) == "table" and public(tip.lines) and type(tip.lines) == "table" then
                    for _, line in ipairs(tip.lines) do
                        local value = line.leftText
                        if public(value) and type(value) == "string" then
                            if value:lower():find("experience", 1, true) then result["Well Fed XP Boost"] = info; checked = true end
                        else unknown = true end
                    end
                end
                if not checked then result.foodUnknown = true end
            end
        else unknown = true end
    end
    return result, unknown
end
function efficiency.BuffState(title, auras, unknown)
    local aura = auras[title]
    if aura then return "active", aura end
    return unknown and "unknown" or "missing"
end
function efficiency.Forms()
    local forms = {}
    local count = get(GetNumShapeshiftForms)
    if not number(count) then return forms end
    for index = 1, count do
        local _, active, _, id = get(GetShapeshiftFormInfo, index)
        if number(id) then forms[id] = public(active) and active == true or not public(active) and "unknown" or false end
    end
    return forms
end
function efficiency.Cooldown(id)
    local info = get(C_Spell and C_Spell.GetSpellCooldown, id)
    if public(info) and type(info) == "table" then return info.startTime, info.duration, info.isEnabled, info.modRate end
    return get(GetSpellCooldown, id)
end
-- XP reminders are informational; item ownership and placement are not inferred.
efficiency.Reminders = {
    {group = "xp", name = "Food XP", icon = "Interface\\Icons\\INV_Misc_Food_15", auras = {"Well Fed XP Boost"},
        help = "Use food or drink whose tooltip explicitly grants bonus experience. Ordinary food is not proof of an XP bonus."},
    {group = "xp", name = "Sleeping bag", itemID = 211527, icon = "Interface\\Icons\\INV_Misc_Bag_BigBagofEnchantments", auras = {"Well-Rested", "Well Rested"}, stacks = 3,
        help = "Earn up to three stacks by resting in a Cozy Sleeping Bag. Resting alone is not the earned XP buff."},
    {group = "xp", name = "Rested XP", icon = "Interface\\Icons\\Spell_Nature_Sleep", rested = true,
        help = "A rested-XP pool is a reserve, not a timed buff. Replenish in a resting area; Legacy perks can change its cap."},
}
local function restPool()
    if type(GetXPExhaustion) ~= "function" then return false end
    local ok, xp = pcall(GetXPExhaustion)
    if not ok then failure("rested XP", xp); return false end
    if not public(xp) then return false end
    if xp == nil then return true, 0 end
    if number(xp) and xp >= 0 then return true, xp end
    return false
end
function efficiency.ReminderState(entry, auras, unknown)
    if entry.rested then
        local ok, xp = restPool()
        if not ok then return "unknown" end
        return xp > 0 and "active" or "missing", nil, tostring(math.floor(xp)) .. " XP"
    end
    for _, title in ipairs(entry.auras) do
        local info = auras[title]
        if info then
            if entry.stacks then
                if not number(info.applications) then return "unknown", info end
                if info.applications < entry.stacks then return "partial", info end
            end
            return "active", info
        end
    end
    if entry.name == "Food XP" and auras.foodUnknown then return "unknown" end
    if GetLocale and GetLocale() ~= "enUS" and GetLocale() ~= "enGB" then return "unknown" end
    return unknown and "unknown" or "missing"
end
function efficiency.Weapons()
    local values = {pcall(function() return GetWeaponEnchantInfo() end)}
    if not values[1] then failure("weapon enhancements", values[2]) end
    local result = {}
    for index, slot in ipairs({16, 17}) do
        local link = get(GetInventoryItemLink, "player", slot)
        local itemID = get(GetInventoryItemID, "player", slot)
        local itemClass
        if number(itemID) then local _, _, _, _, _, classID = get(C_Item and C_Item.GetItemInfoInstant or GetItemInfoInstant, itemID); itemClass = classID end
        -- Only weapons: an off-hand shield/frill cannot take a weapon enhancement.
        if public(link) and link and number(itemClass) and itemClass == 2 then
            local start = index == 1 and 2 or 6
            local present, milliseconds = values[start], values[start + 1]
            local state = values[1] and public(present) and (present and "active" or "missing") or "unknown"
            result[#result + 1] = {group = "weapons", name = slot == 16 and "Main hand" or "Off hand", slot = slot,
                icon = get(GetInventoryItemTexture, "player", slot), state = state,
                remaining = number(milliseconds) and milliseconds / 1000 or nil,
                help = "Temporary weapon enhancement: sharpening/weightstone, wizard/mana oil, poison, shaman imbue or another temporary effect. Permanent enchants do not count."}
        end
    end
    return result
end
