-- =========================================================================
--   BLOX FRUITS FULL AUTOFARM HUB (1, 2, 3 SEA) | REAL EXECUTOR EDITION
-- =========================================================================

local env = getgenv and getgenv() or _G
if env.FullBFHubCleanup then
    pcall(env.FullBFHubCleanup)
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local lp = Players.LocalPlayer
local pGui = lp:WaitForChild("PlayerGui")

-- Очистка старых копий UI
for _, v in ipairs(pGui:GetChildren()) do
    if v.Name == "FullBFHubUI" then
        v:Destroy()
    end
end

-- === ПОЛНАЯ БАЗА МОБОВ И КВЕСТОВ (1, 2 И 3 МОРЕ) ===
local QuestsData = {
    -- 1 МОРЕ (1 - 650)
    {sea = 1, lvl = 1,    mob = "Bandit",            quest = "BanditQuest1",      qLvl = 1, pos = Vector3.new(1059, 17, 1545)},
    {sea = 1, lvl = 10,   mob = "Monkey",            quest = "JungleQuest",       qLvl = 1, pos = Vector3.new(-1598, 37, 153)},
    {sea = 1, lvl = 15,   mob = "Gorilla",           quest = "JungleQuest",       qLvl = 2, pos = Vector3.new(-1598, 37, 153)},
    {sea = 1, lvl = 30,   mob = "Pirate",            quest = "BuggyQuest1",       qLvl = 1, pos = Vector3.new(-1141, 5, 3831)},
    {sea = 1, lvl = 40,   mob = "Brute",             quest = "BuggyQuest1",       qLvl = 2, pos = Vector3.new(-1141, 5, 3831)},
    {sea = 1, lvl = 60,   mob = "Desert Bandit",     quest = "DesertQuest",       qLvl = 1, pos = Vector3.new(894, 7, 4392)},
    {sea = 1, lvl = 75,   mob = "Desert Officer",    quest = "DesertQuest",       qLvl = 2, pos = Vector3.new(894, 7, 4392)},
    {sea = 1, lvl = 90,   mob = "Snow Bandit",       quest = "SnowQuest",         qLvl = 1, pos = Vector3.new(1389, 88, -1298)},
    {sea = 1, lvl = 100,  mob = "Snowman",           quest = "SnowQuest",         qLvl = 2, pos = Vector3.new(1389, 88, -1298)},
    {sea = 1, lvl = 120,  mob = "Chief Petty Officer",quest = "MarineQuest2",     qLvl = 1, pos = Vector3.new(-5039, 29, 4324)},
    {sea = 1, lvl = 150,  mob = "Sky Bandit",        quest = "SkyQuest",          qLvl = 1, pos = Vector3.new(-4839, 718, -2619)},
    {sea = 1, lvl = 175,  mob = "Dark Master",       quest = "SkyQuest",          qLvl = 2, pos = Vector3.new(-4839, 718, -2619)},
    {sea = 1, lvl = 190,  mob = "Prisoner",          quest = "PrisonerQuest",     qLvl = 1, pos = Vector3.new(5308, 2, 475)},
    {sea = 1, lvl = 210,  mob = "Dangerous Prisoner",quest = "PrisonerQuest",     qLvl = 2, pos = Vector3.new(5308, 2, 475)},
    {sea = 1, lvl = 250,  mob = "Toga Warrior",      quest = "ColosseumQuest",    qLvl = 1, pos = Vector3.new(-1580, 8, -2986)},
    {sea = 1, lvl = 275,  mob = "Gladiator",         quest = "ColosseumQuest",    qLvl = 2, pos = Vector3.new(-1580, 8, -2986)},
    {sea = 1, lvl = 300,  mob = "Military Soldier",  quest = "MagmaQuest",        qLvl = 1, pos = Vector3.new(-5313, 12, 8515)},
    {sea = 1, lvl = 325,  mob = "Military Spy",      quest = "MagmaQuest",        qLvl = 2, pos = Vector3.new(-5313, 12, 8515)},
    {sea = 1, lvl = 375,  mob = "Fishman Warrior",   quest = "FishmanQuest",      qLvl = 1, pos = Vector3.new(61122, 19, 1569)},
    {sea = 1, lvl = 400,  mob = "Fishman Commando",  quest = "FishmanQuest",      qLvl = 2, pos = Vector3.new(61122, 19, 1569)},
    {sea = 1, lvl = 450,  mob = "God's Guard",       quest = "SkyExp1Quest",      qLvl = 1, pos = Vector3.new(-4721, 845, -1949)},
    {sea = 1, lvl = 475,  mob = "Shanda",            quest = "SkyExp1Quest",      qLvl = 2, pos = Vector3.new(-7859, 5545, -381)},
    {sea = 1, lvl = 525,  mob = "Royal Squad",       quest = "SkyExp2Quest",      qLvl = 1, pos = Vector3.new(-7906, 5635, -1411)},
    {sea = 1, lvl = 550,  mob = "Royal Soldier",     quest = "SkyExp2Quest",      qLvl = 2, pos = Vector3.new(-7906, 5635, -1411)},
    {sea = 1, lvl = 625,  mob = "Galley Pirate",     quest = "FountainQuest",     qLvl = 1, pos = Vector3.new(5259, 39, 4050)},
    {sea = 1, lvl = 650,  mob = "Galley Captain",    quest = "FountainQuest",     qLvl = 2, pos = Vector3.new(5259, 39, 4050)},

    -- 2 МОРЕ (700 - 1450)
    {sea = 2, lvl = 700,  mob = "Raider",            quest = "Area1Quest",        qLvl = 1, pos = Vector3.new(-425, 73, 1836)},
    {sea = 2, lvl = 725,  mob = "Mercenary",         quest = "Area1Quest",        qLvl = 2, pos = Vector3.new(-425, 73, 1836)},
    {sea = 2, lvl = 775,  mob = "Swan Pirate",       quest = "Area2Quest",        qLvl = 1, pos = Vector3.new(635, 73, 918)},
    {sea = 2, lvl = 800,  mob = "Factory Staff",     quest = "Area2Quest",        qLvl = 2, pos = Vector3.new(635, 73, 918)},
    {sea = 2, lvl = 875,  mob = "Marine Lieutenant", quest = "MarineQuest3",      qLvl = 1, pos = Vector3.new(-2440, 73, -3216)},
    {sea = 2, lvl = 900,  mob = "Marine Captain",    quest = "MarineQuest3",      qLvl = 2, pos = Vector3.new(-2440, 73, -3216)},
    {sea = 2, lvl = 950,  mob = "Zombie",            quest = "ZombieQuest",       qLvl = 1, pos = Vector3.new(-5495, 48, -794)},
    {sea = 2, lvl = 975,  mob = "Vampire",           quest = "ZombieQuest",       qLvl = 2, pos = Vector3.new(-5495, 48, -794)},
    {sea = 2, lvl = 1000, mob = "Snow Trooper",      quest = "SnowMountainQuest", qLvl = 1, pos = Vector3.new(607, 401, -5371)},
    {sea = 2, lvl = 1050, mob = "Winter Warrior",    quest = "SnowMountainQuest", qLvl = 2, pos = Vector3.new(607, 401, -5371)},
    {sea = 2, lvl = 1100, mob = "Lab Subordinate",   quest = "IceSideQuest",      qLvl = 1, pos = Vector3.new(-6061, 16, -4904)},
    {sea = 2, lvl = 1125, mob = "Horned Warrior",    quest = "IceSideQuest",      qLvl = 2, pos = Vector3.new(-6061, 16, -4904)},
    {sea = 2, lvl = 1175, mob = "Magma Ninja",       quest = "FireSideQuest",     qLvl = 1, pos = Vector3.new(-5429, 16, -5297)},
    {sea = 2, lvl = 1200, mob = "Lava Pirate",       quest = "FireSideQuest",     qLvl = 2, pos = Vector3.new(-5429, 16, -5297)},
    {sea = 2, lvl = 1250, mob = "Ship Deckhand",     quest = "ShipQuest1",        qLvl = 1, pos = Vector3.new(1040, 125, 32911)},
    {sea = 2, lvl = 1275, mob = "Ship Engineer",     quest = "ShipQuest1",        qLvl = 2, pos = Vector3.new(1040, 125, 32911)},
    {sea = 2, lvl = 1300, mob = "Ship Steward",      quest = "ShipQuest2",        qLvl = 1, pos = Vector3.new(971, 125, 33245)},
    {sea = 2, lvl = 1325, mob = "Ship Officer",      quest = "ShipQuest2",        qLvl = 2, pos = Vector3.new(971, 125, 33245)},
    {sea = 2, lvl = 1350, mob = "Arctic Warrior",    quest = "FrostQuest",        qLvl = 1, pos = Vector3.new(5668, 28, -6484)},
    {sea = 2, lvl = 1375, mob = "Snow Lurker",       quest = "FrostQuest",        qLvl = 2, pos = Vector3.new(5668, 28, -6484)},
    {sea = 2, lvl = 1425, mob = "Sea Soldier",       quest = "ForgottenQuest",    qLvl = 1, pos = Vector3.new(-3056, 240, -10145)},
    {sea = 2, lvl = 1450, mob = "Water Fighter",     quest = "ForgottenQuest",    qLvl = 2, pos = Vector3.new(-3056, 240, -10145)},

    -- 3 МОРЕ (1500 - 2550)
    {sea = 3, lvl = 1500, mob = "Pirate Millionaire",quest = "PiratePortQuest",   qLvl = 1, pos = Vector3.new(-290, 44, 5580)},
    {sea = 3, lvl = 1525, mob = "Pistol Billionaire",quest = "PiratePortQuest",   qLvl = 2, pos = Vector3.new(-290, 44, 5580)},
    {sea = 3, lvl = 1575, mob = "Dragon Crew Warrior",quest = "AmazonQuest",      qLvl = 1, pos = Vector3.new(5832, 52, -1105)},
    {sea = 3, lvl = 1600, mob = "Dragon Crew Archer",quest = "AmazonQuest",       qLvl = 2, pos = Vector3.new(5832, 52, -1105)},
    {sea = 3, lvl = 1625, mob = "Female Islander",   quest = "AmazonQuest2",      qLvl = 1, pos = Vector3.new(5446, 602, 749)},
    {sea = 3, lvl = 1650, mob = "Giant Islander",    quest = "AmazonQuest2",      qLvl = 2, pos = Vector3.new(5446, 602, 749)},
    {sea = 3, lvl = 1700, mob = "Marine Commodore",  quest = "MarineTreeIsland",  qLvl = 1, pos = Vector3.new(2180, 29, -6737)},
    {sea = 3, lvl = 1725, mob = "Marine Rear Admiral",quest = "MarineTreeIsland", qLvl = 2, pos = Vector3.new(2180, 29, -6737)},
    {sea = 3, lvl = 1775, mob = "Fishman Raider",    quest = "DeepForestIsland3", qLvl = 1, pos = Vector3.new(-10581, 332, -8758)},
    {sea = 3, lvl = 1800, mob = "Fishman Captain",   quest = "DeepForestIsland3", qLvl = 2, pos = Vector3.new(-10581, 332, -8758)},
    {sea = 3, lvl = 1825, mob = "Forest Pirate",     quest = "DeepForestIsland",  qLvl = 1, pos = Vector3.new(-13234, 332, -7625)},
    {sea = 3, lvl = 1850, mob = "Mythological Pirate",quest = "DeepForestIsland", qLvl = 2, pos = Vector3.new(-13234, 332, -7625)},
    {sea = 3, lvl = 1900, mob = "Jungle Pirate",     quest = "DeepForestIsland2", qLvl = 1, pos = Vector3.new(-12680, 390, -9902)},
    {sea = 3, lvl = 1925, mob = "Musketeer Pirate",  quest = "DeepForestIsland2", qLvl = 2, pos = Vector3.new(-12680, 390, -9902)},
    {sea = 3, lvl = 1975, mob = "Reborn Skeleton",   quest = "HauntedQuest1",     qLvl = 1, pos = Vector3.new(-9479, 142, 5566)},
    {sea = 3, lvl = 2000, mob = "Living Zombie",     quest = "HauntedQuest1",     qLvl = 2, pos = Vector3.new(-9479, 142, 5566)},
    {sea = 3, lvl = 2025, mob = "Demonic Soul",      quest = "HauntedQuest2",     qLvl = 1, pos = Vector3.new(-9516, 172, 6078)},
    {sea = 3, lvl = 2050, mob = "Posessed Mummy",    quest = "HauntedQuest2",     qLvl = 2, pos = Vector3.new(-9516, 172, 6078)},
    {sea = 3, lvl = 2075, mob = "Peanut Scout",      quest = "NutsIslandQuest",   qLvl = 1, pos = Vector3.new(-2104, 38, -10194)},
    {sea = 3, lvl = 2100, mob = "Peanut President",  quest = "NutsIslandQuest",   qLvl = 2, pos = Vector3.new(-2104, 38, -10194)},
    {sea = 3, lvl = 2125, mob = "Ice Cream Chef",    quest = "IceCreamIslandQuest",qLvl = 1, pos = Vector3.new(-820, 66, -10965)},
    {sea = 3, lvl = 2150, mob = "Ice Cream Commander",quest = "IceCreamIslandQuest",qLvl = 2, pos = Vector3.new(-820, 66, -10965)},
    {sea = 3, lvl = 2200, mob = "Cookie Crafter",    quest = "CakeQuest1",        qLvl = 1, pos = Vector3.new(-2021, 38, -12028)},
    {sea = 3, lvl = 2225, mob = "Cake Guard",        quest = "CakeQuest1",        qLvl = 2, pos = Vector3.new(-2021, 38, -12028)},
    {sea = 3, lvl = 2250, mob = "Baking Staff",      quest = "CakeQuest2",        qLvl = 1, pos = Vector3.new(-1927, 38, -12842)},
    {sea = 3, lvl = 2275, mob = "Head Baker",        quest = "CakeQuest2",        qLvl = 2, pos = Vector3.new(-1927, 38, -12842)},
    {sea = 3, lvl = 2300, mob = "Cocoa Warrior",     quest = "ChocQuest1",        qLvl = 1, pos = Vector3.new(233, 25, -12201)},
    {sea = 3, lvl = 2325, mob = "Chocolate Bar Battler",quest = "ChocQuest1",     qLvl = 2, pos = Vector3.new(233, 25, -12201)},
    {sea = 3, lvl = 2350, mob = "Sweet Thief",       quest = "ChocQuest2",        qLvl = 1, pos = Vector3.new(150, 25, -12774)},
    {sea = 3, lvl = 2375, mob = "Candy Rebel",       quest = "ChocQuest2",        qLvl = 2, pos = Vector3.new(150, 25, -12774)},
    {sea = 3, lvl = 2400, mob = "Candy Pirate",      quest = "CandyQuest1",       qLvl = 1, pos = Vector3.new(-1150, 20, -14446)},
    {sea = 3, lvl = 2425, mob = "Snow Demon",        quest = "CandyQuest1",       qLvl = 2, pos = Vector3.new(-1150, 20, -14446)},
    {sea = 3, lvl = 2450, mob = "Isle Outlaw",       quest = "TikiQuest1",        qLvl = 1, pos = Vector3.new(-16547, 56, -173)},
    {sea = 3, lvl = 2475, mob = "Island Boy",        quest = "TikiQuest1",        qLvl = 2, pos = Vector3.new(-16547, 56, -173)},
    {sea = 3, lvl = 2500, mob = "Sun-kissed Warrior",quest = "TikiQuest2",        qLvl = 1, pos = Vector3.new(-16539, 56, 1051)},
    {sea = 3, lvl = 2525, mob = "Isle Champion",     quest = "TikiQuest2",        qLvl = 2, pos = Vector3.new(-16539, 56, 1051)}
}

