local _, addon = ...
addon.PartyMarkers = {}
local markers, driver = {}, nil
local function readable(value) return not (issecretvalue and issecretvalue(value)) end
local function allowed(plate)
    return readable(plate) and plate and not (plate.IsForbidden and plate:IsForbidden())
end
local function grouped(unit)
    if not readable(unit) or type(unit) ~= "string" then return false end
    local player = UnitIsPlayer and UnitIsPlayer(unit)
    local self = UnitIsUnit and UnitIsUnit(unit, "player")
    if not readable(player) or not player or not readable(self) or self then return false end
    local party = UnitInParty and UnitInParty(unit)
    local raid = UnitInRaid and UnitInRaid(unit)
    return (readable(party) and party) or (readable(raid) and raid)
end
function addon.PartyMarkers.Refresh()
    for _, marker in pairs(markers) do marker:Hide() end
    if not addon.Settings.Get().showPartyClassIcons or not C_NamePlate
        or not C_NamePlate.GetNamePlates then return end
    for _, plate in ipairs(C_NamePlate.GetNamePlates()) do
        if allowed(plate) then
            -- Newer Blizzard base frames expose GetUnit; Era's original frame
            -- stores the unit on its native UnitFrame. Neither is addon state.
            local unit
            if plate.GetUnit then unit = plate:GetUnit()
            elseif allowed(plate.UnitFrame) then unit = plate.UnitFrame.unit end
            if grouped(unit) then
                local _, class = UnitClass(unit)
                local coords = readable(class) and type(class) == "string"
                    and CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[class]
                if coords then
                    local marker = markers[plate]
                    if not marker then
                        marker = CreateFrame("Frame", nil, plate)
                        marker:SetSize(26, 26); marker:EnableMouse(false)
                        marker:SetPoint("BOTTOM", plate, "TOP", 0, 10)
                        marker.icon = marker:CreateTexture(nil, "ARTWORK")
                        marker.icon:SetSize(22, 22); marker.icon:SetPoint("CENTER")
                        marker.icon:SetTexture("Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES")
                        local mask = marker:CreateMaskTexture()
                        mask:SetAllPoints(marker.icon)
                        mask:SetTexture("Interface\\Masks\\CircleMaskScalable")
                        marker.icon:AddMaskTexture(mask)
                        marker.border = marker:CreateTexture(nil, "OVERLAY")
                        marker.border:SetAllPoints()
                        marker.border:SetTexture(addon.MarkerStyle.Path .. "ring.tga")
                        markers[plate] = marker
                    end
                    marker.unit = unit
                    marker.icon:SetTexCoord(unpack(coords))
                    local color = addon.Tracking.Color(1, unit)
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
        "GROUP_ROSTER_UPDATE", "PLAYER_ENTERING_WORLD", "UNIT_FACTION", "UNIT_CONNECTION"}) do
        driver:RegisterEvent(event)
    end
    driver:SetScript("OnEvent", function(_, event, unit)
        if event == "NAME_PLATE_UNIT_REMOVED" then
            for _, marker in pairs(markers) do
                if marker.unit == unit then marker:Hide() end
            end
        else addon.PartyMarkers.Refresh() end
    end)
    addon.PartyMarkers.Refresh()
end
