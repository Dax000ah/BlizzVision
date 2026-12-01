local _, addon = ...
addon.Waypoints = {}
local waypoints = addon.Waypoints
local db = {points = {}}
local bridge, lastSignature, migrating, importMessage, importProvider = addon.TomTomBridge, nil, false, nil, nil
local lastIDs = {}
waypoints.Limit = 20
local gold = {1, 0.78, 0.25}
local utf8Character = "[^" .. string.char(128) .. "-" .. string.char(191) .. "]["
    .. string.char(128) .. "-" .. string.char(191) .. "]*"

local function readable(value) return not (issecretvalue and issecretvalue(value)) end
local function number(value)
    return readable(value) and type(value) == "number" and value == value
        and value > -math.huge and value < math.huge
end
local function coordinate(value) return number(value) and value >= 0 and value <= 1 end
local function id(value) return number(value) and value > 0 and value % 1 == 0 and value < 2147483647 end
local function valid(point)
    return type(point) == "table" and id(point.id) and id(point.mapID)
        and coordinate(point.x) and coordinate(point.y) and type(point.name) == "string"
end
local function validIcon(value)
    if not readable(value) or type(value) ~= "string" then return false end
    for _, choice in ipairs(addon.Settings.Icons) do if value == choice[1] then return true end end
    return false