local state = {
    alive = true,
    farming = false,
    autoLevel = true,
    minimized = false,
    idx = 1,
    weapon = "",
    statTarget = "None",
    activeTween = nil
}

local function getBestQuestIndex()
    local dataFolder = lp:FindFirstChild("Data")
    local myLvl = dataFolder and dataFolder:FindFirstChild("Level") and dataFolder.Level.Value or 1
    local bestIdx = 1
    for i, q in ipairs(QuestsData) do
        if myLvl >= q.lvl then
            bestIdx = i
        else
            break
        end
    end
    return bestIdx
end

state.idx = getBestQuestIndex()

for _, v in ipairs(lp.Backpack:GetChildren()) do
    if v:IsA("Tool") then state.weapon = v.Name break end
end
if state.weapon == "" and lp.Character then
    local t = lp.Character:FindFirstChildOfClass("Tool")
    if t then state.weapon = t.Name end
end

local function stopPhysics()
    if state.activeTween then
        pcall(function() state.activeTween:Cancel() end)
        state.activeTween = nil
    end
    local c = lp.Character
    if c then
        local r = c:FindFirstChild("HumanoidRootPart")
        local h = c:FindFirstChildOfClass("Humanoid")
        if r then
            if r:FindFirstChild("BF_FlyVel") then r.BF_FlyVel:Destroy() end
            r.Velocity = Vector3.zero
            r.RotVelocity = Vector3.zero
            r.CanCollide = true
        end
        if h then
            h.AutoRotate = true
            h.PlatformStand = false
        end
        for _, name in ipairs({"UpperTorso", "LowerTorso", "Torso", "Head"}) do
            local p = c:FindFirstChild(name)
            if p and p:IsA("BasePart") then p.CanCollide = true end
        end
    end
