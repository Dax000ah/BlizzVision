-- Optional experiment. Owns its settings, events, polling and every added region.
-- Removing this file's TOC entry leaves the main addon fully functional.
local addonName, addon = ...
local awareness = {}
addon.ThreatAwareness = awareness
local defaults = {enabled = true, aggro = true, pvpBar = true, distances = true, glow = true, flashInRange = true,
    redDistance = 15, yellowDistance = 30,
    cheetah = true, cheetahSound = true, cheetahSoundChoice = 1, cheetahRepeat = 10, cheetahDuration = 5,
    cheetahText = "Stun Risk Toggle out of Cheetah", cheetahSize = 28,
    cheetahX = 0, cheetahY = 180, cheetahR = 1, cheetahG = .12, cheetahB = .12}
local db, panel, controls, sliders, sliderLabels, syncing
local views, requested, ready = {}, {}, {}
local driver = CreateFrame("Frame")
local elapsed, revision, last = 0, 0, {}
local flashTime = 0
local issues = {errors = 0, restricted = 0}
local colors = {unknown = {.65, .7, .75}, danger = {1, .27, .25}, caution = {1, .78, .25}, margin = {.3, .85, .45}}
local nativeRed, nativeYellow

-- Item/range facts from LibRangeCheck-3.0 (WoWUIDev Community, MIT).
-- Prefer its public GetRange API when another addon has already loaded it.
-- The fallback needs no item ownership, but requires readable cached item data.
local probes = {{5, 8149, 15826}, {10, 17626, 9606}, {15, 4559},
    {20, 4388, 1191}, {25, 13289}, {30, 835, 7734}, {35, 1258, 8688}, {40, 4945, 8348}}
-- MIT License, Copyright (c) 2023 The WoWUIDev Community
-- Permission is hereby granted, free of charge, to any person obtaining a copy
-- of this software and associated documentation files (the "Software"), to deal
-- in the Software without restriction, including without limitation the rights
-- to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
-- copies of the Software, and to permit persons to whom the Software is
-- furnished to do so, subject to the following conditions:
-- The above copyright notice and this permission notice shall be included in all
-- copies or substantial portions of the Software.
-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
-- IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
-- FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
-- AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
-- LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
-- OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
-- SOFTWARE.

local function readable(value) return not (issecretvalue and issecretvalue(value)) end
local function number(value)
    return readable(value) and type(value) == "number" and value == value and math.abs(value) < math.huge
end
local function query(label, fn, ...)
    if type(fn) ~= "function" then return false end
    local ok, a, b = pcall(fn, ...)
    if not ok then
        issues.errors = issues.errors + 1
        issues.last = label .. ": API call failed"
        if readable(a) and type(a) == "string" then issues.last = label .. ": " .. a:sub(1, 180) end
        return false
    end
    if not readable(a) or not readable(b) then
        issues.restricted = issues.restricted + 1
        issues.last = label .. ": restricted data"
        -- Only the targeting sampler forwards these opaque results to native
        -- display APIs. Ordinary callers continue to require success.
        return false, a, b
    end
    return true, a, b
end
local function value(label, fn, ...)
    local ok, a = query(label, fn, ...)
    if ok then return a end
end
local function allowed(plate)
    if not readable(plate) or not plate then return false end
    return not plate.IsForbidden or value("nameplate access", plate.IsForbidden, plate) == false
end
local function unitOf(plate)
    if plate.GetUnit then return value("nameplate unit", plate.GetUnit, plate) end
    if allowed(plate.UnitFrame) then return plate.UnitFrame.unit end
end
local function hostile(unit)
    if not readable(unit) or type(unit) ~= "string" then return false, "unit unavailable" end
    if value("attackable", UnitCanAttack, "player", unit) ~= true then return false, "not attackable or unavailable" end
    -- Unknown/secret death or grouping data must never produce an enemy warning.
    if value("dead", UnitIsDeadOrGhost, unit) ~= false then return false, "dead or unavailable" end
    local partyOK, party = query("party", UnitInParty, unit)
    local raidOK, raid = query("raid", UnitInRaid, unit)
    if not partyOK or not raidOK then return false, "group data unavailable" end
    return not party and not raid, "group member"
end

function awareness.Range(unit)
    if LibStub then
        local ok, lib = pcall(LibStub, "LibRangeCheck-3.0", true)
        if ok and readable(lib) and type(lib) == "table" and type(lib.GetRange) == "function" then
            local success, low, high = query("LibRangeCheck", lib.GetRange, lib, unit)
            if success and number(low) and low >= 0 and (high == nil or (number(high) and high >= low)) then
                return low, high, "LibRangeCheck-3.0"
            end
        end
    end
    local range = C_Item and C_Item.IsItemInRange or IsItemInRange
    local info = C_Item and C_Item.GetItemInfo or GetItemInfo
    local low, high, known = 0, nil, false
    if not range or not info then return nil, nil, "unavailable" end
    for _, probe in ipairs(probes) do
        for index = 2, #probe do
            local item = probe[index]
            if not ready[item] then
                local name = value("item data", info, item)
                ready[item] = type(name) == "string" and name ~= "" or nil
                if not ready[item] and not requested[item] then
                    requested[item] = true
                    query("request item", C_Item and C_Item.RequestLoadItemDataByID, item)
                end
            end
            if ready[item] then
                local inside = value("item range", range, item, unit)
                if inside == true or inside == 1 then
                    high, known = math.min(high or probe[1], probe[1]), true
                    break
                elseif inside == false or inside == 0 then
                    low, known = math.max(low, probe[1]), true
                    break
                end
            end
        end
    end
    if known and (not high or low < high) then return low, high, "item probes" end
    return nil, nil, "unavailable"
end

