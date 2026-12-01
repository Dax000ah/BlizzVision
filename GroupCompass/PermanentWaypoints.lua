-- Built-in Forever city/trainer destinations. Facts: QuestieDB Forever1.1.4;
-- researched2026-11-23; provenance/limits: docs/PERMANENT_WAYPOINTS.md.
local _, addon = ...
local permanent = {}
addon.PermanentWaypoints = permanent
local catalog = {
    {"sw-city",1453,"Stormwind City","City destinations","Stormwind City",71.29,72.23,"Arrival: Dungar Longdrink (flight master)",352},
    {"if-city",1455,"Ironforge","City destinations","Ironforge",55.50,47.74,"Arrival: Gryth Thurden (flight master)",1573},
    {"sw-5506",1453,"Stormwind City","Class trainers","Druid - Maldryn",34.44,65.18,"Druid Trainer",5506},
    {"sw-5504",1453,"Stormwind City","Class trainers","Druid - Sheldras Moontree",35.84,67.38,"Druid Trainer",5504},
    {"sw-5505",1453,"Stormwind City","Class trainers","Druid - Theridran",36.11,64.39,"Druid Trainer",5505},
    {"sw-5515",1453,"Stormwind City","Class trainers","Hunter - Einris Brightspear",67.35,36.25,"Hunter Trainer",5515},
    {"sw-5517",1453,"Stormwind City","Class trainers","Hunter - Thorfin Stoneshield",68,35.99,"Hunter Trainer",5517},
    {"sw-5516",1453,"Stormwind City","Class trainers","Hunter - Ulfir Ironbeard",67.59,35.78,"Hunter Trainer",5516},
    {"sw-2879",1453,"Stormwind City","Class trainers","Hunter pet - Karrina Mekenda",67.32,36.81,"Pet Trainer",2879},
    {"sw-5498",1453,"Stormwind City","Class trainers","Mage - Elsharin",48.21,87.22,"Mage Trainer",5498},
    {"sw-5497",1453,"Stormwind City","Class trainers","Mage - Jennea Cannon",49.56,85.8,"Mage Trainer",5497},
    {"sw-331",1453,"Stormwind City","Class trainers","Mage - Maginor Dumas",49.25,87.77,"Master Mage",331},
    {"sw-2485",1453,"Stormwind City","Class trainers","Mage portal - Larimaine Purdue",50.39,85.99,"Portal Trainer",2485},
    {"sw-5491",1453,"Stormwind City","Class trainers","Paladin - Arthur the Faithful",49.61,49.84,"Paladin Trainer",5491},
    {"sw-5492",1453,"Stormwind City","Class trainers","Paladin - Katherine the Pure",48.48,49.09,"Church of the Holy Light",5492},
    {"sw-928",1453,"Stormwind City","Class trainers","Paladin - Lord Grayson Shadowbreaker",48.43,50.22,"Paladin Trainer",928},
    {"sw-5484",1453,"Stormwind City","Class trainers","Priest - Brother Benjamin",52.28,47.65,"Priest Trainer",5484},
    {"sw-5489",1453,"Stormwind City","Class trainers","Priest - Brother Joshua",49.5,45.21,"Priest Trainer",5489},
    {"sw-376",1453,"Stormwind City","Class trainers","Priest - High Priestess Laurena",49.53,44.6,"Priest Trainer",376},
    {"sw-11397",1453,"Stormwind City","Class trainers","Priest - Nara Meideros",35.68,63.18,"Priest Trainer",11397},
    {"sw-13283",1453,"Stormwind City","Class trainers","Rogue - Lord Tony Romano",80.28,68.58,"Rogue Trainer",13283},
    {"sw-918",1453,"Stormwind City","Class trainers","Rogue - Osborne the Night Man",77.43,65.31,"Rogue Trainer",918},
    {"sw-461",1453,"Stormwind City","Class trainers","Warlock - Demisette Cloyce",39.24,84.96,"Warlock Trainer",461},
    {"sw-5496",1453,"Stormwind City","Class trainers","Warlock - Sandahl",39.66,85.74,"Warlock Trainer",5496},
    {"sw-5495",1453,"Stormwind City","Class trainers","Warlock - Ursula Deline",39.89,84.19,"Warlock Trainer",5495},
    {"sw-5520",1453,"Stormwind City","Class trainers","Warlock demon - Spackle Thornberry",39.53,84.53,"Demon Trainer",5520},
    {"sw-914",1453,"Stormwind City","Class trainers","Warrior - Ander Germaine",80.19,61.26,"Warrior Trainer",914},
    {"sw-5480",1453,"Stormwind City","Class trainers","Warrior - Ilsa Corbin",80.41,59.8,"Warrior Trainer",5480},
    {"sw-5479",1453,"Stormwind City","Class trainers","Warrior - Wu Shen",80.55,59.87,"Warrior Trainer",5479},
    {"sw-11867",1453,"Stormwind City","Other trainers","Weapon Master - Woo Ping",63.88,69.09,"Weapon Master",11867},
    {"sw-5499",1453,"Stormwind City","Profession trainers","Alchemy - Lilyssia Nightbreeze",55.66,86.09,"Expert Alchemist",5499},
    {"sw-5500",1453,"Stormwind City","Profession trainers","Alchemy - Tel'Athir",55.46,85.65,"Journeyman Alchemist",5500},
    {"sw-7232",1453,"Stormwind City","Profession trainers","Blacksmithing - Borgus Steelhand",59.4,34.26,"Weapon Crafter",7232},
    {"sw-957",1453,"Stormwind City","Profession trainers","Blacksmithing - Dane Lindgren",64.12,37.02,"Journeyman Blacksmith",957},
    {"sw-5511",1453,"Stormwind City","Profession trainers","Blacksmithing - Therum Deepforge",63.66,37.01,"Expert Blacksmith",5511},
    {"sw-273077",1453,"Stormwind City","Profession trainers","Cooking - Judith Carol",78.34,53,"Cooking Trainer",273077},
    {"sw-5482",1453,"Stormwind City","Profession trainers","Cooking - Stephen Ryback",78.17,53.1,"Cooking Trainer",5482},
    {"sw-11068",1453,"Stormwind City","Profession trainers","Enchanting - Betty Quin",53.03,73.73,"Journeyman Enchanter",11068},
    {"sw-1317",1453,"Stormwind City","Profession trainers","Enchanting - Lucan Cordell",52.9,74.46,"Expert Enchanter",1317},
    {"sw-5518",1453,"Stormwind City","Profession trainers","Engineering - Lilliam Sparkspindle",62.09,30.31,"Expert Engineer",5518},
    {"sw-11026",1453,"Stormwind City","Profession trainers","Engineering - Sprite Jumpsprocket",61.88,30.56,"Journeyman Engineer",11026},
    {"sw-2327",1453,"Stormwind City","Profession trainers","First Aid - Shaina Fuller",53,44.68,"First Aid Trainer",2327},
    {"sw-5493",1453,"Stormwind City","Profession trainers","Fishing - Arnold Leland",54.99,69.65,"Fishing Trainer",5493},
    {"sw-5502",1453,"Stormwind City","Profession trainers","Herbalism - Shylamiir",31.5,62.61,"Herbalism Trainer",5502},
    {"sw-5566",1453,"Stormwind City","Profession trainers","Herbalism - Tannysa",54.29,84.1,"Herbalism Trainer",5566},
    {"sw-11096",1453,"Stormwind City","Profession trainers","Leatherworking - Randal Worth",72.14,62.85,"Journeyman Leatherworker",11096},
    {"sw-5564",1453,"Stormwind City","Profession trainers","Leatherworking - Simon Tanner",71.69,63,"Expert Leatherworker",5564},
    {"sw-5513",1453,"Stormwind City","Profession trainers","Mining - Gelman Stonehand",59.25,37.83,"Mining Trainer",5513},
    {"sw-1292",1453,"Stormwind City","Profession trainers","Skinning - Maris Granger",72.14,62.21,"Skinning Trainer",1292},
    {"sw-1346",1453,"Stormwind City","Profession trainers","Tailoring - Georgio Bolero",53.08,81.35,"Artisan Tailor",1346},
    {"sw-9584",1453,"Stormwind City","Profession trainers","Tailoring - Jalane Ayrole",40.35,84.62,"Master Shadoweave Tailor",9584},
    {"sw-1300",1453,"Stormwind City","Profession trainers","Tailoring - Lawrence Schneider",53.48,81.47,"Journeyman Tailor",1300},
    {"sw-5567",1453,"Stormwind City","Profession trainers","Tailoring - Sellandus",52.17,83.14,"Expert Tailor",5567},
    {"if-5115",1455,"Ironforge","Class trainers","Hunter - Daera Brightspear",70.97,89.8,"Hunter Trainer",5115},
    {"if-5116",1455,"Ironforge","Class trainers","Hunter - Olmin Burningbeard",70.89,83.61,"Hunter Trainer",5116},
    {"if-5117",1455,"Ironforge","Class trainers","Hunter - Regnus Thundergranite",69.87,82.9,"Hunter Trainer",5117},
    {"if-10090",1455,"Ironforge","Class trainers","Hunter pet - Belia Thundergranite",70.86,85.83,"Pet Trainer",10090},
    {"if-5144",1455,"Ironforge","Class trainers","Mage - Bink",27.25,8.3,"Mage Trainer",5144},
    {"if-7312",1455,"Ironforge","Class trainers","Mage - Dink",27.16,8.57,"Mage Trainer",7312},
    {"if-5145",1455,"Ironforge","Class trainers","Mage - Juli Stormkettle",26.3,6.77,"Mage Trainer",5145},
    {"if-5146",1455,"Ironforge","Class trainers","Mage - Nittlebur Sparkfizzle",25.93,6.17,"Mage Trainer",5146},
    {"if-2489",1455,"Ironforge","Class trainers","Mage portal - Milstaff Stormeye",25.5,7.07,"Portal Trainer",2489},
    {"if-5148",1455,"Ironforge","Class trainers","Paladin - Beldruk Doombrow",24.55,4.47,"Paladin Trainer",5148},
    {"if-5149",1455,"Ironforge","Class trainers","Paladin - Brandur Ironhammer",23.13,6.14,"Paladin Trainer",5149},
    {"if-5147",1455,"Ironforge","Class trainers","Paladin - Valgar Highforge",23.7,5.1,"Paladin Trainer",5147},
    {"if-5142",1455,"Ironforge","Class trainers","Priest - Braenna Flintcrag",24.42,9.17,"Priest Trainer",5142},
    {"if-11406",1455,"Ironforge","Class trainers","Priest - High Priest Rohan",24.73,8.16,"Priest Trainer",11406},
    {"if-258785",1455,"Ironforge","Class trainers","Priest - High Priestess Mims",24.59,10,"Priest Trainer",258785},
    {"if-5141",1455,"Ironforge","Class trainers","Priest - Theodrus Frostbeard",24.08,8.41,"Priest Trainer",5141},
    {"if-5143",1455,"Ironforge","Class trainers","Priest - Toldren Deepiron",25.21,10.76,"Priest Trainer",5143},
    {"if-5167",1455,"Ironforge","Class trainers","Rogue - Fenthwick",51.5,15.33,"Rogue Trainer",5167},
    {"if-5165",1455,"Ironforge","Class trainers","Rogue - Hulfdan Blackbeard",51.96,14.84,"Rogue Trainer",5165},
    {"if-5166",1455,"Ironforge","Class trainers","Rogue - Ormyr Flinteye",52.89,15.01,"Rogue Trainer",5166},
    {"if-258098",1455,"Ironforge","Class trainers","Shaman - Eldrun Stormbreaker",47.1,13.79,"Shaman Trainer",258098},
    {"if-5173",1455,"Ironforge","Class trainers","Warlock - Alexander Calder",50.08,7.45,"Warlock Trainer",5173},
    {"if-5172",1455,"Ironforge","Class trainers","Warlock - Briarthorn",50.35,5.66,"Warlock Trainer",5172},
    {"if-5171",1455,"Ironforge","Class trainers","Warlock - Thistleheart",51.09,6.61,"Warlock Trainer",5171},
    {"if-6382",1455,"Ironforge","Class trainers","Warlock demon - Jubahl Corpseseeker",52.7,6.08,"Demon Trainer",6382},
    {"if-5114",1455,"Ironforge","Class trainers","Warrior - Bilban Tosslespanner",65.9,88.41,"Warrior Trainer",5114},
    {"if-1901",1455,"Ironforge","Class trainers","Warrior - Kelstrum Stonebreaker",66.97,90.15,"Warrior Trainer",1901},
    {"if-5113",1455,"Ironforge","Class trainers","Warrior - Kelv Sternhammer",70.34,90.65,"Warrior Trainer",5113},
    {"if-2737",1455,"Ironforge","Other trainers","Trainer - Durtham Greldon",51.26,14.97,"Trainer",2737},
    {"if-13084",1455,"Ironforge","Other trainers","Weapon Master - Bixi Wobblebonk",62.23,89.62,"Weapon Master",13084},
    {"if-11865",1455,"Ironforge","Other trainers","Weapon Master - Buliwyf Stonehand",61.17,89.52,"Weapon Master",11865},
    {"if-5177",1455,"Ironforge","Profession trainers","Alchemy - Tally Berryfizz",66.62,55.69,"Expert Alchemist",5177},
    {"if-1246",1455,"Ironforge","Profession trainers","Alchemy - Vosur Brakthel",66.33,55.69,"Journeyman Alchemist",1246},
    {"if-4258",1455,"Ironforge","Profession trainers","Blacksmithing - Bengus Deepforge",52.55,41.46,"Artisan Blacksmith",4258},
    {"if-10277",1455,"Ironforge","Profession trainers","Blacksmithing - Groum Stonebeard",52.26,41.94,"Journeyman Blacksmith",10277},
    {"if-5164",1455,"Ironforge","Profession trainers","Blacksmithing - Grumnus Steelshaper",49.96,42.81,"Armor Crafter",5164},
    {"if-11146",1455,"Ironforge","Profession trainers","Blacksmithing - Ironus Coldsteel",50.33,43.56,"Special Weapon Crafter",11146},
    {"if-10276",1455,"Ironforge","Profession trainers","Blacksmithing - Rotgath Stonebeard",52.36,42.55,"Expert Blacksmith",10276},
    {"if-5159",1455,"Ironforge","Profession trainers","Cooking - Daryl Riknussun",60.08,36.43,"Cooking Trainer",5159},
    {"if-5157",1455,"Ironforge","Profession trainers","Enchanting - Gimble Thistlefuzz",59.77,45.45,"Expert Enchanter",5157},
    {"if-11065",1455,"Ironforge","Profession trainers","Enchanting - Thonys Pillarstone",60.27,45.37,"Journeyman Enchanter",11065},
    {"if-11028",1455,"Ironforge","Profession trainers","Engineering - Jemma Quikswitch",67.66,44.21,"Journeyman Engineer",11028},
    {"if-5174",1455,"Ironforge","Profession trainers","Engineering - Springspindle Fizzlegear",68.46,43.54,"Artisan Engineer",5174},
    {"if-7944",1455,"Ironforge","Profession trainers","Engineering - Tinkmaster Overspark",69.55,50.33,"Master Gnome Engineer",7944},
    {"if-11029",1455,"Ironforge","Profession trainers","Engineering - Trixie Quikswitch",67.48,42.91,"Expert Engineer",11029},
    {"if-5150",1455,"Ironforge","Profession trainers","First Aid - Nissa Firestone",55.09,58.26,"First Aid Trainer",5150},
    {"if-5161",1455,"Ironforge","Profession trainers","Fishing - Grimnur Stonebrand",48.07,6.91,"Fishing Trainer",5161},
    {"if-5137",1455,"Ironforge","Profession trainers","Herbalism - Reyna Stonebranch",55.9,59.13,"Herbalism Trainer",5137},
    {"if-5127",1455,"Ironforge","Profession trainers","Leatherworking - Fimble Finespindle",40.24,33.68,"Expert Leatherworker",5127},
    {"if-1466",1455,"Ironforge","Profession trainers","Leatherworking - Gretta Finespindle",38.81,32.88,"Journeyman Leatherworker",1466},
    {"if-4254",1455,"Ironforge","Profession trainers","Mining - Geofram Bouldertoe",50,26.29,"Mining Trainer",4254},
    {"if-6291",1455,"Ironforge","Profession trainers","Skinning - Balthus Stoneflayer",39.86,32.5,"Skinning Trainer",6291},
    {"if-5153",1455,"Ironforge","Profession trainers","Tailoring - Jormund Stonebrow",43.15,29.36,"Expert Tailor",5153},
    {"if-1703",1455,"Ironforge","Profession trainers","Tailoring - Uthrar Threx",43.82,27.86,"Journeyman Tailor",1703},
}