end

local noclipConn, afkConn
env.FullBFHubCleanup = function()
    state.alive = false
    state.farming = false
    if noclipConn then noclipConn:Disconnect() end
    if afkConn then afkConn:Disconnect() end
    stopPhysics()
    if pGui:FindFirstChild("FullBFHubUI") then
        pGui.FullBFHubUI:Destroy()
    end
end

afkConn = lp.Idled:Connect(function()
    if state.alive then
        VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        task.wait(1)
        VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "FullBFHubUI"
gui.ResetOnSpawn = false
gui.Parent = pGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 330, 0, 295)
mainFrame.Position = UDim2.new(0.5, -165, 0.25, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = gui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke", mainFrame)
stroke.Color = Color3.fromRGB(55, 60, 75)
stroke.Thickness = 1.5

local header = Instance.new("Frame", mainFrame)
header.Size = UDim2.new(1, 0, 0, 34)
header.BackgroundColor3 = Color3.fromRGB(32, 35, 45)
header.BorderSizePixel = 0
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Blox Fruits Hub | All Seas"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left

local minBtn = Instance.new("TextButton", header)
minBtn.Size = UDim2.new(0, 28, 0, 28)
minBtn.Position = UDim2.new(1, -60, 0, 3)
minBtn.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -30, 0, 3)
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
closeBtn.MouseButton1Click:Connect(env.FullBFHubCleanup)

