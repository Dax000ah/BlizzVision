local _, addon = ...
addon.PartyMarkers = {}
local markers, driver = {}, nil
local targetMarker, targetPlateUnit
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
    if not readable(unit) or type(unit) ~= "string" then return false end
    local player = UnitIsPlayer and UnitIsPlayer(unit)
    local self = UnitIsUnit and UnitIsUnit(unit, "player")
    if not readable(player) or not player or not readable(self) or self then return false end
    local party = UnitInParty and UnitInParty(unit)
    local raid = UnitInRaid and UnitInRaid(unit)
    if enemies then
        if not readable(party) or party or not readable(raid) or raid then return false end
        local attackable = UnitCanAttack and UnitCanAttack("player", unit)
        return readable(attackable) and attackable == true
    end
    return (readable(party) and party) or (readable(raid) and raid)
end

local function classMarker(plate)
    local marker = markers[plate]
    if marker then return marker end
    marker = CreateFrame("Frame", nil, plate)
    marker:EnableMouse(false)
    marker:SetPoint("BOTTOM", plate, "TOP", 0, 10)
    marker.icon = marker:CreateTexture(nil, "ARTWORK")
    marker.icon:SetPoint("CENTER")
    marker.icon:SetTexture("Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES")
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

local function inPvP()
    if IsInInstance then
        local inInstance, instanceType = IsInInstance()
        if not readable(inInstance) or not readable(instanceType) then return false end
        if inInstance then return instanceType == "pvp" or instanceType == "arena" end
    end
    local flagged = UnitIsPVP and UnitIsPVP("player")
    return readable(flagged) and flagged == true
end

function addon.PartyMarkers.Refresh()
    for _, marker in pairs(markers) do marker:Hide() end
    local settings = addon.Settings.Get()
    if not settings.showPartyClassIcons or not C_NamePlate
        or not C_NamePlate.GetNamePlates then return end
    local enemies = settings.autoPvPClassIcons and inPvP()
    local size = enemies and 32 or 26
    for _, plate in ipairs(C_NamePlate.GetNamePlates()) do
        if allowed(plate) then
            local unit = plateUnit(plate)
            if eligiblePlayer(unit, enemies) then
                local _, class = UnitClass(unit)
                local coords = readable(class) and type(class) == "string"
                    and CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[class]
                if coords then
                    local marker = classMarker(plate)
                    marker.unit = unit
                    marker:SetSize(size, size)
                    marker.icon:SetSize(size - 4, size - 4)
                    marker.icon:SetTexCoord(unpack(coords))
                    local color = enemies and addon.Settings.Palette.red or addon.Tracking.Color(1, unit)
                    marker.border:SetVertexColor(unpack(color))
                    marker:Show()
                end
            end
        end
    end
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
