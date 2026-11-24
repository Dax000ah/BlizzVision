local addon = {}
local secret = {}
issecretvalue = function(v) return v == secret end
RACIAL = "Racial"
local now, inCombat = 100, false
GetTime = function() return now end
InCombatLockdown = function() return inCombat end
local class, race = "MAGE", "Gnome"
UnitClass = function() return "Class", class end
UnitRace = function() return "Race", race end
UnitLevel = function() return 24 end
local book = {
    {spellID = 1, name = "Arcane Intellect", isPassive = false},
    {spellID = 2, name = "Arcane Intellect", isPassive = false},
    {spellID = 3, name = "Eureka!", isPassive = false, subName = "Racial"},
    {spellID = 4, name = "Fireball", isPassive = false},
    {spellID = 5, name = "Expansive Mind", isPassive = true, subName = "Racial"},
}
local auras = {{name = "Arcane Intellect", duration = 600, expirationTime = 400},
    {name = "Eureka!", duration = 8, expirationTime = 106}}
local failAuras = false
local spellNames = {[1459] = "Arcane Intellect", [13163] = "Aspect of the Monkey", [1259799] = "Elune's Light"}
local usable = true
local cooldownObject = {}
C_Spell = {
    GetSpellInfo = function(id) return {name = spellNames[id], iconID = id} end,
    IsSpellUsable = function() return usable end,
    GetSpellCooldownDuration = function() return cooldownObject end,
}
C_SpellBook = {
    GetNumSpellBookSkillLines = function() return 1 end,
    GetSpellBookSkillLineInfo = function() return {itemIndexOffset = 0, numSpellBookItems = #book} end,
    GetSpellBookItemInfo = function(i) return book[i] end,
}
C_UnitAuras = {GetBuffDataByIndex = function(_, i) if failAuras then error("restricted") end; return auras[i] end}
local xp = 500
GetXPExhaustion = function() return xp end
GetInventoryItemLink = function(_, slot) return slot == 16 and "weapon" or "shield" end
GetInventoryItemID = function(_, slot) return slot end
GetInventoryItemTexture = function(_, slot) return slot end
C_Item = {GetItemInfoInstant = function(id) return id, "", "", "", 123, id == 16 and 2 or 4 end}
local enchanted = true
GetWeaponEnchantInfo = function() return enchanted, 60000, 0, 11, false, 0, 0, 0 end
assert(loadfile("GroupCompass/Efficiency.lua"))("GroupCompass", addon)
local model = addon.Efficiency
local entries = model.Discover()
assert(#entries == 2 and entries[1].id == 2 and entries[2].group == "racials", "deduplicate rank; include active racial; exclude attack and passive")
C_Spell.IsSelfBuff=function(id)return id==6 end
book[#book+1]={spellID=6,name='New Forever self buff',isPassive=false}
assert(#model.Discover()==2, 'arbitrary self-buffs must not expand the focused upkeep list')
book[#book]=nil
class, race = "HUNTER", "NightElf"
book = {{spellID=10,name="Aspect of the Monkey",isPassive=false}, {spellID=11,name="Elune's Light",isPassive=false}, {spellID=4,name="Fireball",isPassive=false}}
entries = model.Discover()
assert(#entries == 2 and entries[1].group == "spells" and entries[2].group == "racials", "race/class detection refreshes without mage leftovers")
spellNames[13165]='Aspect of the Hawk'
book[#book+1]={spellID=13165,name='Aspect of the Hawk',isPassive=false}
book[#book+1]={spellID=6,name='Feign Death',isPassive=false}
local slots=model.Slots()
assert(#slots==2 and slots[1].members and #slots[1].members==2,'all aspects share one indicator; Feign Death excluded even when self-buff')
book[#book]=nil;book[#book]=nil
book[#book+1]={spellID=1784,name='Stealth',isPassive=false}
book[#book+1]={spellID=20580,name='Shadowmeld',isPassive=false,subName='Racial'}
assert(#model.Slots()==2,'neither regular stealth nor racial stealth belongs in efficiency')
book[#book]=nil;book[#book]=nil

local hunterBook = book
class = "PALADIN"
spellNames[20154] = "Seal of Righteousness"; spellNames[20165] = "Seal of Light"
book = {{spellID=20154,name="Seal of Righteousness",isPassive=false},
    {spellID=20165,name="Seal of Light",isPassive=false},
    {spellID=465,name="Devotion Aura",isPassive=false},
    {spellID=19740,name="Blessing of Might",isPassive=false}}
spellNames[465]="Devotion Aura";spellNames[19740]="Blessing of Might"
local paladinSlots=model.Slots()
assert(#paladinSlots==1 and paladinSlots[1].name=="Seal" and #paladinSlots[1].members==2,
    "paladin class indicator is one seal, without unrelated aura/blessing trackers")
class, book = "HUNTER", hunterBook

local weapons = model.Weapons()
assert(#weapons == 1 and weapons[1].slot == 16 and weapons[1].state == "active" and weapons[1].remaining == 60, "shield excluded; weapon milliseconds converted")
enchanted = false
assert(model.Weapons()[1].state == "missing")
local buffs, unknown = model.Auras()
assert(not unknown and model.BuffState("Eureka!", buffs, unknown) == "active")
assert(model.BuffState("Missing", buffs, unknown) == "missing")
assert(model.BuffState("Missing", buffs, true) == "unknown")
GetNumShapeshiftForms=function()return 2 end
GetShapeshiftFormInfo=function(i)return 1,i==1 and true or secret,true,i end
local forms=model.Forms();assert(forms[1]==true and forms[2]=='unknown')
GetNumShapeshiftForms=nil;GetShapeshiftFormInfo=nil
failAuras = true
buffs, unknown = model.Auras()
assert(unknown, "failed aura query must not report confirmed absence")
assert(model.Issues.count>0 and model.Issues.last:find('player buff scan',1,true))
failAuras = false
local rest = model.Reminders[3]
assert(model.ReminderState(rest, {}, false) == "active")
xp = secret; assert(model.ReminderState(rest, {}, false) == "unknown")
xp = 0; assert(model.ReminderState(rest, {}, false) == "missing")
local xpAPI=GetXPExhaustion
GetXPExhaustion=function()error('unavailable')end
assert(model.ReminderState(rest, {}, false)=='unknown')
GetXPExhaustion=xpAPI
local bag = model.Reminders[2]
assert(model.ReminderState(bag, {['Well-Rested']={applications=1}},false)=="partial")
assert(model.ReminderState(bag, {['Well-Rested']={applications=3}},false)=="active")
assert(model.ReminderState(bag, {['Well-Rested']={applications=secret}},false)=="unknown")
for _,group in ipairs(model.Groups)do assert(group[1]~='camp')end
assert(#model.Reminders==3,'only food, sleeping bag and rested-XP reminders remain')
for _,reminder in ipairs(model.Reminders)do assert(reminder.name~='Camp Tent' and reminder.group~='camp')end
local oldAuras=auras
auras={{name='Well Fed',expirationTime=500},{name='Camping',expirationTime=600}}
spellNames[19705]='Well Fed'
C_TooltipInfo={GetUnitBuff=function(_,index)return {lines={{leftText=index==1 and 'Experience gained from kills increased by 5%.' or 'Incense Candle'}}}end}
buffs,unknown=model.Auras()
assert(model.ReminderState(model.Reminders[1],buffs,unknown)=='active')
C_TooltipInfo=nil
buffs,unknown=model.Auras()
assert(model.ReminderState(model.Reminders[1],buffs,unknown)=='unknown','ordinary Well Fed without readable XP evidence is not assumed XP food')
auras=oldAuras
-- Real UI module: secure actions, native art/cooldown handoffs, combat deferral,
-- independent buff/cooldown presentation, settings and persistence.
local frames = {}
local function region()
    local t = {}
    function t:SetText(v) self.text=v end
    function t:SetTextColor(...) self.color={...} end
    function t:SetVertexColor(...) self.color={...} end
    function t:SetDesaturated(v) self.desaturated=v end
    function t:SetTexture(v) self.texture=v end
    function t:SetColorTexture(...)self.color={...}end
    for _,k in ipairs({'SetPoint','ClearAllPoints','SetWidth','SetHeight','SetAllPoints','SetSize'}) do t[k]=function()end end
    function t:Show()self.shown=true end;function t:Hide()self.shown=false end
    return t
end
CreateFrame = function(kind, name, parent, template)
    local f={scripts={},attrs={},events={},template=template,shown=true,parent=parent}
    if name then _G[name]=f end
    frames[#frames+1]=f
    local protected = name and (name=='GroupCompassEfficiencyAlerts' or name:find('GroupCompassEfficiencyButton',1,true))
    local function safe()assert(not protected or not inCombat,'protected mutation in combat')end
    function f:SetAttribute(k,v)safe();self.attrs[k]=v end
    function f:SetPoint(...)safe();self.point={...}end
    function f:ClearAllPoints()safe()end
    function f:SetSize(w,h)safe();self.width,self.height=w,h end
    function f:SetScale(v)safe();self.scale=v end
    function f:Show()safe();self.shown=true end;function f:Hide()safe();self.shown=false end
    function f:SetShown(v)if v then self:Show()else self:Hide()end end
    function f:SetChecked(v)self.checked=v end
    function f:GetChecked()return self.checked end
    function f:SetScript(k,v)self.scripts[k]=v end
    function f:RegisterEvent(k)self.events[k]=true end
    function f:UnregisterAllEvents()self.events={}end
    function f:CreateFontString()return region()end
    function f:CreateTexture()return region()end
    function f:SetCooldownFromDurationObject(v)self.duration=v end
    function f:SetCooldown(start,duration)self.start,self.length=start,duration end
    function f:Clear()self.duration=nil end
    function f:SetMinMaxValues(l,h)self.min,self.max=l,h end
    function f:SetValue(v)self.value=v;if self.scripts.OnValueChanged then self.scripts.OnValueChanged(self,v)end end
    function f:SetText(v)self.text=v end
    function f:GetCenter()return 20,40 end
    for _,k in ipairs({'SetFrameStrata','SetClampedToScreen','SetBackdrop','SetBackdropColor','SetBackdropBorderColor','SetMovable','RegisterForDrag','RegisterForClicks','SetAllPoints','SetSwipeColor','SetDrawEdge','SetValueStep','SetObeyStepOnDrag','SetOrientation','SetThumbTexture','SetNormalTexture','SetPushedTexture','SetHighlightTexture','SetCheckedTexture','StartMoving','StopMovingOrSizing'})do f[k]=function()end end
    if template and template:find('SmallActionButtonTemplate',1,true)then
        f.icon=region();f.cooldown=CreateFrame('Cooldown',nil,f,'CooldownFrameTemplate')
    end
    return f
end
SmallActionButtonMixin = {}
UIParent = {GetCenter=function()return 0,0 end}
SlashCmdList={}
class,race='MAGE','Gnome'
book={{spellID=2,name='Arcane Intellect',isPassive=false},{spellID=3,name='Eureka!',isPassive=false,subName='Racial'}}
GameTooltip = {IsOwned=function()return false end}
assert(loadfile('GroupCompass/EfficiencyUI.lua'))('GroupCompass',addon)
local ui=addon.EfficiencyUI
ui.Initialize()
local bar=GroupCompassEfficiencyAlerts
assert(bar.shown and bar.width==520)
local spellButton
for _,f in ipairs(frames)do if f.entry and f.entry.name=='Eureka!'then spellButton=f end end
assert(spellButton and spellButton.attrs.type=='spell' and spellButton.attrs.spell==3 and spellButton.attrs.unit=='player')
assert(spellButton.template=='SmallActionButtonTemplate,SecureActionButtonTemplate')
assert(spellButton.checked and spellButton.remaining.text=='6s' and spellButton.cooldown.duration==cooldownObject, 'buff and cooldown coexist independently without permanent CD/OFF labels')
assert(bar.height<=120, 'all fixture groups must fit compact action-style rows, not separate dashboard sections')
local weaponButton
for _,f in ipairs(frames)do if f.entry and f.entry.slot==16 then weaponButton=f end end
assert(weaponButton.icon.desaturated and weaponButton.icon.color[1]==.4)
assert(weaponButton.remaining.text=='' and weaponButton.notice.text=='!','missing enhancements use a compact badge and hover details')
enchanted=true;ui.Refresh();assert(weaponButton.remaining.text=='1m' and weaponButton.checked and not weaponButton.icon.desaturated)
enchanted=false
local savedBuffs=auras
auras={};ui.Refresh()
assert(spellButton.icon.desaturated and spellButton.icon.color[1]==.4,'inactive racial must be dark gray, even if castable')
local bagButton
for _,f in ipairs(frames)do if f.entry and f.entry.name=='Sleeping bag' then bagButton=f end end
C_Item.GetItemIconByID=function(id)assert(id==211527);return 424242 end
ui.Refresh();assert(bagButton.icon.texture==424242 and bagButton.icon.desaturated,'bag uses the native item icon, gray without XP buff')
auras={{name='Well-Rested',applications=1,duration=7200,expirationTime=7300}};ui.Refresh()
assert(not bagButton.icon.desaturated and bagButton.remaining.text=='2h','earned XP buff lights up with its real time')
auras=savedBuffs
usable=secret
C_CurveUtil={EvaluateColorValueFromBoolean=function(v,a,b)assert(v==secret and a==1 and b==.4);return secret end}
ui.Refresh();assert(spellButton.icon.color[1]==1 and not spellButton.icon.desaturated,'active state drives lighting, independent of secret usability')
inCombat=true
ui.Set('racials',false);ui.Set('width',800)
assert(bar.width==520 and spellButton.entry,'layout/group changes defer until combat ends')
ui.Refresh()
inCombat=false
local driver=frames[1]
driver.scripts.OnEvent(driver,'PLAYER_REGEN_ENABLED')
assert(bar.width==800)
for _,f in ipairs(frames)do assert(not (f.entry and f.entry.group=='racials'))end
ui.Set('enabled',false);assert(not bar.shown)
ui.Set('iconSize',100);assert(ui.Get().iconSize==48)
ui.Set('width',0);assert(ui.Get().width==280)
ui.Set('spells',false);local saved=GroupCompassEfficiencyDB
ui.Initialize();assert(GroupCompassEfficiencyDB.spells==false and GroupCompassEfficiencyDB.iconSize==48 and saved~=GroupCompassEfficiencyDB)
ui.Set('enabled',true)
local page=CreateFrame('Frame')
ui.BuildPage(page)
assert(page.scripts.OnShow)
local closed=0
addon.Options={Close=function()closed=closed+1 end}
ui.ToggleMove();assert(closed==1, 'moving must close settings so the bar is reachable')
local finish
for _,f in ipairs(frames)do if f.text=='Done' and f.parent==bar then finish=f end end
assert(finish and finish.shown, 'finish control must be on the bar, independent of hidden settings')
finish.scripts.OnClick();assert(not finish.shown)
inCombat=true;ui.ToggleMove();assert(closed==1,'combat cannot start moving a secure bar');inCombat=false
local report=ui.Report()
assert(report.nativeArt and #report.learned==2 and GroupCompassEfficiencyDB.report==report)
ui.Initialize();assert(GroupCompassEfficiencyDB.report==report,'saved diagnostic survives reload initialization')
-- A combined aspect slot changes appearance in combat without changing its action.
class,race="HUNTER","NightElf"
book={{spellID=13163,name="Aspect of the Monkey",isPassive=false},
    {spellID=13165,name="Aspect of the Hawk",isPassive=false}}
ui.Set('spells',true);ui.Set('enabled',true)
local aspect
for _,f in ipairs(frames)do if f.entry and f.entry.members then aspect=f end end
assert(aspect and not aspect.attrs.type,'family indicator must not bind a changing secure action')
auras={{name="Aspect of the Monkey"}}
inCombat=true;ui.Refresh()
assert(aspect.displayEntry.id==13163 and aspect.checked)
auras={{name="Aspect of the Hawk"}};ui.Refresh()
assert(aspect.displayEntry.id==13165 and aspect.checked and not aspect.attrs.type)
inCombat=false
ui.Set('enabled',false)
class,race="MAGE","Gnome"
-- Actual legacy adapter and classic secure-button fallback, not a modern shim.
C_Spell,C_SpellBook,C_UnitAuras,SmallActionButtonMixin=nil,nil,nil,nil
spellNames[2],spellNames[3]='Arcane Intellect','Eureka!'
GetSpellInfo=function(id)return spellNames[id],nil,id end
GetNumSpellTabs=function()return 1 end
GetSpellTabInfo=function()return 'General',nil,0,2 end
GetSpellBookItemInfo=function(slot)return 'SPELL',slot==1 and 2 or 3 end
IsPassiveSpell=function()return false end
GetSpellSubtext=function(id)return id==3 and 'Racial' or '' end
UnitBuff=function(_,index)if index==1 then return 'Eureka!',3,0,nil,8,106 end end
GetSpellCooldown=function()return 90,120,1 end
IsUsableSpell=function()return true end
assert(#model.Discover()==2)
buffs,unknown=model.Auras();assert(not unknown and buffs['Eureka!'].expirationTime==106)
local legacy={Efficiency=model}
GroupCompassEfficiencyDB={enabled=true}
assert(loadfile('GroupCompass/EfficiencyUI.lua'))('GroupCompass',legacy)
legacy.EfficiencyUI.Initialize()
local legacySpell=GroupCompassEfficiencyButton1
assert(legacySpell.template=='SecureActionButtonTemplate' and legacySpell.cooldown.length==120)
io.write('PASS: efficiency race/class discovery, ranks, aura errors/secrets, weapon slots, rest/stacks, no camp, focused upkeep, native art, secure click attributes, independent timers, combat deferral and saved preferences\n')
