-- Optional Efficiency Alerts bar. Protected actions/layout only change out of combat.
local _, addon = ...
if not addon.Efficiency then return end
local ui, model = {}, addon.Efficiency
addon.EfficiencyUI = ui
local get, public, number = model.Get, model.Public, model.Number
local defaults = {enabled = true, racials = true, spells = true, weapons = true, xp = true, camp = true,
    iconSize = 30, width = 520, x = 0, y = -180}
local db, bar, status, title, selection, page
local buttons, labels, controls = {}, {}, {}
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
    button.state = state
    button:SetChecked(state == "active" or state == "partial")
    button.remaining:SetText(""); button.remaining:SetTextColor(.3, 1, .45)
    button.stacks:SetText("")
    if extra then button.remaining:SetText(extra)
    elseif aura then
        if number(aura.expirationTime) and aura.expirationTime > 0 then
            button.remaining:SetText((state == "waiting" and "CD " or "B ") .. formatTime(math.max(0, aura.expirationTime - GetTime())))
            if state == "waiting" then button.remaining:SetTextColor(1, .8, .3) end
        elseif not public(aura.expirationTime) then button.remaining:SetText("B ?")
        else button.remaining:SetText("ON") end
        if entry.stacks then
            if number(aura.applications) then button.stacks:SetText(aura.applications .. "/" .. entry.stacks)
            else button.stacks:SetText("?") end
        elseif number(aura.applications) and aura.applications > 1 then button.stacks:SetText(aura.applications) end
        if state == "waiting" then
            button.remaining:SetTextColor(1, .8, .3)
            button.remaining:SetText("CD " .. (number(aura.expirationTime) and formatTime(math.max(0, aura.expirationTime - GetTime())) or "?"))
        end
    elseif state == "unknown" then button.remaining:SetText("?")
    elseif state == "active" then button.remaining:SetText("ON")
    elseif entry.id then button.remaining:SetText("OFF")
    else
        button.remaining:SetText("MISSING"); button.remaining:SetTextColor(1, .72, .2)
    end
    local usable = entry.id and get(C_Spell and C_Spell.IsSpellUsable or IsUsableSpell, entry.id)
    -- Native boolean color selection handles a secret castability result without Lua branching.
    if not public(usable) then
        local curve = C_CurveUtil and C_CurveUtil.EvaluateColorValueFromBoolean
        local channel = get(curve, usable, 1, .4)
        if not public(channel) or number(channel) then button.icon:SetVertexColor(channel, channel, channel) else button.icon:SetVertexColor(.4, .4, .4) end
    elseif entry.id then local tone = usable == true and 1 or .4; button.icon:SetVertexColor(tone, tone, tone)
    else button.icon:SetVertexColor(state == "unknown" and .4 or 1, state == "unknown" and .4 or 1, state == "unknown" and .4 or 1) end
    if entry.id then
        -- Same native swipe as the paladin bar, independent of the green buff timer.
        local duration = get(C_Spell and C_Spell.GetSpellCooldownDuration, entry.id, true)
        button.cdLabel:SetText("CD")
        if public(duration) and duration and button.cooldown.SetCooldownFromDurationObject then
            button.cooldown:SetCooldownFromDurationObject(duration)
        else
            local start, length, enabled, rate = model.Cooldown(entry.id)
            if number(start) and number(length) and public(enabled) and public(rate) then
                if CooldownFrame_Set then CooldownFrame_Set(button.cooldown, start, length, enabled, false, rate)
                else button.cooldown:SetCooldown(start, length) end
                button.cdLabel:SetText(length > 1.5 and start + length > GetTime() and "CD" or "")
            else clearCooldown(button.cooldown); button.cdLabel:SetText("CD ?") end
        end
    else clearCooldown(button.cooldown); button.cdLabel:SetText("") end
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
        b:SetNormalTexture("Interface\\Buttons\\UI-Quickslot2")
        b:SetPushedTexture("Interface\\Buttons\\UI-Quickslot-Depress")
        b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square")
        b:SetCheckedTexture("Interface\\Buttons\\CheckButtonHilight")
    end
    if not b.cooldown then
        b.cooldown = CreateFrame("Cooldown", nil, b, "CooldownFrameTemplate"); b.cooldown:SetAllPoints(b.icon)
    end
    b.cooldown:SetSwipeColor(0, 0, 0); b.cooldown:SetDrawEdge(false)
    b.remaining = text(b, "", 0, -32); b.remaining:SetWidth(62)
    b.cdLabel = text(b, "", 0, 10); b.cdLabel:SetTextColor(1, .8, .3)
    b.stacks = b.Count or text(b, "", 12, -18)
    b:SetScript("OnEnter", function(self)
        local entry = self.entry
        if not entry then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        if entry.id and GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(entry.id)
        elseif entry.slot and GameTooltip.SetInventoryItem then GameTooltip:SetInventoryItem("player", entry.slot)
        else GameTooltip:SetText(entry.name) end
        GameTooltip:AddLine(entry.help or "Left-click to cast on yourself. Green B = buff time remaining; CD swipe = ability cooldown. Alternatives need not all be active.", 1, 1, 1, true)
        if entry.group == "camp" then GameTooltip:AddLine("Camp or equivalent class buff. Missing does not mean a usable campsite is nearby.", 1, 1, 1, true) end
        GameTooltip:AddLine("State: " .. (self.state or "pending"), 1, 1, 1); GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    buttons[index] = b; return b
end
local function createBar()
    bar = CreateFrame("Frame", "GroupCompassEfficiencyAlerts", UIParent, "BackdropTemplate")
    bar:SetFrameStrata("MEDIUM"); bar:SetClampedToScreen(true)
    bar:SetBackdrop({bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1})
    bar:SetBackdropColor(.04, .04, .04, .8); bar:SetBackdropBorderColor(.4, .35, .2, .7)
    title = text(bar, "Efficiency Alerts", 8, -6)
    selection = CreateFrame("Frame", nil, bar, "BackdropTemplate")
    selection:SetAllPoints(); selection:SetBackdrop({edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 2})
    selection:SetBackdropBorderColor(.15, .7, 1, 1); selection:Hide()
    local handle = CreateFrame("Button", nil, bar)
    handle:SetPoint("TOPLEFT"); handle:SetSize(210, 24); handle:RegisterForDrag("LeftButton")
    handle:RegisterForClicks("RightButtonUp")
    handle:SetScript("OnClick", function() addon.Options.Open("efficiency") end)
    bar:SetMovable(true)
    handle:SetScript("OnDragStart", function() if moving and not combat() then bar:StartMoving() end end)
    handle:SetScript("OnDragStop", function()
        if combat() then return end
        bar:StopMovingOrSizing()
        local x, y = bar:GetCenter(); local px, py = UIParent:GetCenter()
        if number(x) and number(y) and number(px) and number(py) then db.x, db.y = x - px, y - py end
    end)
end
function ui.Apply()
    if not db then return end
    if combat() then dirty = true; if status then status:SetText("Changes apply after combat.") end; return end
    dirty = false
    -- Do not create secure frames in stripped-down/non-client startup harnesses.
    if not C_Spell and not GetSpellInfo then return end
    if not bar then createBar() end
    for _, b in ipairs(buttons) do b.entry = nil; b:SetAttribute("type", nil); b:Hide() end
    for _, label in ipairs(labels) do label:Hide() end
    if not db.enabled then bar:Hide(); return end
    local spells = model.Discover()
    local entries = {}
    for _, s in ipairs(spells) do entries[#entries + 1] = s end
    for _, s in ipairs(model.Weapons()) do entries[#entries + 1] = s end
    local level = get(UnitLevel, "player")
    for _, s in ipairs(model.Reminders) do if s.group ~= "xp" or not number(level) or level < 60 then entries[#entries + 1] = s end end
    local count, line = 0, 0
    local cell, y = math.max(66, db.iconSize + 8), 29
    local columns = math.max(1, math.floor((db.width - 16) / cell))
    for _, group in ipairs(model.Groups) do
        local grouped = {}
        if db[group[1]] then for _, entry in ipairs(entries) do if entry.group == group[1] then grouped[#grouped + 1] = entry end end end
        if #grouped > 0 then
            line = line + 1
            local label = labels[line] or text(bar, "", 0, 0); labels[line] = label
            label:ClearAllPoints(); label:SetPoint("TOPLEFT", 8, -y); label:SetText(group[2]); label:Show(); y = y + 25
            for i, entry in ipairs(grouped) do
                count = count + 1
                local b = buttons[count] or makeButton(count)
                b.entry = entry
                b:SetScale(db.iconSize / 30); b:SetSize(30, 30)
                b:ClearAllPoints(); b:SetPoint("TOPLEFT", bar, "TOPLEFT", (8 + ((i - 1) % columns) * cell) * 30 / db.iconSize, -(y + math.floor((i - 1) / columns) * (db.iconSize + 29)) * 30 / db.iconSize)
                b.icon:SetTexture(entry.icon)
                b.remaining:ClearAllPoints(); b.remaining:SetPoint("TOPLEFT", 0, -32)
                b.remaining:SetWidth((cell - 4) * 30 / db.iconSize)
                if b.remaining.GetFont then
                    local font, _, flags = b.remaining:GetFont()
                    b.remaining:SetFont(font, 10 * 30 / db.iconSize, flags)
                    b.cdLabel:SetFont(font, 10 * 30 / db.iconSize, flags)
                end
                if entry.id then b:SetAttribute("type", "spell"); b:SetAttribute("spell", entry.id); b:SetAttribute("unit", "player") end
                b:Show()
            end
            y = y + math.ceil(#grouped / columns) * (db.iconSize + 29) + 6
        end
    end
    bar:SetSize(db.width, math.max(65, y + 8))
    bar:ClearAllPoints(); bar:SetPoint("CENTER", UIParent, "CENTER", db.x, db.y)
    selection:SetShown(moving); bar:Show()
    title:SetText(moving and "Efficiency Alerts — drag title to move" or "Efficiency Alerts")
    if status then status:SetText("Checked = active; dim = unusable. CD swipe = cooldown; green B = buff time.\nRight-click the bar title to return here. Layout changes wait until combat ends.") end
    ui.Refresh()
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
        campingCombined = auras.campingUnknown, foodUnknown = auras.foodUnknown or false,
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
    edit:SetSize(190, 24); edit:SetPoint("TOPLEFT", 24, -392); edit:SetText("Move bar / finish moving")
    edit:SetScript("OnClick", function()
        if combat() then status:SetText("Move the bar after combat ends."); return end
        moving = not moving; ui.Apply()
    end)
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
