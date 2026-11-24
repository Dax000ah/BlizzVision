local _, addon = ...
addon.Options = {}
local options, settings = addon.Options, addon.Settings
local panel, borderButton, openMenu, controls = nil, nil, nil, {}
local previewMember = {slot = 1, color = {0.25, 0.78, 0.92}}
local miniPreview, worldPreview, targetPreview
local iconLibrary
local compassPage, mapPage, otherPage
local pages, currentPage, pageTitle, resetButton = {}, "compass", nil, nil

local function text(parent, value, x, y, template)
    local label = parent:CreateFontString(nil, "OVERLAY", template or "GameFontHighlightSmall")
    label:SetPoint("TOPLEFT", x, y); label:SetText(value)
    return label
end
local function button(parent, title, width, x, y, onClick, helpText)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(width, 24); b:SetPoint("TOPLEFT", x, y); b:SetText(title)
    b:SetScript("OnClick", onClick)
    if helpText then
        b:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:SetText(title)
            GameTooltip:AddLine(helpText, 1, 1, 1, true); GameTooltip:Show()
        end)
        b:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    end
    return b
end
local function closeMenu()
    if openMenu then openMenu:Hide(); openMenu = nil end
end
local function dropdown(title, key, choices, y, parent, getValues, setValue)
    parent = parent or mapPage
    getValues, setValue = getValues or settings.Get, setValue or settings.Set
    text(parent, title, 24, y)
    local picker, menu
    picker = button(parent, "", 230, 24, y - 20, function()
        local wasOpen = menu and openMenu == menu
        closeMenu()
        if wasOpen then return end
        if not menu then
            menu = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
            menu:SetFrameStrata("FULLSCREEN_DIALOG")
            menu:SetSize(230, #choices * 25 + 12)
            menu:SetClampedToScreen(true)
            if key == "icon" or key == "targetSymbol" then menu:SetPoint("TOPLEFT", picker, "BOTTOMLEFT", 0, -2)
            else menu:SetPoint("BOTTOMLEFT", picker, "TOPLEFT", 0, 2) end
            menu:SetBackdrop({bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1})
            menu:SetBackdropColor(0.07, 0.09, 0.08, 1)
            menu:SetBackdropBorderColor(0.55, 0.5, 0.35, 1)
            for i, choice in ipairs(choices) do
                local value, label = choice[1], choice[2]
                button(menu, label, 218, 6, -6 - (i - 1) * 25, function()
                    closeMenu(); setValue(key, value)
                end)
            end
        end
        menu:Show(); openMenu = menu
    end)
    controls[key] = function()
        for _, choice in ipairs(choices) do
            if choice[1] == getValues()[key] then picker:SetText(choice[2] .. "  v"); return end
        end
    end
    controls[key]()
    return picker, controls[key]
end
options.Dropdown = dropdown
local function slider(title, key, y, parent)
    local label = text(parent, title, 24, y)
    local range = settings.Ranges[key]
    local low = text(parent, tostring(range[1]), 24, y - 48)
    text(parent, tostring(range[2]), 224, y - 48)
    local s = CreateFrame("Slider", nil, parent)
    s:SetSize(230, 16); s:SetPoint("TOPLEFT", 24, y - 24)
    s:SetOrientation("HORIZONTAL"); s:SetMinMaxValues(unpack(range))
    s:SetValueStep(1); s:SetObeyStepOnDrag(true)
    local track = s:CreateTexture(nil, "BACKGROUND")
    track:SetPoint("LEFT"); track:SetPoint("RIGHT"); track:SetHeight(4)
    track:SetColorTexture(0.3, 0.32, 0.28, 1)
    s:SetThumbTexture("Interface\\Buttons\\UI-SliderBar-Button-Horizontal")
    s:GetThumbTexture():SetSize(24, 24)
    local syncing
    s:SetScript("OnValueChanged", function(_, value)
        if not syncing then settings.Set(key, value) end
    end)
    controls[key] = function()
        syncing = true
        local minimum = key == "compassHeight" and settings.MinimumHeight() or range[1]
        s:SetMinMaxValues(minimum, range[2]); low:SetText(tostring(minimum))
        s:SetValue(settings.Get()[key]); syncing = false
        label:SetText(title .. ": " .. settings.Get()[key] .. " px")
    end
end
local function selectPage(key)
    closeMenu()
    if not pages[key] then key = "compass" end
    currentPage = key
    for id, page in pairs(pages) do
        page.body:SetShown(id == key)
        page.scroll:SetShown(id == key)
        page.tab:SetEnabled(id ~= key)
    end
    pageTitle:SetText(pages[key].title)
    resetButton:SetShown(key == "compass" or key == "map")
    options.Refresh()
end
local function updateBorderButton(reset)
    if not borderButton then return end
    if iconLibrary then
        -- LibDBIcon / button collectors own positioning and visibility. Ordinary
        -- appearance refreshes must not move an icon out of its button bag.
        if reset then iconLibrary:Refresh("GroupCompass", settings.Get()) end
        return
    end
    local angle = math.rad(settings.Get().minimapPos)
    local radiusX, radiusY = Minimap:GetWidth() / 2 + 3, Minimap:GetHeight() / 2 + 3
    borderButton:ClearAllPoints()
    borderButton:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radiusX, math.sin(angle) * radiusY)