local byKey, page, checks, countText = {}, nil, {}
local categoryOrder = {["City destinations"]=1,["Class trainers"]=2,["Profession trainers"]=3,["Other trainers"]=4}
for i, row in ipairs(catalog) do
    local item = {key=row[1],mapID=row[2],city=row[3],category=row[4],name=row[5],
        x=row[6]/100,y=row[7]/100,detail=row[8],npcID=row[9]}
    item.menuLabel = (item.mapID == 1453 and "SW: " or "IF: ") .. item.name
    catalog[i], byKey[item.key] = item, item
end
table.sort(catalog, function(a,b)
    if a.mapID ~= b.mapID then return a.mapID < b.mapID end
    if a.category ~= b.category then return categoryOrder[a.category] < categoryOrder[b.category] end
    if a.name ~= b.name then return a.name < b.name end
    return a.key < b.key
end)
local function selections()
    if type(GroupCompassWaypointsDB) ~= "table" then GroupCompassWaypointsDB = {} end
    if type(GroupCompassWaypointsDB.permanent) ~= "table" then GroupCompassWaypointsDB.permanent = {} end
    return GroupCompassWaypointsDB.permanent
end
function permanent.All() return catalog end
function permanent.Find(key) return byKey[key] end
function permanent.Selected()
    local saved, selected = selections(), {}
    for _, item in ipairs(catalog) do if saved[item.key] == true then selected[#selected+1] = item end end
    return selected
end
function permanent.IsSelected(key) return byKey[key] ~= nil and selections()[key] == true end
function permanent.Refresh()
    local saved, count = selections(), 0
    for _, item in ipairs(catalog) do
        local selected = saved[item.key] == true
        if selected then count = count + 1 end
        if checks[item.key] then checks[item.key]:SetChecked(selected) end
    end
    if countText then countText:SetText(count .. " of " .. #catalog .. " selected for the right-click menu") end
end
local function changed()
    permanent.Refresh()
    if addon.RouteMenu and addon.RouteMenu.Refresh then addon.RouteMenu.Refresh() end
end
function permanent.Set(key, selected)
    if not byKey[key] or type(selected) ~= "boolean" then return false end
    selections()[key] = selected or nil
    changed(); return true
end
function permanent.SetAll(selected)
    if type(selected) ~= "boolean" then return false end
    local saved = selections()
    for key in pairs(saved) do saved[key] = nil end
    if selected then for _, item in ipairs(catalog) do saved[item.key] = true end end
    changed(); return true
end
function permanent.BuildPage(parent)
    if page then return page:GetHeight() end
    page = parent
    local function label(value, x, y, font)
        local text = page:CreateFontString(nil,"OVERLAY",font or "GameFontHighlightSmall")
        text:SetPoint("TOPLEFT",x,y); text:SetWidth(440); text:SetJustifyH("LEFT"); text:SetText(value)
        return text
    end
    label("Permanent waypoints",24,-18,"GameFontNormalLarge")
    local help = label("Check a location to show it in the right-click quick menu. Navigate works even when unchecked. Selections are saved for this character; nothing is added to TomTom.",24,-46)
    help:SetHeight(52)
    local function button(title,x,action)
        local control = CreateFrame("Button",nil,page,"UIPanelButtonTemplate")
        control:SetPoint("TOPLEFT",x,-106);control:SetSize(110,24);control:SetText(title);control:SetScript("OnClick",action)
    end
    button("Select all",24,function()permanent.SetAll(true)end)
    button("None",144,function()permanent.SetAll(false)end)
    countText = label("",24,-142)
    local y, city, category = -176
    for _, item in ipairs(permanent.All()) do
        if city ~= item.city then
            if city then y=y-12 end
            label(item.city,24,y,"GameFontNormalLarge");y=y-30;city,category=item.city,nil
        end
        if category ~= item.category then
            label(item.category,24,y,"GameFontNormal");y=y-26;category=item.category
        end
        local point = item
        local check = CreateFrame("CheckButton",nil,page,"UICheckButtonTemplate")
        check:SetSize(24,24);check:SetPoint("TOPLEFT",24,y-26)
        check:SetScript("OnClick",function(self)permanent.Set(point.key,self:GetChecked()==true)end)
        local function showTooltip(self)
            GameTooltip:SetOwner(self,"ANCHOR_RIGHT");GameTooltip:SetText(point.name)
            GameTooltip:AddLine(string.format("%s - %.2f, %.2f",point.city,point.x*100,point.y*100),1,1,1)
            GameTooltip:AddLine(point.detail,1,1,1,true)
            GameTooltip:AddLine("Check to show in the quick waypoint menu. Built-in Forever reference; some services have level or skill requirements.",1,1,1,true)
            GameTooltip:Show()
        end
        check:SetScript("OnEnter",showTooltip)
        local function hideTooltip(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end
        check:SetScript("OnLeave",hideTooltip);check:SetScript("OnHide",hideTooltip)
        local name = label(string.format("%s - %.1f, %.1f",point.name,point.x*100,point.y*100),24,y-2,"GameFontHighlight")
        name:SetWidth(450); name:SetHeight(18); name:SetWordWrap(false)
        label("Quick menu",54,y-32)
        local navigate = CreateFrame("Button",nil,page,"UIPanelButtonTemplate")
        navigate:SetPoint("TOPLEFT",150,y-26);navigate:SetSize(82,24);navigate:SetText("Navigate")
        navigate:SetScript("OnClick",function()
            local _, message = addon.Routing.SelectSource("permanent",point.key)
            print("BlizzVision: " .. message)
        end)
        navigate:SetScript("OnEnter",showTooltip)
        navigate:SetScript("OnLeave",hideTooltip);navigate:SetScript("OnHide",hideTooltip)
        checks[point.key]=check;y=y-60
    end
    page:SetHeight(-y+24);page:SetScript("OnShow",permanent.Refresh);permanent.Refresh()
    return -y+24
end
