local env = getgenv and getgenv() or _G
if env.FullBFHubCleanup then pcall(env.FullBFHubCleanup) end

local plrs = game:GetService("Players")
local ts = game:GetService("TweenService")
local rs = game:GetService("RunService")
local vu = game:GetService("VirtualUser")
local rep = game:GetService("ReplicatedStorage")

local lp = plrs.LocalPlayer
local pGui = lp:WaitForChild("PlayerGui")

for _, v in ipairs(pGui:GetChildren()) do
    if v.Name == "FullBFUI" then v:Destroy() end
end

local Data = {
    {1,1,"Bandit","BanditQuest1",1,1059,17,1545},{1,10,"Monkey","JungleQuest",1,-1598,37,153},
    {1,15,"Gorilla","JungleQuest",2,-1598,37,153},{1,30,"Pirate","BuggyQuest1",1,-1141,5,3831},
    {1,40,"Brute","BuggyQuest1",2,-1141,5,3831},{1,60,"Desert Bandit","DesertQuest",1,894,7,4392},
    {1,75,"Desert Officer","DesertQuest",2,894,7,4392},{1,90,"Snow Bandit","SnowQuest",1,1389,88,-1298},
    {1,100,"Snowman","SnowQuest",2,1389,88,-1298},{1,120,"Chief Petty Officer","MarineQuest2",1,-5039,29,4324},
    {1,150,"Sky Bandit","SkyQuest",1,-4839,718,-2619},{1,175,"Dark Master","SkyQuest",2,-4839,718,-2619},
    {1,190,"Prisoner","PrisonerQuest",1,5308,2,475},{1,210,"Dangerous Prisoner","PrisonerQuest",2,5308,2,475},
    {1,250,"Toga Warrior","ColosseumQuest",1,-1580,8,-2986},{1,275,"Gladiator","ColosseumQuest",2,-1580,8,-2986},
    {1,300,"Military Soldier","MagmaQuest",1,-5313,12,8515},{1,325,"Military Spy","MagmaQuest",2,-5313,12,8515},
    {1,375,"Fishman Warrior","FishmanQuest",1,61122,19,1569},{1,400,"Fishman Commando","FishmanQuest",2,61122,19,1569},
    {1,450,"God's Guard","SkyExp1Quest",1,-4721,845,-1949},{1,475,"Shanda","SkyExp1Quest",2,-7859,5545,-381},
    {1,525,"Royal Squad","SkyExp2Quest",1,-7906,5635,-1411},{1,550,"Royal Soldier","SkyExp2Quest",2,-7906,5635,-1411},
    {1,625,"Galley Pirate","FountainQuest",1,5259,39,4050},{1,650,"Galley Captain","FountainQuest",2,5259,39,4050},
    {2,700,"Raider","Area1Quest",1,-425,73,1836},{2,725,"Mercenary","Area1Quest",2,-425,73,1836},
    {2,775,"Swan Pirate","Area2Quest",1,635,73,918},{2,800,"Factory Staff","Area2Quest",2,635,73,918},
    {2,875,"Marine Lieutenant","MarineQuest3",1,-2440,73,-3216},{2,900,"Marine Captain","MarineQuest3",2,-2440,73,-3216},
    {2,950,"Zombie","ZombieQuest",1,-5495,48,-794},{2,975,"Vampire","ZombieQuest",2,-5495,48,-794},
    {2,1000,"Snow Trooper","SnowMountainQuest",1,607,401,-5371},{2,1050,"Winter Warrior","SnowMountainQuest",2,607,401,-5371},
    {2,1100,"Lab Subordinate","IceSideQuest",1,-6061,16,-4904},{2,1125,"Horned Warrior","IceSideQuest",2,-6061,16,-4904},
    {2,1175,"Magma Ninja","FireSideQuest",1,-5429,16,-5297},{2,1200,"Lava Pirate","FireSideQuest",2,-5429,16,-5297},
    {2,1250,"Ship Deckhand","ShipQuest1",1,1040,125,32911},{2,1275,"Ship Engineer","ShipQuest1",2,1040,125,32911},
    {2,1300,"Ship Steward","ShipQuest2",1,971,125,33245},{2,1325,"Ship Officer","ShipQuest2",2,971,125,33245},
    {2,1350,"Arctic Warrior","FrostQuest",1,5668,28,-6484},{2,1375,"Snow Lurker","FrostQuest",2,5668,28,-6484},
    {2,1425,"Sea Soldier","ForgottenQuest",1,-3056,240,-10145},{2,1450,"Water Fighter","ForgottenQuest",2,-3056,240,-10145},
    {3,1500,"Pirate Millionaire","PiratePortQuest",1,-290,44,5580},{3,1525,"Pistol Billionaire","PiratePortQuest",2,-290,44,5580},
    {3,1575,"Dragon Crew Warrior","AmazonQuest",1,5832,52,-1105},{3,1600,"Dragon Crew Archer","AmazonQuest",2,5832,52,-1105},
    {3,1625,"Female Islander","AmazonQuest2",1,5446,602,749},{3,1650,"Giant Islander","AmazonQuest2",2,5446,602,749},
    {3,1700,"Marine Commodore","MarineTreeIsland",1,2180,29,-6737},{3,1725,"Marine Rear Admiral","MarineTreeIsland",2,2180,29,-6737},
    {3,1775,"Fishman Raider","DeepForestIsland3",1,-10581,332,-8758},{3,1800,"Fishman Captain","DeepForestIsland3",2,-10581,332,-8758},
    {3,1825,"Forest Pirate","DeepForestIsland",1,-13234,332,-7625},{3,1850,"Mythological Pirate","DeepForestIsland",2,-13234,332,-7625},
    {3,1900,"Jungle Pirate","DeepForestIsland2",1,-12680,390,-9902},{3,1925,"Musketeer Pirate","DeepForestIsland2",2,-12680,390,-9902},
    {3,1975,"Reborn Skeleton","HauntedQuest1",1,-9479,142,5566},{3,2000,"Living Zombie","HauntedQuest1",2,-9479,142,5566},
    {3,2025,"Demonic Soul","HauntedQuest2",1,-9516,172,6078},{3,2050,"Posessed Mummy","HauntedQuest2",2,-9516,172,6078},
    {3,2075,"Peanut Scout","NutsIslandQuest",1,-2104,38,-10194},{3,2100,"Peanut President","NutsIslandQuest",2,-2104,38,-10194},
    {3,2125,"Ice Cream Chef","IceCreamIslandQuest",1,-820,66,-10965},{3,2150,"Ice Cream Commander","IceCreamIslandQuest",2,-820,66,-10965},
    {3,2200,"Cookie Crafter","CakeQuest1",1,-2021,38,-12028},{3,2225,"Cake Guard","CakeQuest1",2,-2021,38,-12028},
    {3,2250,"Baking Staff","CakeQuest2",1,-1927,38,-12842},{3,2275,"Head Baker","CakeQuest2",2,-1927,38,-12842},
    {3,2300,"Cocoa Warrior","ChocQuest1",1,233,25,-12201},{3,2325,"Chocolate Bar Battler","ChocQuest1",2,233,25,-12201},
    {3,2350,"Sweet Thief","ChocQuest2",1,150,25,-12774},{3,2375,"Candy Rebel","ChocQuest2",2,150,25,-12774},
    {3,2400,"Candy Pirate","CandyQuest1",1,-1150,20,-14446},{3,2425,"Snow Demon","CandyQuest1",2,-1150,20,-14446},
    {3,2450,"Isle Outlaw","TikiQuest1",1,-16547,56,-173},{3,2475,"Island Boy","TikiQuest1",2,-16547,56,-173},
    {3,2500,"Sun-kissed Warrior","TikiQuest2",1,-16539,56,1051},{3,2525,"Isle Champion","TikiQuest2",2,-16539,56,1051}
}

