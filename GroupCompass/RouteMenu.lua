local _, addon = ...
addon.RouteMenu = {}
local menu, scroll, content, status, heading, help, showAddonWaypoints
local rows = {}
local function label(parent, value, y, font)
    local text = parent:CreateFontString(nil, "OVERLAY", font or "GameFontHighlightSmall")
    text:SetPoint("TOPLEFT", 16, y); text:SetWidth(344); text:SetJustifyH("LEFT")
    text:SetText(value)
    return text
end
local function choose(kind, id)
    local ok, message = addon.Routing.SelectSource(kind, id)
    print("BlizzVision: " .. message)
    if ok then menu:Hide() else status.explanation = true; status:SetText(message) end
end
local function refresh()
    showAddonWaypoints:SetChecked(addon.Waypoints.ShowAddonWaypoints())
    local sources, why = addon.Routing.Sources()
    local unavailable = not sources and why or sources and sources.combat and "Change routes after combat ends." or nil
    status.explanation = nil
    status:SetText(addon.Routing.Detail())
    for _, row in ipairs(rows) do row:Hide(); row.button:Hide(); row.title:Hide(); row.message:Hide(); row.line:Hide() end
    local entries = {}
    local function add(text, action, reason, helpText, kind)
        entries[#entries + 1] = {text = text, action = action, reason = reason, help = helpText, kind = kind or (action and "action" or "heading")}
    end
    heading:SetText("Golden path targets")
    help:SetText("Choose a destination directly. Hover for details.")
    if sources and sources.quest then
        add("Tracked quest", nil)
        add("Selected Blizzard quest", function() choose("quest") end, unavailable,
            "Route to the quest selected in Blizzard's tracker, separately from the RestedXP guide step.")
    end
    local members = addon.Tracking.RouteTargets()
    add("Party members (" .. #members .. ")", nil)
    if #members == 0 then add("No members in your party.", nil, nil, nil, "empty") end
    for _, target in ipairs(members) do
        local item = target
        add(item.name, function() choose("party", item.id) end, unavailable or item.reason,
            "Route to this member's current location snapshot. Select them again after they move.")
    end
    local permanent = addon.PermanentWaypoints and addon.PermanentWaypoints.Selected() or {}
    if #permanent > 0 then add("Permanent waypoints (" .. #permanent .. ")", nil) end
    for _, target in ipairs(permanent) do
        local item = target
        add(item.menuLabel, function() choose("permanent", item.key) end, unavailable,
            string.format("%s - %.2f, %.2f. %s. Request its golden route using Shortest Path.",
                item.city,item.x*100,item.y*100,item.detail))
    end
    local points = addon.Waypoints.List()
    add("TomTom waypoints (" .. #points .. ")", nil)
    if #points == 0 then add("No saved waypoints. Add one in Waypoints & help.", nil, nil, nil, "empty") end
    for _, target in ipairs(points) do
        local item = target
        add(item.name .. (item.managedBy and " (" .. item.managedBy .. ")" or ""), function() choose("tomtom", item.id) end, unavailable or item.reason,
            "Request this saved point's golden route directly. This does not retarget TomTom's independent arrow or delete the saved point.")
    end
    if sources and (sources.retry or sources.owned) then add("Current route", nil) end
    if sources and sources.retry then
        add("Recalculate this route", function() choose("retry") end, unavailable,
            "Recalculate the selected BlizzVision destination. A member keeps the old location snapshot; select the member again to refresh it.")
    end
    if sources and sources.owned then
        add("Clear waypoint route", function() choose("stop") end, unavailable,
            "Cancel only our route. This does not delete a waypoint or stop a separate guide or TomTom arrow.")
    end
    local offset = 0
    for i, entry in ipairs(entries) do
        local row = rows[i]
        if not row then
            row = CreateFrame("Frame", nil, content)
            row:SetSize(326, 30)
            row.button = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
            row.button:SetSize(326, 25); row.button:SetPoint("TOPLEFT")
            row.title = label(row, "", -9, "GameFontNormal")
            row.title:ClearAllPoints(); row.title:SetPoint("TOPLEFT", 0, -9); row.title:SetWidth(326)
            row.message = label(row, "", -3, "GameFontDisableSmall")
            row.message:SetWidth(304); row.message:SetHeight(34)
            row.message:SetTextColor(.65, .65, .65)
            row.line = row:CreateTexture(nil, "BACKGROUND")
            row.line:SetSize(326, 1); row.line:SetPoint("TOPLEFT", 0, 0)
            row.line:SetColorTexture(.5, .43, .22, .7)
            row.button:SetScript("OnClick", function(self)
                if self.entry.reason then status.explanation = true; status:SetText(self.entry.reason)
                elseif self.entry.action then self.entry.action() end
            end)
            row.button:SetScript("OnEnter", function(self)
                if self.entry.reason or self.entry.help then
                    GameTooltip:SetOwner(self, "ANCHOR_LEFT"); GameTooltip:SetText(self.entry.text)
                    GameTooltip:AddLine(self.entry.reason or self.entry.help, 1, 1, 1, true); GameTooltip:Show()
                end
            end)
            row.button:SetScript("OnLeave", function(self)
                if GameTooltip:IsOwned(self) then GameTooltip:Hide() end
            end)
            rows[i] = row
        end
        local height = entry.kind == "empty" and 40 or entry.kind == "heading" and 32 or 30
        row:ClearAllPoints(); row:SetPoint("TOPLEFT", 0, -offset); row:SetHeight(height)
        offset = offset + height
        row.button.entry = entry
        row.button:SetShown(entry.kind == "action")
        row.title:SetShown(entry.kind == "heading"); row.line:SetShown(entry.kind == "heading" and i > 1)
        row.message:SetShown(entry.kind == "empty")
        row.title:SetText(entry.text); row.message:SetText(entry.text)
        row.button:SetText(entry.reason and entry.text .. " *" or entry.text)
        row:Show()
    end
    local maxHeight = 540
    if UIParent.GetHeight then maxHeight = math.max(116, math.min(maxHeight, UIParent:GetHeight() - 232)) end
    local height = math.max(29, math.min(maxHeight, offset))
    scroll:SetHeight(height); menu:SetHeight(height + 212)
    content:SetHeight(math.max(1, offset)); scroll:SetVerticalScroll(0)

end
function addon.RouteMenu.Refresh()
    if menu and menu:IsShown() then refresh() end
end
function addon.RouteMenu.Toggle(anchor)
    if menu and menu:IsShown() then menu:Hide(); return end
    if not menu then
        menu = CreateFrame("Frame", "GroupCompassRouteMenu", UIParent, "BackdropTemplate")
        menu:SetSize(380, 390); menu:SetFrameStrata("DIALOG"); menu:SetClampedToScreen(true)
        menu:SetBackdrop({bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 16,
            insets = {left = 4, right = 4, top = 4, bottom = 4}})
        menu:SetBackdropColor(0.04, 0.07, 0.08, 0.98)
        heading = label(menu, "", -15, "GameFontNormalLarge")
        help = label(menu, "", -38); help:SetHeight(34)
        status = label(menu, "", -76); status:SetHeight(54)
        menu:SetScript("OnUpdate", function(self, elapsed)
            self.elapsed = (self.elapsed or 0) + elapsed
            if self.elapsed >= 1 then
                self.elapsed = 0
                if not status.explanation then status:SetText(addon.Routing.Detail()) end
            end
        end)
        scroll = CreateFrame("ScrollFrame", nil, menu, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 18, -134); scroll:SetSize(326, 210)
        content = CreateFrame("Frame", nil, scroll); content:SetSize(326, 1)
        scroll:SetScrollChild(content)
        showAddonWaypoints = CreateFrame("CheckButton", nil, menu, "UICheckButtonTemplate")
        showAddonWaypoints:SetSize(24, 24); showAddonWaypoints:SetPoint("BOTTOMLEFT", 16, 44)
        local toggleLabel = label(showAddonWaypoints, "Show waypoints from other addons", -6)
        toggleLabel:ClearAllPoints(); toggleLabel:SetPoint("TOPLEFT", 27, -6); toggleLabel:SetWidth(300)
        showAddonWaypoints:SetScript("OnClick", function(self)
            addon.Waypoints.SetShowAddonWaypoints(self:GetChecked())
        end)
        showAddonWaypoints:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_LEFT"); GameTooltip:SetText("Show waypoints from other addons")
            GameTooltip:AddLine("Also updates Waypoints & help and our compass. Nothing is deleted; existing routes and the owning addons are unaffected.", 1, 1, 1, true)
            GameTooltip:Show()
        end)
        local function hideToggleTip(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end
        showAddonWaypoints:SetScript("OnLeave", hideToggleTip)
        showAddonWaypoints:SetScript("OnHide", hideToggleTip)
        local reload = CreateFrame("Button", nil, menu, "UIPanelButtonTemplate")
        reload:SetSize(90, 24); reload:SetPoint("BOTTOMLEFT", 16, 14); reload:SetText("Reload UI")
        reload:SetScript("OnClick", function() ReloadUI() end)
        local manage = CreateFrame("Button", nil, menu, "UIPanelButtonTemplate")
        manage:SetSize(138, 24); manage:SetPoint("BOTTOMLEFT", 116, 14); manage:SetText("Manage waypoints")
        manage:SetScript("OnClick", function() menu:Hide(); addon.Options.Open("waypoints") end)
        local done = CreateFrame("Button", nil, menu, "UIPanelButtonTemplate")
        done:SetSize(90, 24); done:SetPoint("BOTTOMRIGHT", -16, 14); done:SetText("Done")
        done:SetScript("OnClick", function() menu:Hide() end)
        UISpecialFrames[#UISpecialFrames + 1] = "GroupCompassRouteMenu"
    end
    menu:ClearAllPoints(); menu:SetPoint("TOPRIGHT", anchor, "BOTTOMRIGHT", 0, -4)
    refresh(); menu:Show()
end