function awareness.Sample(unit)
    local low, high, engine = awareness.Range(unit)
    local player = value("player type", UnitIsPlayer, unit)
    local targetOK, targeting = query("target of unit", UnitIsUnit, unit .. "target", "player")
    local sample = {low = low, high = high, engine = engine, player = player}
    if targetOK then sample.targeting = targeting
    elseif not readable(targeting) then sample.targetingDisplay = targeting end
    if player == false then
        local combat = value("combat", UnitAffectingCombat, unit)
        sample.combat = combat
        local reaction = value("reaction", UnitReaction, "player", unit)
        local ownLevel = value("player level", UnitLevel, "player")
        local level = value("unit level", UnitLevel, unit)
        local stealth = value("stealth", IsStealthed)
        local controlled = value("player controlled", UnitPlayerControlled, unit)
        if combat == false and number(reaction) and reaction <= 3 and stealth == false
            and controlled == false
            and number(ownLevel) and ownLevel > 0 and number(level) and level > 0 then
            sample.radius = math.max(5, math.min(45, 20 + level - ownLevel))
        end
    end
    return sample
end

local function distance(sample)
    if not number(sample.low) then return "Range unknown" end
    if not sample.high then return string.format(">%g yd", sample.low) end
    return string.format("%g-%g yd", sample.low, sample.high)
end
function awareness.Presentation(sample)
    local label = db.distances and distance(sample) or ""
    if sample.targeting == true then label = "YOU" .. (label ~= "" and " | " .. label or "") end
    if sample.player == true and sample.targeting == nil then
        label = (sample.nativeTargeting and "Target shown by icon" or "Target unknown")
            .. (label ~= "" and " | " .. label or "")
    end
    local margin, color, fill = nil, colors.unknown, 0
    if db.pvpBar and sample.player == true then
        -- These are distance bands, not NPC aggro or an enemy spell-range test.
        -- A bracket crossing either boundary stays yellow, never falsely green/red.
        if number(sample.low) then
            if number(sample.high) and sample.high <= db.redDistance then color = colors.danger
            elseif sample.low > db.yellowDistance then color = colors.margin
            else color = colors.caution end
        end
        return label, color, 1, true
    end
    if db.aggro and sample.player == false then
        if sample.combat == true then margin = "In combat"
        elseif not sample.radius or not number(sample.low) then margin = "Aggro estimate unknown"
        else
            local low = sample.low - sample.radius
            fill = math.max(0, math.min(1, (20 - low) / 20))
            if sample.high and sample.high <= sample.radius then
                margin, color = "Within estimated aggro range", colors.danger
            elseif low <= 0 then margin, color = "~Aggro boundary", colors.caution
            elseif sample.high then
                margin = string.format("~%g-%g yd before aggro", low, sample.high - sample.radius)
                color = low > 5 and colors.margin or colors.caution
            else
                margin = string.format("~>%g yd before aggro", low)
                color = low > 5 and colors.margin or colors.caution
            end
        end
    end
    if margin then label = label .. (label ~= "" and "\n" or "") .. margin end
    return label, color, fill, margin ~= nil
end

local function clearEffects(view)
    if view.effects then
        view.effects:Hide()
        local marker = view.effects.marker
        view.effects.large:Hide()
        if marker then
            marker.icon:SetAlpha(1)
            marker.border:SetAlpha(1)
        end
        if marker and marker.gcColor then
            marker.gcEnemyTint = nil
            marker.border:SetVertexColor(unpack(marker.gcColor))
        end
        view.effects.marker = nil
    end
end
local function hide(view)
    view:Hide()
    clearEffects(view)
end
local function makeView(plate)
    local view = CreateFrame("Frame", nil, plate)
    view:EnableMouse(false)
    view:SetSize(170, 38)
    view.track = view:CreateTexture(nil, "BACKGROUND")
    view.track:SetSize(116, 5)
    view.track:SetColorTexture(.12, .14, .16, .9)
    view.fill = view:CreateTexture(nil, "ARTWORK")
    view.fill:SetPoint("TOPLEFT", view.track, "TOPLEFT")
    view.fill:SetHeight(5)
    view.label = view:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    view.label:SetWidth(200)
    views[plate] = view
    return view
end
local function targetTint(sample)
    if not readable(sample.targetingDisplay) then
        local api = C_CurveUtil
        if api and type(api.EvaluateColorFromBoolean) == "function"
            and type(api.EvaluateColorValueFromBoolean) == "function" and type(CreateColor) == "function" then
            local ok, color, alpha, largeAlpha, smallAlpha = pcall(function()
                if not nativeRed then
                    nativeRed, nativeYellow = CreateColor(unpack(colors.danger)),
                        CreateColor(unpack(addon.Settings.Palette.gold))
                end
                local tint = api.EvaluateColorFromBoolean(sample.targetingDisplay, nativeRed, nativeYellow)
                return {tint:GetRGB()}, api.EvaluateColorValueFromBoolean(sample.targetingDisplay, .9, .65),
                    api.EvaluateColorValueFromBoolean(sample.targetingDisplay, 1, 0),
                    api.EvaluateColorValueFromBoolean(sample.targetingDisplay, 0, 1)
            end)
            if ok then return color, alpha, true, largeAlpha, smallAlpha end
            issues.errors = issues.errors + 1
            issues.last = "target display: native color API call failed"
        else issues.last = "target display: native color API unavailable" end
    end
    local targeting = sample.targeting == true
    return targeting and colors.danger or addon.Settings.Palette.gold, targeting and .9 or .65,
        false, targeting and 1 or 0, targeting and 0 or 1
