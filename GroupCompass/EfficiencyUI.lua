-- Optional Efficiency Alerts bar. Protected actions/layout only change out of combat.
local _, addon = ...
if not addon.Efficiency then return end
local ui, model = {}, addon.Efficiency
addon.EfficiencyUI = ui
local get, public, number = model.Get, model.Public, model.Number
local defaults = {enabled = true, racials = true, spells = true, weapons = true, xp = true,
    iconSize = 30, width = 520, x = 0, y = -180}
local db, bar, status, title, selection, page, handle, done
local buttons, dividers, controls = {}, {}, {}
local driver = CreateFrame("Frame")
local dirty, moving, syncing, elapsed = false, false, false, 0
local function combat() return InCombatLockdown and InCombatLockdown() end
local function text(parent, value, x, y)
    local t = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    t:SetPoint("TOPLEFT", x, y); t:SetText(value); return t
end
local function formatTime(seconds)
    if not number(seconds) or seconds <= 0 then return "" end
    if seconds >= 3600 then return string.format("%.0fh", math.ceil(seconds / 3600)) end
    if seconds >= 60 then return string.format("%dm", math.ceil(seconds / 60)) end
    return string.format("%ds", math.ceil(seconds))
end
local function clearCooldown(widget)
    if widget.Clear then widget:Clear() else widget:SetCooldown(0, 0) end
end
local function refreshButton(button, auras, unknown, weapon, forms)
    local entry = button.entry
    if entry.members then
        local preferred = entry.members[1]
        for _, member in ipairs(entry.members) do
            if member.priority < preferred.priority then preferred = member end
        end
        entry = preferred
        for _, member in ipairs(button.entry.members) do
            if auras[member.name] or forms[member.id] == true then entry = member; break end
        end
        button.icon:SetTexture(entry.icon)
    end
    if entry.itemID then
        local icon = get(C_Item and C_Item.GetItemIconByID or GetItemIcon, entry.itemID)
        if public(icon) and (type(icon) == "number" or type(icon) == "string") then button.icon:SetTexture(icon) end
    end
    button.displayEntry = entry
    local state, aura, extra
    if entry.id then
        state, aura = model.BuffState(entry.name, auras, unknown)
        if not aura and forms[entry.id] then state = forms[entry.id] == true and "active" or "unknown" end
    elseif entry.slot then
        local current = weapon[entry.slot]
        state = current and current.state or "unknown"
        if current and state == "active" then
            extra = number(current.remaining) and current.remaining > 0 and formatTime(current.remaining) or "ON"
        end
    else state, aura, extra = model.ReminderState(entry, auras, unknown) end
    button.state, button.detail = state, extra
    button:SetChecked(state == "active" or state == "partial")
    button.remaining:SetText(""); button.remaining:SetTextColor(.3, 1, .45)
    button.stacks:SetText(""); button.notice:SetText("")
    if entry.slot and state == "active" and extra ~= "ON" then button.remaining:SetText(extra or "")
    elseif aura then
        if number(aura.expirationTime) and aura.expirationTime > 0 then
            button.remaining:SetText(formatTime(math.max(0, aura.expirationTime - GetTime())))
        end
        if entry.stacks then
            button.stacks:SetText(number(aura.applications) and (aura.applications .. "/" .. entry.stacks) or "?")
        elseif number(aura.applications) and aura.applications > 1 then button.stacks:SetText(aura.applications) end
    end
    if state == "unknown" then button.notice:SetText("?")
    elseif state == "missing" and (not entry.id or button.entry.members) then button.notice:SetText("!") end
    local active = state == "active" or state == "partial"
    button.icon:SetDesaturated(not active)
    local tone = active and 1 or .4
    button.icon:SetVertexColor(tone, tone, tone)
    if entry.id then
        -- Same native swipe as the paladin bar, independent of the green buff timer.
        local duration = get(C_Spell and C_Spell.GetSpellCooldownDuration, entry.id, true)
        if public(duration) and duration and button.cooldown.SetCooldownFromDurationObject then
            button.cooldown:SetCooldownFromDurationObject(duration)
        else
            local start, length, enabled, rate = model.Cooldown(entry.id)
            if number(start) and number(length) and public(enabled) and public(rate) then
                if CooldownFrame_Set then CooldownFrame_Set(button.cooldown, start, length, enabled, false, rate)
                else button.cooldown:SetCooldown(start, length) end
            else clearCooldown(button.cooldown); button.notice:SetText("?") end
        end
    else clearCooldown(button.cooldown) end
