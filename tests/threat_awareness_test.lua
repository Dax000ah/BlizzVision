-- Native frames and range/target queries are doubled. No live-client claim.
local addon, frames, messages, plates = {}, {}, {}, {}
local output = print
local function node(parent)
    local n = {parent = parent, shown = true, scripts = {}, events = {}}
    function n:SetSize(w, h) self.width, self.height = w, h end
    function n:SetWidth(w) self.width = w end
    function n:SetHeight(h) self.height = h end
    function n:SetPoint(...) assert(not self.moving,"warning anchor reset during drag");self.point = {...} end
    function n:ClearAllPoints() self.point = nil end
    function n:SetParent(p) self.parent = p end
    function n:Show() self.shown = true end
    function n:Hide() self.shown = false end
    function n:SetShown(shown) self.shown = shown end
    function n:IsShown() return self.shown end
    function n:SetText(text) self.text = text end
    function n:GetText() return self.text end
    function n:ClearFocus() self.focus=false end
    function n:SetFont(...) self.font={...};return not self.failFont end
    function n:SetFontObject(v) self.fontObject=v end
    function n:SetShadowColor(...) self.shadowColor={...} end
    function n:SetShadowOffset(...) self.shadowOffset={...} end
    function n:SetFrameLevel(v) self.level=v end
    function n:SetMovable() end
    function n:RegisterForDrag() end
    function n:StartMoving() self.moving=true end
    function n:StopMovingOrSizing() self.moving=false end
    function n:GetCenter() return unpack(self.center or {100,100}) end
    function n:GetStringWidth() return 400 end
    function n:GetStringHeight() return 36 end
    function n:SetTextColor(...) self.textColor={...} end
    function n:SetAutoFocus() end
    function n:SetMaxLetters() end
    function n:SetFrameStrata(v) self.strata=v end
    function n:SetAlpha(alpha) self.alpha = alpha end
    function n:SetChecked(checked) self.checked = checked end
    function n:SetMinMaxValues(low, high) self.minimum, self.maximum = low, high end
    function n:GetChecked() return self.checked end
    function n:SetValue(setting)
        self.value = setting
        if self.scripts.OnValueChanged then self.scripts.OnValueChanged(self, setting) end
    end
    function n:SetScript(event, fn) self.scripts[event] = fn end
    function n:RegisterEvent(event) self.events[event] = true end
    function n:UnregisterAllEvents() self.events = {} end
    function n:SetColorTexture(...) self.color = {...} end
    function n:SetVertexColor(...) self.color = {...} end
    function n:SetTexCoord(...) self.coords = {...} end
    function n:SetTexture(texture) self.texture = texture; self.atlas = nil end
    function n:GetTexture() return self.texture end
    function n:GetTexCoord() return unpack(self.coords or {0, 1, 0, 1}) end
    function n:GetAtlas() return self.atlas end
    function n:SetAtlas(atlas) self.atlas = atlas end
    for _, key in ipairs({"SetAllPoints", "EnableMouse", "AddMaskTexture", "SetBlendMode", "SetJustifyH",
        "SetClampedToScreen", "SetBackdrop", "SetBackdropColor", "SetBackdropBorderColor", "SetOrientation",
        "SetValueStep", "SetObeyStepOnDrag", "SetThumbTexture"}) do n[key] = function() end end
    function n:CreateTexture() return node(self) end
    function n:CreateFontString() self.fontString=node(self);return self.fontString end
    n.CreateMaskTexture=n.CreateTexture
    return n