end
local function effects(view, marker, sample)
    if view.effects and view.effects.marker ~= marker then clearEffects(view) end
    if not marker then clearEffects(view); return end
    local fx = view.effects
    if not fx then
        fx = CreateFrame("Frame", nil, marker)
        fx:EnableMouse(false); fx:SetAllPoints()
        fx.glow = fx:CreateTexture(nil, "OVERLAY")
        fx.glow:SetTexture(addon.MarkerStyle.Path .. "glow.tga")
        fx.glow:SetPoint("CENTER"); fx.glow:SetSize(56, 56)
        fx.glow:SetBlendMode("ADD")
        -- Fixed-size sibling: native alpha chooses the larger red badge without
        -- passing a secret value to protected size/scale or animation methods.
        fx.large = CreateFrame("Frame", nil, marker)
        fx.large:EnableMouse(false); fx.large:SetSize(38, 38)
        fx.large.icon = fx.large:CreateTexture(nil, "ARTWORK")
        fx.large.icon:SetPoint("CENTER"); fx.large.icon:SetSize(34, 34)
        local mask = fx.large:CreateMaskTexture()
        mask:SetAllPoints(fx.large.icon)
        mask:SetTexture("Interface\\Masks\\CircleMaskScalable")
        fx.large.icon:AddMaskTexture(mask)
        fx.large.border = fx.large:CreateTexture(nil, "OVERLAY")
        fx.large.border:SetAllPoints()
        fx.large.border:SetTexture(addon.MarkerStyle.Path .. "ring.tga")
        view.effects = fx
    end
    local color, alpha, native, largeAlpha, smallAlpha = targetTint(sample)
    marker.gcEnemyTint = color
    marker.border:SetVertexColor(unpack(color))
    fx.marker = marker
    fx:SetParent(marker)
    fx.glow:SetVertexColor(unpack(color))
    fx.glow:SetAlpha(alpha)
    fx:SetShown(db.glow)
    local large = fx.large
    large:SetParent(marker)
    large:ClearAllPoints(); large:SetPoint("CENTER", marker, "CENTER")
    local atlas = marker.icon.GetAtlas and marker.icon:GetAtlas()
    if not readable(atlas) or (type(atlas) == "string" and atlas ~= "") then
        large.icon:SetAtlas(atlas, false, nil, true)
    else
        large.icon:SetTexture(marker.icon:GetTexture())
        large.icon:SetTexCoord(marker.icon:GetTexCoord())
    end
    large.border:SetVertexColor(unpack(color))
    local close = db.flashInRange and number(sample.low) and number(sample.high) and sample.high <= db.redDistance
    local pulse = close and flashTime % .4 >= .2 and .35 or 1
    large.icon:SetAlpha(pulse); large.border:SetAlpha(pulse)
    large:SetAlpha(largeAlpha); large:Show()
    marker.icon:SetAlpha(smallAlpha); marker.border:SetAlpha(smallAlpha)
    return native
end

-- The alarm consumes readable threat only. Secret targeting may tint native
-- badges, but must never be inspected to trigger text or audio.
local warning, warningText, warningSync
local warningActive, lastAlarm = false, nil
local editingWarning, draggingWarning, warningUntil = false, false, 0
local warningDrag, warningDone, hookedColorPicker
local warningFontOK
local sounds = {{"Raid warning", "RAID_WARNING", 8959}, {"Ready check", "READY_CHECK", 8960},
    {"Alarm clock", "ALARM_CLOCK_WARNING_3", 12867},
    {"Alarm clock 1", "ALARM_CLOCK_WARNING_1"}, {"Alarm clock 2", "ALARM_CLOCK_WARNING_2"},
    {"Whisper", "TELL_MESSAGE"}, {"Map ping", "MAP_PING"},
    {"Quest complete", "IG_QUEST_LIST_COMPLETE"}, {"Level up", "LEVEL_UP"},
    {"Battleground ready", "PVP_THROUGH_QUEUE"},
    {"Raid boss whisper", "UI_RAID_BOSS_WHISPER_WARNING"}, {"Quest accepted", "IG_QUEST_LIST_OPEN"}}
