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