local content = Instance.new("Frame", mainFrame)
content.Size = UDim2.new(1, 0, 1, -34)
content.Position = UDim2.new(0, 0, 0, 34)
content.BackgroundTransparency = 1

minBtn.MouseButton1Click:Connect(function()
    state.minimized = not state.minimized
    content.Visible = not state.minimized
    mainFrame.Size = state.minimized and UDim2.new(0, 330, 0, 34) or UDim2.new(0, 330, 0, 295)
    minBtn.Text = state.minimized and "+" or "-"
end)

local function makeButton(text, pos, size, color)
    local b = Instance.new("TextButton", content)
    b.Text = text
    b.Position = pos
    b.Size = size
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 12
    b.BorderSizePixel = 0
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end

local mobDisplay = Instance.new("TextLabel", content)
mobDisplay.Size = UDim2.new(0.94, 0, 0, 36)
mobDisplay.Position = UDim2.new(0.03, 0, 0, 10)
mobDisplay.BackgroundColor3 = Color3.fromRGB(30, 33, 42)
mobDisplay.TextColor3 = Color3.fromRGB(90, 210, 255)
mobDisplay.Font = Enum.Font.GothamBold
mobDisplay.TextSize = 13
Instance.new("UICorner", mobDisplay).CornerRadius = UDim.new(0, 6)

