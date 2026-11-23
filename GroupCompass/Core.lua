local addonName, addon = ...
local frame = CreateFrame("Frame", "GroupCompassFrame", UIParent)
frame:SetPoint("TOP", 0, -54)
frame:EnableMouse(true)
frame:SetMouseClickEnabled(false)
local background = frame:CreateTexture(nil, "BACKGROUND")
background:SetAllPoints()
background:SetColorTexture(0, 0, 0, 0.22)
local baseline = frame:CreateTexture(nil, "ARTWORK")
baseline:SetColorTexture(0.85, 0.85, 0.75, 0.45)
local center = frame:CreateTexture(nil, "ARTWORK")
center:SetSize(1, 12)
center:SetColorTexture(1, 0.85, 0.5, 0.9)
local status = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
status:SetWordWrap(false)
local markers = {}
for index = 1, 61 do
    local name = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    name:SetWordWrap(false)
    local distance = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    distance:SetWordWrap(false)
    local tick = frame:CreateTexture(nil, "OVERLAY")
    tick:SetSize(3, 7)
    markers[index] = {name = name, distance = distance, tick = tick}
end

local cardinals = {}
for _, direction in ipairs({{"N", 0}, {"E", -math.pi / 2}, {"S", math.pi}, {"W", math.pi / 2}}) do
    local label = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label:SetWordWrap(false)
    label:SetText(direction[1])
    label:SetTextColor(1, 0.88, 0.64)
    cardinals[#cardinals + 1] = {label = label, bearing = direction[2]}
end

local elsewhere = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
elsewhere:SetWordWrap(false)
elsewhere:SetTextColor(0.85, 0.8, 0.65)
local elsewhereEntries = {}
local appearance
local function applyAppearance()
    local settings = addon.Settings.Get()
    if appearance and appearance.width == settings.compassWidth
        and appearance.height == settings.compassHeight and appearance.font == settings.textSize then
        return appearance
    end
    appearance = addon.Layout.Compass(settings)
    local function font(region, width)
        local path, _, flags = region:GetFont()
        region:SetFont(path, appearance.font, flags)
        region:SetWidth(width)
    end
    frame:SetSize(appearance.width, appearance.height)
    baseline:SetSize(appearance.width - 20, 1)
    baseline:ClearAllPoints()
    baseline:SetPoint("TOP", 0, appearance.tickY - 3)
    center:ClearAllPoints()
    center:SetPoint("TOP", 0, appearance.tickY + 1)
    status:ClearAllPoints()
    status:SetPoint("TOP", 0, appearance.nameY)
    font(status, appearance.width - 20)
    elsewhere:ClearAllPoints()
    elsewhere:SetPoint("TOP", frame, "TOP", 0, -appearance.height - 3)
    font(elsewhere, appearance.width - 20)
    for _, marker in ipairs(markers) do
        font(marker.name, appearance.labelWidth)
        font(marker.distance, appearance.distanceWidth)
    end
    for _, cardinal in ipairs(cardinals) do font(cardinal.label, 1.8 * appearance.font) end
    return appearance
end

local enabled, demo, elapsed = true, false, 0
local visibleMembers, displayMessage = {}, "BlizzVision"
local function stopRoute()
    local stopped, message = addon.Routing.Stop()
    if not stopped and message ~= "No BlizzVision route to stop." then print("BlizzVision: " .. message) end
end
local function hideDetails()
    if GameTooltip:IsOwned(frame) then GameTooltip:Hide() end
end
local function showDetails()
    local cursorX = GetCursorPosition() / frame:GetEffectiveScale()
    local centerX = frame:GetCenter()
    if not centerX then return end
    local x, found = cursorX - centerX, 0
    GameTooltip:SetOwner(frame, "ANCHOR_BOTTOM")
    GameTooltip:SetText(demo and "BlizzVision - DEMO" or "BlizzVision")
    for _, item in ipairs(visibleMembers) do
        local hitWidth = item.showLabel and item.width / 2 or 9
        if math.abs(x - item.x) <= hitWidth then
            local member = item.member
            GameTooltip:AddLine(string.format("%s  ~%.0f yd", member.label or string.format("[%d] %s", member.slot, member.name),
                member.distance), unpack(member.color))
            found = found + 1
        end
    end
    if found == 0 then GameTooltip:AddLine(displayMessage, 1, 1, 1) end
    if #elsewhereEntries > 0 then
        GameTooltip:AddLine("Elsewhere (no direction or distance)", 1, 0.85, 0.5)
        for i = 1, math.min(#elsewhereEntries, 20) do
            GameTooltip:AddLine(elsewhereEntries[i], 1, 1, 1, true)
        end
        if #elsewhereEntries > 20 then GameTooltip:AddLine("+" .. (#elsewhereEntries - 20) .. " more; see the roster / waypoint list.") end
    end
    GameTooltip:Show()
end
frame:SetScript("OnEnter", showDetails)
frame:SetScript("OnLeave", hideDetails)
frame:SetScript("OnHide", hideDetails)
local function updateElsewhere(layout, entries)
    elsewhereEntries = entries
    elsewhere:SetShown(#entries > 0)
    if #entries > 0 then
        -- Keep one short row; hover preserves identities when it does not fit.
        for count = math.min(#entries, 3), 0, -1 do
            local value = count == 0 and ("Elsewhere: " .. #entries .. " (hover)")
                or "Elsewhere: " .. table.concat(entries, "; ", 1, count)
                    .. (count < #entries and ("; +" .. (#entries - count) .. " more") or "")
            elsewhere:SetText(value)
            if elsewhere:GetStringWidth() <= layout.width - 20 or count == 0 then break end
        end
    end
    frame:SetSize(layout.width, layout.height + (#entries > 0 and layout.font + 7 or 0))
end
local function refresh()
    local layout = applyAppearance()
    addon.Waypoints.Refresh()
    addon.Routing.Refresh()
    local facing = addon.Tracking.Facing()
    for _, cardinal in ipairs(cardinals) do
        cardinal.label:Hide()
        if facing then
            local angle = addon.Direction.Relative(cardinal.bearing, facing)
            if math.abs(angle) <= math.pi / 2 then
                cardinal.label:ClearAllPoints()
                cardinal.label:SetPoint("TOP", frame, "TOP", angle / (math.pi / 2) * layout.span, layout.headingY)
                cardinal.label:Show()
            end
        end
    end
    for _, marker in ipairs(markers) do
        marker.name:Hide(); marker.distance:Hide(); marker.tick:Hide()
    end
    visibleMembers = {}
    local members, message
    local remote = {}
    if demo then
        members, message = addon.Demo.Sample()
    else
        local memberRemote, localStatus
        members, message, memberRemote, localStatus = addon.Tracking.Sample()
        local waypoints, unavailable, waypointRemote = addon.Waypoints.Sample()
        if addon.Settings.Get().showElsewhere then
            for _, label in ipairs(memberRemote or {}) do remote[#remote + 1] = label end
            for _, label in ipairs(waypointRemote or {}) do remote[#remote + 1] = label end
            if memberRemote and #memberRemote > 0 then message = localStatus or message end
        end
        if #members == 0 and #waypoints > 0 then message = "Character facing - center is ahead" end
        if #waypoints > 0 then
            local combined = {}
            for _, member in ipairs(members) do combined[#combined + 1] = member end
            for _, waypoint in ipairs(waypoints) do combined[#combined + 1] = waypoint end
            members = combined
        end
        if unavailable > 0 then message = message .. " (" .. unavailable .. " other waypoint(s) outside this area or display limit)" end
    end
    -- Never place synthetic demo locations onto actual maps.
    addon.Maps.Update(demo and {} or members, enabled and not demo)
    -- Navigation bearings belong only on the strip; providers keep their map pins.
    if not demo and addon.Destinations then
        local destinations=addon.Destinations.Sample()
        if #destinations>0 then
            local combined={}
            for _, member in ipairs(members) do combined[#combined+1]=member end
            members=combined
        end
        for _, destination in ipairs(destinations) do
            local replaced=false
            for i, item in ipairs(members) do
                if destination.waypointId and destination.waypointId==item.waypointId then
                    destination.label="[Route] "..item.label
                    members[i]=destination; replaced=true; break
                end
            end
            if not replaced then members[#members+1]=destination end
            message="Character facing - center is ahead"
        end
    end
    if not demo and #members == 0 and addon.Routing.CanStop() then
        message = addon.Routing.Status()
    end
    local visible = 0
    for _, member in ipairs(members) do
        if math.abs(member.angle) <= math.pi / 2 then
            visible = visible + 1
            local marker = markers[visible]
            local x = member.angle / (math.pi / 2) * layout.span
            marker.name:ClearAllPoints()
            marker.name:SetPoint("TOP", frame, "TOP", x, layout.nameY)
            marker.name:SetTextColor(unpack(member.color))
            marker.name:SetText(member.label or string.format("[%d] %s", member.slot, member.name))
            marker.distance:ClearAllPoints()
            marker.distance:SetPoint("TOP", frame, "TOP", x, layout.distanceY)
            marker.distance:SetText(string.format("~%.0f yd", member.distance))
            marker.tick:ClearAllPoints()
            marker.tick:SetPoint("TOP", frame, "TOP", x, layout.tickY)
            marker.tick:SetColorTexture(unpack(member.color))
            marker.tick:Show()
            visibleMembers[visible] = {member = member, marker = marker, x = x,
                width = math.max(math.min(layout.distanceWidth, marker.distance:GetStringWidth()),
                    math.min(layout.labelWidth, marker.name:GetStringWidth()))}
        end
    end
    if #members > 0 and visible == 0 then
        message = message .. " - Locatable markers are behind you"
    end
    addon.Layout.SelectLabels(visibleMembers)
    for _, item in ipairs(visibleMembers) do
        if item.showLabel then item.marker.name:Show(); item.marker.distance:Show() end
    end
    updateElsewhere(layout, remote)
    displayMessage = message
    status:SetText(message)
    status:SetShown(visible == 0)
    baseline:SetShown(facing ~= nil or visible > 0)
    center:SetShown(facing ~= nil or visible > 0)
    if GameTooltip:IsOwned(frame) then showDetails() end
end

addon.Compass = {RefreshAppearance = function()
    applyAppearance()
    if enabled then refresh() end
end}

for _, event in ipairs({ "ADDON_LOADED", "PLAYER_ENTERING_WORLD", "GROUP_ROSTER_UPDATE",
    "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "ZONE_CHANGED_NEW_AREA", "MINIMAP_UPDATE_ZOOM" }) do
    frame:RegisterEvent(event)
end
frame:SetScript("OnEvent", function(_, event, name)
    if event == "ADDON_LOADED" then
        if name == addonName then
            addon.Settings.Initialize()
            addon.Waypoints.Initialize()
            applyAppearance()
            addon.Routing.OnChanged = addon.WaypointUI.Refresh
            addon.Routing.OnStarted = function()
                demo, enabled = false, true
                frame:SetShown(true)
                refresh()
            end
            addon.Waypoints.OnChanged = function(action)
                addon.Routing.Refresh()
                if action == "add" then demo = false; enabled = true; frame:SetShown(true) end
                if enabled then refresh() end
                addon.WaypointUI.Refresh()
            end
            addon.Options.Initialize()
            addon.PartyMarkers.Initialize()
            if addon.EfficiencyUI then addon.EfficiencyUI.Initialize() end
            addon.Routing.Refresh()
            print("BlizzVision " .. addon.Compat.Version() .. " loaded. /blizzvision demo for a solo preview.")
        elseif name == "ShortestPathForever" then addon.Routing.Refresh() end
        return
    end
    if addon.Compat.IsProbingMinimap() then return end
    addon.Routing.Refresh()
    if event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA" or event == "MINIMAP_UPDATE_ZOOM" then
        addon.Compat.InvalidateMinimapRadius()
    end
    if enabled then refresh() end
end)
frame:SetScript("OnUpdate", function(_, delta)
    elapsed = elapsed + delta
    if elapsed >= 0.1 then
        elapsed = 0
        refresh()
    end
end)
SLASH_GROUPCOMPASS1 = "/blizzvision"
SLASH_GROUPCOMPASS2 = "/gcompass"
SLASH_GROUPCOMPASS3 = "/groupcompass"
SlashCmdList.GROUPCOMPASS = function(command)
    local raw = (command or ""):match("^%s*(.-)%s*$")
    command = raw:lower()
    if command == "options" or command == "config" or command == "" then
        addon.Options.Toggle()
        return
    elseif command == "waypoints" then
        addon.WaypointUI.Toggle()
        return
    elseif command == "route" or command:match("^route%s") then
        addon.Routing.Command(raw:match("^%S+%s*(.*)$"))
        return
    elseif command == "waypoint" or command:match("^waypoint%s") then
        addon.Waypoints.Command(raw:match("^%S+%s*(.*)$"))
        return
    elseif command == "demo" then
        stopRoute()
        demo = not demo
        addon.Demo.Reset()
        enabled = true
    elseif command == "demo reset" then
        stopRoute()
        addon.Demo.Reset()
        demo = true
        enabled = true
    elseif command == "on" then
        enabled = true
    elseif command == "off" then
        stopRoute()
        enabled = false
    elseif command == "status" then
        local version, build, _, interface = GetBuildInfo()
        local members, message, _, _, diagnostic = addon.Tracking.Sample(true)
        local versionLine = string.format("BlizzVision %s: WoW %s build %s, interface %s; display %s; demo %s",
            addon.Compat.Version(), tostring(version), tostring(build), tostring(interface),
            enabled and "on" or "off", demo and "on" or "off")
        local trackingLine = string.format("Live tracking: %s; %d locatable members", message, #members)
        print(versionLine)
        print(trackingLine)
        local report = {versionLine, trackingLine}
        if diagnostic then
            local area = GetInstanceInfo and GetInstanceInfo()
            if not (issecretvalue and issecretvalue(area)) and type(area) == "string" then
                diagnostic = diagnostic .. " Area: " .. area .. "."
            end
            report[#report + 1] = diagnostic
            print(diagnostic)
        end
        if addon.PartyMarkers and addon.PartyMarkers.Report then
            local icons = addon.PartyMarkers.Report()
            report[#report + 1] = icons
            print(icons)
        end
        GroupCompassTrackingReport = table.concat(report, "\n")
        if addon.Destinations then print(addon.Destinations.Status() or "Destination tracking initializing.") end
    else
        print("BlizzVision: /blizzvision options | waypoints | waypoint here [name] | route ID | on | off | demo | status")
    end
    frame:SetShown(enabled)
    if not enabled then addon.Maps.Update({}, false) end
    if enabled then refresh() end
end
