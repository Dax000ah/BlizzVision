local addon, frames, plates = {}, {}, {}
assert(loadfile("GroupCompass/Settings.lua"))("GroupCompass", addon)
addon.Settings.Initialize()
addon.MarkerStyle={Path="test/"}
addon.Tracking={Color=function()return {1,.5,.2}end}
local units={party={player=true,party=true,class="WARRIOR"},friend={player=true,class="MAGE"},
    enemy={player=true,class="MAGE",attackable=true},pet={player=false,party=true,class="WARRIOR",attackable=true},
    self={player=true,party=true,self=true,class="WARRIOR"},raid={player=true,raid=4,class="MAGE"}}
local function isPlayer(u) return units[u] and units[u].player end
UnitIsPlayer=isPlayer
UnitIsUnit=function(u)return units[u] and units[u].self end
UnitInParty=function(u)return units[u] and units[u].party end
UnitInRaid=function(u)return units[u] and units[u].raid end
UnitClass=function(u)return "class",units[u].class end
CLASS_ICON_TCOORDS={WARRIOR={0,.25,0,.25},MAGE={.25,.5,0,.25}}
C_NamePlate={GetNamePlates=function()return plates end}
local function region()
    local r={}
    for _,k in ipairs({"SetPoint","SetAllPoints","AddMaskTexture"})do r[k]=function()end end
    function r:SetSize(w,h) self.width,self.height=w,h end
    function r:SetTexture(t)self.texture=t end
    function r:SetTexCoord(...)self.coords={...}end
    function r:SetVertexColor(...)self.color={...}end
    return r
