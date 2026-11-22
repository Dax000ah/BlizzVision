-- Optional experiment. Owns its settings, events, polling and every added region.
-- Removing this file's TOC entry leaves the main addon fully functional.
local addonName, addon = ...
local awareness = {}
addon.ThreatAwareness = awareness
local defaults = {enabled = true, aggro = true, pvpBar = true, distances = true, glow = true, flashInRange = true,
    redDistance = 15, yellowDistance = 30}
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

function awareness.Refresh()
    if not db or not db.enabled then return end
    revision = revision + 1
    local snapshot = {seen = 0, plates = 0, ranges = 0, targeting = 0, targetingUnknown = 0,
        targetingRestricted = 0, nativeTargeting = 0, effects = 0, skipped = {}}
    local function skip(reason) snapshot.skipped[reason] = (snapshot.skipped[reason] or 0) + 1 end
    local plates = value("nameplates", C_NamePlate and C_NamePlate.GetNamePlates)
    if type(plates) == "table" then
        for _, plate in pairs(plates) do
            snapshot.seen = snapshot.seen + 1
            if allowed(plate) then
                local unit = unitOf(plate)
                local eligible, reason = hostile(unit)
                if eligible then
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
    if db.enabled then
        for _, event in ipairs({"NAME_PLATE_UNIT_ADDED", "NAME_PLATE_UNIT_REMOVED", "PLAYER_ENTERING_WORLD"}) do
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
end
function awareness.Set(key, setting)
    if defaults[key] == nil then return end
    if key == "redDistance" or key == "yellowDistance" then
        if not number(setting) then return end
        local low = key == "redDistance" and 5 or db.redDistance + 1
        local high = key == "redDistance" and db.yellowDistance - 1 or 45
        setting = math.max(low, math.min(high, math.floor(setting + .5)))
    elseif type(setting) ~= "boolean" then return end
    if db[key] == setting then return end
    db[key] = setting
    sync()
end
function awareness.Report()
    if db.enabled then awareness.Refresh() end
    local report = {version = 3, enabled = db.enabled, errors = issues.errors,
        restricted = issues.restricted, lastIssue = issues.last,
        redDistance = db.redDistance, yellowDistance = db.yellowDistance, flashInRange = db.flashInRange}
    for key, entry in pairs(last) do report[key] = entry end
    db.report = report
    print(string.format("Group Compass threat experiment: %s; plates %d; ranges %d; targeting you %d; target unknown %d; effects %d; %s; errors %d; restricted %d.",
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
    if not db then return end
    if not panel then
        panel = CreateFrame("Frame", "GroupCompassThreatOptions", UIParent, "BackdropTemplate")
        panel:SetSize(430, 560); panel:SetPoint("CENTER"); panel:SetFrameStrata("DIALOG")
        panel:EnableMouse(true); panel:SetClampedToScreen(true)
        panel:SetBackdrop({bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1})
        panel:SetBackdropColor(.06, .08, .07, .98)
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
        local buttons = {{"Diagnostic report", 24, -519, 150, function() awareness.Report() end},
            {"Done", 300, -519, 100, function() panel:Hide() end}}
        if addon.Options and addon.Options.Open then
            buttons[#buttons + 1] = {"Back to Group Compass", 24, -479, 230, function()
                panel:Hide(); addon.Options.Open()
            end}
        end
        for _, row in ipairs(buttons) do
            local button = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
            button:SetSize(row[4], 24)
            button:SetPoint("TOPLEFT", row[2], row[3]); button:SetText(row[1]); button:SetScript("OnClick", row[5])
        end
        UISpecialFrames[#UISpecialFrames + 1] = "GroupCompassThreatOptions"
    end
    sync()
    panel:Show()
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
            elseif type(db[key]) ~= "boolean" then db[key] = fallback end
        end
        db.redDistance = math.min(db.redDistance, db.yellowDistance - 1)
        db.danger, db.flash = nil, nil
        sync()
    elseif event == "NAME_PLATE_UNIT_REMOVED" then
        if readable(unit) then
            for _, view in pairs(views) do if view.unit == unit then hide(view) end end
        end
    else awareness.Refresh() end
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