local function refreshUI()
    local q = QuestsData[state.idx]
    mobDisplay.Text = string.format("[%d Море | %d ур.] %s", q.sea, q.lvl, q.mob)
end
refreshUI()

local prevBtn = makeButton("< Ур. ниже", UDim2.new(0.03, 0, 0, 54), UDim2.new(0.30, 0, 0, 30), Color3.fromRGB(45, 48, 60))
local autoLvlBtn = makeButton("Авто-Ур: ВКЛ", UDim2.new(0.35, 0, 0, 54), UDim2.new(0.30, 0, 0, 30), Color3.fromRGB(45, 110, 180))
local nextBtn = makeButton("Ур. выше >", UDim2.new(0.67, 0, 0, 54), UDim2.new(0.30, 0, 0, 30), Color3.fromRGB(45, 48, 60))

prevBtn.MouseButton1Click:Connect(function()
    state.autoLevel = false
    autoLvlBtn.Text = "Авто-Ур: ВЫКЛ"
    autoLvlBtn.BackgroundColor3 = Color3.fromRGB(45, 48, 60)
    state.idx = state.idx > 1 and state.idx - 1 or #QuestsData
    stopPhysics()
    refreshUI()
end)

nextBtn.MouseButton1Click:Connect(function()
    state.autoLevel = false
    autoLvlBtn.Text = "Авто-Ур: ВЫКЛ"
    autoLvlBtn.BackgroundColor3 = Color3.fromRGB(45, 48, 60)
    state.idx = state.idx < #QuestsData and state.idx + 1 or 1
    stopPhysics()
    refreshUI()
end)

