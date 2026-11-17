local addon, frames, plates = {}, {}, {}
assert(loadfile("GroupCompass/Settings.lua"))("GroupCompass", addon)
addon.Settings.Initialize()
addon.MarkerStyle={Path="test/"}
addon.Tracking={Color=function()return {1,.5,.2}end}
local units={party={player=true,party=true,class="WARRIOR"},friend={player=true,class="MAGE"},
    enemy={player=true,class="MAGE"},pet={party=true,class="WARRIOR"},
    self={player=true,party=true,self=true,class="WARRIOR"},raid={player=true,raid=4,class="MAGE"}}
UnitIsPlayer=function(u)return units[u] and units[u].player end
UnitIsUnit=function(u)return units[u] and units[u].self end
UnitInParty=function(u)return units[u] and units[u].party end
UnitInRaid=function(u)return units[u] and units[u].raid end
UnitClass=function(u)return "class",units[u].class end
CLASS_ICON_TCOORDS={WARRIOR={0,.25,0,.25},MAGE={.25,.5,0,.25}}
C_NamePlate={GetNamePlates=function()return plates end}
local function region()
    local r={}
    for _,k in ipairs({"SetSize","SetPoint","SetAllPoints","AddMaskTexture"})do r[k]=function()end end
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
    function f:SetSize()end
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
