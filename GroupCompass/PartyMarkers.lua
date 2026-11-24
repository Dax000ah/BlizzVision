local _, addon = ...
addon.PartyMarkers = {}
local markers, driver = {}, nil
local targetMarker, targetPlateUnit
local diagnostic
local retryElapsed = 0
local classTexture = "Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES"
local function readable(value) return not (issecretvalue and issecretvalue(value)) end
local function allowed(plate)
    return readable(plate) and plate and not (plate.IsForbidden and plate:IsForbidden())
end
local function plateUnit(plate)
    -- Era uses UnitFrame; newer Blizzard nameplates expose GetUnit.
    if plate.GetUnit then return plate:GetUnit() end
    if allowed(plate.UnitFrame) then return plate.UnitFrame.unit end
end

function addon.PartyMarkers.DecorateTarget(marker)
    marker.outline = marker:CreateTexture(nil, "ARTWORK")
    marker.outline:SetAllPoints()
    marker.outline:SetVertexColor(0.05, 0.1, 0.14)
    marker.fill = marker:CreateTexture(nil, "OVERLAY")
    marker.fill:SetPoint("CENTER")
end

function addon.PartyMarkers.ApplyTargetStyle(marker)
    local db = addon.Settings.Get()
    local size = db.targetSize
    local texture = addon.MarkerStyle.Path .. db.targetSymbol .. ".tga"
    marker:SetSize(size + 5, size + 5)
    marker.outline:SetTexture(texture)
    marker.fill:SetTexture(texture)
    marker.fill:SetSize(size, size)
    marker.fill:SetVertexColor(unpack(addon.Settings.Palette[db.targetColor]))
end

function addon.PartyMarkers.RefreshTarget()
    if targetMarker then targetMarker:Hide() end
    targetPlateUnit = nil
    if not addon.Settings.Get().showTargetMarker or not C_NamePlate
        or not C_NamePlate.GetNamePlateForUnit then return end
    local attackable = UnitCanAttack("player", "target")
    local isPlayer = UnitIsPlayer("target")
    if not readable(attackable) or not attackable or not readable(isPlayer) or isPlayer then return end

    local plate = C_NamePlate.GetNamePlateForUnit("target")
    if not allowed(plate) then return end
    local unit = plateUnit(plate)
    if not readable(unit) or type(unit) ~= "string" then return end
    if not targetMarker then
        targetMarker = CreateFrame("Frame", nil, UIParent)
        targetMarker:EnableMouse(false)
        addon.PartyMarkers.DecorateTarget(targetMarker)
    end
    addon.PartyMarkers.ApplyTargetStyle(targetMarker)
    targetMarker:SetParent(plate)
    targetMarker:ClearAllPoints()
    targetMarker:SetPoint("BOTTOM", plate, "TOP", 0, 12)
    targetPlateUnit = unit
    targetMarker:Show()
end
local function eligiblePlayer(unit, enemies)
    if not readable(unit) or type(unit) ~= "string" then return false, "unit unavailable", true end
    local player = UnitIsPlayer and UnitIsPlayer(unit)
    local self = UnitIsUnit and UnitIsUnit(unit, "player")
    if not readable(player) then return false, "player check restricted", true end
    if player == nil then return false, "player data unavailable", true end
    if not player then return false, "not player" end
    if not readable(self) then return false, "identity check restricted", true end
    if self then return false, "self" end
    local party = UnitInParty and UnitInParty(unit)
    local raid = UnitInRaid and UnitInRaid(unit)
    if enemies then
        if not readable(party) then return false, "party check restricted", true end
        if not readable(raid) then return false, "raid check restricted", true end
        if party or raid then return false, "group member" end
        local attackable = UnitCanAttack and UnitCanAttack("player", unit)
        if not readable(attackable) then return false, "hostility check restricted", true end
        if attackable == nil then return false, "hostility data unavailable", true end
        return attackable == true, "not attackable"
    end
    return (readable(party) and party) or (readable(raid) and raid), "not grouped"
end