end
UIParent, UISpecialFrames, SlashCmdList = {GetCenter=function()return 0,0 end}, {}, {}
CreateFrame = function(kind, name, parent)
    local frame = node(parent); frame.name, frame.kind = name, kind; frames[#frames + 1] = frame
    return frame
end
print = function(text) messages[#messages + 1] = text end
local secret = setmetatable({}, {__tostring = function() error("secret stringified") end,
    __lt = function() error("secret compared") end, __concat = function() error("secret concatenated") end})
issecretvalue = function(v) return rawequal(v, secret) end
local units = {
    player = {level = 20, player = true, class = "WARRIOR"},
    enemy = {level = 20, player = true, attackable = true, class = "MAGE", targeting = true},
    npc = {level = 20, player = false, attackable = true, reaction = 2, combat = false},
    friend = {level = 20, player = true, class = "MAGE"},
    party = {level = 20, player = true, party = true, class = "WARRIOR"},
}
local function data(unit) return units[unit] or {} end
UnitIsPlayer = function(unit) return data(unit).player end
UnitCanAttack = function(_, unit) return data(unit).attackable == true end
UnitIsDeadOrGhost = function(unit) return data(unit).dead or false end
UnitInParty = function(unit) return data(unit).party end
UnitInRaid = function(unit) return data(unit).raid end
UnitClass = function(unit) return "class", data(unit).class end
UnitLevel = function(unit) return data(unit).level end
UnitReaction = function(_, unit) return data(unit).reaction end
UnitAffectingCombat = function(unit) return data(unit).combat end
UnitPlayerControlled = function(unit) return data(unit).controlled or false end
local stealthed, flagged = false, true
IsStealthed = function() return stealthed end
IsInInstance = function() return false end
UnitIsPVP = function() return flagged end
UnitIsUnit = function(a, b)
    if a == "player" then return b == "player" end
    local unit = a:match("^(.-)target$")
    if unit then return data(unit).targeting end
    return false
end
CLASS_ICON_TCOORDS = {MAGE = {0, .25, 0, .25}, WARRIOR = {.25, .5, 0, .25}}
local function plate(unit, forbidden)
    local p = {UnitFrame = {unit = unit}, IsForbidden = function() return forbidden or false end}
    plates[#plates + 1] = p
    return p
end
local enemy, npc, friend, party = plate("enemy"), plate("npc"), plate("friend"), plate("party")
npc.UnitFrame.healthBar = node(npc.UnitFrame)
plate("enemy", true)
C_NamePlate = {GetNamePlates = function() return plates end}
assert(loadfile("GroupCompass/Settings.lua"))("GroupCompass", addon)
addon.Settings.Initialize()
addon.Tracking = {Color = function() return {1, .5, .2} end}
addon.MarkerStyle = {Path = "test/"}
assert(loadfile("GroupCompass/PartyMarkers.lua"))("GroupCompass", addon)
addon.PartyMarkers.Initialize()
local badge = addon.PartyMarkers.GetClassMarker(enemy, "enemy")
assert(badge and badge.width == 32 and not addon.PartyMarkers.GetClassMarker(enemy, "wrong"))
local rangeCalls = 0
local ranges = {enemy = {20, 25}, npc = {25, 30}}
local library = {GetRange = function(_, unit)
    rangeCalls = rangeCalls + 1
    return unpack(ranges[unit] or {})
end}
LibStub = function(name, silent) assert(name == "LibRangeCheck-3.0" and silent); return library end
assert(loadfile("GroupCompass/ThreatAwareness.lua"))("GroupCompass", addon)
local driver, module = frames[#frames], addon.ThreatAwareness
local function event(eventName, arg) driver.scripts.OnEvent(driver, eventName, arg) end
event("ADDON_LOADED", "Unrelated")
assert(GroupCompassThreatDB == nil)
event("ADDON_LOADED", "GroupCompass")
local settings = GroupCompassThreatDB
assert(settings.enabled and settings.aggro and settings.pvpBar and settings.distances and settings.glow)
assert(settings.redDistance == 15 and settings.yellowDistance == 30 and settings.flash == nil and settings.danger == nil)
local function viewFor(p)
    for _, frame in ipairs(frames) do if frame.track and frame.parent == p then return frame end end
end
local enemyView, npcView = viewFor(enemy), viewFor(npc)
assert(enemyView and npcView and not viewFor(friend) and not viewFor(party))
assert(enemyView.label.text == "YOU | 20-25 yd" and enemyView.track.shown)
assert(enemyView.fill.width == 116 and enemyView.fill.color[2] == .78)
assert(npcView.track.shown and npcView.label.text:find("~5-10 yd before aggro", 1, true))
assert(npcView.fill.width == 87 and npcView.fill.color[1] == 1, "near margin must use caution")
assert(npcView.point[1] == "BOTTOM" and npcView.point[2] == npc.UnitFrame.healthBar
    and npcView.point[3] == "TOP" and npcView.point[5] == 18,
    "NPC display stays above the health bar with space for name and level")
assert(npcView.track.point[1] == "BOTTOM" and npcView.label.point[1] == "BOTTOM" and npcView.label.point[5] == 7,
    "text stays two pixels above the five-pixel aggro bar")
assert(enemyView.point[1] == "TOP" and enemyView.point[3] == "BOTTOM" and enemyView.point[5] == -3,
    "player distance must stay below to avoid existing class icons")
local originalBar = npc.UnitFrame.healthBar
npc.UnitFrame.healthBar = node(npc.UnitFrame)
module.Refresh()
assert(npcView.point[2] == npc.UnitFrame.healthBar and npcView.point[2] ~= originalBar,
    "re-anchor if a nameplate addon replaces the health bar")
npc.UnitFrame.healthBar.IsForbidden = function() return true end
module.Refresh(); assert(npcView.point[2] == npc, "never anchor to a forbidden health bar")
npc.UnitFrame.healthBar = secret
module.Refresh(); assert(npcView.point[2] == npc, "never inspect a secret health bar")
npc.UnitFrame.healthBar = nil
module.Refresh(); assert(npcView.point[2] == npc, "outer plate remains the fallback when no health bar is exposed")
npc.UnitFrame.healthBar = originalBar
module.Refresh(); assert(npcView.point[2] == originalBar and originalBar.point == nil,
    "restore the compact anchor without moving the original health bar")
npc.UnitFrame.castBar = node(npc.UnitFrame)
module.Refresh(); assert(npcView.point[2] == originalBar and npcView.point[1] == "BOTTOM",
    "a visible cast bar must not move the NPC display from above the health bar")
npc.UnitFrame.castBar:Hide()
module.Refresh(); assert(npcView.point[2] == originalBar and npcView.point[5] == 18,
    "casting ends without changing the display position")
npc.UnitFrame.castBar = secret
module.Refresh(); assert(npcView.point[2] == originalBar, "skip unreadable cast bar data")
npc.UnitFrame.castBar = nil
npc.UnitFrame.name = node(npc.UnitFrame)
module.Refresh(); assert(npcView.point[2] == npc.UnitFrame.name and npcView.point[3] == "TOP" and npcView.point[5] == 3,
    "use the visible name region to avoid overlap with custom name positions")
npc.UnitFrame.name:Hide()
module.Refresh(); assert(npcView.point[2] == originalBar and npcView.point[5] == 18,
    "hidden names fall back to reserved name/level space above the health bar")
npc.UnitFrame.name = secret
module.Refresh(); assert(npcView.point[2] == originalBar, "never inspect secret name regions")
npc.UnitFrame.name = nil
enemy.UnitFrame.castBar = node(enemy.UnitFrame)
module.Refresh(); assert(enemyView.point[2] == enemy.UnitFrame.castBar and enemyView.point[1] == "TOP",
    "player distances still avoid the player's visible cast bar below the plate")
enemy.UnitFrame.castBar:Hide()
module.Refresh(); assert(enemyView.point[2] == enemy, "restore player fallback when casting stops")
enemy.UnitFrame.castBar = nil
assert(enemyView.effects.parent == badge and enemyView.effects.shown and enemyView.effects.glow.color[2] == .27)
assert(badge.width == 32 and badge.icon.width == 28 and badge.border.color[2] == .27)
local halo = enemyView.effects
module.Refresh(); module.Refresh()
assert(enemyView.effects == halo and halo.glow.alpha == .9 and not halo.pulse, "reuse a steady halo without pulse animations")
local large = halo.large
assert(large and large.shown and large.width == 38 and large.icon.width == 34 and large.alpha == 1,
    "a red icon must use a modestly larger class badge")
assert(badge.icon.alpha == 0 and badge.border.alpha == 0 and large.icon.texture == badge.icon.texture)
assert(settings.flashInRange == true)
local effectFrameCount = #frames
module.Refresh(); assert(#frames == effectFrameCount, "reuse the enlarged badge on every poll")
driver.scripts.OnUpdate(driver, .2)
assert(large.icon.alpha == 1, "red outside the close threshold stays steady")
ranges.enemy = {10, 15}; module.Refresh()
assert(large.icon.alpha == .35 and large.border.alpha == .35,
    "red within Red within must flash, without fully disappearing")
driver.scripts.OnUpdate(driver, .2)
assert(large.icon.alpha == 1)
module.Set("flashInRange", false); driver.scripts.OnUpdate(driver, .2)
assert(large.icon.alpha == 1 and large.alpha == 1, "flash opt-out preserves enlargement")
module.Set("flashInRange", true); driver.scripts.OnUpdate(driver, .2)
for _, range in ipairs({{15, 20}, {20, 25}, {}}) do
    ranges.enemy = range; module.Refresh()
    assert(large.icon.alpha == 1, "cross-boundary, distant and unknown ranges do not flash")
end
ranges.enemy = {20, 25}
addon.PartyMarkers.Refresh()
assert(badge.border.color[2] == .27, "normal nameplate refresh must retain the targeting tint")
local report = module.Report()
assert(type(report.classIcons)=="string" and report.classIcons:find("Icon scan:",1,true), "one threat report must also save current base-icon diagnostics")
assert(report.plates == 2 and report.ranges == 2 and report.targeting == 1 and report.effects == 1 and report.engine == "LibRangeCheck-3.0")
assert(settings.report == report and report.sample:find("YOU", 1, true))
local lookup = LibStub
LibStub = setmetatable({}, {__call = function(_, ...) return lookup(...) end})
local libLow, libHigh, libEngine = module.Range("enemy")
assert(libLow == 20 and libHigh == 25 and libEngine == "LibRangeCheck-3.0", "standard callable-table LibStub works")

-- Distance bands are independent of confirmed targeting and use whole brackets.
ranges.enemy = {25, 35}; module.Refresh()
assert(halo.shown and halo.glow.color[2] == .27 and enemyView.fill.color[2] == .78)
for _, case in ipairs({{{0, 5}, .27}, {{10, 15}, .27}, {{15, 20}, .78},
    {{20, 25}, .78}, {{30, 35}, .78}, {{31, 35}, .85}, {{40}, .85}, {{}, .7}}) do
    ranges.enemy = case[1]; module.Refresh()
    assert(enemyView.fill.color[2] == case[2] and enemyView.fill.width == 116)
    assert(badge.border.color[2] == .27, "distance changes cannot change confirmed targeting red")
end
module.Set("redDistance", 12); module.Set("yellowDistance", 25)
ranges.enemy = {10, 15}; module.Refresh(); assert(enemyView.fill.color[2] == .78)
ranges.enemy = {26, 30}; module.Refresh(); assert(enemyView.fill.color[2] == .85)
module.Set("redDistance", 15); module.Set("yellowDistance", 30)
ranges.enemy = {10, 15}
units.enemy.targeting = false; module.Refresh()
assert(halo.shown and halo.glow.color[2] == .78 and halo.glow.alpha == .65 and badge.border.color[2] == .78)
assert(large.alpha == 0 and badge.icon.alpha == 1 and badge.border.alpha == 1,
    "a yellow enemy uses its ordinary size even nearby")
assert(enemyView.fill.color[2] == .27 and enemyView.label.text == "10-15 yd",
    "a nearby non-targeting enemy has a yellow icon and a red distance bar")
units.enemy.targeting = secret; module.Refresh()
assert(halo.shown and halo.glow.color[2] == .78 and module.Report().targetingUnknown == 2)
assert(large.alpha == 0 and badge.icon.alpha == 1, "unknown targeting cannot enlarge or flash an icon")
assert(enemyView.label.text:find("Target unknown", 1, true), "unknown targeting is explicit")

-- Secret targeting stays opaque; native color APIs choose the displayed tint.
local nativeCalls = 0
CreateColor = function(r, g, b, a) return {r = r, g = g, b = b, a = a} end
C_CurveUtil = {
    EvaluateColorFromBoolean = function(token, yes, no)
        assert(rawequal(token, secret) and yes.g == .27 and no.g == .78)
        nativeCalls = nativeCalls + 1
        return {GetRGB = function() return secret, secret, secret end}
    end,
    EvaluateColorValueFromBoolean = function(token, yes, no)
        assert(rawequal(token, secret) and ((yes == .9 and no == .65)
            or (yes == 1 and no == 0) or (yes == 0 and no == 1)))
        return secret
    end,
}
module.Refresh()
assert(nativeCalls > 0 and rawequal(badge.border.color[2], secret)
    and rawequal(halo.glow.color[2], secret) and rawequal(halo.glow.alpha, secret),
    "native target tint/alpha must reach the renderer without being read")
badge.icon.atlas = secret; module.Refresh()
assert(rawequal(large.icon.atlas, secret), "the enlarged copy forwards native secret class atlases")
report = module.Report()
assert(report.nativeTargeting == 1 and report.targetingRestricted == 1
    and report.targeting == 0 and report.targetingUnknown == 2,
    "display-only targeting must not become a public targeting fact")
assert(enemyView.label.text:find("Target shown by icon", 1, true))
assert(rawequal(large.alpha, secret) and rawequal(badge.icon.alpha, secret),
    "native targeting chooses small/large visibility without Lua resizing a secret")
local function noSecrets(value)
    assert(not issecretvalue(value), "saved report must not contain a secret")
    if type(value) == "table" then for key, entry in pairs(value) do noSecrets(key); noSecrets(entry) end end
end
noSecrets(report)
local workingTargetAPI, beforeNative = UnitIsUnit, nativeCalls
UnitIsUnit = function(a, b)
    if a:find("target", 1, true) then error(secret) end
    return workingTargetAPI(a, b)
end
module.Refresh()
assert(nativeCalls == beforeNative and halo.glow.color[2] == .78,
    "a secret error is not a valid boolean and must never reach native tinting")
UnitIsUnit = workingTargetAPI; module.Refresh()
addon.PartyMarkers.Refresh()
assert(rawequal(badge.border.color[2], secret), "base refresh preserves opaque native tint")
module.Set("glow", false)
assert(not halo.shown and rawequal(badge.border.color[2], secret), "glow off keeps native border")
assert(large.shown, "enlargement and flash are independent from the glow toggle")
module.Set("enabled", false)
assert(not halo.shown and badge.border.color[2] == .78 and badge.gcEnemyTint == nil)
assert(not large.shown and badge.icon.alpha == 1 and badge.border.alpha == 1)
module.Set("enabled", true); module.Set("glow", true)
C_CurveUtil.EvaluateColorFromBoolean = function() error(secret) end
module.Refresh()
assert(halo.glow.color[2] == .78 and halo.glow.alpha == .65 and module.Report().errors > 0)
assert(enemyView.label.text:find("Target unknown", 1, true))
C_CurveUtil, CreateColor = nil, nil
module.Refresh()
assert(halo.glow.color[2] == .78, "missing native APIs retain the unknown yellow display")

local targetingAPI = UnitIsUnit
UnitIsUnit = function(a, b)
    if a:find("target", 1, true) then error("target tokens unavailable") end
    return targetingAPI(a, b)
end
module.Refresh()
assert(halo.glow.color[2] == .78 and module.Report().errors > 0)
UnitIsUnit, units.enemy.targeting = targetingAPI, true
module.Refresh()
assert(enemyView.effects.shown)

-- Class badges remain owned by PartyMarkers. Opt-outs and PvP exits suppress effects.
addon.Settings.Set("showPartyClassIcons", false); addon.PartyMarkers.Refresh(); module.Refresh()
assert(not enemyView.effects.shown and enemyView.shown)
addon.Settings.Set("showPartyClassIcons", true); addon.Settings.Set("autoPvPClassIcons", false)
addon.PartyMarkers.Refresh(); module.Refresh()
assert(not enemyView.effects.shown and addon.PartyMarkers.GetClassMarker(party, "party"))
addon.Settings.Set("autoPvPClassIcons", true); addon.PartyMarkers.Refresh(); module.Refresh()
assert(enemyView.effects.shown)
flagged = false; addon.PartyMarkers.Refresh(); module.Refresh()
assert(not enemyView.effects.shown)
enemy.UnitFrame.unit = "party"
addon.PartyMarkers.Refresh(); module.Refresh()
assert(not enemyView.effects.shown and not badge.gcEnemyTint and badge.border.color[2] == .5,
    "recycling the enemy plate for a party member must restore its current class color")
enemy.UnitFrame.unit = "enemy"
flagged = true; addon.PartyMarkers.Refresh(); module.Refresh()

-- Unknown levels/stealth/neutral NPCs must not be presented as a safe aggro margin.
local sample = module.Sample("npc")
assert(sample.radius == 20)
units.npc.level = 23; assert(module.Sample("npc").radius == 23)
units.npc.level = -1; assert(not module.Sample("npc").radius)
units.npc.level = secret; assert(not module.Sample("npc").radius)
units.npc.level, stealthed = 20, true
assert(not module.Sample("npc").radius)
stealthed, units.npc.reaction = false, 4
assert(not module.Sample("npc").radius)
units.npc.reaction, units.npc.controlled = 2, true
assert(not module.Sample("npc").radius, "player pets have no modeled body-aggro radius")
units.npc.controlled = false
units.npc.reaction, units.npc.combat = 2, true
module.Refresh(); assert(npcView.label.text:find("In combat", 1, true))
units.npc.combat = false; ranges.npc = {10, 15}
module.Refresh()
assert(npcView.label.text:find("Within estimated aggro range", 1, true) and npcView.fill.color[2] == .27)
ranges.npc = {15, 25}; module.Refresh()
assert(npcView.label.text:find("~Aggro boundary", 1, true))
ranges.npc = {30}; module.Refresh()
assert(npcView.label.text:find("~>10 yd before aggro", 1, true) and npcView.fill.color[2] == .85)

-- Item fallback has no external dependency. Ignore unloaded, nil and secret probes.
LibStub = nil
local yardFor = {[8149] = 5, [15826] = 5, [17626] = 10, [9606] = 10, [4559] = 15,
    [4388] = 20, [1191] = 20, [13289] = 25, [835] = 30, [7734] = 30,
    [1258] = 35, [8688] = 35, [4945] = 40, [8348] = 40}
local loaded, requests, actualDistance = false, {}, 22
C_Item = {GetItemInfo = function(id) if loaded then return "item " .. id end end,
    RequestLoadItemDataByID = function(id) requests[id] = (requests[id] or 0) + 1 end,
    IsItemInRange = function(id) return actualDistance <= assert(yardFor[id]) end}
local low, high, engine = module.Range("enemy")
assert(low == nil and high == nil and engine == "unavailable")
module.Range("enemy")
for _, count in pairs(requests) do assert(count == 1, "don't spam load requests") end
loaded = true
low, high, engine = module.Range("enemy")
assert(low == 20 and high == 25 and engine == "item probes")
actualDistance = 42
low, high = module.Range("enemy"); assert(low == 40 and high == nil)
C_Item.IsItemInRange = function() return secret end
assert(module.Range("enemy") == nil)
C_Item.IsItemInRange = function() error("range blocked") end
assert(module.Range("enemy") == nil)
C_Item.IsItemInRange = function(id) return id == 8149 end
assert(module.Range("enemy") == nil, "contradictory probes must not produce a fake distance")
C_Item = nil
assert(module.Range("enemy") == nil)
LibStub = function() return {GetRange = function() return secret, secret end} end
assert(module.Range("enemy") == nil)
LibStub = function() return {GetRange = function() return 25, 20 end} end
assert(module.Range("enemy") == nil)
LibStub = function() return library end

local densePlates = plates
plates = {[1] = friend, [6] = enemy, [9] = npc, [12] = party}
module.Refresh()
assert(enemyView.shown and npcView.shown and enemyView.effects.shown,
    "a friendly first entry followed by a hole must not hide later enemies/NPCs")
assert(module.Report().plates == 2)
plates = {enemy = enemy, creature = npc, teammate = party}
module.Refresh(); assert(enemyView.shown and npcView.shown and module.Report().plates == 2)
plates = densePlates

-- Recycled/dead/removed/protected plates hide every added region.
enemy.UnitFrame.unit = "friend"; module.Refresh()
assert(not enemyView.shown and not enemyView.effects.shown)
assert(not large.shown and badge.icon.alpha == 1 and badge.border.alpha == 1)
enemy.UnitFrame.unit = "enemy"; units.enemy.dead = true; module.Refresh()
assert(not enemyView.shown)
units.enemy.dead = secret; module.Refresh(); assert(not enemyView.shown)
assert(module.Report().skipped["dead or unavailable"] == 1,
    "zero effects must identify the eligibility gate, not imply all targets are safe")
units.enemy.dead = false; module.Refresh(); assert(enemyView.shown)
local existing = C_NamePlate.GetNamePlates
C_NamePlate.GetNamePlates = function() error("nameplates unavailable") end
module.Refresh(); assert(not enemyView.shown and not npcView.shown)
C_NamePlate.GetNamePlates = existing
module.Refresh()
event("NAME_PLATE_UNIT_REMOVED", "enemy")
assert(not enemyView.shown and not enemyView.effects.shown and not badge.gcEnemyTint)
enemy.GetUnit = function() return secret end
module.Refresh(); assert(not enemyView.shown)
assert(module.Report().skipped["unit unavailable"] == 1 and module.Report().seen == #plates)
enemy.GetUnit = nil
module.Refresh()

-- Kill switch removes polling/events/effects, and never changes primary settings.
local original = GroupCompassDB
local beforeCalls = rangeCalls
SlashCmdList.GROUPCOMPASSTHREAT("off")
assert(not settings.enabled and not driver.scripts.OnUpdate and next(driver.events) == nil)
assert(not enemyView.shown and not npcView.shown and not enemyView.effects.shown and not badge.gcEnemyTint)
assert(badge.border.color[2] == .78, "off restores the ordinary yellow enemy border")
module.Refresh(); module.Report()
assert(rangeCalls == beforeCalls and GroupCompassDB == original and original.showPartyClassIcons)
SlashCmdList.GROUPCOMPASSTHREAT("on")
assert(settings.enabled and driver.scripts.OnUpdate and driver.events.NAME_PLATE_UNIT_REMOVED and enemyView.shown)
beforeCalls = rangeCalls
driver.scripts.OnUpdate(driver, .05); assert(rangeCalls == beforeCalls)
driver.scripts.OnUpdate(driver, .16); assert(rangeCalls > beforeCalls)
module.Set("glow", false); assert(not enemyView.effects.shown)
assert(badge.border.color[2] == .27, "glow opt-out preserves the confirmed-target border")
module.Set("yellowDistance", 500); assert(settings.yellowDistance == 45)
module.Set("redDistance", 500); assert(settings.redDistance == 44)
module.Set("yellowDistance", 0); assert(settings.yellowDistance == 45)
module.Set("redDistance", 0); assert(settings.redDistance == 5)
module.Set("yellowDistance", 0); assert(settings.yellowDistance == 6)
module.Set("redDistance", secret); assert(settings.redDistance == 5)
module.Set("yellowDistance", 30); module.Set("redDistance", 15)
module.Set("enabled", "false"); assert(settings.enabled)
module.Set("pvpBar", false); assert(not enemyView.track.shown)
module.Set("distances", false); module.Set("aggro", false)
assert(enemyView.label.text == "YOU" and not npcView.track.shown)

-- Cheetah warning has its own readable threat gate, including no-plate fallback.
local clock, soundsPlayed, cheetahAura, threatLevel = 0, 0, true, 2
GetTime=function()return clock end
PlaySound=function()soundsPlayed=soundsPlayed+1;return true end
units.player.class="HUNTER";units.player.dead=false
C_UnitAuras={GetPlayerAuraBySpellID=function()return cheetahAura and {} or nil end}
UnitThreatSituation=function()return threatLevel end
local savedPlates=plates;plates={}
module.Refresh()
local warning
for _,f in ipairs(frames)do if f.name=="GroupCompassCheetahWarning" then warning=f end end
assert(warning and warning.shown and soundsPlayed==1,'confirmed hunter Cheetah threat must warn even without nameplates')
module.Refresh();assert(soundsPlayed==1,'no sound spam on every poll')
clock=11;module.Refresh();assert(soundsPlayed==2,'repeat follows configured cooldown')
assert(settings.cheetahDuration==5)
threatLevel=nil;clock=15;module.Refresh();assert(warning.shown,'brief threat loss must not blink text off')
clock=17;module.Refresh();assert(not warning.shown and soundsPlayed==2,'held text expires without replaying audio')
threatLevel=2;clock=18;module.Refresh()

module.Set("cheetahRepeat",0);clock=100;module.Refresh();assert(soundsPlayed==2,'zero repeat means once per threat')
cheetahAura=false;module.Refresh();assert(not warning.shown,'aspect exit clears warning')
cheetahAura=true;threatLevel=secret;module.Refresh();assert(not warning.shown,'secret threat must not produce an alarm')
threatLevel=2;units.player.class="MAGE";module.Refresh();assert(not warning.shown,'never warn other classes')
units.player.class="HUNTER";units.player.dead=true;module.Refresh();assert(not warning.shown,'death clears warning')
units.player.dead=false
module.Set("cheetahText","My warning");module.Set("cheetahSize",99);module.Set("cheetahX",80);module.Set("cheetahY",150)
module.Set("cheetahR",.4);module.Set("cheetahG",.5);module.Set("cheetahB",.6)
module.Refresh();assert(warning.shown and warning.point[4]==80 and warning.point[5]==150)
assert(settings.cheetahSize==64 and settings.cheetahText=="My warning")
-- Readable target-of-target works for bosses/PvP; targeting alone out of combat does not.
threatLevel=nil;units.player.combat=true
units.boss1={attackable=true,targeting=true}
module.Refresh();assert(warning.shown,'boss token targeting player in combat must warn without nameplates')
units.boss1=nil;units.target={attackable=true,player=true,targeting=true}
module.Refresh();assert(warning.shown,'readable PvP targeting in combat must warn')
units.player.combat=false;module.Refresh();assert(warning.shown,'recent confirmed threat remains readable for configured duration')
clock=clock+6;module.Refresh();assert(not warning.shown,'duration expires without manufacturing fresh threat or repeating sound')
units.target=nil;units.player.combat=true;threatLevel=2
module.Set("cheetah",false);assert(not warning.shown)
local beforeMute=soundsPlayed
module.Set("cheetahSound",false);module.Set("cheetah",true);clock=200;module.Refresh();assert(soundsPlayed==beforeMute,'mute must suppress alerts')
module.Set("enabled",false);assert(not warning.shown)
units.player.class="WARRIOR";plates=savedPlates;module.Set("enabled",true)

-- Popup controls and saved reload behavior are independent from main reset.
local returned = 0
local threatPage=node(UIParent)
assert(loadfile("GroupCompass/Options.lua"))("GroupCompass",addon)
local sharedDropdown=addon.Options.Dropdown
SOUNDKIT={TELL_MESSAGE=1001,MAP_PING=1002,IG_QUEST_LIST_COMPLETE=1003,LEVEL_UP=1004,
    PVP_THROUGH_QUEUE=1005,UI_RAID_BOSS_WHISPER_WARNING=1006,IG_QUEST_LIST_OPEN=1007,
    ALARM_CLOCK_WARNING_1=1008,ALARM_CLOCK_WARNING_2=1009}
addon.Options = {Dropdown=sharedDropdown, Open = function(key)assert(key=="threat");returned=returned+1;threatPage:Show()end}
module.BuildPage(threatPage)
SlashCmdList.GROUPCOMPASSTHREAT("")
local popup
popup=threatPage
assert(popup.shown and returned==1 and #UISpecialFrames==0)
local count = #frames
module.OpenOptions(); assert(#frames == count, "reuse the popup")
module.OpenOptions()
local warningEdit, soundButton, previewButton, visualButton
for _,frame in ipairs(frames)do
    if frame.parent==popup and frame.kind=='EditBox' then warningEdit=frame end
    if frame.parent==popup and frame.text and frame.text:match('  v$') then soundButton=frame end
    if frame.parent==popup and frame.text=='Test sound' then previewButton=frame end
    if frame.parent==popup and frame.text=='Edit warning' then visualButton=frame end
end
assert(warningEdit and soundButton and previewButton,'warning options must be reachable in the actual shared page')
warningEdit:SetText('Discard me');warningEdit.scripts.OnEscapePressed(warningEdit)
assert(warningEdit.text==settings.cheetahText)
warningEdit:SetText('Edited warning');warningEdit.scripts.OnEnterPressed(warningEdit)
assert(settings.cheetahText=='Edited warning')
warningEdit:SetText('My warning');warningEdit.scripts.OnEnterPressed(warningEdit)
soundButton.scripts.OnClick(soundButton)
local readyChoice, extraChoice
for _,frame in ipairs(frames)do
    if frame.text=='Ready check' then readyChoice=frame end
    if frame.text=='Map ping' then extraChoice=frame end
end
assert(readyChoice and extraChoice,'dropdown must list original and additional supported native sounds')
extraChoice.scripts.OnClick(extraChoice);assert(settings.cheetahSoundChoice==7 and not extraChoice.parent.shown)
soundButton.scripts.OnClick(soundButton);readyChoice.scripts.OnClick(readyChoice)
assert(settings.cheetahSoundChoice==2)
local previews=soundsPlayed;previewButton.scripts.OnClick(previewButton);assert(soundsPlayed==previews+1)
assert(visualButton)
visualButton.scripts.OnClick(visualButton)
assert(warning.shown and warning.strata=='FULLSCREEN_DIALOG' and warning.level==100)
assert(warning.fontString.shown and warning.fontString.text=='Preview: My warning' and warning.fontString.alpha==1)
assert(soundsPlayed==previews+1,'visual preview must not play a sound or manufacture threat')
assert(not warning.scripts.OnUpdate,'live editing must not create an extra timer')
module.Refresh();assert(warning.shown,'preview persists until Done, even without threat')
local drag,done,colorButton
for _,frame in ipairs(frames)do
    if frame.name=='GroupCompassWarningDragHandle' then drag=frame end
    if frame.parent==drag and frame.text=='Done' then done=frame end
    if frame.parent==popup and frame.text=='Warning color...' then colorButton=frame end
end
assert(drag and drag.shown and colorButton)
local durationSlider
for _,frame in ipairs(frames)do
    if frame.parent==popup and frame.kind=='Slider' and frame.point and frame.point[3]==-944 then durationSlider=frame end
end
assert(durationSlider and durationSlider.minimum==1 and durationSlider.maximum==30)
durationSlider:SetValue(7);assert(settings.cheetahDuration==7,'duration slider must update saved preference')
-- No numeric RGB/X/Y controls remain; drag changes the existing saved position.
for _,frame in ipairs(frames)do
    assert(frame.text~='Text color: red' and frame.text~='Horizontal position (screen center)')
end
drag.scripts.OnDragStart();module.Refresh();assert(warning.moving,'poll must not interrupt positioning')
warning.center={600,-80};drag.scripts.OnDragStop()
assert(settings.cheetahX==600 and settings.cheetahY==-80 and not warning.moving)
local pickerInfo
ColorPickerFrame={
    SetupColorPickerAndShow=function(self,info)pickerInfo=info;self.shown=true end,
    IsShown=function(self)return self.shown end,
    GetFrameStrata=function()return 'DIALOG' end,GetFrameLevel=function()return 200 end,
    HookScript=function(self,_,fn)self.hideCallback=fn end,
    Hide=function(self)self.shown=false;if self.hideCallback then self.hideCallback()end end,
    GetColorRGB=function()return .1,.8,.3 end}
local oldColor={settings.cheetahR,settings.cheetahG,settings.cheetahB}
colorButton.scripts.OnClick(colorButton);assert(pickerInfo and pickerInfo.hasOpacity==false)
assert(warning.strata=='DIALOG' and warning.level==199,'native picker must stay above the draggable preview')
pickerInfo.swatchFunc()
assert(settings.cheetahR==.1 and settings.cheetahG==.8 and warning.fontString.textColor[2]==.8,
    'native color-picker changes must update visible warning immediately')
pickerInfo.cancelFunc();assert(settings.cheetahR==oldColor[1] and warning.fontString.textColor[2]==oldColor[2])
ColorPickerFrame:Hide();assert(warning.strata=='FULLSCREEN_DIALOG','preview foreground restores after picker closes')
warning.fontString.failFont=true;module.EditWarning(true)
local displayReport=module.Report()
assert(displayReport.warningFontOK==false and warning.fontString.fontObject=='GameFontNormalHuge')
warning.fontString.failFont=false
for _,frame in ipairs(frames)do if frame.parent==drag and frame.text=='Done' then done=frame end end
assert(done);done.scripts.OnClick();assert(not drag.shown and not warning.shown,'Done ends preview without fake threat')
module.EditWarning(true);module.Set('enabled',false);assert(not warning.shown,'module OFF ends editing')
module.EditWarning(true);module.Set('cheetahSize',32)
assert(warning.shown and warning.fontString.font[2]==32,'editing works while the threat module is disabled')
module.EditWarning(false);module.Set('cheetahSize',64);module.Set('enabled',true)
module.Set('cheetahText','   ');assert(settings.cheetahText=='My warning','empty message cannot erase the warning')
local checkbox
for _, frame in ipairs(frames) do if frame.parent == popup and frame.point and frame.point[3] == -45 then checkbox = frame end end
assert(checkbox and checkbox.checked)
local flashCheck
for _, frame in ipairs(frames) do
    if frame.parent == popup and frame.point and frame.point[3] == -190 then flashCheck = frame end
end
assert(flashCheck and flashCheck.checked, "flash setting is visible and defaults on")
flashCheck.checked = false; flashCheck.scripts.OnClick(flashCheck)
assert(settings.flashInRange == false)
local thresholdSliders = {}
for _, frame in ipairs(frames) do
    if frame.parent == popup and frame.kind == "Slider" and frame.point[3] > -400 then thresholdSliders[#thresholdSliders + 1] = frame end
end
local redSlider, yellowSlider = unpack(thresholdSliders)
assert(#thresholdSliders == 2 and redSlider.value == 15 and yellowSlider.value == 30)
assert(redSlider.minimum == 5 and redSlider.maximum == 29 and yellowSlider.minimum == 16 and yellowSlider.maximum == 45)
redSlider:SetValue(12); yellowSlider:SetValue(28)
assert(settings.redDistance == 12 and settings.yellowDistance == 28)
assert(redSlider.maximum == 27 and yellowSlider.minimum == 13)
checkbox.checked = false; checkbox.scripts.OnClick(checkbox)
assert(not settings.enabled and not driver.scripts.OnUpdate)
addon.Settings.Reset(); assert(not settings.enabled)
local nextAddon = {MarkerStyle = addon.MarkerStyle, PartyMarkers = addon.PartyMarkers}
assert(loadfile("GroupCompass/ThreatAwareness.lua"))("GroupCompass", nextAddon)
local nextDriver = frames[#frames]
nextDriver.scripts.OnEvent(nextDriver, "ADDON_LOADED", "GroupCompass")
assert(GroupCompassThreatDB == settings and not settings.enabled and settings.redDistance == 12 and settings.yellowDistance == 28)
assert(settings.flashInRange == false, "flash opt-out survives saved reload")
assert(settings.cheetahText=="My warning" and settings.cheetahSize==64 and settings.cheetahSound==false and settings.cheetahDuration==7,
    "all warning preferences survive saved reload")
assert(not nextDriver.scripts.OnUpdate and settings.report)
local function migrated(profile)
    GroupCompassThreatDB = profile
    assert(loadfile("GroupCompass/ThreatAwareness.lua"))("GroupCompass", nextAddon)
    local freshDriver = frames[#frames]
    freshDriver.scripts.OnEvent(freshDriver, "ADDON_LOADED", "GroupCompass")
    assert(not freshDriver.scripts.OnUpdate and GroupCompassThreatDB == profile)
    assert(profile.flash == nil and profile.danger == nil)
    return profile
end
local old = migrated({enabled = false, danger = 35, flash = true, custom = "keep"})
assert(old.redDistance == 15 and old.yellowDistance == 35 and old.custom == "keep")
old = migrated({enabled = false, danger = 7})
assert(old.redDistance == 6 and old.yellowDistance == 7)
old = migrated({enabled = false, redDistance = 100, yellowDistance = 10})
assert(old.redDistance == 9 and old.yellowDistance == 10)
old = migrated({enabled = false, redDistance = secret, yellowDistance = 0/0})
assert(old.redDistance == 15 and old.yellowDistance == 30)
assert(old.flashInRange == true)
assert(migrated({enabled = false, flashInRange = false}).flashInRange == false)
output("PASS: isolated threat estimates, library/item fallback, conservative unknowns, NPC/PvP effects, reuse/cleanup, disabled polling, diagnostics, popup and saved reload")
