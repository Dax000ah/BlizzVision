local _, addon = ...
addon.Settings = {}
local settings = addon.Settings

settings.Icons = {
    {"person", "Head & shoulders"}, {"body", "Standing person"}, {"face", "Face"},
    {"diamond", "Diamond"}, {"pin", "Map pin"}, {"shield", "Shield"},
    {"star", "Star"}, {"flag", "Flag"}, {"circle", "Circle"}, {"square", "Square"},
}
settings.Effects = {{"none", "None"}, {"glow", "Glow"}, {"flash", "Slow flash"}}
settings.Colors = {
    {"class", "Class colors"}, {"party", "Party colors"}, {"gold", "Gold"},
    {"cyan", "Cyan"}, {"pink", "Pink"}, {"white", "White"},
}
settings.TargetColors = {
    {"cyan", "Cyan"}, {"gold", "Gold"}, {"pink", "Pink"}, {"white", "White"},
    {"red", "Red"}, {"orange", "Orange"}, {"green", "Green"}, {"purple", "Purple"},
}
settings.Palette = {gold = {1, 0.78, 0.25}, cyan = {0.25, 0.85, 1},
    pink = {1, 0.45, 0.75}, white = {1, 1, 1}, red = {1, 0.27, 0.25},
    orange = {1, 0.55, 0.18}, green = {0.4, 1, 0.35}, purple = {0.72, 0.48, 1}}
local defaults = {icon = "person", minimapSize = 20, worldSize = 24,
    effect = "none", colorMode = "class", buttonAngle = 225, minimapPos = 225,
    compassWidth = 620, compassHeight = 46, textSize = 10, showElsewhere = true,
    showPartyClassIcons = true, autoPvPClassIcons = true, showTargetMarker = true,
    targetSymbol = "diamond", targetColor = "cyan", targetSize = 15}
settings.Ranges = {minimapSize = {12, 40}, worldSize = {12, 40},
    compassWidth = {320, 1200}, compassHeight = {40, 160}, textSize = {8, 20}, targetSize = {10, 36}}
local choicesByKey = {icon = settings.Icons, effect = settings.Effects, colorMode = settings.Colors,
    targetSymbol = settings.Icons, targetColor = settings.TargetColors}
local db = {}
for key, value in pairs(defaults) do db[key] = value end

local function validChoice(value, choices)
    for _, choice in ipairs(choices) do if choice[1] == value then return true end end
end
local function finite(value)
    return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end
local function sanitize(key, value)
    if type(defaults[key]) == "boolean" then
        if type(value) == "boolean" then return value end
        return defaults[key]
    end
    local choices = choicesByKey[key]
    if choices then return validChoice(value, choices) and value or defaults[key] end
    local range = settings.Ranges[key]
    if range then
        return finite(value) and math.floor(math.max(range[1], math.min(range[2], value)) + 0.5) or defaults[key]
    end
    if key == "buttonAngle" or key == "minimapPos" then return finite(value) and value % 360 or defaults[key] end
end
function settings.MinimumHeight()
    return 3 * db.textSize + 16
end
function settings.Initialize()
    local saved = type(GroupCompassDB) == "table" and GroupCompassDB or {}
    db = {}
    for key in pairs(defaults) do db[key] = sanitize(key, saved[key]) end
    db.minimapPos = sanitize("minimapPos", saved.minimapPos or saved.buttonAngle)
    db.buttonAngle = db.minimapPos
    db.compassHeight = math.max(db.compassHeight, settings.MinimumHeight())
    GroupCompassDB = db
end
function settings.Get() return db end
function settings.Set(key, value)
    if defaults[key] == nil then return end
    db[key] = sanitize(key, value)
    if key == "buttonAngle" then db.minimapPos = db.buttonAngle end
    if key == "minimapPos" then db.buttonAngle = db.minimapPos end
    db.compassHeight = math.max(db.compassHeight, settings.MinimumHeight())
    if settings.OnChanged then settings.OnChanged(key) end
end
function settings.Reset()
    for key, value in pairs(defaults) do db[key] = value end
    if settings.OnChanged then settings.OnChanged() end
end