local function classMarker(plate)
    local marker = markers[plate]
    if marker then return marker end
    marker = CreateFrame("Frame", nil, plate)
    marker:EnableMouse(false)
    marker:SetPoint("BOTTOM", plate, "TOP", 0, 10)
    marker.icon = marker:CreateTexture(nil, "ARTWORK")
    marker.icon:SetPoint("CENTER")
    marker.icon:SetTexture(classTexture)
    local mask = marker:CreateMaskTexture()
    mask:SetAllPoints(marker.icon)
    mask:SetTexture("Interface\\Masks\\CircleMaskScalable")
    marker.icon:AddMaskTexture(mask)
    marker.border = marker:CreateTexture(nil, "OVERLAY")
    marker.border:SetAllPoints()
    marker.border:SetTexture(addon.MarkerStyle.Path .. "ring.tga")
    markers[plate] = marker
    return marker
end

local function applyClassIcon(marker, class, coords)
    if coords then
        -- A pooled marker may previously have displayed a native class atlas.
        marker.icon:SetTexture(classTexture)
        marker.icon:SetTexCoord(unpack(coords))
        return true
    end
    -- GetClassAtlas formats the secret string; only the native texture consumes
    -- its secret result. Never index, compare, cache or report either value.
    return pcall(function()
        marker.icon:SetAtlas(GetClassAtlas(class), false, nil, true)
    end)
end

local function inPvP()
    if IsInInstance then
        local inInstance, instanceType = IsInInstance()
        if not readable(inInstance) or not readable(instanceType) then return false, "instance restricted" end
        if inInstance then
            return instanceType == "pvp" or instanceType == "arena",
                "instance " .. (type(instanceType) == "string" and instanceType or "unknown")
        end
    end
    local flagged = UnitIsPVP and UnitIsPVP("player")
    if not readable(flagged) then return false, "PvP flag restricted" end
    return flagged == true, flagged == true and "outdoor flagged" or "outdoor unflagged"
end

local function retryUnresolved(_, delta)
    retryElapsed = retryElapsed + delta
    if retryElapsed >= .2 then addon.PartyMarkers.Refresh() end
end

function addon.PartyMarkers.Refresh()
    retryElapsed = 0
    if driver then driver:SetScript("OnUpdate", nil) end
    for _, marker in pairs(markers) do marker:Hide() end
    local settings = addon.Settings.Get()
    diagnostic = {enabled = settings.showPartyClassIcons, auto = settings.autoPvPClassIcons,
        mode = "off", context = "not sampled", plates = 0, drawn = 0, native = 0, pending = 0, skipped = {}, stage = "nameplates"}
    if not settings.showPartyClassIcons then return end
    if not C_NamePlate or not C_NamePlate.GetNamePlates then
        diagnostic.context = "nameplate API unavailable"
        return
    end
    local enemies, context = false, "automatic PvP off"
    if settings.autoPvPClassIcons then enemies, context = inPvP() end
    diagnostic.mode, diagnostic.context = enemies and "enemy" or "party", context
    local function skipped(reason, pending)
        if pending then diagnostic.pending = diagnostic.pending + 1 end
        diagnostic.skipped[reason] = (diagnostic.skipped[reason] or 0) + 1
    end
    local size = enemies and 32 or 26
    -- Native nameplate collections may have gaps; Blizzard also uses pairs.
    for _, plate in pairs(C_NamePlate.GetNamePlates()) do
        diagnostic.plates = diagnostic.plates + 1
        diagnostic.stage = "nameplate unit"
        if allowed(plate) then
            local unit = plateUnit(plate)
            diagnostic.stage = "player eligibility"
            local eligible, reason, pending = eligiblePlayer(unit, enemies)
            if eligible then
                diagnostic.stage = "class data"
                local _, class = UnitClass(unit)
                local coords = readable(class) and type(class) == "string"
                    and CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[class]
                local nativeClass = enemies and not readable(class) and type(GetClassAtlas) == "function"
                if coords or nativeClass then
                    diagnostic.stage = "icon drawing"
                    local marker = classMarker(plate)
                    if applyClassIcon(marker, class, coords) then
                        marker.unit = unit
                        marker:SetSize(size, size)
                        marker.icon:SetSize(size - 4, size - 4)
                        local color = enemies and addon.Settings.Palette.gold or addon.Tracking.Color(1, unit)
                        marker.gcColor = color
                        marker.border:SetVertexColor(unpack(enemies and marker.gcEnemyTint or color))
                        marker:Show()
                        diagnostic.drawn = diagnostic.drawn + 1
                        if nativeClass then diagnostic.native = diagnostic.native + 1 end
                    else skipped("native class display failed", true) end
                elseif not readable(class) then skipped("class restricted", true)
                elseif type(class) ~= "string" then skipped("class unavailable", true)
                elseif not CLASS_ICON_TCOORDS then skipped("texture coordinates missing")
                else skipped("class texture unavailable") end
            else skipped(reason, pending) end
        else skipped("forbidden plate") end
    end
    diagnostic.stage = "complete"
    -- Nameplate events may precede usable unit/class data. Retry only unresolved
    -- plates on the existing driver; stop as soon as they resolve, leave or disable.
    if diagnostic.pending > 0 and driver then driver:SetScript("OnUpdate", retryUnresolved) end
