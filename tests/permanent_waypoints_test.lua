-- Static data and real page controls; no client/third-party database required.
local addon, frames, refreshes = {}, {}, 0
GroupCompassWaypointsDB={points={{name="Preserved legacy point"}}}
assert(loadfile("GroupCompass/PermanentWaypoints.lua"))("GroupCompass",addon)
local p=addon.PermanentWaypoints
assert(#p.All()==107 and #p.Selected()==0)
local ids, trainers, cities = {}, 0, {}
for _,point in ipairs(p.All())do
    assert(not ids[point.key]);ids[point.key]=true
    assert(point.mapID==1453 or point.mapID==1455)
    assert(point.x>=0 and point.x<=1 and point.y>=0 and point.y<=1)
    assert(point.name~="" and point.detail~="" and point.npcID>0)
    if point.category~="City destinations" then trainers=trainers+1 end
    cities[point.city]=true
end
assert(trainers==105 and cities['Stormwind City'] and cities.Ironforge)
assert(p.Find('if-258098').name:find('Shaman',1,true),'Forever trainer additions must be included')
assert(p.Find('sw-273077') and p.Find('sw-5520') and p.Find('if-6382'),'include vendor-based cooking/demon trainers')
assert(math.abs(p.Find('sw-city').x-.7129)<1e-9 and math.abs(p.Find('sw-5511').x-.6366)<1e-9,'use Forever Stormwind coordinates, not Era')
assert(not p.Set('invalid',true) and not p.Set('sw-city','true') and not p.SetAll('true'))
addon.RouteMenu={Refresh=function()refreshes=refreshes+1 end}
assert(p.Set('sw-city',true) and #p.Selected()==1 and refreshes==1)
assert(p.Set('if-city',true) and #p.Selected()==2)
local nextAddon={}
assert(loadfile("GroupCompass/PermanentWaypoints.lua"))("GroupCompass",nextAddon)
assert(#nextAddon.PermanentWaypoints.Selected()==2,'existing per-character saved selection survives reload')
assert(GroupCompassWaypointsDB.points[1].name=='Preserved legacy point')
p.SetAll(true);assert(#p.Selected()==107)
p.SetAll(false);assert(#p.Selected()==0)
local function object(parent,kind)
    local f={parent=parent,kind=kind,scripts={},shown=true}
    frames[#frames+1]=f
    for _,key in ipairs({'SetPoint','SetSize','SetJustifyH'})do f[key]=function()end end
    function f:SetWidth(v)self.width=v end
    function f:SetWordWrap(v)self.wrap=v end
    function f:SetHeight(v)self.height=v end
    function f:GetHeight()return self.height end
    function f:SetText(v)self.text=v end
    function f:SetScript(k,v)self.scripts[k]=v end
    function f:SetChecked(v)self.checked=v end
    function f:GetChecked()return self.checked end
    function f:CreateFontString()return object(self,'text')end
    return f
end
CreateFrame=function(kind,_,parent)return object(parent,kind)end
local page=object(nil,'page');p.BuildPage(page)
local routed
addon.Routing={SelectSource=function(kind,key) routed={kind,key};return true,'Requested' end}
local checks,all,none={},nil,nil
for _,f in ipairs(frames)do
    if f.kind=='CheckButton' then checks[#checks+1]=f end
    if f.text=='Select all' then all=f end
    if f.text=='None' then none=f end
end
assert(#checks==107 and all and none)
local readableName
for _,f in ipairs(frames)do
    if f.text=="Stormwind City - 71.3, 72.2" and f.width==450 and not f.wrap and f.height==18 then readableName=true end
end
assert(readableName,'permanent names and coordinates share one left-aligned line')
local navigate
for _,f in ipairs(frames)do if f.text=='Navigate' then navigate=f;break end end
assert(navigate);navigate.scripts.OnClick()
assert(routed[1]=='permanent' and routed[2]==p.All()[1].key and #p.Selected()==0,'unchecked entries navigate without changing quick-menu selection')
all.scripts.OnClick();for _,f in ipairs(checks)do assert(f.checked)end
none.scripts.OnClick();for _,f in ipairs(checks)do assert(not f.checked)end
checks[1].checked=true;checks[1].scripts.OnClick(checks[1]);assert(#p.Selected()==1)
local allocations=#frames;p.BuildPage(page);assert(#frames==allocations,'reuse the page, no duplicate handlers/checkboxes')
io.write('PASS:107 permanent locations, Forever catalog bounds/IDs, all/none/individual controls, per-character reload and unrelated point preservation\n')