end
CreateFrame=function(_,_,parent)
    local f={parent=parent,shown=true,scripts={},events={}}
    frames[#frames+1]=f
    function f:Show()self.shown=true end
    function f:Hide()self.shown=false end
    function f:IsShown()return self.shown end
    function f:IsVisible()return self.shown and self.visible~=false end
    function f:GetEffectiveAlpha()return self.alpha or 1 end
    function f:SetSize(w,h) self.width,self.height=w,h end
    function f:SetPoint(...)self.point={...}end
    function f:ClearAllPoints()self.point=nil end
    function f:SetParent(value)self.parent=value end
    function f:EnableMouse(v)assert(v==false)end
    function f:CreateTexture()return region()end
    function f:CreateMaskTexture()return region()end
    function f:RegisterEvent(e)self.events[e]=true end
    function f:SetScript(k,fn)self.scripts[k]=fn end
    return f
end
local function plate(unit,forbidden)
    local p={UnitFrame={unit=unit},IsForbidden=function()return forbidden end}
    plates[#plates+1]=p;return p
end
local p=plate("party")
plate("friend");plate("enemy");plate("pet");plate("self");plate("party",true)
assert(loadfile("GroupCompass/PartyMarkers.lua"))("GroupCompass",addon)
addon.PartyMarkers.Initialize();addon.PartyMarkers.Initialize()
assert(#frames==2,"one driver and one group marker only")
local driver,marker=frames[1],frames[2]
assert(marker.parent==p and marker.shown and marker.icon.coords[2]==.25)
assert(marker.border.color[2]==.5 and marker.icon.texture:find("CLASSES",1,true))
assert(driver.events.NAME_PLATE_UNIT_ADDED and driver.events.GROUP_ROSTER_UPDATE)
local function event(e,u)driver.scripts.OnEvent(driver,e,u)end
event("NAME_PLATE_UNIT_REMOVED","party");assert(not marker.shown)
event("NAME_PLATE_UNIT_ADDED","party");assert(marker.shown and #frames==2)
units.party.party=false;event("GROUP_ROSTER_UPDATE");assert(not marker.shown)
units.party.party=true;event("GROUP_ROSTER_UPDATE");assert(marker.shown)
p.UnitFrame.unit="friend";event("NAME_PLATE_UNIT_ADDED","friend");assert(not marker.shown,"recycled plate clears")
p.UnitFrame.unit="party"
InCombatLockdown=function()return true end
event("NAME_PLATE_UNIT_ADDED","party");assert(marker.shown,"combat alone does not pause personal icons")
addon.Settings.Set("showPartyClassIcons",false);addon.PartyMarkers.Refresh();assert(not marker.shown)
event("PLAYER_ENTERING_WORLD");assert(not marker.shown)
addon.Settings.Initialize();addon.PartyMarkers.Refresh();assert(not marker.shown,"saved off remains off")
addon.Settings.Set("showPartyClassIcons",true);addon.PartyMarkers.Refresh();assert(marker.shown)
local secret={};issecretvalue=function(v)return v==secret end
units.party.party=secret;event("GROUP_ROSTER_UPDATE");assert(not marker.shown)
units.party.party=true;units.party.class=secret;event("GROUP_ROSTER_UPDATE");assert(not marker.shown)
units.party.class="UNKNOWN";event("GROUP_ROSTER_UPDATE");assert(not marker.shown)
units.party.class="MAGE";event("GROUP_ROSTER_UPDATE");assert(marker.shown and marker.icon.coords[1]==.25)
p.GetUnit=function()return "friend"end;event("GROUP_ROSTER_UPDATE");assert(not marker.shown,"native GetUnit is authoritative")
p.GetUnit=function()return nil end;event("GROUP_ROSTER_UPDATE");assert(not marker.shown,"cleared native unit must not use a stale legacy field")
p.GetUnit=function()return "party"end;event("GROUP_ROSTER_UPDATE");assert(marker.shown)
plate("raid");event("GROUP_ROSTER_UPDATE");assert(#frames==3 and frames[3].shown)
plates={};event("PLAYER_ENTERING_WORLD");assert(not marker.shown and not frames[3].shown)
C_NamePlate=nil;addon.PartyMarkers.Refresh()
print("PASS: personal group-only class icons, initial plates, add/remove/recycle/roster, combat, raid, saved toggle, secrets and protected/unavailable plates")

local first, second = plate("nameplate1"), plate("nameplate2")
local selected, attackable, player = first, true, false
C_NamePlate = {GetNamePlates=function()return plates end, GetNamePlateForUnit=function(unit)
    assert(unit=="target"); return selected
end}
UnitCanAttack=function(source,target) assert(source=="player" and target=="target"); return attackable end
UnitIsPlayer=function(unit) return unit=="target" and player end
assert(driver.events.PLAYER_TARGET_CHANGED)
event("PLAYER_TARGET_CHANGED")
local diamond=frames[4]
assert(diamond.shown and diamond.parent==first and diamond.point[2]==first)
assert(diamond.fill.texture=="test/diamond.tga")
addon.Settings.Set("targetSymbol", "shield")
addon.Settings.Set("targetColor", "purple")
addon.Settings.Set("targetSize", 90)
addon.PartyMarkers.RefreshTarget()
assert(diamond.fill.texture=="test/shield.tga" and diamond.fill.color[2]==addon.Settings.Palette.purple[2])
assert(GroupCompassDB.targetSize==36 and diamond.shown)
selected=second; event("PLAYER_TARGET_CHANGED")
assert(#frames==4 and diamond.shown and diamond.parent==second)
event("NAME_PLATE_UNIT_REMOVED","nameplate1"); assert(diamond.shown)
event("NAME_PLATE_UNIT_REMOVED","nameplate2"); assert(not diamond.shown)
event("NAME_PLATE_UNIT_ADDED","nameplate2"); assert(diamond.shown)
attackable=false; event("PLAYER_TARGET_CHANGED"); assert(not diamond.shown)
attackable,player=true,true; event("PLAYER_TARGET_CHANGED"); assert(not diamond.shown)
player=false; selected=plate("nameplate3",true); event("PLAYER_TARGET_CHANGED"); assert(not diamond.shown)
selected=second; addon.Settings.Set("showTargetMarker",false); addon.Settings.Initialize()
event("PLAYER_TARGET_CHANGED"); assert(not diamond.shown)
addon.Settings.Reset(); event("PLAYER_TARGET_CHANGED"); assert(diamond.shown)
selected=nil; event("PLAYER_TARGET_CHANGED"); assert(not diamond.shown)
print("PASS: personal mob marker follows the target and clears on plate loss, protected plates, friendly or player targets, and toggle off")

UnitIsPlayer = isPlayer
UnitCanAttack = function(source, unit)
    assert(source == "player")
    return units[unit] and units[unit].attackable
end
local insideInstance, instanceType, playerPvP = false, "none", false
IsInInstance = function() return insideInstance, instanceType end
UnitIsPVP = function(unit) assert(unit == "player"); return playerPvP end
units.party.attackable, units.raid.attackable, units.self.attackable = true, true, true
plates = {p}
local enemyPlate = plate("enemy")
plate("enemy", true)
plate("friend")
plate("pet")
plate("self")
plate("raid")
event("PLAYER_ENTERING_WORLD")
assert(marker.shown and marker.width == 26 and marker.icon.width == 22)
local function onlyMarkerOn(expectedPlate)
    local active
    for _, frame in ipairs(frames) do
        if frame.icon and frame.shown then
            assert(not active and frame.parent == expectedPlate)
            active = frame
        end
    end
    assert(active)
    return active
end
assert(addon.Settings.Get().autoPvPClassIcons, "automatic PvP inversion must default on")
playerPvP = true
event("PLAYER_FLAGS_CHANGED", "player")
local enemyMarker = onlyMarkerOn(enemyPlate)
local yellow = addon.Settings.Palette.gold
assert(enemyMarker.width == 32 and enemyMarker.icon.width == 28 and enemyMarker.icon.coords[1] == .25)
assert(enemyMarker.icon.texture == marker.icon.texture and enemyMarker.border.texture == marker.border.texture)
assert(enemyMarker.border.color[1] == yellow[1] and enemyMarker.border.color[2] == yellow[2] and enemyMarker.border.color[3] == yellow[3])
assert(not marker.shown and not diamond.shown, "PvP icons must not shade party or require a selected target")

playerPvP = secret
event("PLAYER_FLAGS_CHANGED", "player")
assert(marker.shown and not enemyMarker.shown, "unreadable PvP status must keep normal icons")
playerPvP = false
insideInstance, instanceType = true, "pvp"
event("PLAYER_ENTERING_WORLD")
assert(onlyMarkerOn(enemyPlate) == enemyMarker, "battlegrounds switch even without an outdoor flag")
instanceType = "arena"
event("PLAYER_ENTERING_WORLD")
assert(onlyMarkerOn(enemyPlate) == enemyMarker)
addon.Settings.Set("showPartyClassIcons", false)
addon.PartyMarkers.Refresh()
assert(not enemyMarker.shown and not marker.shown, "the existing class-icon toggle applies in PvP")
addon.Settings.Set("showPartyClassIcons", true)
addon.PartyMarkers.Refresh()
assert(onlyMarkerOn(enemyPlate) == enemyMarker)

event("NAME_PLATE_UNIT_REMOVED", "enemy")
assert(not enemyMarker.shown)
event("NAME_PLATE_UNIT_ADDED", "enemy")
assert(onlyMarkerOn(enemyPlate) == enemyMarker, "reusing a plate must reuse the same class icon")
assert(driver.events.PLAYER_FLAGS_CHANGED)
for _, value in ipairs({false, secret, true}) do
    units.enemy.attackable = value
    event("PLAYER_FLAGS_CHANGED", "enemy")
    assert(enemyMarker.shown == (value == true))
end
units.enemy.party = secret
event("GROUP_ROSTER_UPDATE")
assert(not enemyMarker.shown)
units.enemy.party, units.enemy.class = false, secret
event("UNIT_FACTION", "enemy")
assert(not enemyMarker.shown)
units.enemy.class = "MAGE"
event("UNIT_FACTION", "enemy")
assert(onlyMarkerOn(enemyPlate) == enemyMarker)
enemyPlate.UnitFrame.unit = "friend"
event("NAME_PLATE_UNIT_ADDED", "friend")
assert(not enemyMarker.shown)
enemyPlate.UnitFrame.unit = "party"
event("NAME_PLATE_UNIT_ADDED", "party")
assert(not enemyMarker.shown)
addon.Settings.Set("autoPvPClassIcons", false)
addon.PartyMarkers.Refresh()
assert(enemyMarker.shown and marker.shown and enemyMarker.width == 26 and enemyMarker.icon.width == 22)
assert(enemyMarker.border.color[2] == .5, "the reused badge must regain its group size and color")
addon.Settings.Set("autoPvPClassIcons", true)
enemyPlate.UnitFrame.unit = "enemy"
addon.PartyMarkers.Refresh()
assert(onlyMarkerOn(enemyPlate) == enemyMarker)
playerPvP = true
instanceType = "party"
event("PLAYER_ENTERING_WORLD")
assert(marker.shown and not enemyMarker.shown, "PvE instances keep party icons even while flagged")
insideInstance, instanceType = false, "none"
event("PLAYER_ENTERING_WORLD")
assert(onlyMarkerOn(enemyPlate) == enemyMarker)
playerPvP = false
event("PLAYER_FLAGS_CHANGED", "player")
assert(marker.shown and not enemyMarker.shown, "unflagging restores party icons automatically")
print("PASS: automatic larger yellow PvP badges, entrance/exit, PvE, opt-out, secret data and plate reuse")

-- Status uses the same filters and rendering path, with no raw secret values.
plates = {enemyPlate}
insideInstance, instanceType = true, "pvp"
GetCVar = function(key) assert(key == "nameplateShowEnemies"); return "1" end
local function reported(fragment)
    local report = addon.PartyMarkers.Report()
    assert(report:find(fragment, 1, true), report)
    return report
end
local report = reported("enemy (instance pvp)")
assert(report:find("plates 1; drawn 1; shown 1; visible 1; transparent 0", 1, true))
assert(report:find("enemy nameplates on", 1, true) and report:find("skipped: none", 1, true))
enemyMarker.visible = false
reported("drawn 1; shown 1; visible 0")
enemyMarker.visible, enemyMarker.alpha = true, 0
reported("transparent 1")
enemyMarker.alpha = 1
addon.Settings.Set("showPartyClassIcons", false)
reported("off (not sampled)")
assert(not enemyMarker.shown)
addon.Settings.Set("showPartyClassIcons", true)
addon.Settings.Set("autoPvPClassIcons", false)
reported("party (automatic PvP off)")
reported("not grouped 1")
addon.Settings.Set("autoPvPClassIcons", true)
units.enemy.raid = secret; reported("raid check restricted 1")
units.enemy.raid, units.enemy.party = nil, secret; reported("party check restricted 1")
units.enemy.party = false
local selfCheck = UnitIsUnit
UnitIsUnit = function() return secret end; reported("identity check restricted 1")
UnitIsUnit = selfCheck
units.enemy.class = secret; reported("class restricted 1")
units.enemy.class = nil; reported("class unavailable 1")
units.enemy.class = "MAGE"
local coords = CLASS_ICON_TCOORDS
CLASS_ICON_TCOORDS = nil; reported("texture coordinates missing 1")
CLASS_ICON_TCOORDS = {}; reported("class texture unavailable 1")
CLASS_ICON_TCOORDS = coords
local getPlates = C_NamePlate.GetNamePlates
C_NamePlate.GetNamePlates = function() error("nameplate probe failed") end
reported("failed during nameplates:")
C_NamePlate.GetNamePlates = function() error(secret) end
reported("restricted/non-text error")
C_NamePlate.GetNamePlates = getPlates
GetCVar = function() return secret end; reported("enemy nameplates unknown")
C_NamePlate = nil; reported("nameplate API unavailable")
print("PASS: class-icon diagnostic reports mode, live visibility, exact skip reasons, missing textures/APIs and restricted/error data")

-- Blizzard iterates this collection with pairs; it is not guaranteed dense.
plates = {plate("party"), plate("raid"), plate("party"), [8] = enemyPlate}
C_NamePlate = {GetNamePlates = function() return plates end}
local sparseReport = reported("plates 4; drawn 1")
assert(sparseReport:find("group member 3", 1, true) and enemyMarker.shown)
plates = {enemy = enemyPlate, teammate = p}
reported("plates 2; drawn 1")
assert(enemyMarker.shown)
print("PASS: sparse and keyed native nameplate collections do not skip enemy class icons")

-- The native display APIs can carry secret class data without Lua indexing it.
plates = {enemyPlate}
units.enemy.class = secret
local secretAtlas = {}
local atlasCalls, formatCalls = 0, 0
GetClassAtlas = function(class)
    assert(class == secret, "pass the original opaque value to Blizzard's helper")
    formatCalls = formatCalls + 1
    return secretAtlas
end
function enemyMarker.icon:SetAtlas(atlas, useSize, filter, reset)
    assert(atlas == secretAtlas and useSize == false and filter == nil and reset == true)
    atlasCalls = atlasCalls + 1
    self.atlas = atlas
end
reported("plates 1; drawn 1")
assert(enemyMarker.shown and atlasCalls == 1 and formatCalls == 1,
    "restricted enemy classes must use the native display path")
reported("native class icons 1")
assert(enemyMarker.width == 32 and enemyMarker.border.color[2] == yellow[2])

GetClassAtlas = function() error(secret) end
reported("native class display failed 1")
assert(not enemyMarker.shown, "failed native display must hide a reused icon")
GetClassAtlas = function() return secretAtlas end
enemyMarker.icon.SetAtlas = nil
reported("native class display failed 1")
assert(not enemyMarker.shown)
GetClassAtlas = nil
reported("class restricted 1")

units.enemy.class = "WARRIOR"
reported("drawn 1")
assert(enemyMarker.icon.texture == "Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES"
    and enemyMarker.icon.coords[1] == 0, "public classes restore sprite texture and crop after native atlas use")
units.enemy.class = secret
enemyPlate.UnitFrame.unit = "pet"
GetClassAtlas = function() error("NPC must never reach class rendering") end
reported("not player 1")
assert(not enemyMarker.shown)
enemyPlate.UnitFrame.unit = "enemy"
units.enemy.class, GetClassAtlas = "MAGE", nil
print("PASS: restricted enemy class display via native atlas, opaque handoff, missing/failing APIs, reuse and NPC exclusion")

-- Data can become available after NAME_PLATE_UNIT_ADDED, without a new event.
units.enemy.class=nil;event("NAME_PLATE_UNIT_ADDED","enemy")
assert(not enemyMarker.shown and driver.scripts.OnUpdate)
units.enemy.class="MAGE"
driver.scripts.OnUpdate(driver,.1);assert(not enemyMarker.shown)
driver.scripts.OnUpdate(driver,.1)
assert(enemyMarker.shown and not driver.scripts.OnUpdate,'late class data must render untargeted, then stop retrying')
units.enemy.player=nil;event("NAME_PLATE_UNIT_ADDED","enemy")
assert(driver.scripts.OnUpdate and not enemyMarker.shown)
units.enemy.player=true;driver.scripts.OnUpdate(driver,.2)
assert(enemyMarker.shown and not driver.scripts.OnUpdate,'late player eligibility must recover without targeting')
units.enemy.class=nil;addon.PartyMarkers.Refresh();assert(driver.scripts.OnUpdate)
plates={};driver.scripts.OnUpdate(driver,.2);assert(not driver.scripts.OnUpdate and not enemyMarker.shown)
plates={enemyPlate};addon.PartyMarkers.Refresh();assert(driver.scripts.OnUpdate)
addon.Settings.Set('showPartyClassIcons',false);driver.scripts.OnUpdate(driver,.2)
assert(not driver.scripts.OnUpdate,'disabled icons must stop retrying')
print('PASS: late untargeted class/player data retries on existing driver; retries stop on resolution, plate removal and disable')