end
function options.ShowMinimapIcon()
    if not borderButton then return end
    -- Explicit recovery only: normal refreshes still respect button collectors.
    settings.Set("minimapPos", 315)
    if iconLibrary then
        if type(iconLibrary.ShowOnEnter) == "function" then iconLibrary:ShowOnEnter("GroupCompass", false) end
        iconLibrary:Show("GroupCompass")
    else borderButton:Show() end
end
function options.Refresh()
    updateBorderButton()
    if not panel then return end
    for _, refresh in pairs(controls) do refresh() end
    if panel:IsShown() and mapPage:IsShown() then
        addon.MarkerStyle.Apply(miniPreview, previewMember, "minimap")
        addon.MarkerStyle.Apply(worldPreview, previewMember, "world")
    end
    if targetPreview and mapPage:IsShown() then addon.PartyMarkers.ApplyTargetStyle(targetPreview) end
end

local function createPanel()
    panel = CreateFrame("Frame", "GroupCompassOptions", UIParent, "BackdropTemplate")
    panel:SetSize(780, 700); panel:SetPoint("CENTER"); panel:SetFrameStrata("DIALOG")
    panel:EnableMouse(true); panel:SetClampedToScreen(true)
    panel:SetMovable(true)
    panel:SetBackdrop({bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1})
    panel:SetBackdropColor(.06, .08, .07, .98); panel:SetBackdropBorderColor(.55, .5, .35, 1)
    text(panel, "BlizzVision", 24, -20, "GameFontNormalLarge")
    local drag = CreateFrame("Button", "GroupCompassOptionsDragHandle", panel)
    drag:SetPoint("TOPLEFT", 12, -8); drag:SetSize(710, 32); drag:RegisterForDrag("LeftButton")
    drag:SetScript("OnDragStart", function() panel:StartMoving() end)
    drag:SetScript("OnDragStop", function() panel:StopMovingOrSizing() end)
    pageTitle = text(panel, "", 202, -52, "GameFontNormalLarge")
    button(panel, "X", 26, 742, -12, function() panel:Hide() end)
    local pageCount = 0
    local function page(key, title, icon, height)
        pageCount = pageCount + 1
        local tab = button(panel, title, 164, 18, -78 - (pageCount - 1) * 38, function() selectPage(key) end)
        local picture = tab:CreateTexture(nil, "ARTWORK")
        picture:SetSize(16, 16); picture:SetPoint("LEFT", tab, "LEFT", 5, 0)
        picture:SetTexture(icon)
        local scroll = CreateFrame("ScrollFrame", nil, panel, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 194, -78); scroll:SetSize(548, 558)
        local body = CreateFrame("Frame", nil, scroll)
        body:SetSize(518, height); scroll:SetScrollChild(body)
        pages[key] = {tab = tab, scroll = scroll, body = body, title = title}
        return body
    end
    compassPage = page("compass", "Compass", "Interface\\Icons\\INV_Misc_Map_01", 500)
    mapPage = page("map", "Markers", "Interface\\AddOns\\GroupCompass\\Textures\\person.tga", 780)
    local waypointPage = page("waypoints", "Waypoints & help", "Interface\\Icons\\INV_Misc_Map02", 548)
    local permanentPage
    if addon.PermanentWaypoints then permanentPage = page("permanent", "Permanent waypoints", "Interface\\Icons\\INV_Misc_Map02", 548) end
    local threatPage
    if addon.ThreatAwareness then threatPage = page("threat", "Threat awareness", "Interface\\Icons\\Ability_DualWield", 1220) end
    local efficiencyPage
    if addon.EfficiencyUI then efficiencyPage = page("efficiency", "Efficiency Alerts", "Interface\\Icons\\Spell_Holy_BlessingOfWisdom", 548) end
    otherPage = page("other", "Other addons", "Interface\\Icons\\Trade_Engineering", 500)
    text(compassPage, "Compass appearance — changes apply immediately", 24, -18)
    slider("Bar width (horizontal)", "compassWidth", -56, compassPage)
    slider("Bar height (vertical)", "compassHeight", -146, compassPage)
    slider("Text size", "textSize", -236, compassPage)
    local function toggle(parent, title, key, y, help)
        local check = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
        check:SetSize(24, 24); check:SetPoint("TOPLEFT", 22, y)
        text(parent, title, 50, y - 6)
        check:SetScript("OnClick", function(self) settings.Set(key, self:GetChecked() == true) end)
        if help then
            check:SetScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:SetText(title)
                GameTooltip:AddLine(help, 1, 1, 1, true); GameTooltip:Show()
            end)
            check:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
        end
        controls[key] = function() check:SetChecked(settings.Get()[key]) end
    end
    toggle(compassPage, "Show Elsewhere line (remote members and points)", "showElsewhere", -310)
    text(mapPage, "Party member markers", 24, -18, "GameFontNormal")
    toggle(mapPage, "Class icons above party/raid members", "showPartyClassIcons", -42,
        "Personal class icons require visible nameplates. Friendly party/raid icons need Shift+V; the next option can switch to enemies in PvP.")
    toggle(mapPage, "Auto-switch to enemy class icons in PvP", "autoPvPClassIcons", -70,
        "Show enemy class icons automatically in battlegrounds, arenas and while PvP-flagged outdoors. Press V for enemy nameplates. Threat awareness controls their targeting and distance effects.")
    text(mapPage, "Targeted mob marker", 24, -116, "GameFontNormal")
    toggle(mapPage, "Marker above targeted mob", "showTargetMarker", -140)
    text(mapPage, "Map markers — party/raid", 24, -400, "GameFontNormal")
    dropdown("Icon", "icon", settings.Icons, -426)
    slider("Minimap size", "minimapSize", -482, mapPage)
    slider("World map size", "worldSize", -538, mapPage)
    dropdown("Effect", "effect", settings.Effects, -594)
    dropdown("Marker colors", "colorMode", settings.Colors, -650)
    text(mapPage, "Preview", 302, -426, "GameFontNormal")
    text(mapPage, "Minimap", 300, -486); text(mapPage, "World map", 300, -586)
    miniPreview = CreateFrame("Frame", nil, mapPage); miniPreview:SetPoint("CENTER", mapPage, "TOPLEFT", 332, -459)
    worldPreview = CreateFrame("Frame", nil, mapPage); worldPreview:SetPoint("CENTER", mapPage, "TOPLEFT", 332, -556)
    addon.MarkerStyle.Decorate(miniPreview); addon.MarkerStyle.Decorate(worldPreview)
    text(mapPage, "TomTom waypoint icons: Other addons > TomTom settings.", 24, -714)
    dropdown("Symbol", "targetSymbol", settings.Icons, -184, mapPage)
    dropdown("Color", "targetColor", settings.TargetColors, -240, mapPage)
    slider("Size", "targetSize", -296, mapPage)
    text(mapPage, "Preview", 302, -184, "GameFontNormal")
    targetPreview = CreateFrame("Frame", nil, mapPage); targetPreview:SetPoint("CENTER", mapPage, "TOPLEFT", 332, -250)
    addon.PartyMarkers.DecorateTarget(targetPreview)
    addon.WaypointUI.BuildPage(waypointPage)
    if permanentPage then addon.PermanentWaypoints.BuildPage(permanentPage) end
    if threatPage then addon.ThreatAwareness.BuildPage(threatPage) end
    if efficiencyPage then addon.EfficiencyUI.BuildPage(efficiencyPage) end
    text(otherPage, "Other addon controls — hover for help", 24, -18, "GameFontNormal")
    local otherMessage = text(otherPage, "", 24, -226)
    otherMessage:SetWidth(440); otherMessage:SetHeight(92)
    local function openOther(kind)
        local ok, err
        if kind == "tomtom" then ok, err = addon.Waypoints.OpenSettings()
        elseif kind == "map" then
            if ToggleWorldMap then
                if not WorldMapFrame or not WorldMapFrame:IsShown() then ToggleWorldMap() end
                ok = true
            else err = "World map is unavailable." end
        else ok, err = addon.Routing.OpenSettings(kind == "report" and "report" or "") end
        if ok then panel:Hide() else otherMessage:SetText(err or "Could not open this addon's controls.") end
    end
    button(otherPage, "Open world map", 250, 24, -56, function() openOther("map") end,
        "Open the world map. TomTom's map shortcut can add a waypoint; return to Waypoints & help to manage saved points.")
    button(otherPage, "Shortest Path settings", 250, 24, -96, function() openOther("path") end,
        "Open /path. Guidance controls guide following and Resume guide; Interface controls its own arrow and compass.")
    button(otherPage, "TomTom settings", 250, 24, -136, function() openOther("tomtom") end,
        "Open /tomtom. Waypoint Arrow controls its floating arrow without deleting saved points.")
    button(otherPage, "Route report (diagnostics)", 250, 24, -176, function() openOther("report") end,
        "Open /path report to troubleshoot planning and drawing. It does not change the route or send a report automatically.")
    button(panel, "Show minimap icon", 164, 18, -610, options.ShowMinimapIcon,
        "Restore only our cyan minimap icon at the lower-right. Button collectors may apply hiding again later.")
    resetButton = button(panel, "Reset defaults", 140, 202, -656, function() closeMenu(); settings.Reset() end,
        "Reset Compass and Markers settings. Saved waypoints and separate threat preferences are preserved.")
    button(panel, "Done", 90, 664, -656, function() panel:Hide() end)
    panel:SetScript("OnHide", function()
        closeMenu()
        for _, entry in pairs(pages) do entry.body:Hide() end
    end)
    panel:SetScript("OnShow", function() selectPage(currentPage) end)
    UISpecialFrames[#UISpecialFrames + 1] = "GroupCompassOptions"
    selectPage(currentPage)
end
function options.Close()
    if panel then panel:Hide() end
end
function options.Open(key)
    if not panel then createPanel() end
    if key then currentPage = key end
    if UIParent.GetWidth and UIParent.GetHeight then
        local width, height = UIParent:GetWidth(), UIParent:GetHeight()
        if not (issecretvalue and (issecretvalue(width) or issecretvalue(height)))
            and type(width) == "number" and type(height) == "number" and width > 24 and height > 24 then
            panel:SetScale(math.min(1, (width - 24) / 780, (height - 24) / 700))
        end
    end
    if panel:IsShown() then selectPage(currentPage) else panel:Show() end
end
function options.TogglePage(key)
    if panel and panel:IsShown() and currentPage == key then panel:Hide() else options.Open(key) end
end
function options.Toggle()
    if panel and panel:IsShown() then panel:Hide() else options.Open() end
end
function options.Initialize()
    settings.OnChanged = function(key)
        local targetChange = key == "showTargetMarker" or key == "targetSymbol"
            or key == "targetColor" or key == "targetSize"
        local classIconsChange = key == "showPartyClassIcons" or key == "autoPvPClassIcons"
        if (not key or classIconsChange) and addon.PartyMarkers then addon.PartyMarkers.Refresh() end
        if (not key or targetChange) and addon.PartyMarkers then addon.PartyMarkers.RefreshTarget() end
        if key == "buttonAngle" or key == "minimapPos" then updateBorderButton(iconLibrary ~= nil)
        else
            options.Refresh()
            if not key then updateBorderButton(true) end
            if not key or key == "compassWidth" or key == "compassHeight" or key == "textSize" or key == "showElsewhere" then
                addon.Compass.RefreshAppearance()
            end
            if not key or (key ~= "compassWidth" and key ~= "compassHeight" and key ~= "textSize"
                and key ~= "showElsewhere" and not classIconsChange and not targetChange) then
                addon.Maps.Refresh()
            end
        end
    end
    if borderButton or not Minimap then return end
    local function clicked(self, mouseButton)
        if not self.dragged and GetTime() >= (self.suppressClickUntil or 0) then
            if mouseButton == "RightButton" then addon.RouteMenu.Toggle(self)
            else options.Toggle() end
        end
    end
    local function tooltip(tip)
        tip:SetText("BlizzVision")
        tip:AddLine("Left-click: Open BlizzVision settings for the compass, markers, waypoints, Threat awareness and Efficiency Alerts.", 1, 1, 1, true)
        tip:AddLine("Right-click: Choose a party member, TomTom or permanent waypoint, or manage the current route.", 1, 1, 1, true)
        tip:AddLine("Left-drag: Move this icon around the minimap.", 0.8, 0.8, 0.8, true)
    end
    local icons = LibStub and LibStub("LibDBIcon-1.0", true)
    local broker = LibStub and LibStub("LibDataBroker-1.1", true)
    if icons and broker and type(icons.Register) == "function"
        and type(icons.GetMinimapButton) == "function" and type(broker.NewDataObject) == "function" then
        local object = broker:NewDataObject("GroupCompass", {
            type = "launcher", label = "BlizzVision", text = "BlizzVision",
            icon = addon.MarkerStyle.Path .. "person.tga", iconR = 0.1, iconG = 0.8, iconB = 1,
            OnClick = clicked, OnTooltipShow = tooltip,
        })
        -- TomTom and Leatrix Plus supply these shared libraries when enabled.
        -- Register with the standard name so collectors preserve our own tooltip.
        icons:Register("GroupCompass", object, settings.Get())
        iconLibrary, borderButton = icons, icons:GetMinimapButton("GroupCompass")
        borderButton:HookScript("OnDragStart", function(self) self.dragged = true end)
        borderButton:HookScript("OnDragStop", function(self)
            self.dragged = nil; self.suppressClickUntil = GetTime() + 0.15
        end)
        borderButton:HookScript("OnHide", function(self) self.dragged = nil end)
        return
    end
    -- Standalone fallback when no addon supplying the shared libraries is enabled.
    borderButton = CreateFrame("Button", "GroupCompassMinimapButton", Minimap)
    borderButton:SetSize(30, 30); borderButton:SetFrameLevel(Minimap:GetFrameLevel() + 20)
    local background = borderButton:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints(); background:SetTexture(addon.MarkerStyle.Path .. "circle.tga")
    background:SetVertexColor(0.02, 0.16, 0.22, 1)
    local ring = borderButton:CreateTexture(nil, "BORDER")
    ring:SetAllPoints(); ring:SetTexture(addon.MarkerStyle.Path .. "ring.tga")
    ring:SetVertexColor(0.85, 0.72, 0.38, 1)
    local icon = borderButton:CreateTexture(nil, "ARTWORK")
    icon:SetPoint("CENTER"); icon:SetSize(19, 19)
    icon:SetTexture(addon.MarkerStyle.Path .. "person.tga"); icon:SetVertexColor(0.1, 0.8, 1, 1)
    borderButton:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    borderButton:RegisterForDrag("LeftButton")
    borderButton:SetScript("OnClick", clicked)
    borderButton:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT"); tooltip(GameTooltip); GameTooltip:Show()
    end)
    borderButton:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    borderButton:SetScript("OnDragStart", function(self)
        self.dragged = true
        self:SetScript("OnUpdate", function()
            local x, y = GetCursorPosition(); local cx, cy = Minimap:GetCenter()
            if cx and cy then
                local scale = Minimap:GetEffectiveScale()
                settings.Set("buttonAngle", math.deg(math.atan2(y / scale - cy, x / scale - cx)))
            end
        end)
    end)
    borderButton:SetScript("OnDragStop", function(self)
        self:SetScript("OnUpdate", nil); self.dragged = nil; self.suppressClickUntil = GetTime() + 0.15
    end)
    borderButton:HookScript("OnHide", function(self) self:SetScript("OnUpdate", nil); self.dragged = nil end)
    updateBorderButton()
end