local st = {alive = true, farm = false, auto = true, min = false, idx = 1, wpn = "", tw = nil}

local function bestIdx()
    local df = lp:FindFirstChild("Data")
    local lvl = df and df:FindFirstChild("Level") and df.Level.Value or 1
    local b = 1
    for i, q in ipairs(Data) do if lvl >= q[2] then b = i else break end end
    return b
end
st.idx = bestIdx()

for _, v in ipairs(lp.Backpack:GetChildren()) do if v:IsA("Tool") then st.wpn = v.Name break end end
if st.wpn == "" and lp.Character and lp.Character:FindFirstChildOfClass("Tool") then st.wpn = lp.Character:FindFirstChildOfClass("Tool").Name end

local function stopPhys()
    if st.tw then pcall(function() st.tw:Cancel() end) st.tw = nil end
    local c = lp.Character
    if c then
        local r, h = c:FindFirstChild("HumanoidRootPart"), c:FindFirstChildOfClass("Humanoid")
        if r then if r:FindFirstChild("FV") then r.FV:Destroy() end r.Velocity, r.RotVelocity, r.CanCollide = Vector3.zero, Vector3.zero, true end
        if h then h.AutoRotate, h.PlatformStand = true, false end
        for _, n in ipairs({"UpperTorso","LowerTorso","Torso","Head"}) do local p = c:FindFirstChild(n) if p then p.CanCollide = true end end
    end
end

