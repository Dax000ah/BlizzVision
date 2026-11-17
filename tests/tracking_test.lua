local addon = {}
assert(loadfile("GroupCompass/Direction.lua"))("GroupCompass", addon)
assert(loadfile("GroupCompass/Tracking.lua"))("GroupCompass", addon)
local state
local secret = {} -- Emulates detection, not WoW's opaque secret-value runtime.
issecretvalue = function(value) return value == secret end
IsInInstance = function() return state.instance end
InCombatLockdown = function() return state.combat end
IsInRaid = function() return state.raid end
GetNumGroupMembers = function() return state.count end
GetNumSubgroupMembers = function() return state.count end
UnitIsUnit = function(unit) return unit == state.self end
UnitIsConnected = function(unit) return not state.offline[unit] end
UnitName = function(unit) return state.names[unit] or unit end
local function unitPosition(unit)
    assert(not state.offline[unit], "must not request offline member coordinates")
    local p = state.positions[unit]
    if p then return unpack(p) end
end
local function reset()
    state = { count = 1, names = {}, positions = {
        player = {100, 200, 0, 1}, party1 = {110, 200, 0, 1},
    }, offline = {} }
    UnitPosition = unitPosition
    GetPlayerFacing = function() return state.facing or 0 end
end
local function sample(expected, text)
    local members, message = addon.Tracking.Sample()
    assert(#members == expected, "unexpected number of located members")
    if text then assert(message:find(text, 1, true), message) end
    return members
end
reset()
assert(addon.Tracking.Facing()==0)
state.positions.player=nil
assert(addon.Tracking.Facing()==0, 'heading must not require player coordinates')
for _, invalid in ipairs({secret, 0/0, math.huge, -math.huge, 'north', false}) do
    GetPlayerFacing=function() return invalid end
    assert(addon.Tracking.Facing()==nil, 'unreadable headings must not reach compass math')
end
GetPlayerFacing=nil; assert(addon.Tracking.Facing()==nil)
reset()
local members = sample(1)
assert(members[1].angle == 0 and members[1].distance == 10)
assert(members[1].unit == "party1" and members[1].slot == 1 and members[1].color)
assert(members[1].north == 10 and members[1].west == 0 and members[1].facing == 0)
reset(); state.count = 0; sample(0, "No locatable")
reset(); state.instance = true; sample(1, "Character facing")
reset(); state.combat = true; sample(1, "Character facing")
state.instance = true; sample(1, "Character facing")
state.positions.party1 = nil; sample(0, "1 unavailable")
state.positions.party1 = {110, 200, 0, 1}; sample(1)
state.positions.player = nil; sample(0, "Player position")
state.positions.player = {100, 200, 0, 1}; sample(1)
reset(); UnitPosition = nil; sample(0, "API unavailable")
reset(); GetPlayerFacing = nil; sample(0, "API unavailable")
reset(); state.facing = secret; sample(0, "Player position")
reset(); GetPlayerFacing = function() return nil end; sample(0, "Player position")
reset(); state.positions.player = nil; sample(0, "Player position")
reset(); state.positions.party1 = nil; sample(0, "1 unavailable")
reset(); state.positions.party1[4] = 2; sample(0, "Different world area")
reset(); state.positions.party1[1] = secret; sample(0, "1 unavailable")
reset(); state.positions.party1[4] = secret; sample(0, "1 unavailable")
reset(); state.positions.party1[1] = 0 / 0; sample(0, "1 unavailable")
reset(); state.positions.party1[2] = math.huge; sample(0, "1 unavailable")
reset(); state.offline.party1 = true; sample(0, "1 unavailable")
reset(); state.names.party1 = secret; assert(sample(1)[1].name == "party1")
reset(); state.raid = true; state.count = 2; state.self = "raid1"
state.positions.raid2 = {100, 190, 0, 1}
assert(sample(1)[1].angle == math.pi / 2)
state.count = 0; sample(0, "No locatable") -- No cached roster or stale positions.
print("PASS: tracking availability, restrictions, secrets, offline, raid, roster changes")

-- Remote party members may have no UnitPosition at all. UI-map ancestry can
-- identify their continent without inventing coordinates or a compass bearing.
local function remoteMaps()
    C_Map = {
        GetBestMapForUnit = function(unit) return unit == "player" and 100 or 200 end,
        GetMapInfo = function(id)
            local maps = {
                [100] = {name = "Teldrassil", mapType = 3, parentMapID = 10},
                [10] = {name = "Kalimdor", mapType = 2, parentMapID = 1},
                [200] = {name = "Elwynn Forest", mapType = 3, parentMapID = 20},
                [20] = {name = "Eastern Kingdoms", mapType = 2, parentMapID = 1},
            }
            return maps[id]
        end,
    }
end
reset(); remoteMaps(); state.positions.party1 = nil; state.names.party1 = "Keina"
local remoteMembers, remoteStatus, remoteLabels, localStatus = addon.Tracking.Sample()
assert(remoteLabels[1]=="Keina - Eastern Kingdoms" and localStatus=="No locatable group members")
GetPlayerFacing=function() return nil end
assert(select(3,addon.Tracking.Sample())[1]=="Keina - Eastern Kingdoms","remote UI-map notice must not require facing")
GetPlayerFacing=function() return 0 end
assert(#remoteMembers == 0 and remoteStatus == "Keina - Eastern Kingdoms",
    "different continents must show a named remote label even without world coordinates")
reset(); remoteMaps(); state.positions.party1[4] = 2
sample(0, "Eastern Kingdoms")
reset(); C_Map = nil; state.positions.party1[4] = 2
sample(0, "party1 - Different world area")
reset(); remoteMaps(); state.offline.party1 = true
C_Map.GetBestMapForUnit = function() error("must not query offline member maps") end
sample(0, "1 unavailable")
reset(); remoteMaps(); state.positions.party1 = nil
C_Map.GetBestMapForUnit = function() return 100 end
assert(#select(3,addon.Tracking.Sample())==0,"same-continent unreadable positions must not be labeled remote")
sample(0, "1 unavailable") -- Same continent is not evidence of a remote world area.
reset(); remoteMaps(); state.positions.party1 = nil
C_Map.GetBestMapForUnit = function() return secret end
sample(0, "1 unavailable")
reset(); remoteMaps(); state.positions.party1[4] = 2
C_Map.GetMapInfo = function(id) return {name = secret, mapType = 2, parentMapID = 0} end
sample(0, "Different world area")
reset(); remoteMaps(); state.positions.party1[4] = 2
C_Map.GetMapInfo = function(id) return {name = "Cycle", mapType = 3, parentMapID = id} end
sample(0, "Different world area")
reset(); remoteMaps(); state.positions.party1[4] = 2
C_Map.GetMapInfo = function() return secret end
sample(0, "Different world area")
reset(); remoteMaps(); state.positions.party1[4] = 2
C_Map.GetMapInfo = function() return {mapType = 3, parentMapID = secret} end
sample(0, "Different world area")
reset(); C_Map = {}; state.positions.party1[4] = 2
sample(0, "Different world area")
reset(); remoteMaps(); state.raid = true; state.positions.raid1 = {0, 0, 0, 2}
C_Map.GetBestMapForUnit = function() error("API only supports player and party") end
sample(0, "Different world area")
reset(); remoteMaps(); state.count = 2; state.positions.party2 = nil
local mixed, mixedStatus = addon.Tracking.Sample()
assert(#mixed == 1 and mixedStatus:find("party2 - Eastern Kingdoms", 1, true))
state.positions.party2 = {120, 200, 0, 1}
mixed, mixedStatus = addon.Tracking.Sample()
assert(#mixed == 2 and not mixedStatus:find("Eastern Kingdoms", 1, true),
    "remote labels must clear as soon as normal tracking resumes")
C_Map = nil
print("PASS: remote continent labels, unavailable distinction, API fallback and fresh roster state")

local mapCalls, mapID, mapPoint = 0, nil, nil
C_Map = { GetPlayerMapPosition = function(id, unit)
    mapCalls, mapID = mapCalls + 1, id
    assert(unit == "party1")
    return mapPoint
end }
local function point(x, y) return {GetXY = function() return x, y end} end
reset(); mapPoint = point(0.25, 0.75)
members = addon.Tracking.MapMembers(123)
assert(#members == 1 and members[1].x == 0.25 and members[1].y == 0.75 and mapID == 123)
assert(members[1].slot == 1 and members[1].name == "party1")
UnitPosition = nil; GetPlayerFacing = nil
assert(#addon.Tracking.MapMembers(123) == 1, "map must not depend on world/facing APIs")
for _, invalid in ipairs({secret, -0.1, 1.1, math.huge, 0 / 0}) do
    mapPoint = point(invalid, 0.5); assert(#addon.Tracking.MapMembers(123) == 0)
end
mapPoint = nil; assert(#addon.Tracking.MapMembers(123) == 0)
mapPoint = secret; assert(#addon.Tracking.MapMembers(123) == 0)
reset(); mapPoint = point(0.5, 0.5); state.offline.party1 = true
mapCalls = 0; assert(#addon.Tracking.MapMembers(123) == 0 and mapCalls == 0)
reset(); state.combat = true
assert(#addon.Tracking.MapMembers(123) == 1 and mapCalls == 1)
reset(); state.instance = true
assert(#addon.Tracking.MapMembers(123) == 1 and mapCalls == 2)
state.combat = true; mapPoint = nil
assert(#addon.Tracking.MapMembers(123) == 0 and mapCalls == 3)
mapPoint = point(0.5, 0.5)
assert(#addon.Tracking.MapMembers(123) == 1 and mapCalls == 4)
mapCalls = 0
reset(); state.raid = true
assert(#addon.Tracking.MapMembers(123) == 0 and mapCalls == 0)
reset(); assert(#addon.Tracking.MapMembers(secret) == 0 and mapCalls == 0)
C_Map = nil; assert(#addon.Tracking.MapMembers(123) == 0)
print("PASS: independent UI-map sampling, bounds, secrets, missing data, offline and restriction guards")

reset()
UnitClass = function() return "Mage", "MAGE" end
RAID_CLASS_COLORS = { MAGE = {r = 0.25, g = 0.78, b = 0.92} }
local classMember = sample(1)[1]
assert(classMember.name == "party1" and classMember.color[1] == 0.25 and classMember.color[2] == 0.78)
C_Map = {GetPlayerMapPosition = function() return point(0.2, 0.3) end}
local mapMember = addon.Tracking.MapMembers(123)[1]
assert(mapMember.name == classMember.name and mapMember.color[3] == classMember.color[3])
C_ClassColor = {GetClassColor = function(class)
    assert(class == "MAGE"); return {r = 0.1, g = 0.2, b = 0.3}
end}
assert(sample(1)[1].color[1] == 0.1)
local fallback = addon.Tracking.Color(1)
UnitClass = function() return nil, secret end
assert(sample(1)[1].color == fallback, "secret class must not be used as a lookup key")
UnitClass = function() return nil, nil end
assert(sample(1)[1].color == fallback)
C_ClassColor = {GetClassColor = function() return {r = secret, g = 0.2, b = 0.3} end}
UnitClass = function() return "Mage", "MAGE" end
assert(sample(1)[1].color == fallback)
UnitClass, C_ClassColor, RAID_CLASS_COLORS = nil, nil, nil
assert(sample(1)[1].color == fallback)
print("PASS: class-color defaults and member names across compass/map data, legacy/modern APIs and safe fallbacks")

reset()
UnitGUID = function() return "friend-guid" end
C_Map = {GetBestMapForUnit = function() return 1438 end,
    GetPlayerMapPosition = function() return point(.4, .5) end}
local target = addon.Tracking.RouteTargets()[1]
assert(target.id == "friend-guid" and target.mapID == 1438 and target.x == .4)
state.offline.party1 = true
target = addon.Tracking.RouteTargets()[1]; assert(not target.mapID and target.reason)
reset(); C_Map.GetPlayerMapPosition = function() return point(secret, .5) end
assert(not addon.Tracking.RouteTargets()[1].mapID)
C_Map = nil; assert(addon.Tracking.RouteTargets()[1].reason)
UnitGUID = function() return secret end
assert(addon.Tracking.RouteTargets()[1].id == "party1")
print("PASS: party route snapshot, stable GUID, unavailable/offline and secret-coordinate handling")

reset()
state.instance = true
local mapCalls = 0
local memberMap, memberPoint = 123, point(.25, .75)
CreateVector2D = point
C_Map = {
    GetBestMapForUnit = function(unit) return unit == "player" and 123 or memberMap end,
    GetPlayerMapPosition = function(_, unit)
        assert(not state.offline[unit], "must not request an offline member's map position")
        mapCalls = mapCalls + 1
        return unit == "player" and point(.5, .5) or memberPoint
    end,
    GetWorldPosFromMapPos = function(id, position)
        assert(id == 123)
        local x, y = position:GetXY()
        return 99, point(100 - 80 * y, 200 - 40 * x)
    end,
}
assert(sample(1)[1].distance == 10 and mapCalls == 0, "native pair must take priority")
state.positions.party1[1] = secret
local located, _, _, _, diagnostic = addon.Tracking.Sample(true)
assert(#located == 1 and located[1].north == -20 and located[1].west == 10 and mapCalls == 2)
assert(diagnostic:find("map fallback 1 of 1 attempts", 1, true))
UnitPosition = nil
assert(sample(1)[1].north == -20, "fallback works without UnitPosition for either player")
memberMap = 124
located, _, _, _, diagnostic = addon.Tracking.Sample(true)
assert(#located == 0 and diagnostic:find("member's map differs", 1, true))
memberMap, memberPoint = 123, point(secret, .75)
located, _, _, _, diagnostic = addon.Tracking.Sample(true)
assert(#located == 0 and diagnostic:find("member map position unavailable", 1, true))
memberPoint = point(.25, .75)
C_Map.GetWorldPosFromMapPos = function() end
located, _, _, _, diagnostic = addon.Tracking.Sample(true)
assert(#located == 0 and diagnostic:find("player map projection unavailable", 1, true))
mapCalls = 0
GetPlayerFacing = function() return secret end
sample(0); assert(mapCalls == 0)
GetPlayerFacing = function() return 0 end
state.offline.party1 = true
sample(0); assert(mapCalls == 0)
print("PASS: same-map party fallback, native priority, invalid data and status report")
