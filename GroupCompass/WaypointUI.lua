local _, addon = ...
addon.WaypointUI = {}
local ui, panel, nameBox, rows, content, countText = addon.WaypointUI, nil, nil, {}, nil, nil
local routeText, stopButton, showAddonWaypoints, keepAfterArrival
local editor, editName, editTitle, editLocation, editStatus, editingID, selectedIcon
local iconButtons = {}
local currentIconButton, sourceText, helpText, saveLocationButton, addWaypointButton
local rowHeight, listWidth = 56, 450
local permanentSection, permanentHeight
local function label(parent, value, x, y, template)
    local text = parent:CreateFontString(nil, "OVERLAY", template or "GameFontHighlightSmall")
    text:SetPoint("TOPLEFT", x, y); text:SetJustifyH("LEFT"); text:SetText(value); return text
end
local function button(parent, title, width, x, y, click)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(width, 24); b:SetPoint("TOPLEFT", x, y); b:SetText(title); b:SetScript("OnClick", click); return b
end
function ui.Refresh()
    if editor and editor:IsShown() and not addon.Waypoints.Find(editingID) then editor:Hide() end
    if not panel then return end
    local points = addon.Waypoints.List()
    local tomtom = addon.Waypoints.UsesTomTom()
    showAddonWaypoints:SetChecked(addon.Waypoints.ShowAddonWaypoints())
    countText:SetText(#points .. " TomTom points (nearest 20 on bar)")
    helpText:SetText("1. Open the map (M); " .. addon.Waypoints.MapShortcut() .. " a spot.\n2. The point appears below and on our top bar automatically.\n3. Click Edit below to change its name or icon.")
    sourceText:SetText(addon.Waypoints.Status())
    saveLocationButton:SetEnabled(tomtom)
    addWaypointButton:SetEnabled(tomtom)
    routeText:SetText(addon.Routing.Status())
    stopButton:SetEnabled(addon.Routing.CanStop())
    content:SetHeight(math.max(1, #points * rowHeight))
    local footer = 496 + #points * rowHeight
    countText:SetPoint("TOPLEFT", 24, -footer)
    stopButton:SetPoint("TOPLEFT", 348, -footer + 6)
    routeText:SetPoint("TOPLEFT", 24, -footer - 30)
    if permanentSection then permanentSection:SetPoint("TOPLEFT", 0, -footer - 70) end
    panel:SetHeight(footer + 70 + (permanentHeight or 6))
    for _, row in ipairs(rows) do row:Hide() end
    for index, point in ipairs(points) do
        local row = rows[index]
        if not row then
            row = CreateFrame("Frame", nil, content); rows[index] = row
            row:SetSize(listWidth, rowHeight); row:SetPoint("TOPLEFT", 0, -(index - 1) * rowHeight)
            row.text = label(row, "", 0, -2, "GameFontHighlight"); row.text:SetWidth(listWidth); row.text:SetHeight(18); row.text:SetWordWrap(false)
            row:EnableMouse(true)
            row.edit = button(row, "Edit", 50, 0, -24, function() ui.Edit(row.point.id) end)
            row.navigate = button(row, "Navigate", 82, 58, -24, function()
                local _, reason, message = addon.Routing.Start(row.point.id, row.confirmReplace)
                row.confirmReplace = reason == "replace"
                row.navigate:SetText(row.confirmReplace and "Replace" or "Navigate")
                print("BlizzVision: " .. message)
            end)
            row.remove = button(row, "Remove", 70, 148, -24, function()
                local removed, err = addon.Waypoints.Remove(row.point.id)
                if not removed and err then print("BlizzVision: " .. err) end
            end)
            row:SetScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:SetText(self.point.label)
                local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(self.point.mapID)
                GameTooltip:AddLine(string.format("%s - %.1f, %.1f", info and info.name or "Map " .. self.point.mapID,
                    self.point.x * 100, self.point.y * 100), 1, 1, 1)
                if self.point.readOnly then GameTooltip:AddLine("Managed by " .. (self.point.managedBy or "another addon") .. "; edit/remove it there.", 1, 1, 1, true) end
                GameTooltip:Show()
            end)
            row:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
            row:SetScript("OnHide", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
        end
        if not row.point or row.point.id ~= point.id then
            row.confirmReplace = false; row.navigate:SetText("Navigate")
        end
        row.point = point
        row.edit:SetEnabled(not point.readOnly); row.remove:SetEnabled(not point.readOnly)
        local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(point.mapID)
        row.text:SetText(string.format("%s - %s %.1f, %.1f", point.label,
            info and info.name or "Map " .. point.mapID, point.x * 100, point.y * 100))
        row:Show()
    end
end
local function selectIcon(icon)
    selectedIcon = icon
    if currentIconButton then currentIconButton:SetText(icon == "tomtom" and "Current (selected)" or "Keep current icon") end
    for value, picker in pairs(iconButtons) do
        picker:SetBackdropBorderColor(value == icon and 1 or 0.3, value == icon and 0.78 or 0.32, 0.25, 1)
    end
end
local function createEditor()
    editor = CreateFrame("Frame", "GroupCompassWaypointEditor", UIParent, "BackdropTemplate")
    editor:SetSize(450, 380); editor:SetPoint("CENTER"); editor:SetFrameStrata("FULLSCREEN_DIALOG")
    editor:EnableMouse(true); editor:SetClampedToScreen(true)
    editor:SetBackdrop({bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1})
    editor:SetBackdropColor(0.06, 0.08, 0.07, 0.98); editor:SetBackdropBorderColor(0.55, 0.5, 0.35, 1)
    editTitle = label(editor, "Edit waypoint", 24, -20, "GameFontNormalLarge")
    editLocation = label(editor, "", 24, -48); editLocation:SetWidth(402)
    button(editor, "X", 26, 410, -12, function() editor:Hide() end)
    label(editor, "Name", 24, -73)
    editName = CreateFrame("EditBox", nil, editor, "InputBoxTemplate")
    editName:SetSize(390, 24); editName:SetPoint("TOPLEFT", 30, -93)
    editName:SetAutoFocus(false); editName:SetMaxLetters(48)
    local function save()
        local point, message = addon.Waypoints.Update(editingID, editName:GetText(), selectedIcon)
        editStatus:SetText(message)
        if point then print("BlizzVision: " .. message); editor:Hide() end
    end
    editName:SetScript("OnEnterPressed", save)
    editName:SetScript("OnEscapePressed", function() editor:Hide() end)
    label(editor, "Icon - choose one", 24, -134)
    currentIconButton = button(editor, "Keep current icon", 130, 296, -128, function() selectIcon("tomtom") end)
    for index, choice in ipairs(addon.Settings.Icons) do
        local value, title = choice[1], choice[2]
        local picker = CreateFrame("Button", nil, editor, "BackdropTemplate")
        picker:SetSize(74, 68); picker:SetPoint("TOPLEFT", 24 + ((index - 1) % 5) * 80, -154 - math.floor((index - 1) / 5) * 74)
        picker:SetBackdrop({bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 2})
        picker:SetBackdropColor(0.12, 0.15, 0.13, 1)
        picker:RegisterForClicks("LeftButtonUp")
        picker:SetScript("OnClick", function() selectIcon(value) end)
        local texture = picker:CreateTexture(nil, "ARTWORK")
        texture:SetSize(28, 28); texture:SetPoint("TOP", 0, -6)
        texture:SetTexture(addon.MarkerStyle.Path .. value .. ".tga"); texture:SetVertexColor(1, 0.78, 0.25, 1)
        local caption = label(picker, title, 3, -39)
        caption:SetWidth(68); caption:SetWordWrap(true)
        iconButtons[value] = picker
    end
    editStatus = label(editor, "Save applies the name and icon to both maps.", 24, -306)
    editStatus:SetWidth(402); editStatus:SetHeight(24)
    button(editor, "Save", 90, 238, -340, save)
    button(editor, "Cancel", 90, 336, -340, function() editor:Hide() end)
    editor:SetScript("OnHide", function() editName:ClearFocus(); editingID = nil end)
    UISpecialFrames[#UISpecialFrames + 1] = "GroupCompassWaypointEditor"
end
function ui.Edit(pointID)
    local point = addon.Waypoints.Find(pointID)
    if not point then print("BlizzVision: waypoint no longer exists."); return end
    if point.readOnly then print("BlizzVision: this waypoint is managed by another addon. Edit it there."); return end
    if not editor then createEditor() end
    editingID = point.id
    editTitle:SetText("Edit TomTom waypoint [" .. point.tag .. "]")
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(point.mapID)
    editLocation:SetText(string.format("%s - %.1f, %.1f", info and info.name or "Map " .. point.mapID, point.x * 100, point.y * 100))
    editName:SetText(point.name); selectIcon(addon.Waypoints.Icon(point))
    editStatus:SetText("Save updates this TomTom waypoint on both maps.")
    editor:Show(); editName:SetFocus(); editName:HighlightText()
end
function ui.Toggle()
    addon.Routing.Refresh()
    addon.Options.TogglePage("waypoints")
end
function ui.BuildPage(parent)
    if panel then return end
    panel = parent
    label(panel, "Add waypoints", 24, -16, "GameFontNormalLarge")
    helpText = label(panel, "", 24, -40); helpText:SetWidth(402); helpText:SetHeight(48)
    local visibility = label(panel, "Face the point with your character. Points behind you or in another world won't show on the bar.", 24, -92)
    visibility:SetWidth(402); visibility:SetHeight(30)
    label(panel, "Or save where you are now - name (optional)", 24, -134)
    nameBox = CreateFrame("EditBox", nil, panel, "InputBoxTemplate")
    nameBox:SetSize(238, 24); nameBox:SetPoint("TOPLEFT", 30, -154)
    nameBox:SetAutoFocus(false); nameBox:SetMaxLetters(48)
    nameBox:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    local function addHere()
        local point, message = addon.Waypoints.AddHere(nameBox:GetText(), keepAfterArrival:GetChecked() == true)
        print("BlizzVision: " .. message)
        if point then nameBox:SetText(""); nameBox:ClearFocus() end
    end
    nameBox:SetScript("OnEnterPressed", addHere)
    saveLocationButton = button(panel, "Save my location", 140, 286, -154, addHere)
    label(panel, "Paste a waypoint  [zone] X Y [description]", 24, -186)
    label(panel, "Example: Westfall 37.4 50.7 Burned-Out Remains", 24, -202)
    local waypointBox = CreateFrame("EditBox", nil, panel, "InputBoxTemplate")
    waypointBox:SetSize(270, 24); waypointBox:SetPoint("TOPLEFT", 30, -222)
    waypointBox:SetAutoFocus(false)
    local waypointStatus = label(panel, "", 24, -248)
    waypointStatus:SetWidth(402); waypointStatus:SetHeight(26)
    local function clearWaypointInput()
        waypointBox:SetText(""); waypointBox:ClearFocus()
    end
    local function addWaypoint()
        local point, message = addon.Waypoints.AddFromText(waypointBox:GetText(), keepAfterArrival:GetChecked() == true)
        waypointStatus:SetText(message)
        if point then clearWaypointInput() end
    end
    waypointBox:SetScript("OnEnterPressed", addWaypoint)
    waypointBox:SetScript("OnEscapePressed", function()
        clearWaypointInput(); waypointStatus:SetText("")
    end)
    addWaypointButton = button(panel, "Add Waypoint", 108, 318, -222, addWaypoint)
    keepAfterArrival = CreateFrame("CheckButton", nil, panel, "UICheckButtonTemplate")
    keepAfterArrival:SetSize(24, 24); keepAfterArrival:SetPoint("TOPLEFT", 24, -278)
    keepAfterArrival:SetChecked(false)
    label(keepAfterArrival, "Keep after arrival (remove manually)", 27, -6)
    keepAfterArrival:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:SetText("Keep after arrival")
        GameTooltip:AddLine("Applies to Add Waypoint and Save my location. Saves through reload and disables TomTom's arrival removal for the new point. Use Remove when finished. Unchecked uses TomTom's normal arrival settings.", 1, 1, 1, true)
        GameTooltip:Show()
    end)
    keepAfterArrival:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    keepAfterArrival:SetScript("OnHide", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    local keepHelp = label(panel, "Applies to both Save my location and Add Waypoint above.", 24, -308)
    keepHelp:SetWidth(listWidth); keepHelp:SetHeight(24)
    label(panel, "Saved waypoints", 24, -346, "GameFontNormalLarge")
    showAddonWaypoints = CreateFrame("CheckButton", nil, panel, "UICheckButtonTemplate")
    showAddonWaypoints:SetSize(24, 24); showAddonWaypoints:SetPoint("TOPLEFT", 24, -372)
    label(showAddonWaypoints, "Show waypoints from other addons", 27, -6)
    showAddonWaypoints:SetScript("OnClick", function(self)
        addon.Waypoints.SetShowAddonWaypoints(self:GetChecked())
    end)
    showAddonWaypoints:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:SetText("Show waypoints from other addons")
        GameTooltip:AddLine("Show or hide addon-managed points in our list, compass and right-click menu. Nothing is deleted; the owning addon and an active route are unaffected.", 1, 1, 1, true)
        GameTooltip:Show()
    end)
    showAddonWaypoints:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    showAddonWaypoints:SetScript("OnHide", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    local filterHelp = label(panel, "Includes points created by Questie, Books Forever and other addons. Filters the list below, our compass and quick menu; deletes nothing.", 24, -400)
    filterHelp:SetWidth(listWidth); filterHelp:SetHeight(36)
    sourceText = label(panel, "", 24, -440); sourceText:SetWidth(listWidth); sourceText:SetHeight(30)
    content = CreateFrame("Frame", nil, panel); content:SetPoint("TOPLEFT", 24, -480); content:SetSize(listWidth, 1)
    countText = label(panel, "", 24, -782); countText:SetWidth(266); countText:SetWordWrap(false)
    stopButton = button(panel, "Stop route", 125, 348, -776, function()
        local _, message = addon.Routing.Stop(); print("BlizzVision: " .. message)
    end)
    routeText = label(panel, "", 24, -812); routeText:SetWidth(listWidth); routeText:SetHeight(28)
    panel:SetHeight(862)
    if addon.PermanentWaypoints then
        permanentSection = CreateFrame("Frame", nil, panel)
        permanentSection:SetSize(518, 1)
        permanentHeight = addon.PermanentWaypoints.BuildPage(permanentSection)
    end
    panel:SetScript("OnShow", ui.Refresh)
    panel:SetScript("OnHide", function()
        waypointBox:ClearFocus(); nameBox:ClearFocus()
        if editor then editor:Hide() end
        for _, row in ipairs(rows) do row.confirmReplace = false; row.navigate:SetText("Navigate") end
    end)
    ui.Refresh()
end
