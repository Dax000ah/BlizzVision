local addon = {}
assert(loadfile("GroupCompass/Settings.lua"))("GroupCompass", addon)
addon.Settings.Initialize()
local updates, applied = 0, {}
local compassUpdates = 0
addon.Compass = {RefreshAppearance=function() compassUpdates=compassUpdates+1 end}
local waypointsOpened = 0
local routesOpened = 0
local threatOpened = 0
addon.ThreatAwareness = {BuildPage = function(page) page:SetScript("OnShow", function() threatOpened = threatOpened + 1 end) end}
addon.EfficiencyUI = {BuildPage = function(page) page.efficiency = true end}
addon.RouteMenu = {Toggle = function(anchor) assert(anchor == GroupCompassMinimapButton); routesOpened = routesOpened + 1 end}
addon.WaypointUI = {BuildPage = function(page) page:SetScript("OnShow", function() waypointsOpened = waypointsOpened + 1 end) end}
local preview
addon.PartyMarkers = {Refresh=function()end, RefreshTarget=function()end, DecorateTarget=function(frame) preview=frame end, ApplyTargetStyle=function(frame) local db=addon.Settings.Get(); frame.symbol,frame.color,frame.size=db.targetSymbol,db.targetColor,db.targetSize end}
local opened,openError={}
addon.Waypoints={OpenSettings=function() opened[#opened+1]="tomtom";return not openError,openError end}
addon.Routing={OpenSettings=function(section)opened[#opened+1]=section;return not openError,openError end}
SlashCmdList={}
addon.Maps = {Refresh = function() updates = updates + 1 end}
addon.MarkerStyle = {Path = "test/", Decorate = function() end, Apply = function(frame, _, kind)
    applied[kind] = addon.Settings.Get()[kind == "world" and "worldSize" or "minimapSize"]
end}
local frames, sliders = {}, {}
local function region()
    return {SetPoint = function() end, SetAllPoints = function() end, SetColorTexture = function() end,
        SetTextColor = function() end, SetTexture = function() end, SetVertexColor = function() end, SetSize = function() end,
        SetHeight = function() end, SetWidth = function() end, SetWordWrap=function()end, SetJustifyH=function()end,
        ClearAllPoints=function()end,
        SetText = function(self, value) self.text = value end}
end
CreateFrame = function(kind, name, parent)
    local f = {kind = kind, name = name, parent = parent, shown = true, scripts = {}}
    frames[#frames + 1] = f
    if name then _G[name] = f end
    f.SetSize = function(self, w, h) self.width, self.height = w, h end
    f.SetHeight=function(self,h)self.height=h end
    f.GetHeight=function(self)return self.height end
    f.SetScale=function(self,v)self.scale=v end
    f.GetText=function(self)return self.text end
    f.ClearFocus=function(self)self.focus=false end
    f.SetFocus=function(self)self.focus=true end
    f.SetPoint = function(self, ...) self.point = {...} end
    f.ClearAllPoints = function() end; f.CreateTexture = region; f.CreateFontString = region
    f.SetAllPoints = function() end
    f.SetEnabled = function(self, enabled) self.enabled = enabled end
    f.SetMinMaxValues = function(self, low, high)
        self.minimum,self.maximum=low,high
        if self.value and (self.value<low or self.value>high) then
            self:SetValue(math.max(low,math.min(high,self.value)))
        end
    end
    f.SetChecked=function(self,value) self.checked=value end
    f.GetChecked=function(self) return self.checked end
    f.SetText = function(self, value) self.text = value end
    f.SetScript = function(self, key, value) self.scripts[key] = value end
    f.HookScript = f.SetScript
    f.Show = function(self) self.shown = true; if self.scripts.OnShow then self.scripts.OnShow(self) end end
    f.Hide = function(self) self.shown = false; if self.scripts.OnHide then self.scripts.OnHide(self) end end
    f.IsShown = function(self) return self.shown end
    f.SetShown = function(self, value) if value then self:Show() else self:Hide() end end
    for _, method in ipairs({"SetFrameStrata", "EnableMouse", "SetClampedToScreen", "SetBackdrop",
        "SetBackdropColor", "SetBackdropBorderColor", "SetFrameLevel", "RegisterForClicks", "RegisterForDrag",
        "SetOrientation", "SetValueStep", "SetObeyStepOnDrag", "SetThumbTexture", "SetScrollChild",
        "SetAutoFocus", "SetMaxLetters", "RegisterEvent", "UnregisterAllEvents", "SetMovable"}) do
        f[method] = function() end
    end
    f.GetThumbTexture = region
    f.SetValue = function(self, value) self.value = value; self.scripts.OnValueChanged(self, value) end
    if kind == "Slider" then sliders[#sliders + 1] = f end
    return f
end
UIParent, UISpecialFrames = {}, {}
Minimap = {GetWidth = function() return 200 end, GetHeight = function() return 200 end,
    GetFrameLevel = function() return 5 end, GetCenter = function() return 500, 500 end,
    GetEffectiveScale = function() return 1 end}
GetCursorPosition = function() return 600, 500 end
local time = 10
GetTime = function() return time end
GameTooltip = {IsOwned=function(self,owner)return self.owner==owner end,
    SetOwner=function(self,owner)self.owner=owner end,SetText=function(self,value)self.title=value end,
    AddLine=function(self,value,_,_,_,wrap)self.help=value;self.wrap=wrap end,
    Show=function()end,Hide=function(self)self.owner=nil end}
assert(loadfile("GroupCompass/Options.lua"))("GroupCompass", addon)
addon.Options.Initialize(); addon.Options.Initialize()
assert(#frames == 1 and GroupCompassMinimapButton.width == 30, "one launcher and lazy shell")
GroupCompassMinimapButton.scripts.OnClick(GroupCompassMinimapButton, "RightButton")
assert(routesOpened == 1 and not GroupCompassOptions)
GroupCompassMinimapButton.scripts.OnClick(GroupCompassMinimapButton)
local host = GroupCompassOptions
local starts, stops = 0, 0
host.StartMoving=function()starts=starts+1 end;host.StopMovingOrSizing=function()stops=stops+1 end
GroupCompassOptionsDragHandle.scripts.OnDragStart()
GroupCompassOptionsDragHandle.scripts.OnDragStop()
assert(starts==1 and stops==1, "settings title drag must move the shared window")
addon.Options.Close();assert(not host.shown);addon.Options.Open()
local function visible(frame)
    while frame do if frame.shown == false then return false end; frame=frame.parent end
    return true
end
local function find(title)
    for _, frame in ipairs(frames) do
        if frame.text == title and frame.scripts.OnClick and visible(frame) then return frame end
    end
    error("visible button missing: "..title)
end
local function click(title) local f=find(title);f.scripts.OnClick(f);return f end
assert(host.shown and host.width==780 and host.height==700 and #UISpecialFrames==1)
assert(#sliders==6 and sliders[1].parent.shown and not sliders[4].parent.shown)
for _, title in ipairs({"Compass","Markers","Waypoints & help","Threat awareness","Efficiency Alerts","Other addons"}) do
    assert(find(title).parent==host, "all peer categories stay visible")
end
click("Efficiency Alerts");assert(host.shown and not sliders[1].parent.shown)
click("Compass")
local mapBefore=updates
sliders[1]:SetValue(1000);sliders[3]:SetValue(20)
assert(GroupCompassDB.compassWidth==1000 and GroupCompassDB.textSize==20 and updates==mapBefore)
assert(GroupCompassDB.compassHeight==76 and sliders[2].minimum==76)
click("Markers")
assert(not sliders[1].parent.shown and sliders[4].parent.shown and preview.symbol=="diamond")
click("Head & shoulders  v");click("Star");assert(GroupCompassDB.icon=="star")
sliders[4]:SetValue(32);sliders[5]:SetValue(38)
assert(applied.minimap==32 and applied.world==38)
click("None  v");click("Glow");click("Class colors  v");click("Pink")
assert(GroupCompassDB.effect=="glow" and GroupCompassDB.colorMode=="pink")
click("Diamond  v");click("Shield");click("Cyan  v");click("Purple");sliders[6]:SetValue(28)
assert(sliders[6].parent==sliders[4].parent and host.shown, "target customization stays inline")
assert(preview.symbol=="shield" and preview.color=="purple" and preview.size==28)
local partyRefreshes,targetRefreshes=0,0
addon.PartyMarkers.Refresh=function()partyRefreshes=partyRefreshes+1 end
addon.PartyMarkers.RefreshTarget=function()targetRefreshes=targetRefreshes+1 end
local toggles={}
for _, f in ipairs(frames) do if f.kind=="CheckButton" and f.parent==sliders[4].parent then toggles[#toggles+1]=f end end
assert(#toggles==3)
for _, f in ipairs(toggles) do f:SetChecked(false);f.scripts.OnClick(f) end
assert(not GroupCompassDB.showPartyClassIcons and not GroupCompassDB.autoPvPClassIcons and not GroupCompassDB.showTargetMarker)
assert(partyRefreshes==2 and targetRefreshes==1)
toggles[1].scripts.OnEnter(toggles[1]);assert(GameTooltip.wrap and GameTooltip.help:find("nameplates",1,true))
toggles[1].scripts.OnLeave(toggles[1])
click("Reset defaults")
assert(GroupCompassDB.showPartyClassIcons and GroupCompassDB.showTargetMarker and GroupCompassDB.icon=="person")
assert(preview.symbol=="diamond" and preview.size==15)
click("Compass")
local elsewhere
for _, f in ipairs(frames) do if f.kind=="CheckButton" and f.parent==sliders[1].parent then elsewhere=f end end
mapBefore=updates;elsewhere:SetChecked(false);elsewhere.scripts.OnClick(elsewhere)
assert(not GroupCompassDB.showElsewhere and updates==mapBefore)
addon.Settings.Initialize();addon.Options.Refresh();assert(not elsewhere.checked)
click("Waypoints & help");assert(host.shown and waypointsOpened>0 and find("Markers"))
click("Threat awareness");assert(host.shown and threatOpened>0 and find("Waypoints & help"))
click("Other addons")
for _, case in ipairs({{"Shortest Path settings",""},{"TomTom settings","tomtom"},{"Route report (diagnostics)","report"}}) do
    local b=click(case[1]);assert(opened[#opened]==case[2] and not host.shown)
    if case[2]=="report" then b.scripts.OnEnter(b);assert(GameTooltip.wrap and GameTooltip.help:find("does not change the route",1,true));b.scripts.OnLeave(b) end
    addon.Options.Open("other")
end
openError="Unavailable";click("Shortest Path settings");assert(host.shown);openError=nil
for _,frame in ipairs(frames) do assert(frame.text ~= "RestedXP settings", "left-click settings must have no RestedXP-specific shortcut") end
local mapOpens=0
ToggleWorldMap=function()mapOpens=mapOpens+1;WorldMapFrame={IsShown=function()return true end}end
click("Open world map");assert(mapOpens==1 and not host.shown)
addon.Options.Open("other");click("Open world map");assert(mapOpens==1)
addon.Options.Open("map");local allocation=#frames
click("Diamond  v");click("Compass")
assert(host.shown and not sliders[6].parent.shown)
addon.Options.Open("map");assert(#frames==allocation, "page controls and dropdowns are reused")
-- No modal Customize or separate waypoint/threat window is constructed.
for _, f in ipairs(frames) do assert(f.text~="Customize" and f.name~="GroupCompassWaypointWindow" and f.name~="GroupCompassThreatOptions") end
GroupCompassMinimapButton.scripts.OnDragStart(GroupCompassMinimapButton)
GroupCompassMinimapButton.scripts.OnClick(GroupCompassMinimapButton,"RightButton");assert(routesOpened==1)
GroupCompassMinimapButton.scripts.OnUpdate();GroupCompassMinimapButton.scripts.OnDragStop(GroupCompassMinimapButton)
assert(GroupCompassDB.minimapPos==0 and GroupCompassDB.buttonAngle==0)
GroupCompassMinimapButton:Hide();click("Show minimap icon")
assert(GroupCompassMinimapButton.shown and GroupCompassDB.minimapPos==315)
addon.Options.Open("waypoints");addon.Options.TogglePage("waypoints");assert(not host.shown)
addon.Options.TogglePage("waypoints");assert(host.shown)
click("Done");assert(not host.shown)
addon.Options.Open();assert(host.shown);addon.Options.Toggle();assert(not host.shown)
print("PASS: shared sidebar shell, inline target marker, live settings, all page handoffs, moved links, missing providers, launcher and teardown")

-- Compose the real provider pages with the shell, rather than only page doubles.
local shared={Settings=addon.Settings,MarkerStyle=addon.MarkerStyle,PartyMarkers=addon.PartyMarkers,
    Compass=addon.Compass,RouteMenu=addon.RouteMenu,Maps=addon.Maps,
    Waypoints={List=function()return {}end,UsesTomTom=function()return false end,
        ShowAddonWaypoints=function()return false end,
        MapShortcut=function()return "Alt + right-click"end,Status=function()return "TomTom missing"end,
        Find=function()end,OpenSettings=function()return false,"TomTom missing"end},
    Routing={Refresh=function()end,Status=function()return "No route"end,CanStop=function()return false end}}
local permanentRequest
shared.Routing.SelectSource=function(kind,key)permanentRequest={kind,key};return true,"Requested"end
assert(loadfile("GroupCompass/WaypointUI.lua"))("GroupCompass",shared)
assert(loadfile("GroupCompass/ThreatAwareness.lua"))("GroupCompass",shared)
local threatDriver=frames[#frames]
threatDriver.scripts.OnEvent(threatDriver,"ADDON_LOADED","GroupCompass")
assert(loadfile("GroupCompass/PermanentWaypoints.lua"))("GroupCompass",shared)
assert(loadfile("GroupCompass/Options.lua"))("GroupCompass",shared)
shared.Options.Initialize();shared.Options.Open("waypoints")
local sharedHost=GroupCompassOptions
assert(sharedHost.shown and find("Threat awareness").parent==sharedHost)
for _,f in ipairs(frames) do
    if f.text=="Add Waypoint" and visible(f) then assert(f.enabled==false) end
end
assert(sharedHost.shown and find("Waypoints & help").parent==sharedHost)
for _,f in ipairs(frames)do
    assert(not (f.parent==sharedHost and f.text=="Permanent waypoints"),'permanent rows belong in the waypoint page, not a second category')
end
click("Navigate")
assert(permanentRequest[1]=="permanent" and #shared.PermanentWaypoints.Selected()==0,'inline permanent navigation works without TomTom or checking the shortcut')
click("Select all");assert(#shared.PermanentWaypoints.Selected()==107)
click("None");assert(#shared.PermanentWaypoints.Selected()==0)
click("Threat awareness");assert(sharedHost.shown)
local allocations=#frames
SlashCmdList.GROUPCOMPASSTHREAT("");shared.Options.Open("waypoints")
shared.Options.Open("threat");assert(#frames==allocations, "real page builders and slash entry reuse the shared shell")
UIParent.GetWidth=function()return 720 end;UIParent.GetHeight=function()return 600 end
shared.Options.Open("map");assert(sharedHost.scale<1 and sharedHost.scale*700<=576)
sharedHost:Hide()
local without={}
for key,value in pairs(shared)do if key~="Options" and key~="ThreatAwareness" and key~="WaypointUI" then without[key]=value end end
assert(loadfile("GroupCompass/WaypointUI.lua"))("GroupCompass",without)
assert(loadfile("GroupCompass/Options.lua"))("GroupCompass",without)
without.Options.Initialize();without.Options.Open("waypoints")
for _,f in ipairs(frames)do if f.parent==GroupCompassOptions then assert(f.text~="Threat awareness") end end
assert(GroupCompassOptions.shown)
print("PASS: actual waypoint/threat page composition, missing TomTom, repeated slash entry, small-screen fit and optional-module removal")