end
function ui.Refresh()
    if not bar or not db.enabled then return end
    local auras, unknown = model.Auras()
    local forms = model.Forms()
    local weapons = {}
    for _, entry in ipairs(model.Weapons()) do weapons[entry.slot] = entry end
    for _, button in ipairs(buttons) do if button.entry then refreshButton(button, auras, unknown, weapons, forms) end end
end
local function makeButton(index)
    local template = SmallActionButtonMixin and "SmallActionButtonTemplate,SecureActionButtonTemplate" or "SecureActionButtonTemplate"
    local b = CreateFrame("CheckButton", "GroupCompassEfficiencyButton" .. index, bar, template)
    -- SmallActionButtonTemplate is the paladin bar's visual parent. Its generic
    -- action-slot events are inappropriate here; retain the secure click handler.
    b:UnregisterAllEvents(); b:SetScript("OnEvent", nil); b:SetScript("OnUpdate", nil)
    b:RegisterForClicks("AnyUp", "AnyDown")
    if not b.icon then
        b:SetNormalTexture("Interface\\Buttons\\UI-Quickslot2")
        b:SetPushedTexture("Interface\\Buttons\\UI-Quickslot-Depress")
        b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
        b:SetCheckedTexture("Interface\\Buttons\\CheckButtonHilight")
        b.icon = b:CreateTexture(nil, "ARTWORK"); b.icon:SetAllPoints()
    end
    if not b.cooldown then
        b.cooldown = CreateFrame("Cooldown", nil, b, "CooldownFrameTemplate"); b.cooldown:SetAllPoints(b.icon)
    end
    b.cooldown:SetSwipeColor(0, 0, 0); b.cooldown:SetDrawEdge(false)
    b.remaining = text(b, "", 2, -2); b.remaining:SetWidth(26)
    b.notice = text(b, "", 20, -1); b.notice:SetTextColor(1, .72, .2)
    b.stacks = b.Count or text(b, "", 12, -18)
    b:SetScript("OnEnter", function(self)
        local entry = self.displayEntry or self.entry
        if not entry then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        if entry.id and GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(entry.id)
        elseif entry.slot and GameTooltip.SetInventoryItem then GameTooltip:SetInventoryItem("player", entry.slot)
        else GameTooltip:SetText(entry.name) end
        local help = self.entry.members and "Shows your active alternative. Change aspects/seals on your normal action bar; this indicator does not cast."
            or entry.help or "Left-click to cast on yourself. Green time = buff duration; dark swipe/numbers = ability cooldown."
        GameTooltip:AddLine(help, 1, 1, 1, true)
        GameTooltip:AddLine("State: " .. (self.state or "pending"), 1, 1, 1)
        if self.detail and self.detail ~= "" then GameTooltip:AddLine(self.detail, 1, 1, 1) end
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    buttons[index] = b; return b
end
local function createBar()
    bar = CreateFrame("Frame", "GroupCompassEfficiencyAlerts", UIParent, "BackdropTemplate")
    bar:SetFrameStrata("MEDIUM"); bar:SetClampedToScreen(true)
    bar:SetBackdrop({bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1})
    bar:SetBackdropColor(0, 0, 0, 0); bar:SetBackdropBorderColor(0, 0, 0, 0)
    title = text(bar, "Efficiency Alerts", 8, -6)
    selection = CreateFrame("Frame", nil, bar, "BackdropTemplate")
    selection:SetAllPoints(); selection:SetBackdrop({edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 2})
    selection:SetBackdropBorderColor(.15, .7, 1, 1); selection:Hide()
    handle = CreateFrame("Button", nil, bar)
    handle:SetPoint("TOPLEFT"); handle:SetSize(210, 24); handle:RegisterForDrag("LeftButton")
    handle:RegisterForClicks("RightButtonUp")
    handle:SetScript("OnClick", function() if moving then ui.ToggleMove() else addon.Options.Open("efficiency") end end)
    bar:SetMovable(true)
    handle:SetScript("OnDragStart", function() if moving and not combat() then bar:StartMoving() end end)
    handle:SetScript("OnDragStop", function()
        if combat() then return end
        bar:StopMovingOrSizing()
        local x, y = bar:GetCenter(); local px, py = UIParent:GetCenter()
        if number(x) and number(y) and number(px) and number(py) then db.x, db.y = x - px, y - py end
    end)
    done = CreateFrame("Button", nil, bar, "UIPanelButtonTemplate")
    done:SetPoint("TOPRIGHT", -4, -1); done:SetSize(48, 20); done:SetText("Done")
    done:SetScript("OnClick", function() ui.ToggleMove() end)

end
function ui.Apply()
    if not db then return end
    if combat() then dirty = true; if status then status:SetText("Changes apply after combat.") end; return end
    dirty = false
    -- Do not create secure frames in stripped-down/non-client startup harnesses.
    if not C_Spell and not GetSpellInfo then return end
    if not bar then createBar() end
    for _, b in ipairs(buttons) do b.entry = nil; b:SetAttribute("type", nil); b:Hide() end
    for _, divider in ipairs(dividers) do divider:Hide() end
    if not db.enabled then bar:Hide(); return end
    local spells = model.Slots()
    local entries = {}
    for _, s in ipairs(spells) do entries[#entries + 1] = s end
    for _, s in ipairs(model.Weapons()) do entries[#entries + 1] = s end
    local level = get(UnitLevel, "player")
    for _, s in ipairs(model.Reminders) do if s.group ~= "xp" or not number(level) or level < 60 then entries[#entries + 1] = s end end
    local count, dividerCount, x, y = 0, 0, 8, 24
    local cell, rowHeight = db.iconSize + 6, db.iconSize + 16
    for _, group in ipairs(model.Groups) do
        local grouped = {}
        if db[group[1]] then for _, entry in ipairs(entries) do if entry.group == group[1] then grouped[#grouped + 1] = entry end end end
        if #grouped > 0 then
            if count > 0 and x > 8 then
                if x + 8 + db.iconSize > db.width - 8 then x, y = 8, y + rowHeight
                else
                    dividerCount = dividerCount + 1
                    local divider = dividers[dividerCount] or bar:CreateTexture(nil, "BACKGROUND"); dividers[dividerCount] = divider
                    divider:ClearAllPoints(); divider:SetPoint("TOPLEFT", x, -y)
                    divider:SetSize(1, db.iconSize); divider:SetColorTexture(.65, .55, .3, .5); divider:Show()
                    x = x + 8
                end
            end
            for _, entry in ipairs(grouped) do
                if x + db.iconSize > db.width - 8 then x, y = 8, y + rowHeight end
                count = count + 1
                local b = buttons[count] or makeButton(count)
                b.entry = entry
                b:SetScale(db.iconSize / 30); b:SetSize(30, 30)
                b:ClearAllPoints(); b:SetPoint("TOPLEFT", bar, "TOPLEFT", x * 30 / db.iconSize, -y * 30 / db.iconSize)
                b.icon:SetTexture(entry.icon)
                b.remaining:ClearAllPoints(); b.remaining:SetPoint("TOPLEFT", 2, -2)
                b.remaining:SetWidth(26)
                if b.remaining.GetFont then
                    local font, _, flags = b.remaining:GetFont()
                    b.remaining:SetFont(font, 9 * 30 / db.iconSize, flags)
                end
                if entry.id then b:SetAttribute("type", "spell"); b:SetAttribute("spell", entry.id); b:SetAttribute("unit", "player") end
                b:Show(); x = x + cell
            end
        end
    end
    bar:SetSize(db.width, y + db.iconSize + 18)
    handle:SetSize(db.width - 60, 22)
    bar:ClearAllPoints(); bar:SetPoint("CENTER", UIParent, "CENTER", db.x, db.y)
    selection:SetShown(moving); done:SetShown(moving); bar:Show()
    title:SetText(moving and "Efficiency Alerts — drag title to move" or "Efficiency Alerts")
    if status then status:SetText("Lit = active; gray = inactive. Green time = buff; dark swipe = cooldown. ! = missing; ? = unknown.\nMove bar hides settings. Drag its title, then click Done on the bar.") end
    ui.Refresh()
end
function ui.ToggleMove()
    if combat() then if status then status:SetText("Move the bar after combat ends.") end; return end
    if not db or not db.enabled then if status then status:SetText("Enable the bar before moving it.") end; return end
    moving = not moving; ui.Apply()
    if moving then addon.Options.Close() end
end
function ui.Set(key, value)
    if not db or defaults[key] == nil then return end
    if type(defaults[key]) == "boolean" then if type(value) ~= "boolean" then return end
    elseif not number(value) then return end
    if key == "iconSize" then value = math.max(20, math.min(48, math.floor(value + .5))) end
    if key == "width" then value = math.max(280, math.min(1000, math.floor(value + .5))) end
    db[key] = value; ui.Apply()
end
function ui.Get() return db end
function ui.Report()
    local entries = model.Discover()
    local auras, unknown = model.Auras()
    local report = {version = 1, learned = {}, auraUnknown = unknown,
        foodUnknown = auras.foodUnknown or false,
        nativeArt = SmallActionButtonMixin ~= nil, pendingLayout = dirty,
        errors = model.Issues.count, lastError = model.Issues.last,
        locale = GetLocale and GetLocale() or "unknown"}
    for _, entry in ipairs(entries) do report.learned[#report.learned + 1] = entry.name end
    if db then db.report = report end
    print("Efficiency Alerts: " .. #entries .. " learned upkeep/racial abilities; aura data " .. (unknown and "incomplete" or "readable")
        .. "; native art " .. (report.nativeArt and "yes" or "no") .. ". Saved on /reload or logout.")
    return report
end
function ui.BuildPage(parent)
    if page then return end
    page = parent
    text(page, "Efficiency Alerts", 24, -18)
    local all = {{"enabled", "Show Efficiency Alerts bar"}}
    for _, group in ipairs(model.Groups) do all[#all + 1] = group end
    for index, item in ipairs(all) do
        local key = item[1]
        local check = CreateFrame("CheckButton", nil, page, "UICheckButtonTemplate")
        check:SetSize(24, 24); check:SetPoint("TOPLEFT", 22, -45 - (index - 1) * 29)
        text(page, item[2], 50, -51 - (index - 1) * 29)
        check:SetScript("OnClick", function(self) ui.Set(key, self:GetChecked() == true) end)
        controls[key] = check
    end
    for i, row in ipairs({{"iconSize", "Icon size", 20, 48}, {"width", "Bar width", 280, 1000}}) do
        local key, y = row[1], -242 - (i - 1) * 70
        local label = text(page, "", 24, y)
        local s = CreateFrame("Slider", nil, page)
        s:SetSize(350, 16); s:SetPoint("TOPLEFT", 24, y - 25)
        s:SetOrientation("HORIZONTAL"); s:SetThumbTexture("Interface\\Buttons\\UI-SliderBar-Button-Horizontal")
        local track = s:CreateTexture(nil, "BACKGROUND"); track:SetPoint("LEFT"); track:SetPoint("RIGHT"); track:SetHeight(4)
        track:SetColorTexture(.3, .32, .28, 1)
        s:SetMinMaxValues(row[3], row[4]); s:SetValueStep(1); s:SetObeyStepOnDrag(true)
        s:SetScript("OnValueChanged", function(_, value) if not syncing then ui.Set(key, value); label:SetText(row[2] .. ": " .. db[key] .. " px") end end)
        controls[key] = {slider = s, label = label, title = row[2]}
    end
    local edit = CreateFrame("Button", nil, page, "UIPanelButtonTemplate")
    edit:SetSize(190, 24); edit:SetPoint("TOPLEFT", 24, -392); edit:SetText("Move bar")
    edit:SetScript("OnClick", ui.ToggleMove)
    status = text(page, "", 24, -435); status:SetWidth(440); status:SetHeight(64)
    local report = CreateFrame("Button", nil, page, "UIPanelButtonTemplate")
    report:SetSize(170, 24); report:SetPoint("TOPLEFT", 24, -510); report:SetText("Diagnostic report")
    report:SetScript("OnClick", ui.Report)
    local function sync()
        if not db then return end
        syncing = true
        for key, control in pairs(controls) do
            if control.slider then control.slider:SetValue(db[key]); control.label:SetText(control.title .. ": " .. db[key] .. " px")
            else control:SetChecked(db[key]) end
        end
        syncing = false
        if dirty and status then status:SetText("Changes apply after combat.") end
    end
    page:SetScript("OnShow", sync); sync()
end
function ui.Initialize()
    local saved = type(GroupCompassEfficiencyDB) == "table" and GroupCompassEfficiencyDB or {}
    db = {}
    for key, fallback in pairs(defaults) do
        local value = saved[key]
        if public(value) and type(value) == type(fallback) and (type(value) == "boolean" or number(value)) then db[key] = value
        else db[key] = fallback end
    end
    db.iconSize = math.max(20, math.min(48, db.iconSize)); db.width = math.max(280, math.min(1000, db.width))
    db.x = math.max(-5000, math.min(5000, db.x)); db.y = math.max(-5000, math.min(5000, db.y))
    if type(saved.report) == "table" then db.report = saved.report end
    GroupCompassEfficiencyDB = db
    for _, event in ipairs({"PLAYER_ENTERING_WORLD", "PLAYER_LEVEL_UP", "SPELLS_CHANGED", "PLAYER_REGEN_ENABLED", "UNIT_AURA", "UNIT_INVENTORY_CHANGED", "SPELL_UPDATE_COOLDOWN"}) do driver:RegisterEvent(event) end
    driver:SetScript("OnEvent", function(_, event, unit)
        if event == "PLAYER_REGEN_ENABLED" then if dirty then ui.Apply() else ui.Refresh() end
        elseif event == "SPELLS_CHANGED" or event == "PLAYER_ENTERING_WORLD" or event == "PLAYER_LEVEL_UP" or (event == "UNIT_INVENTORY_CHANGED" and unit == "player") then ui.Apply()
        elseif unit == nil or unit == "player" then ui.Refresh() end
    end)
    driver:SetScript("OnUpdate", function(_, delta)
        elapsed = elapsed + delta
        if elapsed >= .5 then elapsed = 0; ui.Refresh() end
    end)
    ui.Apply()
end
SLASH_GROUPCOMPASSEFFICIENCY1 = "/gcefficiency"
SlashCmdList.GROUPCOMPASSEFFICIENCY = function(command)
    if (command or ""):lower():match("^%s*status%s*$") then ui.Report()
    elseif addon.Options then addon.Options.Open("efficiency") end
end