end

function addon.PartyMarkers.Report()
    local ok, err = pcall(addon.PartyMarkers.Refresh)
    if not ok then
        local detail = readable(err) and type(err) == "string" and err:sub(1, 180) or "restricted/non-text error"
        return "Class icons: failed during " .. (diagnostic and diagnostic.stage or "refresh") .. ": " .. detail
    end
    local skips = {}
    for reason, count in pairs(diagnostic.skipped) do skips[#skips + 1] = reason .. " " .. count end
    table.sort(skips)
    local shown, visible, transparent = 0, 0, 0
    for _, marker in pairs(markers) do
        if marker.IsShown and marker:IsShown() then
            shown = shown + 1
            if marker.IsVisible then
                local success, value = pcall(marker.IsVisible, marker)
                if success and readable(value) and value == true then visible = visible + 1 end
            end
            if marker.GetEffectiveAlpha then
                local success, value = pcall(marker.GetEffectiveAlpha, marker)
                if success and readable(value) and type(value) == "number" and value <= 0 then transparent = transparent + 1 end
            end
        end
    end
    local cvar = "unknown"
    local getter = C_CVar and C_CVar.GetCVar or GetCVar
    if type(getter) == "function" then
        local success, value = pcall(getter, "nameplateShowEnemies")
        if success and readable(value) then
            if value == "1" then cvar = "on" elseif value == "0" then cvar = "off" end
        end
    end
    return string.format("Class icons: %s (%s); enabled %s; auto PvP %s; enemy nameplates %s.\nIcon scan: plates %d; drawn %d; shown %d; visible %d; transparent %d; native class icons %d; texture coords %s; pending %d; skipped: %s.",
        diagnostic.mode, diagnostic.context, diagnostic.enabled and "on" or "off",
        diagnostic.auto and "on" or "off", cvar, diagnostic.plates, diagnostic.drawn, shown, visible, transparent, diagnostic.native,
        CLASS_ICON_TCOORDS and "available" or "missing", diagnostic.pending, #skips > 0 and table.concat(skips, ", ") or "none")
end
-- Optional effects use this handle for their halo and removable enemy tint.
function addon.PartyMarkers.GetClassMarker(plate, unit)
    local marker = markers[plate]
    if marker and marker.unit == unit and marker:IsShown() then return marker end
end
function addon.PartyMarkers.Initialize()
    if driver then return end
    driver = CreateFrame("Frame")
    for _, event in ipairs({"NAME_PLATE_UNIT_ADDED", "NAME_PLATE_UNIT_REMOVED",
        "GROUP_ROSTER_UPDATE", "PLAYER_ENTERING_WORLD", "UNIT_FACTION", "UNIT_CONNECTION", "PLAYER_TARGET_CHANGED",
        "PLAYER_FLAGS_CHANGED"}) do
        driver:RegisterEvent(event)
    end
    driver:SetScript("OnEvent", function(_, event, unit)
        if event == "PLAYER_TARGET_CHANGED" then
            addon.PartyMarkers.RefreshTarget()
        elseif event == "NAME_PLATE_UNIT_REMOVED" then
            if not readable(unit) then return end
            if targetPlateUnit and unit == targetPlateUnit then
                targetMarker:Hide()
                targetPlateUnit = nil
            end
            for _, marker in pairs(markers) do
                if marker.unit == unit then marker:Hide() end
            end
        else
            addon.PartyMarkers.Refresh()
            if event == "NAME_PLATE_UNIT_ADDED" or event == "PLAYER_ENTERING_WORLD" or event == "UNIT_FACTION" then
                addon.PartyMarkers.RefreshTarget()
            end
        end
    end)
    addon.PartyMarkers.Refresh()
    addon.PartyMarkers.RefreshTarget()
end