end
local function cleanName(name, pointID)
    name = type(name) == "string" and name:gsub("|", ""):gsub("%c", " "):match("^%s*(.-)%s*$") or ""
    local characters = {}
    for character in name:gmatch(utf8Character) do
        if #characters == 48 then break end
        characters[#characters + 1] = character
    end
    name = table.concat(characters)
    return name ~= "" and name or "Waypoint " .. pointID
end
local function notify(action) if waypoints.OnChanged then waypoints.OnChanged(action) end end
local function marker(point)
    return {unit = "waypoint:" .. point.id, kind = "waypoint", waypointId = point.id,
        slot = 40 + point.id, name = point.name, label = point.label, source = point.source,
        color = gold, icon = waypoints.Icon(point)}
end
waypoints.WorldPosition = addon.Tracking.WorldPosition
function waypoints.Icon(point) return point.icon or "tomtom" end
function waypoints.UsesTomTom() return bridge and bridge.Provider() ~= nil end
function waypoints.MapShortcut() return bridge.MapShortcut() end
function waypoints.OpenSettings()
    if not waypoints.UsesTomTom() or not SlashCmdList or type(SlashCmdList.TOMTOM) ~= "function" then
        return false, "Enable TomTom, then use /tomtom to open its settings."
    end
    local ok, err = pcall(SlashCmdList.TOMTOM, "")
    return ok, not ok and "TomTom settings failed: " .. tostring(err) or nil
end
function waypoints.Status()
    return waypoints.UsesTomTom() and (importMessage or "TomTom owns waypoint pins and saves. Use its map shortcut or /way.")
        or "Enable TomTom in AddOns and restart WoW. Your old points are retained for import."
end
local function importLegacy()
    if migrating or not waypoints.UsesTomTom() then return end
    local provider = bridge.Provider()
    if importProvider == provider then return end
    importProvider, importMessage = provider, nil
    migrating = true
    if type(db.tomtomImported) ~= "table" then db.tomtomImported = {} end
    for _, point in ipairs(db.points) do
        if valid(point) and not db.tomtomImported[point.id] then
            local imported, err = bridge.Add(point.mapID, point.x, point.y, point.name, validIcon(point.icon) and point.icon or "pin")
            if imported then db.tomtomImported[point.id] = true
            else importMessage = "Legacy waypoint import pending: " .. err; break end
        end
    end
    migrating = false
end
function waypoints.Initialize()
    -- Retain legacy saved records unchanged; TomTom is the sole live store.
    if type(GroupCompassWaypointsDB) ~= "table" then GroupCompassWaypointsDB = {} end
    db = GroupCompassWaypointsDB
    if type(db.points) ~= "table" then db.points = {} end
    importProvider = nil
    importLegacy()
end
local function allPoints()
    if waypoints.UsesTomTom() then importLegacy(); return bridge.List() end
    return {}
end
function waypoints.ShowAddonWaypoints() return db.showAddonWaypoints == true end
function waypoints.SetShowAddonWaypoints(value)
    db.showAddonWaypoints = value == true
    notify("sync")
    if addon.RouteMenu and addon.RouteMenu.Refresh then addon.RouteMenu.Refresh() end
end
function waypoints.List()
    local points = allPoints()
    if waypoints.ShowAddonWaypoints() then return points end
    local visible = {}
    for _, point in ipairs(points) do
        if not point.readOnly then visible[#visible + 1] = point end
    end
    return visible
end
function waypoints.Find(pointID)
    -- Visibility never invalidates an accepted destination or changes ownership.
    for _, point in ipairs(allPoints()) do if point.id == pointID then return point end end
end
function waypoints.Update(pointID, name, icon)
    local point = waypoints.Find(pointID)
    if not point then return nil, "Waypoint no longer exists." end
    if not validIcon(icon) and not (point.source == "tomtom" and icon == "tomtom") then return nil, "Choose an icon from the palette." end
    local updated, err = bridge.Update(point, cleanName(name, point.id), icon)
    if not updated then return nil, err end
    notify("edit")
    return updated, err or "Saved " .. updated.label
end
function waypoints.Add(mapID, x, y, name, keepAfterArrival)
    if not id(mapID) or not coordinate(x) or not coordinate(y) then return nil, "Use map coordinates from 0 to 100." end
    if waypoints.UsesTomTom() then
        local point, err = bridge.Add(mapID, x, y, cleanName(name, "(TomTom)"), nil, keepAfterArrival == true)
        if point then notify("add"); return point, "Added " .. point.label end
        return nil, err
    end
    return nil, waypoints.Status()
end
function waypoints.AddHere(name, keepAfterArrival)
    if not C_Map or not C_Map.GetBestMapForUnit or not C_Map.GetPlayerMapPosition then
        return nil, "Player map position API unavailable."
    end
    local mapID = C_Map.GetBestMapForUnit("player")
    if not id(mapID) then return nil, "Player map unavailable." end
    local position = C_Map.GetPlayerMapPosition(mapID, "player")
    if not readable(position) or not position then return nil, "Player map position unavailable." end
    local x, y = position:GetXY()
    return waypoints.Add(mapID, x, y, name, keepAfterArrival)
end

local function zoneKey(name) return (name:lower():gsub("%s+", "")) end
local function resolveZone(zone)
    local mapTypes = Enum and Enum.UIMapType
    if not C_Map or not C_Map.GetMapInfo then return nil, "WoW's map lookup is unavailable." end
    local mapID = tonumber(zone:match("^#(%d+)$"))
    if mapID then
        if id(mapID) and C_Map.GetMapInfo(mapID) then return mapID end
        return nil, "Unknown map " .. zone .. "."
    end
    if not C_Map.GetMapChildrenInfo or not mapTypes then return nil, "WoW's zone lookup is unavailable." end
    -- Search across continents even when the player is elsewhere or no player map is available.
    local maps = C_Map.GetMapChildrenInfo(946, nil, true) -- Cosmic map
    if not maps or #maps == 0 then maps = C_Map.GetMapChildrenInfo(947, nil, true) end -- Azeroth
    if not maps or #maps == 0 then return nil, "WoW's zone list is unavailable." end

    local exact, partial, key = {}, {}, zoneKey(zone)
    local qualifiedName, parentKey = key:match("^(.-):(.+)$")
    for _, info in ipairs(maps) do
        if id(info.mapID) and type(info.name) == "string"
            and (info.mapType == mapTypes.Zone or info.mapType == mapTypes.Continent or info.mapType == mapTypes.Micro) then
            local name = zoneKey(info.name)
            if name == key then
                exact[info.mapID] = true
            elseif name:find(key, 1, true) then
                partial[info.mapID] = true
            elseif name == qualifiedName and info.parentMapID then
                local parent = C_Map.GetMapInfo(info.parentMapID)
                if parent and type(parent.name) == "string" and zoneKey(parent.name) == parentKey then
                    exact[info.mapID] = true
                end
            end
        end
    end
    local matches = next(exact) and exact or partial
    mapID = next(matches)
    local label = "'" .. zone:gsub("|", "") .. "'"
    if not mapID then return nil, "Unknown zone " .. label .. ". Check its name on the world map." end
    if next(matches, mapID) then return nil, "Ambiguous zone " .. label .. ". Use the full name or #mapID." end
    return mapID
end

local function decimal(token) return token and tonumber((token:gsub(",", "."))) end
function waypoints.AddFromText(line, keepAfterArrival)
    if not waypoints.UsesTomTom() then return nil, waypoints.Status() end
    local usage = "Enter [zone] X Y [description], e.g. Westfall 37.4 50.7 Burned-Out Remains."
    if not readable(line) or type(line) ~= "string" or line:find("[\r\n]") then return nil, usage end
    local command, args = line:match("^%s*(/%S+)%s*(.*)$")
    if command then
        command = command:lower()
        if command ~= "/tway" and command ~= "/way" and command ~= "/tomtomway" then return nil, usage end
        line = args
    end
    -- Like /tway, the first numeric token ends the optional zone name.
    for start, token, following in line:gmatch("()(%S+)()") do
        local x = decimal((token:gsub("[,.]$", "")))
        if x then
            local yToken, name = line:sub(following):match("^%s+(%S+)%s*(.*)$")
            local y = decimal(yToken)
            if not y then return nil, usage end
            x, y = x / 100, y / 100
            if not coordinate(x) or not coordinate(y) then return nil, "Use map coordinates from 0 to 100." end
            local zone = line:sub(1, start - 1):match("^%s*(.-)%s*$")
            local mapID, reason
            if zone ~= "" then
                mapID, reason = resolveZone(zone)
            else
                mapID = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
                reason = "Player map unavailable. Enter a zone name."
            end
            if not id(mapID) then return nil, reason end
            return waypoints.Add(mapID, x, y, name ~= "" and name or "TomTom waypoint", keepAfterArrival)
        end
    end
    return nil, usage
end

function waypoints.Remove(pointID)
    local item = waypoints.Find(pointID)
    if item and item.source == "tomtom" then
        local removed, err = bridge.Remove(item)
        if removed then notify("remove") end
        return removed, err
    end
    return false, "TomTom waypoint not found."
end
function waypoints.Sample()
    local points, entries, remote = waypoints.List(), {}, {}
    if #points == 0 then return entries, 0, remote end
    local player = addon.Tracking.PlayerState()
    local playerContinent
    if C_Map and C_Map.GetBestMapForUnit then
        playerContinent = addon.Tracking.MapLocation(C_Map.GetBestMapForUnit("player"))
    end
    local locations = {}
    for _, point in ipairs(points) do
        local north, west, worldID = waypoints.WorldPosition(point.mapID, point.x, point.y)
        if player and north and worldID == player.map then
            local entry = marker(point)
            entry.angle, entry.distance = addon.Direction.Calculate(player.x, player.y, north, west, player.facing)
            entry.north, entry.west, entry.facing = north - player.x, west - player.y, player.facing
            entries[#entries + 1] = entry
        else
            if not locations[point.mapID] then locations[point.mapID] = {addon.Tracking.MapLocation(point.mapID)} end
            local info = locations[point.mapID]
            local continent, continentName, location = info[1], info[2], info[3]
            if (player and north and worldID ~= player.map)
                or (playerContinent and continent and playerContinent ~= continent) then
                remote[#remote + 1] = (point.label or point.name) .. " - " .. (location or continentName or "Different world area")
            end
        end
    end
    table.sort(entries, function(a, b)
        if a.distance ~= b.distance then return a.distance < b.distance end
        return a.slot < b.slot
    end)
    while #entries > waypoints.Limit do table.remove(entries) end
    return entries, #points - #entries, remote
end
function waypoints.Refresh()
    local points, signature = waypoints.List(), {waypoints.UsesTomTom() and "tomtom" or "missing"}
    for _, point in ipairs(points) do
        signature[#signature + 1] = table.concat({point.id, point.mapID, point.x, point.y, point.name, point.icon or "pin"}, "\031")
    end
    signature = table.concat(signature, "\030")
    if signature ~= lastSignature then
        local added, ids = false, {}
        for _, point in ipairs(points) do ids[point.id] = true; if not lastIDs[point.id] then added = true end end
        lastSignature, lastIDs = signature, ids
        notify(added and "add" or "sync")
    end
end
function waypoints.Command(command)
    local action, rest = command:match("^(%S*)%s*(.-)$")
    action = action:lower()
    if action == "" or action == "list" then
        local points = waypoints.List()
        print("BlizzVision: " .. #points .. " waypoints. " .. waypoints.Status())
        for _, point in ipairs(points) do
            print(string.format("%s (ID %d) - map %d, %.1f %.1f", point.label or "[W" .. point.id .. "] " .. point.name, point.id, point.mapID, point.x * 100, point.y * 100))
        end
        return
    elseif action == "remove" then
        local removed, err = waypoints.Remove(tonumber(rest))
        print("BlizzVision: " .. (removed and "waypoint removed." or err or "waypoint not found."))
        return
    elseif action == "here" then
        local _, message = waypoints.AddHere(rest); print("BlizzVision: " .. message); return
    elseif action == "keep" then
        local _, message = waypoints.AddFromText(rest, true); print("BlizzVision: " .. message); return
    end
    local x, y, name = command:match("^(%S+)%s+(%S+)%s*(.-)$")
    x, y = tonumber(x), tonumber(y)
    if x and y and C_Map and C_Map.GetBestMapForUnit then
        local _, message = waypoints.Add(C_Map.GetBestMapForUnit("player"), x / 100, y / 100, name)
        print("BlizzVision: " .. message)
    else print("BlizzVision: /blizzvision waypoint here [name] | X Y [name] | keep [zone] X Y [name] | list | remove ID") end
end