local ncConn, afkConn
env.FullBFHubCleanup = function()
    st.alive, st.farm = false, false
    if ncConn then ncConn:Disconnect() end
    if afkConn then afkConn:Disconnect() end
    stopPhys()
    if pGui:FindFirstChild("FullBFUI") then pGui.FullBFUI:Destroy() end
end

afkConn = lp.Idled:Connect(function()
    if st.alive then vu:Button2Down(Vector2.zero, workspace.CurrentCamera.CFrame) task.wait(1) vu:Button2Up(Vector2.zero, workspace.CurrentCamera.CFrame) end
end)

local gui = Instance.new("ScreenGui", pGui)
gui.Name, gui.ResetOnSpawn = "FullBFUI", false
local fr = Instance.new("Frame", gui)
fr.Size, fr.Position, fr.BackgroundColor3, fr.Active, fr.Draggable = UDim2.new(0,320,0,240), UDim2.new(0.5,-160,0.25,0), Color3.fromRGB(22,24,30), true, true
Instance.new("UICorner", fr).CornerRadius = UDim.new(0,8)

local hdr = Instance.new("Frame", fr)
hdr.Size, hdr.BackgroundColor3 = UDim2.new(1,0,0,32), Color3.fromRGB(32,35,45)
Instance.new("UICorner", hdr).CornerRadius = UDim.new(0,8)

local ttl = Instance.new("TextLabel", hdr)
ttl.Size, ttl.Position, ttl.BackgroundTransparency, ttl.Text, ttl.TextColor3, ttl.Font, ttl.TextSize = UDim2.new(1,-65,1,0), UDim2.new(0,10,0,0), 1, "Blox Fruits | All Seas", Color3.new(1,1,1), Enum.Font.GothamBold, 14
ttl.TextXAlignment = Enum.TextXAlignment.Left

local cnt = Instance.new("Frame", fr)
cnt.Size, cnt.Position, cnt.BackgroundTransparency = UDim2.new(1,0,1,-32), UDim2.new(0,0,0,32), 1

local function btn(p, t, pos, sz, col)
    local b = Instance.new("TextButton", p)
    b.Text, b.Position, b.Size, b.BackgroundColor3, b.TextColor3, b.Font, b.TextSize = t, pos, sz, col, Color3.new(1,1,1), Enum.Font.GothamSemibold, 12
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,6) return b
end

local minB = btn(hdr, "-", UDim2.new(1,-58,0,3), UDim2.new(0,26,0,26), Color3.fromRGB(45,50,65))
minB.MouseButton1Click:Connect(function() st.min = not st.min cnt.Visible = not st.min fr.Size = st.min and UDim2.new(0,320,0,32) or UDim2.new(0,320,0,240) minB.Text = st.min and "+" or "-" end)
btn(hdr, "X", UDim2.new(1,-29,0,3), UDim2.new(0,26,0,26), Color3.fromRGB(180,50,50)).MouseButton1Click:Connect(env.FullBFHubCleanup)

local mLbl = Instance.new("TextLabel", cnt)
mLbl.Size, mLbl.Position, mLbl.BackgroundColor3, mLbl.TextColor3, mLbl.Font, mLbl.TextSize = UDim2.new(0.94,0,0,34), UDim2.new(0.03,0,0,8), Color3.fromRGB(30,33,42), Color3.fromRGB(90,210,255), Enum.Font.GothamBold, 13
Instance.new("UICorner", mLbl).CornerRadius = UDim.new(0,6)
local function upd() local q = Data[st.idx] mLbl.Text = string.format("[%d Море | %d ур.] %s", q[1], q[2], q[3]) end upd()

local pB = btn(cnt, "< Ниже", UDim2.new(0.03,0,0,48), UDim2.new(0.3,0,0,28), Color3.fromRGB(45,48,60))
local aB = btn(cnt, "Авто: ВКЛ", UDim2.new(0.35,0,0,48), UDim2.new(0.3,0,0,28), Color3.fromRGB(45,110,180))
local nB = btn(cnt, "Выше >", UDim2.new(0.67,0,0,48), UDim2.new(0.3,0,0,28), Color3.fromRGB(45,48,60))

pB.MouseButton1Click:Connect(function() st.auto = false aB.Text, aB.BackgroundColor3 = "Авто: ВЫКЛ", Color3.fromRGB(45,48,60) st.idx = st.idx > 1 and st.idx - 1 or #Data stopPhys() upd() end)
nB.MouseButton1Click:Connect(function() st.auto = false aB.Text, aB.BackgroundColor3 = "Авто: ВЫКЛ", Color3.fromRGB(45,48,60) st.idx = st.idx < #Data and st.idx + 1 or 1 stopPhys() upd() end)
