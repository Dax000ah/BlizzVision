local addon = {}
assert(loadfile("GroupCompass/Settings.lua"))("GroupCompass", addon)
local s = addon.Settings
GroupCompassDB = {icon = "bad", effect = "bad", colorMode = "bad", minimapSize = 0/0,
    worldSize = 1000, buttonAngle = -45, obsolete = true}
s.Initialize()
assert(s.Get().icon == "person" and s.Get().effect == "none" and s.Get().colorMode == "class")
assert(s.Get().minimapSize == 20 and s.Get().worldSize == 40 and s.Get().buttonAngle == 315)
assert(s.Get().obsolete == nil and GroupCompassDB == s.Get())
local changed
s.OnChanged = function(key) changed = key end
s.Set("icon", "body"); assert(changed == "icon" and GroupCompassDB.icon == "body")
s.Set("minimapSize", 11); assert(s.Get().minimapSize == 12)
s.Set("worldSize", 23.7); assert(s.Get().worldSize == 24)
s.Set("worldSize", math.huge); assert(s.Get().worldSize == 24)
s.Set("bad", 5); assert(s.Get().bad == nil)
s.Set("effect", "flash"); s.Set("colorMode", "pink")
local reloaded = {}
assert(loadfile("GroupCompass/Settings.lua"))("GroupCompass", reloaded)
reloaded.Settings.Initialize()
assert(reloaded.Settings.Get().icon == "body" and reloaded.Settings.Get().effect == "flash")
assert(reloaded.Settings.Get().colorMode == "pink")
reloaded.Settings.Reset()
assert(GroupCompassDB.icon == "person" and GroupCompassDB.minimapSize == 20 and GroupCompassDB.worldSize == 24)
assert(GroupCompassDB.effect == "none" and GroupCompassDB.colorMode == "class")
print("PASS: settings defaults, validation, bounds, callbacks, saved reload and reset")

s.Initialize()
assert(s.Get().compassWidth==620 and s.Get().compassHeight==46 and s.Get().textSize==10)
for _,key in ipairs({'compassWidth','compassHeight','textSize'}) do
    local range=s.Ranges[key]
    s.Set(key,-100); assert(s.Get()[key]>=range[1])
    s.Set(key,10000); assert(s.Get()[key]==range[2])
    s.Set(key,0/0); assert(s.Get()[key]<=range[2])
    s.Set(key,math.huge); assert(s.Get()[key]<=range[2])
end
s.Reset(); s.Set('textSize',20); assert(s.Get().compassHeight==76 and s.MinimumHeight()==76)
s.Set('compassHeight',40); assert(s.Get().compassHeight==76)
s.Set('compassWidth',713.6); assert(s.Get().compassWidth==714)
s.Initialize(); assert(s.Get().compassWidth==714 and s.Get().textSize==20 and s.Get().compassHeight==76)
GroupCompassDB={textSize=20,compassHeight=40,compassWidth=900}
s.Initialize(); assert(s.Get().compassHeight==76 and s.Get().compassWidth==900)
s.Reset(); assert(s.Get().compassWidth==620 and s.Get().compassHeight==46 and s.Get().textSize==10)
print('PASS: compass sizing bounds, legacy defaults, finite values, rounding, dynamic height minimum, persistence and reset')

assert(s.Get().showElsewhere==true,"new and legacy profiles show remote notices by default")
s.Set("showElsewhere",false); assert(GroupCompassDB.showElsewhere==false)
s.Initialize(); assert(s.Get().showElsewhere==false,"off must persist after reload")
s.Set("showElsewhere","false"); assert(s.Get().showElsewhere==true,"invalid setting uses the default")
s.Set("showElsewhere",false);s.Reset();assert(s.Get().showElsewhere==true)
print("PASS: Elsewhere toggle defaults, validation, saved false and reset")

GroupCompassDB={buttonAngle=67};s.Initialize();assert(s.Get().minimapPos==67)
GroupCompassDB={buttonAngle=67,minimapPos=0};s.Initialize();assert(s.Get().minimapPos==0)
GroupCompassDB={minimapPos=math.huge};s.Initialize();assert(s.Get().minimapPos==225)
s.Set("minimapPos",-30);assert(s.Get().minimapPos==330)
s.Initialize();assert(s.Get().minimapPos==330);s.Reset();assert(s.Get().minimapPos==225)
print("PASS: standard minimap position migration, finite values, persistence and reset")

GroupCompassDB={minimapPos=80,buttonAngle=60};s.Initialize()
assert(s.Get().buttonAngle==80 and s.Get().minimapPos==80,"standard position wins after reload")
s.Set("buttonAngle",100);assert(s.Get().minimapPos==100)
s.Set("minimapPos",120);assert(s.Get().buttonAngle==120)

GroupCompassDB={};s.Initialize();assert(s.Get().showPartyClassIcons==true)
s.Set("showPartyClassIcons",false);s.Initialize();assert(s.Get().showPartyClassIcons==false)
s.Set("showPartyClassIcons","false");assert(s.Get().showPartyClassIcons==true)
s.Set("showPartyClassIcons",false);s.Reset();assert(s.Get().showPartyClassIcons==true)
print("PASS: party class icon default, saved false, invalid values and reset")

assert(s.Get().autoPvPClassIcons==true)
s.Set("showPartyClassIcons",false)
s.Set("autoPvPClassIcons",false)
s.Initialize()
assert(not s.Get().autoPvPClassIcons and not s.Get().showPartyClassIcons)
s.Set("autoPvPClassIcons","false");assert(s.Get().autoPvPClassIcons==true)
s.Set("autoPvPClassIcons",false);s.Reset()
assert(s.Get().autoPvPClassIcons==true and s.Get().showPartyClassIcons)
print("PASS: PvP class icon preference defaults on, persists independently, validates and resets")