autoLvlBtn.MouseButton1Click:Connect(function()
    state.autoLevel = not state.autoLevel
    autoLvlBtn.Text = state.autoLevel and "Авто-Ур: ВКЛ" or "Авто-Ур: ВЫКЛ"
    autoLvlBtn.BackgroundColor3 = state.autoLevel and Color3.fromRGB(45, 110, 180) or Color3.fromRGB(45, 48, 60)
    if state.autoLevel then
        state.idx = getBestQuestIndex()
        stopPhysics()
        refreshUI()
    end
end)

local weaponBtn = makeButton("Оружие: " .. (state.weapon ~= "" and state.weapon or "Нажмите для выбора"), UDim2.new(0.03, 0, 0, 92), UDim2.new(0.94, 0, 0, 32), Color3.fromRGB(45, 48, 60))
weaponBtn.TextColor3 = Color3.fromRGB(255, 215, 100)
weaponBtn.MouseButton1Click:Connect(function()
    local tools = {}
    for _, v in ipairs(lp.Backpack:GetChildren()) do
        if v:IsA("Tool") then table.insert(tools, v.Name) end
    end
    if lp.Character then
        local t = lp.Character:FindFirstChildOfClass("Tool")
        if t then table.insert(tools, t.Name) end
    end
    if #tools > 0 then
        local nextI = (table.find(tools, state.weapon) or 0) % #tools + 1
        state.weapon = tools[nextI]
        weaponBtn.Text = "Оружие: " .. state.weapon
    else
        weaponBtn.Text = "Оружие не найдено в рюкзаке!"
    end
end)

local statOptions = {"None", "Melee", "Defense", "Sword", "Blox Fruit"}
local statBtn = makeButton("Авто-Статы: Выключено", UDim2.new(0.03, 0, 0, 132), UDim2.new(0.94, 0, 0, 32), Color3.fromRGB(45, 48, 60))

