local _, addon = ...
addon.Tracking = {}

local function readable(value)
    return not (issecretvalue and issecretvalue(value))
end

local function number(value)
    return readable(value) and type(value) == "number"
        and value == value and value > -math.huge and value < math.huge
end

local colors = {
    { 0.35, 0.80, 1 }, { 1, 0.75, 0.25 }, { 0.65, 1, 0.45 },
    { 1, 0.50, 0.80 }, { 0.80, 0.65, 1 }, { 0.40, 1, 0.85 },
}

function addon.Tracking.Color(slot, unit)
    if unit and UnitClass then
        local _, class = UnitClass(unit)
        if readable(class) and type(class) == "string" then
            local color = C_ClassColor and C_ClassColor.GetClassColor and C_ClassColor.GetClassColor(class)
                or RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
            if readable(color) and color and number(color.r) and number(color.g) and number(color.b) then
                return {color.r, color.g, color.b}
            end
        end
    end
    return colors[(slot - 1) % #colors + 1]
end

local function roster()
    local members = {}
    local raid = IsInRaid()
    local count = raid and GetNumGroupMembers() or GetNumSubgroupMembers()
    for index = 1, count do
        local unit = (raid and "raid" or "party") .. index
        if not UnitIsUnit(unit, "player") then
            local name = UnitName(unit)
            if not readable(name) or type(name) ~= "string" then name = unit end
            members[#members + 1] = {
                unit = unit, slot = index, name = name,
                color = addon.Tracking.Color(index, unit),
            }
        end
    end
    return members
end

local function isConnected(unit)
    local connected = UnitIsConnected(unit)
    return readable(connected) and connected
end

local function position(unit)
    if not UnitPosition then return end
    local x, y, z, map = UnitPosition(unit)
    if number(x) and number(y) and number(z) and number(map) then
        return x, y, z, map
    end
end

-- UI-map IDs and UnitPosition world IDs are different namespaces. Resolve the
-- continent through UI-map parents; never use a world ID as a GetMapInfo key.
function addon.Tracking.MapLocation(id)
    if not C_Map or not C_Map.GetMapInfo then return end
    local seen, location = {}, nil
    local continentType = Enum and Enum.UIMapType and Enum.UIMapType.Continent or 2
    for _ = 1, 20 do
        if not number(id) or id <= 0 or seen[id] then break end
        seen[id] = true
        local info = C_Map.GetMapInfo(id)
        if not readable(info) or type(info) ~= "table" then break end
        local name = readable(info.name) and type(info.name) == "string" and info.name:gsub("|", ""):gsub("%c", " ") or nil
        if name == "" then name = nil end
        location = location or name
        if number(info.mapType) and info.mapType == continentType then
            return id, name, location
        end
        id = info.parentMapID
    end
    return nil, nil, location
end
local function continent(unit)
    if IsInRaid() or not C_Map or not C_Map.GetBestMapForUnit then return end
    return addon.Tracking.MapLocation(C_Map.GetBestMapForUnit(unit))
end

local function mapPosition(uiMapID, unit)
    if not C_Map or not C_Map.GetPlayerMapPosition then return end
    local point = C_Map.GetPlayerMapPosition(uiMapID, unit)
    if not readable(point) or not point then return end
    local x, y = point:GetXY()
    if number(x) and number(y) and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
        return x, y
    end
end

function addon.Tracking.WorldPosition(mapID, x, y)
    if not C_Map or not C_Map.GetWorldPosFromMapPos or not CreateVector2D then return end
    local worldID, point = C_Map.GetWorldPosFromMapPos(mapID, CreateVector2D(x, y))
    if not number(worldID) or worldID < 0 or not readable(point) or not point then return end
    -- World coordinates use the same axes as UnitPosition: north, then west.
    local north, west = point:GetXY()
    if number(north) and number(west) then return north, west, worldID end
end

-- Map coordinates use UI-map IDs and normalized X/Y, never UnitPosition's map ID.
-- This view can work even when facing or world coordinates are unavailable.
function addon.Tracking.MapMembers(uiMapID)
    if IsInRaid() or not number(uiMapID) or not C_Map or not C_Map.GetPlayerMapPosition then
        return {}
    end
    local members = {}
    for _, member in ipairs(roster()) do
        if isConnected(member.unit) then
            local x, y = mapPosition(uiMapID, member.unit)
            if x then
                member.x, member.y = x, y
                members[#members + 1] = member
            end
        end
    end
    return members
end

-- Heading remains useful while solo or when the client withholds coordinates.
function addon.Tracking.Facing()
    local facing = GetPlayerFacing and GetPlayerFacing()
    if number(facing) then return facing end
end

-- Routing takes a snapshot of a real member's current UI-map location. It does
-- not invent coordinates for offline members or continuously chase a patrol.
function addon.Tracking.RouteTargets()
    local targets = {}
    for _, member in ipairs(roster()) do
        member.id = UnitGUID and UnitGUID(member.unit) or member.unit
        if not readable(member.id) then member.id = member.unit end
        if isConnected(member.unit) and C_Map and C_Map.GetBestMapForUnit
            and C_Map.GetPlayerMapPosition then
            local map = C_Map.GetBestMapForUnit(member.unit)
            if number(map) and map > 0 then
                local x, y = mapPosition(map, member.unit)
                if x then member.mapID, member.x, member.y = map, x, y end
            end
        end
        member.reason = not member.mapID and "Member location unavailable (offline, another area, or withheld by the client)." or nil
        targets[#targets + 1] = member
    end
    return targets
end

local function playerState(facing)
    if not UnitPosition or not GetPlayerFacing then
        return nil, "Position or facing API unavailable"
    end
    if not facing or not isConnected("player") then return nil, "Player position or facing unavailable" end
    local px, py, _, playerMap = position("player")
    if not px then
        return nil, "Player position or facing unavailable"
    end
    return {x = px, y = py, map = playerMap, facing = facing}
end

function addon.Tracking.PlayerState()
    return playerState(addon.Tracking.Facing())
end

local function mapPlayer()
    if IsInRaid() or not C_Map or not C_Map.GetBestMapForUnit or not C_Map.GetPlayerMapPosition then
        return nil, "party map API unavailable"
    end
    if not isConnected("player") then return nil, "player connection unavailable" end
    local mapID = C_Map.GetBestMapForUnit("player")
    if not number(mapID) or mapID <= 0 then return nil, "player map unavailable" end
    local x, y = mapPosition(mapID, "player")
    if not x then return nil, "player map position unavailable" end
    local north, west, worldID = addon.Tracking.WorldPosition(mapID, x, y)
    if not north then return nil, "player map projection unavailable" end
    return {x = north, y = west, map = worldID, uiMap = mapID}
end

local function mapMember(player, unit)
    local mapID = C_Map.GetBestMapForUnit(unit)
    if not number(mapID) or mapID ~= player.uiMap then return nil, nil, "member's map differs or is unavailable" end
    local x, y = mapPosition(mapID, unit)
    if not x then return nil, nil, "member map position unavailable" end
    local north, west, worldID = addon.Tracking.WorldPosition(mapID, x, y)
    if not north or worldID ~= player.map then return nil, nil, "member map projection unavailable" end
    return north, west
end

function addon.Tracking.Sample(report)
    local facing = addon.Tracking.Facing()
    local player, message = playerState(facing)
    local members, unavailable, remote = {}, 0, {}
    local mapOrigin, mapChecked, mapReason, firstFailure
    local nativeCount, fallbackCount, attempts = 0, 0, 0
    local playerContinent, continentChecked
    for _, member in ipairs(roster()) do
        local connected = isConnected(member.unit)
        local x, y, _, map
        if connected then x, y, _, map = position(member.unit) end
        local origin, north, west
        if player and x and map == player.map then
            origin, north, west = player, x, y
            nativeCount = nativeCount + 1
        elseif facing and connected and (not player or not x) then
            attempts = attempts + 1
            -- Project both positions on the same UI map to avoid mixing coordinate sources.
            if not mapChecked then
                mapOrigin, mapReason = mapPlayer()
                mapChecked = true
            end
            local reason = mapReason
            if mapOrigin then north, west, reason = mapMember(mapOrigin, member.unit) end
            if north then
                origin = mapOrigin
                fallbackCount = fallbackCount + 1
            else
                firstFailure = firstFailure or reason
            end
        end
        if origin then
            local angle, distance = addon.Direction.Calculate(origin.x, origin.y, north, west, facing)
            member.angle, member.distance = angle, distance
            member.north, member.west = north - origin.x, west - origin.y
            member.facing = facing
            members[#members + 1] = member
        else
            local remoteLabel
            if connected then
                if not continentChecked then
                    playerContinent = continent("player")
                    continentChecked = true
                end
                local memberContinent, continentName = continent(member.unit)
                local differentContinent = playerContinent and memberContinent
                    and playerContinent ~= memberContinent
                if differentContinent or (player and x and map ~= player.map) then
                    remoteLabel = member.name .. " - " .. (continentName or "Different world area")
                end
            end
            if remoteLabel then remote[#remote + 1] = remoteLabel
            else unavailable = unavailable + 1 end
        end
    end
    local status = not player and #members == 0 and message or #members == 0 and "No locatable group members" or "Character facing - center is ahead"
    local localStatus = status .. (unavailable > 0 and " (" .. unavailable .. " unavailable)" or "")
    if #remote > 0 then
        status = (player and #members == 0 and "" or status .. "; ") .. table.concat(remote, "; ")
    end
    if unavailable > 0 then
        status = status .. " (" .. unavailable .. " unavailable)"
    end
    local diagnostic
    if report then
        diagnostic = string.format("Position sources: UnitPosition %d; map fallback %d of %d attempts.", nativeCount, fallbackCount, attempts)
        if fallbackCount > 0 then diagnostic = diagnostic .. " Map fallback used where UnitPosition was unavailable." end
        if firstFailure then diagnostic = diagnostic .. " Map fallback failed: " .. firstFailure .. "." end
        if mapOrigin then diagnostic = diagnostic .. " UI map " .. mapOrigin.uiMap .. "." end
        if not facing then diagnostic = diagnostic .. " Player facing unavailable." end
    end
    return members, status, remote, localStatus, diagnostic
end