local limits = {cheetahSoundChoice = {1, #sounds}, cheetahRepeat = {0, 60}, cheetahDuration = {1, 30},
    cheetahSize = {14, 64}, cheetahX = {-5000, 5000}, cheetahY = {-5000, 5000},
    cheetahR = {0, 1}, cheetahG = {0, 1}, cheetahB = {0, 1}}
local function normalize(key, setting)
    if not readable(setting) or type(setting) ~= type(defaults[key]) then return nil end
    if limits[key] then
        if not number(setting) then return nil end
        local range = limits[key]
        setting = math.max(range[1], math.min(range[2], setting))
        if key ~= "cheetahR" and key ~= "cheetahG" and key ~= "cheetahB" then setting = math.floor(setting + .5) end
    elseif key == "cheetahText" then
        setting = setting:gsub("[|%c]", ""):sub(1, 160)
        if setting:match("^%s*$") then return nil end
    end
    return setting
end
local function playAlarm()
    local choice = sounds[db.cheetahSoundChoice]
    local id = SOUNDKIT and SOUNDKIT[choice[2]] or choice[3]
    if not number(id) then issues.last = "Cheetah sound: selected sound unavailable on this client"; return end
    query("Cheetah sound", PlaySound, id, "Master")
end
local function cheetahActive()
    local ok, _, class = query("Cheetah class", UnitClass, "player")
    if not ok or class ~= "HUNTER" then return false, "not a hunter or class unavailable" end
    if value("Cheetah death", UnitIsDeadOrGhost, "player") ~= false then return false, "dead or unavailable" end
    -- Reuse the existing aura model when loaded, but keep this experiment removable
    -- and independent of Efficiency Alerts being enabled or installed.
    if addon.Efficiency then
        local auras, unknown = addon.Efficiency.Auras()
        local title = value("Cheetah spell", GetSpellInfo, 5118)
        if not title and C_Spell and C_Spell.GetSpellInfo then
            local info = value("Cheetah spell", C_Spell.GetSpellInfo, 5118)
            if type(info) == "table" and readable(info.name) then title = info.name end
        end
        if title and auras[title] or addon.Efficiency.Forms()[5118] == true then return true end
        return false, unknown and "aspect unavailable" or "Cheetah inactive"
    end
    local okAura, aura = query("Cheetah aura", C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID, 5118)
    return okAura and type(aura) == "table", okAura and "Cheetah inactive" or "aspect unavailable"
end
local function engaged(unit)
    if not hostile(unit) then return false end
    local tanking = value("Cheetah tanking", UnitDetailedThreatSituation, "player", unit)
    if tanking == true then return true end
    return value("Cheetah enemy target", UnitIsUnit, unit .. "target", "player") == true
        and value("Cheetah combat", UnitAffectingCombat, "player") == true
end
local function drawWarning(preview)
    if not warning then
        warning = CreateFrame("Frame", "GroupCompassCheetahWarning", UIParent)
        warning:SetFrameStrata("FULLSCREEN_DIALOG"); warning:SetFrameLevel(100)
        warning:SetClampedToScreen(true); warning:SetSize(1100, 300); warning:EnableMouse(false); warning:SetMovable(true)
        warningText = warning:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
        warningText:SetPoint("CENTER", warning, "CENTER"); warningText:SetWidth(1060)
        warningText:SetJustifyH("CENTER"); warningText:SetShadowColor(0, 0, 0, 1); warningText:SetShadowOffset(2, -2)
        warningDrag = CreateFrame("Button", "GroupCompassWarningDragHandle", warning, "BackdropTemplate")
        warningDrag:SetPoint("CENTER"); warningDrag:RegisterForDrag("LeftButton")
        warningDrag:SetBackdrop({edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 2})
        warningDrag:SetBackdropBorderColor(.15, .7, 1, 1)
        local hint = warningDrag:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        hint:SetPoint("BOTTOMLEFT", warningDrag, "TOPLEFT", 0, 6); hint:SetText("Drag warning to move")
        warningDone = CreateFrame("Button", nil, warningDrag, "UIPanelButtonTemplate")
        warningDone:SetPoint("BOTTOMRIGHT", warningDrag, "TOPRIGHT", 0, 2)
        warningDone:SetSize(70, 22); warningDone:SetText("Done")
        warningDone:SetScript("OnClick", function() awareness.EditWarning(false) end)
        warningDrag:SetScript("OnDragStart", function() draggingWarning = true; warning:StartMoving() end)
        warningDrag:SetScript("OnDragStop", function()
            warning:StopMovingOrSizing(); draggingWarning = false
            if not editingWarning then return end
            local x, y = warning:GetCenter(); local px, py = UIParent:GetCenter()
            if number(x) and number(y) and number(px) and number(py) then
                db.cheetahX, db.cheetahY = normalize("cheetahX", x - px), normalize("cheetahY", y - py)
                if warningSync then warningSync() end
                drawWarning(true)
            end
        end)
    end
    -- Keep our preview above settings but below an open native color picker.
    local picker = ColorPickerFrame
    if editingWarning and picker and value("color picker visibility", picker.IsShown, picker) == true then
        local strata = value("color picker strata", picker.GetFrameStrata, picker)
        local level = value("color picker level", picker.GetFrameLevel, picker)
        warning:SetFrameStrata(type(strata) == "string" and strata or "DIALOG")
        warning:SetFrameLevel(number(level) and math.max(0, level - 1) or 0)
    else warning:SetFrameStrata("FULLSCREEN_DIALOG"); warning:SetFrameLevel(100) end
    if not draggingWarning then
        warning:ClearAllPoints(); warning:SetPoint("CENTER", UIParent, "CENTER", db.cheetahX, db.cheetahY)
    end
    -- Font setters can fail without raising an error. Keep an inherited font
    -- and report the failure instead of claiming a visible warning from sound alone.
    warningText:SetFontObject(GameFontNormalHuge or "GameFontNormalHuge")
    local ok, set = query("Cheetah font", warningText.SetFont, warningText,
        STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF", db.cheetahSize, "OUTLINE")
    warningFontOK = ok and set ~= false
    warningText:SetTextColor(db.cheetahR, db.cheetahG, db.cheetahB, 1)
    warningText:SetText((preview and "Preview: " or "") .. db.cheetahText)
    warningText:SetAlpha(1); warningText:Show(); warning:SetAlpha(1); warning:Show()
    local width = value("warning bounds", warningText.GetStringWidth, warningText)
    local height = value("warning bounds", warningText.GetStringHeight, warningText)
    width = number(width) and math.max(300, math.min(1100, width + 24)) or 600
    height = number(height) and math.max(36, math.min(300, height + 16)) or 60
    if not draggingWarning then warning:SetSize(width + 20, height + 60) end
    warningDrag:SetSize(width, height); warningDrag:SetShown(editingWarning)
end
function awareness.EditWarning(edit)
    if not db then return end
    editingWarning = edit == nil and not editingWarning or edit == true
    if not editingWarning and draggingWarning then warning:StopMovingOrSizing(); draggingWarning = false end
    if editingWarning then drawWarning(true)
    else
        if warningDrag then warningDrag:Hide() end
        if db.enabled then awareness.Refresh() elseif warning then warning:Hide() end
    end
    if warningSync then warningSync() end
end
local function updateWarning(confirmed, active, reason)
    local aspectActive, now = active, value("Cheetah clock", GetTime)
    if db.cheetah then
        if active then
            local threat = value("Cheetah threat", UnitThreatSituation, "player")
            active = confirmed or number(threat) and threat >= 2 or false
            if not active then
                for _, unit in ipairs({"target", "focus", "mouseover", "boss1", "boss2", "boss3", "boss4", "boss5"}) do
                    if engaged(unit) then active = true; break end
                end
            end
            reason = active and "confirmed threat with Cheetah" or "no readable threat"
        end
    end
    if not aspectActive or not db.cheetah then warningUntil = 0
    elseif active and number(now) then warningUntil = now + db.cheetahDuration end
    local held = aspectActive and number(now) and now < warningUntil
    if held and not active then reason = "recent confirmed threat (duration)" end
    last.cheetah = reason
    if editingWarning then drawWarning(true)
    elseif active or held then drawWarning(false)
    elseif warning then warning:Hide() end
    if active then
        if db.cheetahSound and number(now) and (not lastAlarm or now - lastAlarm >= math.max(1, db.cheetahRepeat))
            and (not warningActive or db.cheetahRepeat > 0) then
            playAlarm(); lastAlarm = now
        end
    end
    warningActive = active or held or false
end

function awareness.Refresh()
    if not db or not db.enabled then return end
    revision = revision + 1
    local snapshot = {seen = 0, plates = 0, ranges = 0, targeting = 0, targetingUnknown = 0,
        targetingRestricted = 0, nativeTargeting = 0, effects = 0, skipped = {}}
    local function skip(reason) snapshot.skipped[reason] = (snapshot.skipped[reason] or 0) + 1 end
    local confirmedThreat = false
    local watchCheetah, cheetahReason = false, "disabled"
    if db.cheetah then watchCheetah, cheetahReason = cheetahActive() end
    local plates = value("nameplates", C_NamePlate and C_NamePlate.GetNamePlates)
    if type(plates) == "table" then
        for _, plate in pairs(plates) do
            snapshot.seen = snapshot.seen + 1
            if allowed(plate) then
                local unit = unitOf(plate)
                local eligible, reason = hostile(unit)
                if eligible then
                    if watchCheetah and engaged(unit) then confirmedThreat = true end
                    local sample = awareness.Sample(unit)
                    if sample.player ~= nil then
                        local view = views[plate] or makeView(plate)
                        view.unit, view.revision = unit, revision
                        -- Keep NPC estimates above the name, leaving cast bars below.
                        -- Player distances stay below so class badges remain unobstructed.
                        local above = sample.player == false
                        local unitFrame = plate.UnitFrame
                        local anchor, offset = plate, above and 18 or -3
                        if allowed(unitFrame) then
                            if allowed(unitFrame.healthBar) then anchor = unitFrame.healthBar end
                            if above then
                                local name = unitFrame.name
                                if allowed(name) and value("name visibility", name.IsShown, name) == true then
                                    anchor, offset = name, 3
                                end
                            else
                                local castBar = unitFrame.castBar
                                if allowed(castBar) and value("cast bar visibility", castBar.IsShown, castBar) == true then
                                    anchor = castBar
                                end
                            end
                        end
                        if view.anchor ~= anchor or view.above ~= above then
                            view:ClearAllPoints()
                            view:SetPoint(above and "BOTTOM" or "TOP", anchor, above and "TOP" or "BOTTOM", 0, offset)
                            view.track:ClearAllPoints()
                            view.track:SetPoint(above and "BOTTOM" or "TOP")
                            view.anchor, view.above = anchor, above
                        end
                        local marker = sample.player == true and addon.PartyMarkers.GetClassMarker(plate, unit)
                        sample.nativeTargeting = effects(view, marker, sample)
                        local label, color, fill, bar = awareness.Presentation(sample)
                        view.label:ClearAllPoints()
                        if above then view.label:SetPoint("BOTTOM", view, "BOTTOM", 0, bar and 7 or 0)
                        else view.label:SetPoint("TOP", 0, bar and -7 or 0) end
                        view.label:SetText(label)
                        view.track:SetShown(bar); view.fill:SetShown(bar)
                        view.fill:SetWidth(math.max(.1, 116 * fill))
                        view.fill:SetColorTexture(unpack(color))
                        view:Show()
                        snapshot.plates = snapshot.plates + 1
                        snapshot.ranges = snapshot.ranges + (sample.low and 1 or 0)
                        snapshot.targeting = snapshot.targeting + (sample.targeting == true and 1 or 0)
                        snapshot.targetingUnknown = snapshot.targetingUnknown + (sample.targeting == nil and 1 or 0)
                        snapshot.targetingRestricted = snapshot.targetingRestricted + (not readable(sample.targetingDisplay) and 1 or 0)
                        snapshot.nativeTargeting = snapshot.nativeTargeting + (sample.nativeTargeting and 1 or 0)
                        snapshot.effects = snapshot.effects + (view.effects and view.effects:IsShown() and 1 or 0)
                        snapshot.engine = sample.engine
                        if snapshot.plates == 1 then snapshot.sample = unit .. " " .. label end
                    else skip("player type unavailable") end
                else skip(reason) end
            else skip("forbidden or unavailable plate") end
        end
    end
    for plate, view in pairs(views) do
        if view.revision ~= revision or not allowed(plate) then hide(view) end
    end
    last = snapshot
    updateWarning(confirmedThreat, watchCheetah, cheetahReason)
end
local function poll(_, delta)
    flashTime = flashTime + delta
    elapsed = elapsed + delta
    if elapsed >= .2 then elapsed = 0; awareness.Refresh() end
end
local function sync()
    for _, view in pairs(views) do hide(view) end
    driver:UnregisterAllEvents()
    driver:SetScript("OnUpdate", nil)
    elapsed, last, flashTime = 0, {}, 0
    if not db.enabled then
        warningUntil, warningActive = 0, false
        if editingWarning then drawWarning(true) elseif warning then warning:Hide() end
    end
    if db.enabled then
        for _, event in ipairs({"NAME_PLATE_UNIT_ADDED", "NAME_PLATE_UNIT_REMOVED", "PLAYER_ENTERING_WORLD", "UNIT_AURA", "PLAYER_REGEN_ENABLED", "PLAYER_REGEN_DISABLED", "UNIT_THREAT_SITUATION_UPDATE"}) do
            driver:RegisterEvent(event)
        end
        driver:SetScript("OnUpdate", poll)
        awareness.Refresh()
    end
    if controls then
        syncing = true
        for key, control in pairs(controls) do control:SetChecked(db[key]) end
        sliders.redDistance:SetMinMaxValues(5, db.yellowDistance - 1)
        sliders.yellowDistance:SetMinMaxValues(db.redDistance + 1, 45)
        for key, slider in pairs(sliders) do
            slider:SetValue(db[key])
            sliderLabels[key]:SetText((key == "redDistance" and "Red within: " or "Yellow up to: ") .. db[key] .. " yd")
        end
        syncing = false
    end
    if warningSync then warningSync() end
end
function awareness.Set(key, setting)
    if defaults[key] == nil then return end
    if key == "redDistance" or key == "yellowDistance" then
        if not number(setting) then return end
        local low = key == "redDistance" and 5 or db.redDistance + 1
        local high = key == "redDistance" and db.yellowDistance - 1 or 45
        setting = math.max(low, math.min(high, math.floor(setting + .5)))
    else setting = normalize(key, setting); if setting == nil then return end end
    if db[key] == setting then return end
    db[key] = setting
    if key == "enabled" and not setting then
        editingWarning = false
        if warning and draggingWarning then warning:StopMovingOrSizing() end
        draggingWarning = false
    end
    sync()
end
function awareness.Report()
    local icons = value("class-icon report", addon.PartyMarkers and addon.PartyMarkers.Report)
    if db.enabled then awareness.Refresh() end
    local report = {version = 4, enabled = db.enabled, errors = issues.errors,
        restricted = issues.restricted, lastIssue = issues.last,
        redDistance = db.redDistance, yellowDistance = db.yellowDistance, flashInRange = db.flashInRange}
    report.classIcons = type(icons) == "string" and icons or "Class-icon report unavailable"
    local getCVar = C_CVar and C_CVar.GetCVar or GetCVar
    report.enemyNameplates = value("enemy nameplates", getCVar, "nameplateShowEnemies")
    report.allNameplates = value("all nameplates", getCVar, "nameplateShowAll")
    report.hasTarget = value("target presence", UnitExists, "target")
    for key, entry in pairs(last) do report[key] = entry end
    report.warningActive, report.warningPreview = warningActive, editingWarning
    report.warningDuration = db.cheetahDuration
    report.warningShown = warning and value("warning visibility", warning.IsShown, warning) or false
    report.warningTextShown = warningText and value("warning text visibility", warningText.IsShown, warningText) or false
    report.warningVisible = warning and value("warning actual visibility", warning.IsVisible, warning) or false
    report.warningTextWidth = warningText and value("warning text width", warningText.GetStringWidth, warningText)
    report.warningTextHeight = warningText and value("warning text height", warningText.GetStringHeight, warningText)
    report.warningFontOK = warningFontOK
    report.warningX, report.warningY, report.warningSize = db.cheetahX, db.cheetahY, db.cheetahSize
    db.report = report
    print(string.format("BlizzVision threat experiment: %s; plates %d; ranges %d; targeting you %d; target unknown %d; effects %d; %s; errors %d; restricted %d.",
        db.enabled and "on" or "off", report.plates or 0, report.ranges or 0, report.targeting or 0,
        report.targetingUnknown or 0, report.effects or 0, report.engine or "no range sample", report.errors, report.restricted))
    if issues.last then print(issues.last) end
    local skips = {}
    for reason, count in pairs(report.skipped or {}) do skips[#skips + 1] = reason .. " " .. count end
    table.sort(skips)
    print(string.format("Threat scan: seen %d; processed %d; restricted targets %d; native target icons %d; skipped: %s.",
        report.seen or 0, report.plates or 0, report.targetingRestricted or 0, report.nativeTargeting or 0,
        #skips > 0 and table.concat(skips, ", ") or "none"))
    print(string.format("PvP distance bar: red <=%d, yellow <=%d, green >%d yd; gray unknown. Icon: yellow enemy, red targeting you.",
        db.redDistance, db.yellowDistance, db.yellowDistance))
    print(report.classIcons)
    print("Nameplates: enemies=" .. tostring(report.enemyNameplates) .. "; all=" .. tostring(report.allNameplates) .. "; target=" .. tostring(report.hasTarget) .. ".")
    print("Cheetah warning: " .. (report.cheetah or "not sampled") .. "; configure under Threat awareness > Hunter.")
    print("Warning display: active=" .. tostring(report.warningActive) .. "; frame=" .. tostring(report.warningShown)
        .. "; text=" .. tostring(report.warningTextShown) .. "; visible=" .. tostring(report.warningVisible) .. "; font=" .. tostring(report.warningFontOK)
        .. "; bounds=" .. tostring(report.warningTextWidth) .. "x" .. tostring(report.warningTextHeight)
        .. "; position=" .. db.cheetahX .. "," .. db.cheetahY .. "; size=" .. db.cheetahSize .. ".")
    print("Red icons are larger; close-range flash " .. (db.flashInRange and "on" or "off") .. ". Unknown distance stays steady.")
    print("Capture saved in GroupCompassThreatDB.report on /reload or logout. Range and aggro are estimates. Enemy spell availability is unknown.")
    return report
end

local function text(parent, label, y)
    local region = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    region:SetPoint("TOPLEFT", 24, y); region:SetWidth(380); region:SetJustifyH("LEFT")
    region:SetText(label)
    return region
end
function awareness.OpenOptions()
    if db then addon.Options.Open("threat") end
end
function awareness.BuildPage(parent)
    if not panel then
        panel = parent
        text(panel, "Threat awareness (experimental)", -20)
        controls = {}
        for index, row in ipairs({{"enabled", "Enable experiment (off stops all its updates)"},
            {"aggro", "NPC aggro estimate above the nameplate"},
            {"pvpBar", "PvP distance bar (green / yellow / red)"},
            {"distances", "Show enemy distance brackets"},
            {"glow", "Glow around enemy class icons"},
            {"flashInRange", "Flash red icons at close range"}}) do
            local key = row[1]
            local check = CreateFrame("CheckButton", nil, panel, "UICheckButtonTemplate")
            check:SetSize(24, 24); check:SetPoint("TOPLEFT", 22, -45 - (index - 1) * 29)
            check:SetScript("OnClick", function(self) awareness.Set(key, self:GetChecked() == true) end)
            local label = text(panel, row[2], -51 - (index - 1) * 29)
            label:ClearAllPoints(); label:SetPoint("LEFT", check, "RIGHT", 4, 0)
            label:SetWidth(350)
            controls[key] = check
        end
        text(panel, "Icon: |cffffc740yellow = enemy|r; |cffff4540larger red = targeting you|r", -231)
        sliders, sliderLabels = {}, {}
        for index, key in ipairs({"redDistance", "yellowDistance"}) do
            local y = -261 - (index - 1) * 68
            sliderLabels[key] = text(panel, "", y)
            local slider = CreateFrame("Slider", nil, panel)
            slider:SetSize(360, 16); slider:SetPoint("TOPLEFT", 28, y - 24)
            slider:SetOrientation("HORIZONTAL"); slider:SetMinMaxValues(5, 45)
            slider:SetValueStep(1); slider:SetObeyStepOnDrag(true)
            slider:SetThumbTexture("Interface\\Buttons\\UI-SliderBar-Button-Horizontal")
            local track = slider:CreateTexture(nil, "BACKGROUND")
            track:SetPoint("LEFT"); track:SetPoint("RIGHT"); track:SetHeight(4)
            track:SetColorTexture(.3, .32, .28, 1)
            slider:SetScript("OnValueChanged", function(_, setting)
                if not syncing then awareness.Set(key, setting) end
            end)
            sliders[key] = slider
        end
        text(panel, "5-45 yd. Red distance must stay below yellow distance.", -378)
        text(panel, "Bar: |cff4dd973green = farther away|r; gray = unknown.", -402)
        text(panel, "Red icons flash only when the distance estimate is within Red within. Unknown distance stays steady. This is not an enemy spell-range check. Requires enemy nameplates (V).", -426)
        local report = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
        report:SetSize(150, 24); report:SetPoint("TOPLEFT", 24, -510)
        report:SetText("Diagnostic report"); report:SetScript("OnClick", function() awareness.Report() end)
        text(panel, "Hunter: Cheetah stun-risk warning", -566)
        text(panel, "Only while Cheetah is active and readable threat is confirmed. No automatic aspect switch. Unknown/restricted threat cannot trigger this alarm.", -590):SetHeight(44)
        local warningChecks, warningSliders, warningLabels = {}, {}, {}
        for i, row in ipairs({{"cheetah", "Enable Cheetah warning"}, {"cheetahSound", "Play warning sound"}}) do
            local key = row[1]
            local check = CreateFrame("CheckButton", nil, panel, "UICheckButtonTemplate")
            check:SetSize(24, 24); check:SetPoint("TOPLEFT", 22, -640 - (i - 1) * 29)
            local label = text(panel, row[2], 0)
            label:ClearAllPoints(); label:SetPoint("LEFT", check, "RIGHT", 4, 0)
            check:SetScript("OnClick", function(self) awareness.Set(key, self:GetChecked() == true) end)
            warningChecks[key] = check
        end
        text(panel, "Warning text (Enter saves; Escape cancels)", -707)
        local edit = CreateFrame("EditBox", nil, panel, "InputBoxTemplate")
        edit:SetSize(420, 26); edit:SetPoint("TOPLEFT", 28, -730); edit:SetAutoFocus(false); edit:SetMaxLetters(160)
        edit:SetScript("OnEnterPressed", function(self) awareness.Set("cheetahText", self:GetText()); self:SetText(db.cheetahText); self:ClearFocus() end)
        edit:SetScript("OnEscapePressed", function(self) self:SetText(db.cheetahText); self:ClearFocus() end)
        local choices = {}
        for index, choice in ipairs(sounds) do
            if number(SOUNDKIT and SOUNDKIT[choice[2]] or choice[3]) then choices[#choices + 1] = {index, choice[1]} end
        end
        local _, refreshSound = addon.Options.Dropdown("Warning sound", "cheetahSoundChoice", choices,
            -751, panel, function() return db end, awareness.Set)
        local preview = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
        preview:SetSize(130, 24); preview:SetPoint("TOPLEFT", 276, -771); preview:SetText("Test sound")
        preview:SetScript("OnClick", playAlarm)
        local visual = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
        visual:SetSize(130, 24); visual:SetPoint("TOPLEFT", 276, -804); visual:SetText("Edit warning")
        visual:SetScript("OnClick", function() awareness.EditWarning() end)
        local color = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
        color:SetSize(230, 24); color:SetPoint("TOPLEFT", 24, -804); color:SetText("Warning color...")
        local swatch = color:CreateTexture(nil, "OVERLAY")
        swatch:SetSize(16, 16); swatch:SetPoint("RIGHT", -8, 0)
        color:SetScript("OnClick", function()
            local picker = ColorPickerFrame
            if not picker or not picker.SetupColorPickerAndShow then
                print("BlizzVision: WoW's color picker is unavailable."); return
            end
            local previous = {db.cheetahR, db.cheetahG, db.cheetahB}
            awareness.EditWarning(true)
            local function apply(r, g, b)
                r, g, b = normalize("cheetahR", r), normalize("cheetahG", g), normalize("cheetahB", b)
                if not r or not g or not b then return end
                db.cheetahR, db.cheetahG, db.cheetahB = r, g, b
                if editingWarning then drawWarning(true) elseif db.enabled then awareness.Refresh() end
                if warningSync then warningSync() end
            end
            if hookedColorPicker ~= picker and picker.HookScript then
                picker:HookScript("OnHide", function() if editingWarning then drawWarning(true) end end)
                hookedColorPicker = picker
            end
            picker:SetupColorPickerAndShow({r = previous[1], g = previous[2], b = previous[3], hasOpacity = false,
                swatchFunc = function() apply(picker:GetColorRGB()) end,
                cancelFunc = function() apply(unpack(previous)) end})
            drawWarning(true)
        end)
        local rows = {{"cheetahRepeat", "Repeat sound (0 = once per threat)", 0, 60, 1},
            {"cheetahDuration", "Warning duration after last threat (seconds)", 1, 30, 1},
            {"cheetahSize", "Warning text size (live preview)", 14, 64, 1}}
        for i, row in ipairs(rows) do
            local key, y = row[1], -854 - (i - 1) * 66
            warningLabels[key] = text(panel, "", y)
            local slider = CreateFrame("Slider", nil, panel)
            slider:SetSize(360, 16); slider:SetPoint("TOPLEFT", 28, y - 24)
            slider:SetOrientation("HORIZONTAL"); slider:SetMinMaxValues(row[3], row[4])
            slider:SetValueStep(row[5]); slider:SetObeyStepOnDrag(true)
            slider:SetThumbTexture("Interface\\Buttons\\UI-SliderBar-Button-Horizontal")
            local track = slider:CreateTexture(nil, "BACKGROUND")
            track:SetPoint("LEFT"); track:SetPoint("RIGHT"); track:SetHeight(4); track:SetColorTexture(.3, .32, .28, 1)
            slider:SetScript("OnValueChanged", function(_, setting)
                if not syncing then
                    if key == "cheetahSize" then awareness.EditWarning(true) end
                    awareness.Set(key, setting)
                    if editingWarning then drawWarning(true) end
                end
            end)
            warningSliders[key] = slider
        end
        local sample = text(panel, "", -1070); sample:SetHeight(48)
        text(panel, "Edit warning keeps a live preview on screen. Drag its blue outline; change size/color here, then click Done on the warning. Leaving Cheetah clears real alerts immediately.", -1124):SetHeight(64)
        warningSync = function()
            syncing = true
            for key, check in pairs(warningChecks) do check:SetChecked(db[key]) end
            for _, row in ipairs(rows) do
                local key = row[1]
                warningSliders[key]:SetValue(db[key])
                warningLabels[key]:SetText(row[2] .. ": " .. string.format(row[5] < 1 and "%.2f" or "%d", db[key]))
            end
            edit:SetText(db.cheetahText); refreshSound()
            sample:SetText(db.cheetahText); sample:SetTextColor(db.cheetahR, db.cheetahG, db.cheetahB)
            swatch:SetColorTexture(db.cheetahR, db.cheetahG, db.cheetahB, 1)
            visual:SetText(editingWarning and "Finish editing" or "Edit warning")
            syncing = false
        end
        panel:SetScript("OnShow", sync)
    end
    sync()
end

driver:RegisterEvent("ADDON_LOADED")
driver:SetScript("OnEvent", function(_, event, unit)
    if event == "ADDON_LOADED" then
        if unit ~= addonName then return end
        if type(GroupCompassThreatDB) ~= "table" then GroupCompassThreatDB = {} end
        db = GroupCompassThreatDB
        -- Preserve the old single warning distance as the new yellow boundary.
        if not number(db.yellowDistance) and number(db.danger) then db.yellowDistance = db.danger end
        for key, fallback in pairs(defaults) do
            if key == "redDistance" or key == "yellowDistance" then
                local low, high = key == "redDistance" and 5 or 6, key == "redDistance" and 44 or 45
                db[key] = number(db[key]) and math.max(low, math.min(high, math.floor(db[key] + .5))) or fallback
            else db[key] = normalize(key, db[key]); if db[key] == nil then db[key] = fallback end end
        end
        db.redDistance = math.min(db.redDistance, db.yellowDistance - 1)
        db.danger, db.flash = nil, nil
        sync()
    elseif event == "NAME_PLATE_UNIT_REMOVED" then
        if readable(unit) then
            for _, view in pairs(views) do if view.unit == unit then hide(view) end end
        end
    elseif event ~= "UNIT_AURA" or unit == "player" then awareness.Refresh() end
end)
SLASH_GROUPCOMPASSTHREAT1 = "/gcthreat"
SlashCmdList.GROUPCOMPASSTHREAT = function(command)
    if not db then return end
    command = (command or ""):lower():match("^%s*(.-)%s*$")
    if command == "status" then awareness.Report()
    elseif command == "off" then awareness.Set("enabled", false)
    elseif command == "on" then awareness.Set("enabled", true)
    else awareness.OpenOptions() end
end
