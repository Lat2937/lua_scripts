-- Deobfuscated from XHider v1.2 (IronBrew 2 VM, 1039 prototypes, 70544 atomic ops)
-- Note: local variable names are stripped by obfuscation (v0/v1/... = locals, a0/a1/... = parameters)

local v0 = function(a0, a1, a2)
    local v3 = type(a0)
    if v3 ~= "function" then
        v3 = getmetatable(a0)
        local v4 = type(v3)
        if v4 == "table" then
            if not v3.__iter then goto L25 end
            v4, v5, v6 = v3.__iter(a0)
            a2 = v6
            a1 = v5
            a0 = v4
        else
            v4 = type(a0)
            if v4 == "table" then
                a2 = nil
                a1 = a0
                a0 = next
            end
        end
    end
    v3 = function()
        local v0 = table.pack(a0(a1, a2))
        if v0[1] == nil then
            return false
        end
        a2 = v0[1]
        return true, table.unpack(v0, 1, v0.n)
    end
    return v3
end
local v1 = game
v1 = v1.Players
ply = v1
v1 = ply
v1 = v1.LocalPlayer
plr = v1
v1 = plr
v1 = v1.Character
v1 = v1.HumanoidRootPart
Root = v1
v1 = game
local v3 = "ReplicatedStorage"
v1 = v1:GetService(v3)
replicated = v1
v1 = game
v1 = v1.Players
v1 = v1.LocalPlayer
v1 = v1.Data
v1 = v1.Level
v1 = v1.Value
Lv = v1
v1 = game
v3 = "TeleportService"
v1 = v1:GetService(v3)
TeleportService = v1
v1 = game
v3 = "TweenService"
v1 = v1:GetService(v3)
TW = v1
v1 = game
v3 = "Lighting"
v1 = v1:GetService(v3)
Lighting = v1
v1 = workspace
v1 = v1.Enemies
Enemies = v1
v1 = game
v3 = "VirtualInputManager"
v1 = v1:GetService(v3)
vim1 = v1
v1 = game
v3 = "VirtualUser"
v1 = v1:GetService(v3)
vim2 = v1
v1 = plr
v1 = v1.Team
TeamSelf = v1
v1 = game
v3 = "RunService"
v1 = v1:GetService(v3)
RunSer = v1
v1 = game
v3 = "Stats"
v1 = v1:GetService(v3)
Stats = v1
v1 = plr
v1 = v1.Character
v1 = v1.Energy
v1 = v1.Value
Energy = v1
v1 = {}
BringConnections = v1
v1 = {}
BossList = v1
v1 = {}
MaterialList = v1
v1 = {}
NPCList = v1
v1 = false
shouldTween = v1
v1 = getgenv
v1 = v1()
v1.OnFarm = false
v1 = pcall
v1(function()
    plr.CharacterAdded:Connect(function(a0)
        task.wait(0.6)
        local v1 = getgenv()
        if not v1.OnFarm then
            if _G.Level or _G.AutoFarm_Bone then goto L19 end
        else
            v1 = a0:FindFirstChild("highlight")
            if not a0:FindFirstChild("highlight") then
                local v2 = Instance.new("Highlight")
                v1 = v2
                v2.Name = "highlight"
                v1.Parent = a0
            end
            v1.Enabled = true
            v1.FillColor = Color3.fromRGB(255, 255, 255)
            v1.OutlineColor = Color3.fromRGB(255, 255, 255)
            v1.FillTransparency = 0.45
            v1.OutlineTransparency = 0
        end
    end)
end)
v1 = false
alreadyTeleported = v1
v1 = false
teleporting = v1
v1 = getgenv
v1 = v1()
v1.AutoMaterial = false
v1 = false
NextIs = v1
v1 = false
senth = v1
v1 = false
senth2 = v1
v1 = false
SoulGuitar = v1
v1 = true
KenTest = v1
v1 = false
debug = v1
v1 = false
Brazier1 = v1
v1 = false
Brazier2 = v1
v1 = false
Brazier3 = v1
v1 = 0.1
Sec = v1
v1 = 0
ClickState = v1
v1 = 25
Num_self = v1
v1 = nil
while true do
    local v2 = plr
    v2 = v2.PlayerGui
    local v4 = "Main"
    v2 = v2:WaitForChild(v4)
    v4 = "Loading"
    v2 = v2:WaitForChild(v4)
    if not v2 then v1 = v2; goto L132 end
    v2 = game
    v2 = v2:IsLoaded()
    v1 = v2
::L132::
    v2 = wait
    v2()
    if v1 then break end
end
v1 = game
v1 = v1.PlaceId
if v1 ~= 2753915549 then
    v1 = game
    v1 = v1.PlaceId
    if v1 ~= 85211729168715 then
        v1 = false
    end
end
v1 = true
World1 = v1
v1 = game
v1 = v1.PlaceId
if v1 ~= 4442272183 then
    v1 = game
    v1 = v1.PlaceId
    if v1 ~= 79091703265657 then
        v1 = false
    end
end
v1 = true
World2 = v1
v1 = game
v1 = v1.PlaceId
if v1 ~= 7449423635 then
    v1 = game
    v1 = v1.PlaceId
    if v1 ~= 100117331123089 then
        v1 = false
    end
end
v1 = true
World3 = v1
v1 = function()
    replicated.Remotes.CommF_:InvokeServer("SetTeam", "Marines")
end
Marines = function()
    replicated.Remotes.CommF_:InvokeServer("SetTeam", "Marines")
end
v1 = function()
    replicated.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
end
Pirates = function()
    replicated.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
end
v1 = World1
if v1 then
    v1 = { v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18 }
    local v2 = "The Gorilla King"
    v3 = "Bobby"
    local v4 = "The Saw"
    local v5 = "Yeti"
    local v6 = "Mob Leader"
    local v7 = "Vice Admiral"
    local v8 = "Saber Expert"
    local v9 = "Warden"
    local v10 = "Chief Warden"
    local v11 = "Swan"
    local v12 = "Magma Admiral"
    local v13 = "Fishman Lord"
    local v14 = "Wysper"
    local v15 = "Thunder God"
    local v16 = "Cyborg"
    local v17 = "Ice Admiral"
    local v18 = "Greybeard"
    BossList = v1
else
    v1 = World2
    if v1 then
        v1 = { v2, v3, v4, v5, v6, v7, v8, v9, v10, v11 }
        local v2 = "Diamond"
        v3 = "Jeremy"
        local v4 = "Orbitus"
        local v5 = "Don Swan"
        local v6 = "Smoke Admiral"
        local v7 = "Awakened Ice Admiral"
        local v8 = "Tide Keeper"
        local v9 = "Darkbeard"
        local v10 = "Cursed Captain"
        local v11 = "Order"
        BossList = v1
    else
        v1 = World3
        if v1 then
            v1 = { v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12 }
            local v2 = "Stone"
            v3 = "Hydra Leader"
            local v4 = "Kilo Admiral"
            local v5 = "Captain Elephant"
            local v6 = "Beautiful Pirate"
            local v7 = "Cake Queen"
            local v8 = "Dough King"
            local v9 = "Longma"
            local v10 = "Soul Reaper"
            local v11 = "rip_indra True Form"
            local v12 = "Tyrant of the Skies"
            BossList = v1
        end
    end
end
v1 = World1
if v1 then
    v1 = { v2, v3, v4, v5 }
    local v2 = "Leather + Scrap Metal"
    v3 = "Angel Wings"
    local v4 = "Magma Ore"
    local v5 = "Fish Tail"
    MaterialList = v1
else
    v1 = World2
    if v1 then
        v1 = { v2, v3, v4, v5, v6, v7 }
        local v2 = "Leather + Scrap Metal"
        v3 = "Radioactive Material"
        local v4 = "Ectoplasm"
        local v5 = "Mystic Droplet"
        local v6 = "Magma Ore"
        local v7 = "Vampire Fang"
        MaterialList = v1
    else
        v1 = World3
        if v1 then
            v1 = { v2, v3, v4, v5, v6, v7, v8 }
            local v2 = "Scrap Metal"
            v3 = "Demonic Wisp"
            local v4 = "Conjured Cocoa"
            local v5 = "Dragon Scale"
            local v6 = "Gunpowder"
            local v7 = "Fish Tail"
            local v8 = "Mini Tusk"
            MaterialList = v1
        end
    end
end
v1 = { v2, v3, v4, v5 }
local v2 = "Snow Lurker"
v3 = "Arctic Warrior"
local v4 = "Hidden Key"
local v5 = "Awakened Ice Admiral"
v2 = { v3, v4, v5, v6, v7 }
v3 = "Part"
v4 = "SpawnLocation"
v5 = "Terrain"
local v6 = "WedgePart"
local v7 = "MeshPart"
v3 = { v4, v5 }
v4 = "Swan Pirate"
v5 = "Jeremy"
v4 = { v5, v6, v7 }
v5 = "Fajita"
v6 = "Jeremy"
v7 = "Diamond"
v5 = { v6 }
v6 = "Cookie Crafter"
v6 = { v7 }
v7 = "Reborn Skeleton"
v7 = {
    ["Pirate Millionaire"] = v8,
    ["Pistol Billionaire"] = v8,
    ["Dragon Crew Warrior"] = v8,
    ["Dragon Crew Archer"] = v8,
    ["Female Islander"] = v8,
    ["Venomous Assailant"] = v8,
    ["Marine Commodore"] = v8,
    ["Marine Rear Admiral"] = v8,
    ["Fishman Raider"] = v8,
    ["Fishman Captain"] = v8,
    ["Forest Pirate"] = v8,
    ["Mythological Pirate"] = v8,
    ["Jungle Pirate"] = v8,
    ["Musketeer Pirate"] = v8,
    ["Reborn Skeleton"] = v8,
    ["Living Zombie"] = v8,
    ["Demonic Soul"] = v8,
    ["Posessed Mummy"] = v8,
    ["Peanut Scout"] = v8,
    ["Peanut President"] = v8,
    ["Ice Cream Chef"] = v8,
    ["Ice Cream Commander"] = v8,
    ["Cookie Crafter"] = v8,
    ["Cake Guard"] = v8,
    ["Baking Staff"] = v8,
    ["Head Baker"] = v8,
    ["Cocoa Warrior"] = v8,
    ["Chocolate Bar Battler"] = v8,
    ["Sweet Thief"] = v8,
    ["Candy Rebel"] = v8,
    Ghost = v8
}
local v8 = CFrame
v8 = v8.new
local v9 = -712.8272705078125
local v10 = 98.5770492553711
local v11 = 5711.9541015625
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -723.4331665039062
v10 = 147.42906188964844
v11 = 5931.9931640625
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 7021.50439453125
v10 = 55.76270294189453
v11 = -730.1290893554688
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 6625
v10 = 378
v11 = 244
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 4692.7939453125
v10 = 797.9766845703125
v11 = 858.8480224609375
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 4902
v10 = 670
v11 = 39
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 2401
v10 = 123
v11 = -7589
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 3588
v10 = 229
v11 = -7085
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -10941
v10 = 332
v11 = -8760
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -11035
v10 = 332
v11 = -9087
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -13446
v10 = 413
v11 = -7760
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -13510
v10 = 584
v11 = -6987
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -11778
v10 = 426
v11 = -10592
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -13282
v10 = 496
v11 = -9565
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -8764
v10 = 142
v11 = 5963
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -10227
v10 = 421
v11 = 6161
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -9579
v10 = 6
v11 = 6194
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -9579
v10 = 6
v11 = 6194
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -1993
v10 = 187
v11 = -10103
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -2215
v10 = 159
v11 = -10474
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -877
v10 = 118
v11 = -11032
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -877
v10 = 118
v11 = -11032
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -2021
v10 = 38
v11 = -12028
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -2024
v10 = 38
v11 = -12026
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -1932
v10 = 38
v11 = -12848
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = -1932
v10 = 38
v11 = -12848
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 95
v10 = 73
v11 = -12309
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 647
v10 = 42
v11 = -12401
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 116
v10 = 36
v11 = -12478
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 47
v10 = 61
v11 = -12889
v8 = v8(v9, v10, v11)
v8 = CFrame
v8 = v8.new
v9 = 5251
v10 = 5
v11 = 1111
v8 = v8(v9, v10, v11)
v8 = { RFJobsRemoteFunction = v9, [v9] = v10 }
v9 = replicated
v9 = v9.Modules
v9 = v9.Net
v9 = v9["RF/JobsRemoteFunction"]
v9 = "RFCraft"
v10 = replicated
local v12 = "Modules"
v10 = v10:WaitForChild(v12)
v12 = "Net"
v10 = v10:WaitForChild(v12)
v12 = "RF/Craft"
v10 = v10:WaitForChild(v12)
v9 = function(a0)
    if not a0 then
        return
    end
    if plr.Backpack:FindFirstChild(a0) then
        plr.Character.Humanoid:EquipTool(plr.Backpack:FindFirstChild(a0))
    end
end
EquipWeapon = function(a0)
    if not a0 then
        return
    end
    if plr.Backpack:FindFirstChild(a0) then
        plr.Character.Humanoid:EquipTool(plr.Backpack:FindFirstChild(a0))
    end
end
v9 = function(a0)
    for v4, v5 in pairs(plr.Backpack:GetChildren()) do
        if v5:IsA("Tool") then
            if v5.ToolTip == a0 then
                EquipWeapon(v5.Name)
            end
        end
    end
    goto L8
end
weaponSc = function(a0)
    for v4, v5 in pairs(plr.Backpack:GetChildren()) do
        if v5:IsA("Tool") then
            if v5.ToolTip == a0 then
                EquipWeapon(v5.Name)
            end
        end
    end
    goto L8
end
v9 = {}
v10 = "__index"
v9[v10] = v9
v10 = "Alive"
v9[v10] = function(a0)
    if not a0 then
        return
    end
    local v1 = a0:FindFirstChild("Humanoid")
    if not v1 then v2 = v1; goto L15 end
    if 0 >= v1.Health then
        local v2 = false
    end
    ::L15::
    return true
end
v10 = "Pos"
v9[v10] = function(a0, a1)
    if (Root.Position - mode.Position).Magnitude > a1 then
        local v2 = false
    end
    return true
end
v10 = "Dist"
v9[v10] = function(a0, a1)
    local v2 = Root.Position
    local v3 = a0:FindFirstChild("HumanoidRootPart")
    if (v2 - v3.Position).Magnitude > a1 then
        v2 = false
    end
    return true
end
v10 = "DistH"
v9[v10] = function(a0, a1)
    local v2 = Root.Position
    local v3 = a0:FindFirstChild("HumanoidRootPart")
    if a1 >= (v2 - v3.Position).Magnitude then
        v2 = false
    end
    return true
end
v10 = "Kill"
v9[v10] = function(a0, a1)
    if a0 then
        if a1 then
            if not a0:GetAttribute("Locked") then
                a0:SetAttribute("Locked", a0.HumanoidRootPart.CFrame)
            end
            local v2 = a0:GetAttribute("Locked")
            PosMon = v2.Position
            BringEnemy()
            EquipWeapon(_G.SelectWeapon)
            v2 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if v2 then
                if not v2:FindFirstChild("ToolTip") then goto L46 end
                if v2.ToolTip then goto L47 end
            else
            end
    ::L47::
            if v3 == "Blox Fruit" then
                local v3 = _tp
                local v4 = a0.HumanoidRootPart.CFrame
                local v5 = CFrame.new(0, 30, 0)
                v4 = v4 * v5
                v5 = CFrame.Angles
                local v6 = 0
                local v7 = math.rad(90)
                v5 = v5(v6, v7, 0)
                v3(v4 * v5)
            else
                local v3 = _tp
                local v4 = a0.HumanoidRootPart.CFrame
                local v5 = CFrame.new(0, 10, 0)
                v4 = v4 * v5
                v5 = CFrame.Angles
                local v6 = 0
                local v7 = math.rad(180)
                v5 = v5(v6, v7, 0)
                v3(v4 * v5)
            end
            if RandomCFrame then
                wait(0.5)
                local v3 = _tp
                local v4 = a0.HumanoidRootPart.CFrame
                local v5 = CFrame.new(0, 30, 25)
                v3(v4 * v5)
                wait(0.5)
                v3 = _tp
                v4 = a0.HumanoidRootPart.CFrame
                v5 = CFrame.new(25, 30, 0)
                v3(v4 * v5)
                wait(0.5)
                v3 = _tp
                v4 = a0.HumanoidRootPart.CFrame
                v5 = CFrame.new(-25, 30, 0)
                v3(v4 * v5)
                wait(0.5)
                v3 = _tp
                v4 = a0.HumanoidRootPart.CFrame
                v5 = CFrame.new(0, 30, 25)
                v3(v4 * v5)
                wait(0.5)
                v3 = _tp
                v4 = a0.HumanoidRootPart.CFrame
                v5 = CFrame.new(-25, 30, 0)
                v3(v4 * v5)
            end
        end
    end
end
v10 = "Kill2"
v9[v10] = function(a0, a1)
    if a0 then
        if a1 then
            if not a0:GetAttribute("Locked") then
                a0:SetAttribute("Locked", a0.HumanoidRootPart.CFrame)
            end
            local v2 = a0:GetAttribute("Locked")
            PosMon = v2.Position
            BringEnemy()
            EquipWeapon(_G.SelectWeapon)
            v2 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if not v2 then v3 = v2; goto L42 end
            local v3 = v2:FindFirstChild("ToolTip")
            if v3 then
            end
    ::L42::
            if v3 then v4 = v3; goto L45 end
    ::L45::
            if "" == "Blox Fruit" then
                local v4 = _tp
                local v5 = a0.HumanoidRootPart.CFrame
                local v6 = CFrame.new(0, 30, 0)
                v5 = v5 * v6
                v6 = CFrame.Angles
                local v7 = 0
                local v8 = math.rad(90)
                v6 = v6(v7, v8, 0)
                v4(v5 * v6)
            else
                local v4 = _tp
                local v5 = a0.HumanoidRootPart.CFrame
                local v6 = CFrame.new(0, 10, 8)
                v5 = v5 * v6
                v6 = CFrame.Angles
                local v7 = 0
                local v8 = math.rad(180)
                v6 = v6(v7, v8, 0)
                v4(v5 * v6)
            end
            if RandomCFrame then
                wait(0.1)
                local v4 = _tp
                local v5 = a0.HumanoidRootPart.CFrame
                local v6 = CFrame.new(0, 30, 25)
                v4(v5 * v6)
                wait(0.1)
                v4 = _tp
                v5 = a0.HumanoidRootPart.CFrame
                v6 = CFrame.new(25, 30, 0)
                v4(v5 * v6)
                wait(0.1)
                v4 = _tp
                v5 = a0.HumanoidRootPart.CFrame
                v6 = CFrame.new(-25, 30, 0)
                v4(v5 * v6)
                wait(0.1)
                v4 = _tp
                v5 = a0.HumanoidRootPart.CFrame
                v6 = CFrame.new(0, 30, 25)
                v4(v5 * v6)
                wait(0.1)
                v4 = _tp
                v5 = a0.HumanoidRootPart.CFrame
                v6 = CFrame.new(-25, 30, 0)
                v4(v5 * v6)
            end
        end
    end
end
v10 = "KillSea"
v9[v10] = function(a0, a1)
    if a0 then
        if a1 then
            if not a0:GetAttribute("Locked") then
                a0:SetAttribute("Locked", a0.HumanoidRootPart.CFrame)
            end
            local v2 = a0:GetAttribute("Locked")
            PosMon = v2.Position
            BringEnemy()
            EquipWeapon(_G.SelectWeapon)
            v2 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if v2 then
                if not v2:FindFirstChild("ToolTip") then goto L45 end
                if v2.ToolTip then goto L46 end
            else
            end
    ::L46::
            if v3 == "Blox Fruit" then
                local v3 = _tp
                local v4 = a0.HumanoidRootPart.CFrame
                local v5 = CFrame.new(0, 30, 0)
                v4 = v4 * v5
                v5 = CFrame.Angles
                local v6 = 0
                local v7 = math.rad(90)
                v5 = v5(v6, v7, 0)
                v3(v4 * v5)
            else
                local v3 = notween
                local v4 = a0.HumanoidRootPart.CFrame
                local v5 = CFrame.new(0, 50, 8)
                v3(v4 * v5)
                wait(0.85)
                v3 = notween
                v4 = a0.HumanoidRootPart.CFrame
                v5 = CFrame.new(0, 400, 0)
                v3(v4 * v5)
                wait(1)
            end
        end
    end
end
v10 = "Sword"
v9[v10] = function(a0, a1)
    if a0 then
        if a1 then
            if not a0:GetAttribute("Locked") then
                a0:SetAttribute("Locked", a0.HumanoidRootPart.CFrame)
            end
            local v2 = a0:GetAttribute("Locked")
            PosMon = v2.Position
            BringEnemy()
            weaponSc("Sword")
            v2 = _tp
            local v3 = a0.HumanoidRootPart.CFrame
            local v4 = CFrame.new(0, 30, 0)
            v2(v3 * v4)
            if RandomCFrame then
                wait(0.1)
                v2 = _tp
                v3 = a0.HumanoidRootPart.CFrame
                v4 = CFrame.new(0, 30, 25)
                v2(v3 * v4)
                wait(0.1)
                v2 = _tp
                v3 = a0.HumanoidRootPart.CFrame
                v4 = CFrame.new(25, 30, 0)
                v2(v3 * v4)
                wait(0.1)
                v2 = _tp
                v3 = a0.HumanoidRootPart.CFrame
                v4 = CFrame.new(-25, 30, 0)
                v2(v3 * v4)
                wait(0.1)
                v2 = _tp
                v3 = a0.HumanoidRootPart.CFrame
                v4 = CFrame.new(0, 30, 25)
                v2(v3 * v4)
                wait(0.1)
                v2 = _tp
                v3 = a0.HumanoidRootPart.CFrame
                v4 = CFrame.new(-25, 30, 0)
                v2(v3 * v4)
            end
        end
    end
end
v10 = "Mas"
v9[v10] = function(a0, a1)
    if a0 then
        if a1 then
            if not a0:GetAttribute("Locked") then
                a0:SetAttribute("Locked", a0.HumanoidRootPart.CFrame)
            end
            local v2 = a0:GetAttribute("Locked")
            PosMon = v2.Position
            BringEnemy()
            if a0.Humanoid.Health <= HealthM then
                v2 = _tp
                local v3 = a0.HumanoidRootPart.CFrame
                local v4 = CFrame.new(0, 20, 0)
                v2(v3 * v4)
                v2 = _G.SelectedMasterySkills
                v3 = type(_G.SelectedMasterySkills)
                if v3 ~= "table" then
                    v3 = { "Z", "X", "C", "V", "F" }
                end
                for v6, v7 in pairs(v2) do
                    local v8 = type(v6)
                    if v8 == "number" then
                        Useskills("Blox Fruit", v7)
                    else
                        v8 = type(v6)
                        if v8 == "string" then
                            if v7 == true then
                                Useskills("Blox Fruit", v6)
                            end
                        end
                    end
                end
                goto L59
            else
                weaponSc("Melee")
                v2 = _tp
                local v3 = a0.HumanoidRootPart.CFrame
                local v4 = CFrame.new(0, 30, 0)
                v2(v3 * v4)
            end
        end
    end
end
v10 = "Masgun"
v9[v10] = function(a0, a1)
    if a0 then
        if a1 then
            if not a0:GetAttribute("Locked") then
                a0:SetAttribute("Locked", a0.HumanoidRootPart.CFrame)
            end
            local v2 = a0:GetAttribute("Locked")
            PosMon = v2.Position
            BringEnemy()
            if a0.Humanoid.Health <= HealthM then
                v2 = _tp
                local v3 = a0.HumanoidRootPart.CFrame
                local v4 = CFrame.new(0, 35, 8)
                v2(v3 * v4)
                v2 = _G.SelectedMasterySkills
                v3 = type(_G.SelectedMasterySkills)
                if v3 ~= "table" then
                    v3 = { "Z", "X", "C", "V", "F" }
                end
                for v6, v7 in pairs(v2) do
                    local v8 = type(v6)
                    if v8 == "number" then
                        Useskills("Gun", v7)
                    else
                        v8 = type(v6)
                        if v8 == "string" then
                            if v7 == true then
                                Useskills("Gun", v6)
                            end
                        end
                    end
                end
                goto L58
            else
                weaponSc("Melee")
                v2 = _tp
                local v3 = a0.HumanoidRootPart.CFrame
                local v4 = CFrame.new(0, 30, 0)
                v2(v3 * v4)
            end
        end
    end
end
v10 = function(a0, a1)
    if a0 == "Melee" then
        if plr.Data.Points.Value == 0 then goto L90 end
        replicated.Remotes.CommF_:InvokeServer("AddPoint", "Melee", a1)
    else
        if a0 == "Defense" then
            if plr.Data.Points.Value == 0 then goto L90 end
            replicated.Remotes.CommF_:InvokeServer("AddPoint", "Defense", a1)
        else
            if a0 == "Sword" then
                if plr.Data.Points.Value == 0 then goto L90 end
                replicated.Remotes.CommF_:InvokeServer("AddPoint", "Sword", a1)
            else
                if a0 == "Gun" then
                    if plr.Data.Points.Value == 0 then goto L90 end
                    replicated.Remotes.CommF_:InvokeServer("AddPoint", "Gun", a1)
                else
                    if a0 == "Devil" then
                        if plr.Data.Points.Value ~= 0 then
                            replicated.Remotes.CommF_:InvokeServer("AddPoint", "Demon Fruit", a1)
                        end
                    end
                end
            end
        end
    end
end
statsSetings = function(a0, a1)
    if a0 == "Melee" then
        if plr.Data.Points.Value == 0 then goto L90 end
        replicated.Remotes.CommF_:InvokeServer("AddPoint", "Melee", a1)
    else
        if a0 == "Defense" then
            if plr.Data.Points.Value == 0 then goto L90 end
            replicated.Remotes.CommF_:InvokeServer("AddPoint", "Defense", a1)
        else
            if a0 == "Sword" then
                if plr.Data.Points.Value == 0 then goto L90 end
                replicated.Remotes.CommF_:InvokeServer("AddPoint", "Sword", a1)
            else
                if a0 == "Gun" then
                    if plr.Data.Points.Value == 0 then goto L90 end
                    replicated.Remotes.CommF_:InvokeServer("AddPoint", "Gun", a1)
                else
                    if a0 == "Devil" then
                        if plr.Data.Points.Value ~= 0 then
                            replicated.Remotes.CommF_:InvokeServer("AddPoint", "Demon Fruit", a1)
                        end
                    end
                end
            end
        end
    end
end
v10 = function(a0)
    local v1 = _B
    if not v1 then
        return
    end
    if not a0 then
        v1 = plr
        v1 = v1.Character
        if v1 then
            v1 = plr
            v1 = v1.Character
            local v3 = "HumanoidRootPart"
            v1 = v1:FindFirstChild(v3)
        end
        if not v1 then
            return
        end
        local v2 = math
        v2 = v2.huge
        local v3 = ipairs
        for v6, v7 in v3(workspace.Enemies:GetChildren()) do
            local v8 = v7:FindFirstChildOfClass("Humanoid")
            local v9 = v7:FindFirstChild("HumanoidRootPart")
            if v8 then
                if v9 then
                    if 0 < v8.Health then
                        local v10 = (v9.Position - v1.Position).Magnitude
                        if (v9.Position - v1.Position).Magnitude < v2 then
                            v2 = v10
                            a0 = v7
                        end
                    end
                end
            end
        end
        goto L30
        if not a0 then
            return
        end
    end
    v1 = false
    local v2 = function(a0)
        local v1 = a0:FindFirstChildOfClass("Humanoid")
        local v2 = a0:FindFirstChild("HumanoidRootPart")
        if not v1 then v3 = v1; goto L17 end
        if not v2 then v3 = v2; goto L17 end
        if 0 >= v1.Health then
            local v3 = false
        end
        return true, v2, v1
    end
    local v3 = function(a0)
        if isnetworkowner then
            return isnetworkowner(a0)
            return v1
        end
        if a0.ReceiveAge == 0 then
            if a0.Anchored or 0 >= a0.Velocity.Magnitude then goto L21 end
        else
        ::L21::
            local v1 = false
        end
        return true
    end
    local v5 = function()
        if sethiddenproperty then
            sethiddenproperty(plr, "SimulationRadius", math.huge)
        end
        local v0 = a0.HumanoidRootPart.Position
        for v4, v5 in ipairs(workspace.Enemies:GetChildren()) do
            if v5 ~= a0 then
                v6, v7, v8 = v2(v5)
                if v6 then
                    local v10 = a0.Name
                    if v5.Name == a0.Name then
                        if (v7.Position - v0).Magnitude <= 3000 then
                            v10 = v7:FindFirstChild("BodyVelocity")
                            if not v7:FindFirstChild("BodyVelocity") then
                                v10 = Instance.new("BodyVelocity")
                                v10.Name = "BodyVelocity"
                                v10.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000)
                                v10.Velocity = Vector3.zero
                                v10.Parent = v7
                            end
                            if v9 <= 10 then
                                v1 = true
                            end
                            if not v1 then
                                if v3(v7) then
                                    v7.CFrame = CFrame.new(v0)
                                end
                            end
                            v7.CanCollide = false
                            v8.WalkSpeed = 0
                            v8.JumpPower = 0
                        end
                    end
                end
            end
        end
        goto L20
        if a0 then
            if a0:FindFirstChild("HumanoidRootPart") then
                a0.HumanoidRootPart.CanCollide = false
                a0.Humanoid.WalkSpeed = 0
                a0.Humanoid.JumpPower = 0
            end
        end
    end
    pcall(v5)
end
BringEnemy = function(a0)
    local v1 = _B
    if not v1 then
        return
    end
    if not a0 then
        v1 = plr
        v1 = v1.Character
        if v1 then
            v1 = plr
            v1 = v1.Character
            local v3 = "HumanoidRootPart"
            v1 = v1:FindFirstChild(v3)
        end
        if not v1 then
            return
        end
        local v2 = math
        v2 = v2.huge
        local v3 = ipairs
        for v6, v7 in v3(workspace.Enemies:GetChildren()) do
            local v8 = v7:FindFirstChildOfClass("Humanoid")
            local v9 = v7:FindFirstChild("HumanoidRootPart")
            if v8 then
                if v9 then
                    if 0 < v8.Health then
                        local v10 = (v9.Position - v1.Position).Magnitude
                        if (v9.Position - v1.Position).Magnitude < v2 then
                            v2 = v10
                            a0 = v7
                        end
                    end
                end
            end
        end
        goto L30
        if not a0 then
            return
        end
    end
    v1 = false
    local v2 = function(a0)
        local v1 = a0:FindFirstChildOfClass("Humanoid")
        local v2 = a0:FindFirstChild("HumanoidRootPart")
        if not v1 then v3 = v1; goto L17 end
        if not v2 then v3 = v2; goto L17 end
        if 0 >= v1.Health then
            local v3 = false
        end
        return true, v2, v1
    end
    local v3 = function(a0)
        if isnetworkowner then
            return isnetworkowner(a0)
            return v1
        end
        if a0.ReceiveAge == 0 then
            if a0.Anchored or 0 >= a0.Velocity.Magnitude then goto L21 end
        else
        ::L21::
            local v1 = false
        end
        return true
    end
    local v5 = function()
        if sethiddenproperty then
            sethiddenproperty(plr, "SimulationRadius", math.huge)
        end
        local v0 = a0.HumanoidRootPart.Position
        for v4, v5 in ipairs(workspace.Enemies:GetChildren()) do
            if v5 ~= a0 then
                v6, v7, v8 = v2(v5)
                if v6 then
                    local v10 = a0.Name
                    if v5.Name == a0.Name then
                        if (v7.Position - v0).Magnitude <= 3000 then
                            v10 = v7:FindFirstChild("BodyVelocity")
                            if not v7:FindFirstChild("BodyVelocity") then
                                v10 = Instance.new("BodyVelocity")
                                v10.Name = "BodyVelocity"
                                v10.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000)
                                v10.Velocity = Vector3.zero
                                v10.Parent = v7
                            end
                            if v9 <= 10 then
                                v1 = true
                            end
                            if not v1 then
                                if v3(v7) then
                                    v7.CFrame = CFrame.new(v0)
                                end
                            end
                            v7.CanCollide = false
                            v8.WalkSpeed = 0
                            v8.JumpPower = 0
                        end
                    end
                end
            end
        end
        goto L20
        if a0 then
            if a0:FindFirstChild("HumanoidRootPart") then
                a0.HumanoidRootPart.CanCollide = false
                a0.Humanoid.WalkSpeed = 0
                a0.Humanoid.JumpPower = 0
            end
        end
    end
    pcall(v5)
end
v10 = function(a0, a1)
    local v2 = game.Players.LocalPlayer
    local v3 = nil
    v4, v5, v6 = pairs(game.Players.LocalPlayer.Character:GetChildren())
    local v7 = v0(v4, v5, v6)
    while true do
        local v8 = table.pack(v7())
        if not v8[1] then
            break
        end
        if not v8[3]:IsA("Tool") then continue end
        if not (v9.ToolTip == a0) then continue end
        break
    end
    if not v3 then
        v8, v9, v10 = pairs(v2.Backpack:GetChildren())
        for v14, v15 in v8, v9, v10 do
            if v15:IsA("Tool") then
                if v15.ToolTip == a0 then goto L64 end
            end
        end
        goto L51
    end
    ::L64::
    if v3 then
        if v2.PlayerGui:FindFirstChild("Main") then
            if v2.PlayerGui.Main:FindFirstChild("Skills") then
                local v8 = v2.PlayerGui.Main.Skills:FindFirstChild(v3)
                if v8 then
                    local v9 = v8:FindFirstChild(a1)
                    if not v8:FindFirstChild(a1) then
                        return false
                    end
                    local v10 = v9:FindFirstChild("Title")
                    if v10 then
                        if v10:IsA("TextLabel") then
                            if v10.TextColor3.R < 0.5 then
                                return false
                            end
                        end
                    end
                    local v11 = v9:FindFirstChild("Cooldown")
                    if v9:FindFirstChild("Cooldown") then
                        if 0 >= v11.Size.X.Scale then
                            if 0 >= v11.AbsoluteSize.X then goto L132 end
                        else
                            return false
                        end
                    end
                    return true
                end
            end
        end
    end
    return true
end
v11 = function(a0, a1)
    if a0 == "Melee" then
        weaponSc("Melee")
        local v2 = v10(a0, a1)
        if not v10(a0, a1) then
            return
        end
        if a1 == "Z" then
            vim1:SendKeyEvent(true, "Z", false, game)
            vim1:SendKeyEvent(false, "Z", false, game)
            goto L470
        end
        if a1 == "X" then
            vim1:SendKeyEvent(true, "X", false, game)
            vim1:SendKeyEvent(false, "X", false, game)
            goto L470
        end
        if a1 == "C" then
            vim1:SendKeyEvent(true, "C", false, game)
            vim1:SendKeyEvent(false, "C", false, game)
            goto L470
        end
        if a1 == "V" then
            vim1:SendKeyEvent(true, "V", false, game)
            vim1:SendKeyEvent(false, "V", false, game)
            goto L470
        end
        if a1 == "F" then
            vim1:SendKeyEvent(true, "F", false, game)
            vim1:SendKeyEvent(false, "F", false, game)
            goto L470
        end
        if a1 ~= "Y" then goto L470 end
        vim1:SendKeyEvent(true, "Y", false, game)
        vim1:SendKeyEvent(false, "Y", false, game)
    else
        if a0 == "Sword" then
            weaponSc("Sword")
            local v2 = v10(a0, a1)
            if not v10(a0, a1) then
                return
            end
            if a1 == "Z" then
                vim1:SendKeyEvent(true, "Z", false, game)
                vim1:SendKeyEvent(false, "Z", false, game)
                goto L470
            end
            if a1 == "X" then
                vim1:SendKeyEvent(true, "X", false, game)
                vim1:SendKeyEvent(false, "X", false, game)
                goto L470
            end
            if a1 == "C" then
                vim1:SendKeyEvent(true, "C", false, game)
                vim1:SendKeyEvent(false, "C", false, game)
                goto L470
            end
            if a1 == "V" then
                vim1:SendKeyEvent(true, "V", false, game)
                vim1:SendKeyEvent(false, "V", false, game)
                goto L470
            end
            if a1 == "F" then
                vim1:SendKeyEvent(true, "F", false, game)
                vim1:SendKeyEvent(false, "F", false, game)
                goto L470
            end
            if a1 ~= "Y" then goto L470 end
            vim1:SendKeyEvent(true, "Y", false, game)
            vim1:SendKeyEvent(false, "Y", false, game)
        else
            if a0 == "Blox Fruit" then
                weaponSc("Blox Fruit")
                local v2 = v10(a0, a1)
                if not v2 then
                    return
                end
                if a1 == "Z" then
                    vim1:SendKeyEvent(true, "Z", false, game)
                    vim1:SendKeyEvent(false, "Z", false, game)
                    goto L470
                end
                if a1 == "X" then
                    vim1:SendKeyEvent(true, "X", false, game)
                    vim1:SendKeyEvent(false, "X", false, game)
                    goto L470
                end
                if a1 == "C" then
                    vim1:SendKeyEvent(true, "C", false, game)
                    vim1:SendKeyEvent(false, "C", false, game)
                    goto L470
                end
                if a1 == "V" then
                    vim1:SendKeyEvent(true, "V", false, game)
                    vim1:SendKeyEvent(false, "V", false, game)
                    goto L470
                end
                if a1 == "F" then
                    vim1:SendKeyEvent(true, "F", false, game)
                    vim1:SendKeyEvent(false, "F", false, game)
                    goto L470
                end
                if a1 ~= "Y" then goto L470 end
                vim1:SendKeyEvent(true, "Y", false, game)
                vim1:SendKeyEvent(false, "Y", false, game)
            else
                if a0 == "Gun" then
                    weaponSc("Gun")
                    local v2 = v10(a0, a1)
                    if not v2 then
                        return
                    end
                    if a1 == "Z" then
                        vim1:SendKeyEvent(true, "Z", false, game)
                        vim1:SendKeyEvent(false, "Z", false, game)
                    else
                        if a1 == "X" then
                            vim1:SendKeyEvent(true, "X", false, game)
                            vim1:SendKeyEvent(false, "X", false, game)
                        else
                            if a1 == "C" then
                                vim1:SendKeyEvent(true, "C", false, game)
                                vim1:SendKeyEvent(false, "C", false, game)
                            else
                                if a1 == "V" then
                                    vim1:SendKeyEvent(true, "V", false, game)
                                    vim1:SendKeyEvent(false, "V", false, game)
                                else
                                    if a1 == "F" then
                                        vim1:SendKeyEvent(true, "F", false, game)
                                        vim1:SendKeyEvent(false, "F", false, game)
                                    else
                                        if a1 == "Y" then
                                            vim1:SendKeyEvent(true, "Y", false, game)
                                            vim1:SendKeyEvent(false, "Y", false, game)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    ::L470::
    if a0 == "nil" then
        if a1 == "Y" then
            vim1:SendKeyEvent(true, "Y", false, game)
            vim1:SendKeyEvent(false, "Y", false, game)
        end
    end
end
Useskills = v11
v10 = getrawmetatable
v11 = game
v10 = v10(v11)
v11 = "__namecall"
v11 = v10[v11]
v12 = setreadonly
local v13 = v10
local v14 = false
v12(v13, v14)
v12 = "__namecall"
v13 = newcclosure
v14 = function(...)
    local v1 = getnamecallmethod()
    local v2 = { ... }
    local v3 = tostring(v1)
    if v3 == "FireServer" then
        v3 = tostring(v2[1])
        if v3 == "RemoteEvent" then
            v3 = tostring(v2[2])
            if v3 ~= "true" then
                v3 = tostring(v2[2])
                if v3 ~= "false" then
                    if _G.FarmMastery_G then
                        if SoulGuitar then goto L36 end
                    else
                        if not _G.FarmMastery_Dev then
                            if not _G.FarmBlazeEM then
                                if not _G.Prehis_Skills then
                                    if not _G.SeaBeast1 then
                                        if not _G.FishBoat then
                                            if not _G.PGB then
                                                if not _G.Leviathan1 then
                                                    if not _G.Complete_Trials then
                                                        if _G.AimMethod then
                                                            if ABmethod == "Aim Player" then goto L87 end
                                                        else
                                                            if not _G.AimMethod or ABmethod ~= "Nearest Aim" then goto L95 end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    v2[2] = MousePos
                    return v11(unpack(v2))
                    return v3
                end
            end
        end
    end
    return v11(...)
    return v3
end
v13 = v13(v14)
v10[v12] = v13
v10 = function(a0)
    for v4, v5 in pairs(replicated:GetChildren()) do
        if v5:IsA("Model") then
            local v6 = typeof(a0)
            if v6 == "table" then
                if table.find(a0, v5.Name) then goto L27 end
            else
                if v5.Name ~= a0 then continue end
            end
            if v5:FindFirstChild("Humanoid") then
                if 0 < v5.Humanoid.Health then
                    return v5
                end
            end
        end
    end
    goto L7
    v1, v2 = game.Workspace.Enemies:GetChildren()
    for v6, v7 in next, v1, v2 do
        if v7:IsA("Model") then
            local v8 = typeof(a0)
            if v8 == "table" then
                if table.find(a0, v7.Name) then goto L68 end
            else
                if v7.Name ~= a0 then continue end
            end
            if v7:FindFirstChild("Humanoid") then
                if 0 < v7.Humanoid.Health then
                    return v7
                end
            end
        end
    end
    goto L48
end
GetConnectionEnemies = function(a0)
    for v4, v5 in pairs(replicated:GetChildren()) do
        if v5:IsA("Model") then
            local v6 = typeof(a0)
            if v6 == "table" then
                if table.find(a0, v5.Name) then goto L27 end
            else
                if v5.Name ~= a0 then continue end
            end
            if v5:FindFirstChild("Humanoid") then
                if 0 < v5.Humanoid.Health then
                    return v5
                end
            end
        end
    end
    goto L7
    v1, v2 = game.Workspace.Enemies:GetChildren()
    for v6, v7 in next, v1, v2 do
        if v7:IsA("Model") then
            local v8 = typeof(a0)
            if v8 == "table" then
                if table.find(a0, v7.Name) then goto L68 end
            else
                if v7.Name ~= a0 then continue end
            end
            if v7:FindFirstChild("Humanoid") then
                if 0 < v7.Humanoid.Health then
                    return v7
                end
            end
        end
    end
    goto L48
end
v10 = function()
    local v0 = game.Workspace.Terrain
    game.Workspace.Terrain.WaterWaveSize = 0
    v0.WaterWaveSpeed = 0
    v0.WaterReflectance = 0
    v0.WaterTransparency = 0
    game.Lighting.GlobalShadows = false
    game.Lighting.FogEnd = 9000000000
    game.Lighting.Brightness = 0
    local v1 = settings()
    v1.Rendering.QualityLevel = "Level01"
    for v4, v5 in pairs(game:GetDescendants()) do
        if not v5:IsA("Part") then
            if v5:IsA("Union") or v5:IsA("CornerWedgePart") or v5:IsA("TrussPart") then goto L119 end
            if not v5:IsA("Decal") then
                if not v5:IsA("Texture") then
                    if not v5:IsA("ParticleEmitter") then
                        if v5:IsA("Trail") then goto L70 end
                    else
                        v5.Lifetime = NumberRange.new(0)
                        continue
                    end
                    if v5:IsA("Explosion") then
                        v5.BlastPressure = 1
                        v5.BlastRadius = 1
                        continue
                    end
                    if not v5:IsA("Fire") then
                        if v5:IsA("SpotLight") or v5:IsA("Smoke") then goto L106 end
                        if not v5:IsA("Sparkles") then goto L108 end
                    else
    ::L106::
                        v5.Enabled = false
                        continue
                    end
                    if not v5:IsA("MeshPart") then continue end
                    v5.Material = "Plastic"
                    v5.Reflectance = 0
                    v5.TextureID = 1.0385902758728956e+16
                    continue
                end
            end
            v5.Transparency = 1
        else
    ::L119::
            v5.Material = "Plastic"
            v5.Reflectance = 0
        end
    end
    goto L27
    for v4, v5 in pairs(game.Lighting:GetChildren()) do
        if not v5:IsA("BlurEffect") then
            if v5:IsA("SunRaysEffect") or v5:IsA("ColorCorrectionEffect") or v5:IsA("BloomEffect") then goto L158 end
            if not v5:IsA("DepthOfFieldEffect") then continue end
        else
    ::L158::
            v5.Enabled = false
        end
    end
    goto L130
end
LowCpu = function()
    local v0 = game.Workspace.Terrain
    game.Workspace.Terrain.WaterWaveSize = 0
    v0.WaterWaveSpeed = 0
    v0.WaterReflectance = 0
    v0.WaterTransparency = 0
    game.Lighting.GlobalShadows = false
    game.Lighting.FogEnd = 9000000000
    game.Lighting.Brightness = 0
    local v1 = settings()
    v1.Rendering.QualityLevel = "Level01"
    for v4, v5 in pairs(game:GetDescendants()) do
        if not v5:IsA("Part") then
            if v5:IsA("Union") or v5:IsA("CornerWedgePart") or v5:IsA("TrussPart") then goto L119 end
            if not v5:IsA("Decal") then
                if not v5:IsA("Texture") then
                    if not v5:IsA("ParticleEmitter") then
                        if v5:IsA("Trail") then goto L70 end
                    else
                        v5.Lifetime = NumberRange.new(0)
                        continue
                    end
                    if v5:IsA("Explosion") then
                        v5.BlastPressure = 1
                        v5.BlastRadius = 1
                        continue
                    end
                    if not v5:IsA("Fire") then
                        if v5:IsA("SpotLight") or v5:IsA("Smoke") then goto L106 end
                        if not v5:IsA("Sparkles") then goto L108 end
                    else
    ::L106::
                        v5.Enabled = false
                        continue
                    end
                    if not v5:IsA("MeshPart") then continue end
                    v5.Material = "Plastic"
                    v5.Reflectance = 0
                    v5.TextureID = 1.0385902758728956e+16
                    continue
                end
            end
            v5.Transparency = 1
        else
    ::L119::
            v5.Material = "Plastic"
            v5.Reflectance = 0
        end
    end
    goto L27
    for v4, v5 in pairs(game.Lighting:GetChildren()) do
        if not v5:IsA("BlurEffect") then
            if v5:IsA("SunRaysEffect") or v5:IsA("ColorCorrectionEffect") or v5:IsA("BloomEffect") then goto L158 end
            if not v5:IsA("DepthOfFieldEffect") then continue end
        else
    ::L158::
            v5.Enabled = false
        end
    end
    goto L130
end
v10 = function()
    if not GetBP("Dragon-Dragon") then
        if not GetBP("Gas-Gas") then
            if not GetBP("Yeti-Yeti") then
                if not GetBP("Kitsune-Kitsune") then
                    local v0 = GetBP("T-Rex-T-Rex")
                    if not v0 then
                        return
                    end
                end
            end
        end
    end
    return true
end
CheckF = function()
    if not GetBP("Dragon-Dragon") then
        if not GetBP("Gas-Gas") then
            if not GetBP("Yeti-Yeti") then
                if not GetBP("Kitsune-Kitsune") then
                    local v0 = GetBP("T-Rex-T-Rex")
                    if not v0 then
                        return
                    end
                end
            end
        end
    end
    return true
end
v10 = function()
    v0, v1, v2 = pairs(workspace.Boats:GetChildren())
    local v3 = v0(v0, v1, v2)
    local v4 = table.pack(v3())
    if v4[1] then
        local v5 = v4[3]
        while true do
            local v6 = tostring(v5.Owner.Value)
            local v7 = tostring(plr.Name)
            if v6 == v7 then break end
            v6 = table.pack(v3())
            if not v6[1] then
                return false
            end
        end
        return v5
    end
    return false
end
CheckBoat = v10
v10 = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4.Name == "FishBoat" then
            local v5 = v4:FindFirstChild("Health")
            if 0 < v5.Value then
                return true
            end
        end
    end
    goto L8
    return false
end
CheckEnemiesBoat = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4.Name == "FishBoat" then
            local v5 = v4:FindFirstChild("Health")
            if 0 < v5.Value then
                return true
            end
        end
    end
    goto L8
    return false
end
v10 = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4.Name ~= "PirateGrandBrigade" then
            if v4.Name == "PirateBrigade" then goto L16 end
        else
            local v5 = v4:FindFirstChild("Health")
            if 0 < v5.Value then
                return true
            end
        end
    end
    goto L8
    return false
end
CheckPirateGrandBrigade = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4.Name ~= "PirateGrandBrigade" then
            if v4.Name == "PirateBrigade" then goto L16 end
        else
            local v5 = v4:FindFirstChild("Health")
            if 0 < v5.Value then
                return true
            end
        end
    end
    goto L8
    return false
end
v10 = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4.Name == "Shark" then
            if v9.Alive(v4) then
                return true
            end
        end
    end
    goto L8
    return false
end
CheckShark = v10
v10 = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4.Name == "Terrorshark" then
            if v9.Alive(v4) then
                return true
            end
        end
    end
    goto L8
    return false
end
CheckTerrorShark = v10
v10 = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4.Name == "Piranha" then
            if v9.Alive(v4) then
                return true
            end
        end
    end
    goto L8
    return false
end
CheckPiranha = v10
v10 = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4.Name ~= "Fish Crew Member" then
            if v4.Name == "Haunted Crew Member" then goto L15 end
        else
            if v9.Alive(v4) then
                return true
            end
        end
    end
    goto L8
    return false
end
CheckFishCrew = v10
v10 = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4.Name == "Haunted Crew Member" then
            if v9.Alive(v4) then
                return true
            end
        end
    end
    goto L8
    return false
end
CheckHauntedCrew = v10
v10 = function()
    if workspace.SeaBeasts:FindFirstChild("SeaBeast1") then
        return true
    end
    return false
end
CheckSeaBeast = function()
    if workspace.SeaBeasts:FindFirstChild("SeaBeast1") then
        return true
    end
    return false
end
v10 = function()
    if workspace.SeaBeasts:FindFirstChild("Leviathan") then
        return true
    end
    return false
end
CheckLeviathan = function()
    if workspace.SeaBeasts:FindFirstChild("Leviathan") then
        return true
    end
    return false
end
v10 = function()
    v0, v1 = plr.Backpack:GetChildren()
    for v5, v6 in next, v0, v1 do
        StoreFruit = v6:FindFirstChild("EatRemote", true)
        if StoreFruit then
            local v7 = replicated.Remotes.CommF_.InvokeServer
            local v8 = replicated.Remotes.CommF_
            local v9 = "StoreFruit"
            local v10 = StoreFruit.Parent:GetAttribute("OriginalName")
            replicated.Remotes.CommF_:InvokeServer(v9, v10, plr.Backpack:FindFirstChild(v6.Name))
        end
    end
    goto L9
end
UpdStFruit = function()
    v0, v1 = plr.Backpack:GetChildren()
    for v5, v6 in next, v0, v1 do
        StoreFruit = v6:FindFirstChild("EatRemote", true)
        if StoreFruit then
            local v7 = replicated.Remotes.CommF_.InvokeServer
            local v8 = replicated.Remotes.CommF_
            local v9 = "StoreFruit"
            local v10 = StoreFruit.Parent:GetAttribute("OriginalName")
            replicated.Remotes.CommF_:InvokeServer(v9, v10, plr.Backpack:FindFirstChild(v6.Name))
        end
    end
    goto L9
end
v10 = function(a0)
    if a0 then
        local v1 = plr.Character
        for v5, v6 in pairs(workspace:GetChildren()) do
            if string.find(v6.Name, "Fruit") then
                v6.Handle.CFrame = v1.HumanoidRootPart.CFrame
            end
        end
        goto L11
    end
end
collectFruits = function(a0)
    if a0 then
        local v1 = plr.Character
        for v5, v6 in pairs(workspace:GetChildren()) do
            if string.find(v6.Name, "Fruit") then
                v6.Handle.CFrame = v1.HumanoidRootPart.CFrame
            end
        end
        goto L11
    end
end
v10 = function()
    if World1 then
        return Lighting.FantasySky.MoonTextureId
    end
    if World2 then
        return Lighting.FantasySky.MoonTextureId
    end
    if World3 then
        return Lighting.Sky.MoonTextureId
    end
end
Getmoon = function()
    if World1 then
        return Lighting.FantasySky.MoonTextureId
    end
    if World2 then
        return Lighting.FantasySky.MoonTextureId
    end
    if World3 then
        return Lighting.Sky.MoonTextureId
    end
end
v10 = function()
    v0, v1 = plr.Backpack:GetChildren()
    for v5, v6 in next, v0, v1 do
        if string.find(v6.Name, "Fruit") then
            EquipWeapon(v6.Name)
            wait(0.1)
            if plr.PlayerGui.Main.Dialogue.Visible == true then
                plr.PlayerGui.Main.Dialogue.Visible = false
            end
            EquipWeapon(v6.Name)
            local v7 = plr.Character:FindFirstChild(v6.Name)
            v7.EatRemote:InvokeServer("Drop")
        end
    end
    goto L9
    for v5, v6 in pairs(plr.Character:GetChildren()) do
        if string.find(v6.Name, "Fruit") then
            EquipWeapon(v6.Name)
            wait(0.1)
            if plr.PlayerGui.Main.Dialogue.Visible == true then
                plr.PlayerGui.Main.Dialogue.Visible = false
            end
            EquipWeapon(v6.Name)
            local v7 = plr.Character:FindFirstChild(v6.Name)
            v7.EatRemote:InvokeServer("Drop")
        end
    end
    goto L56
end
DropFruits = function()
    v0, v1 = plr.Backpack:GetChildren()
    for v5, v6 in next, v0, v1 do
        if string.find(v6.Name, "Fruit") then
            EquipWeapon(v6.Name)
            wait(0.1)
            if plr.PlayerGui.Main.Dialogue.Visible == true then
                plr.PlayerGui.Main.Dialogue.Visible = false
            end
            EquipWeapon(v6.Name)
            local v7 = plr.Character:FindFirstChild(v6.Name)
            v7.EatRemote:InvokeServer("Drop")
        end
    end
    goto L9
    for v5, v6 in pairs(plr.Character:GetChildren()) do
        if string.find(v6.Name, "Fruit") then
            EquipWeapon(v6.Name)
            wait(0.1)
            if plr.PlayerGui.Main.Dialogue.Visible == true then
                plr.PlayerGui.Main.Dialogue.Visible = false
            end
            EquipWeapon(v6.Name)
            local v7 = plr.Character:FindFirstChild(v6.Name)
            v7.EatRemote:InvokeServer("Drop")
        end
    end
    goto L56
end
v10 = function(a0)
    local v1 = plr.Backpack:FindFirstChild(a0)
    if not plr.Backpack:FindFirstChild(a0) then
        v1 = plr.Character:FindFirstChild(a0)
    end
    return v1
end
GetBP = function(a0)
    local v1 = plr.Backpack:FindFirstChild(a0)
    if not plr.Backpack:FindFirstChild(a0) then
        v1 = plr.Character:FindFirstChild(a0)
    end
    return v1
end
v10 = function(a0)
    for v4, v5 in pairs(replicated.Remotes.CommF_:InvokeServer("getInventory")) do
        local v6 = type(v5)
        if v6 == "table" then
            if v5.Name == a0 then
                return true
            end
            if plr.Character:FindFirstChild(a0) then
                return true
            end
            if plr.Backpack:FindFirstChild(a0) then
                return true
            end
        end
    end
    goto L10
    return false
end
GetIn = function(a0)
    for v4, v5 in pairs(replicated.Remotes.CommF_:InvokeServer("getInventory")) do
        local v6 = type(v5)
        if v6 == "table" then
            if v5.Name == a0 then
                return true
            end
            if plr.Character:FindFirstChild(a0) then
                return true
            end
            if plr.Backpack:FindFirstChild(a0) then
                return true
            end
        end
    end
    goto L10
    return false
end
v10 = function(a0)
    for v4, v5 in pairs(replicated.Remotes.CommF_:InvokeServer("getInventory")) do
        local v6 = type(v5)
        if v6 == "table" then
            if v5.Type == "Material" then
                if v5.Name == a0 then
                    return v5.Count
                end
            end
        end
    end
    goto L10
    return 0
end
GetM = function(a0)
    for v4, v5 in pairs(replicated.Remotes.CommF_:InvokeServer("getInventory")) do
        local v6 = type(v5)
        if v6 == "table" then
            if v5.Type == "Material" then
                if v5.Name == a0 then
                    return v5.Count
                end
            end
        end
    end
    goto L10
    return 0
end
v10 = function(a0)
    local v1 = replicated.Remotes.CommF_:InvokeServer("getInventory")
    local v2 = type(v1)
    if v2 ~= "table" then
        return false
    end
    for v5, v6 in pairs(v1) do
        local v7 = type(v6)
        if v7 == "table" then
            if v6.Type == "Sword" then
                if v6.Name == a0 then
                    return true
                end
                if plr.Character then
                    if plr.Character:FindFirstChild(a0) then
                        return true
                    end
                end
                if not plr.Backpack then
                else
                    if plr.Backpack:FindFirstChild(a0) then
                        return true
                    end
                end
            end
        end
    end
    goto L18
    return false
end
GetWP = function(a0)
    local v1 = replicated.Remotes.CommF_:InvokeServer("getInventory")
    local v2 = type(v1)
    if v2 ~= "table" then
        return false
    end
    for v5, v6 in pairs(v1) do
        local v7 = type(v6)
        if v7 == "table" then
            if v6.Type == "Sword" then
                if v6.Name == a0 then
                    return true
                end
                if plr.Character then
                    if plr.Character:FindFirstChild(a0) then
                        return true
                    end
                end
                if not plr.Backpack then
                else
                    if plr.Backpack:FindFirstChild(a0) then
                        return true
                    end
                end
            end
        end
    end
    goto L18
    return false
end
v10 = function(a0, a1)
    local v2 = Root
    if not Root then
        return
    end
    if a0 == "Soru" then
        if not a1 then goto L68 end
        v2 = next
        v3, v4 = getgc()
        for v8, v9 in v2, v3, v4 do
            if plr.Character.Soru then
                local v10 = typeof(v9)
                if v10 == "function" then
                    v10 = getfenv(v9)
                    if v10.script == plr.Character.Soru then
                        v10 = next
                        v11, v12 = getupvalues(v9)
                        for v16, v17 in v10, v11, v12 do
                            local v18 = typeof(v17)
                            if v18 == "table" then
                                wait(Sec)
                                v17.LastUse = 0
                                if plr.Character.Humanoid.Health > 0 then goto L53 end
                            end
                        end
                        goto L47
                    end
                end
            end
        end
        goto L18
    else
    ::L68::
        if a0 == "Energy" then
            if not a1 then goto L82 end
            local v4 = function()
                if a1 then
                    plr.Character.Energy.Value = Energy
                end
            end
            plr.Character.Energy.Changed:connect(v4)
        else
    ::L82::
            if a0 == "Observation" then
                if a1 then
                    plr.VisionRadius.Value = math.huge
                end
            end
        end
    end
end
getInfinity_Ability = function(a0, a1)
    local v2 = Root
    if not Root then
        return
    end
    if a0 == "Soru" then
        if not a1 then goto L68 end
        v2 = next
        v3, v4 = getgc()
        for v8, v9 in v2, v3, v4 do
            if plr.Character.Soru then
                local v10 = typeof(v9)
                if v10 == "function" then
                    v10 = getfenv(v9)
                    if v10.script == plr.Character.Soru then
                        v10 = next
                        v11, v12 = getupvalues(v9)
                        for v16, v17 in v10, v11, v12 do
                            local v18 = typeof(v17)
                            if v18 == "table" then
                                wait(Sec)
                                v17.LastUse = 0
                                if plr.Character.Humanoid.Health > 0 then goto L53 end
                            end
                        end
                        goto L47
                    end
                end
            end
        end
        goto L18
    else
    ::L68::
        if a0 == "Energy" then
            if not a1 then goto L82 end
            local v4 = function()
                if a1 then
                    plr.Character.Energy.Value = Energy
                end
            end
            plr.Character.Energy.Changed:connect(v4)
        else
    ::L82::
            if a0 == "Observation" then
                if a1 then
                    plr.VisionRadius.Value = math.huge
                end
            end
        end
    end
end
v10 = function()
    pcall(function()
        local v0 = math.random(1, math.random(40, 75))
        for v3 = v0, 100 do
            local v4 = next
            local v5 = replicated.__ServerBrowser:InvokeServer(v3)
            for v7, v8 in v4, v5 do
                local v9 = tonumber(v8.Count)
                if v9 < 12 then
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, v7)
                end
            end
            goto L21
        end
    end)
end
Hop = function()
    pcall(function()
        local v0 = math.random(1, math.random(40, 75))
        for v3 = v0, 100 do
            local v4 = next
            local v5 = replicated.__ServerBrowser:InvokeServer(v3)
            for v7, v8 in v4, v5 do
                local v9 = tonumber(v8.Count)
                if v9 < 12 then
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, v7)
                end
            end
            goto L21
        end
    end)
end
v10 = Instance
v10 = v10.new
v11 = "Part"
v12 = workspace
v10 = v10(v11, v12)
v11 = "Size"
v12 = Vector3
v12 = v12.new
v13 = 1
v14 = 1
local v15 = 1
v12 = v12(v13, v14, v15)
v10[v11] = v12
v11 = "Name"
v12 = "Rip_Indra"
v10[v11] = v12
v11 = "Anchored"
v12 = true
v10[v11] = v12
v11 = "CanCollide"
v12 = false
v10[v11] = v12
v11 = "CanTouch"
v12 = false
v10[v11] = v12
v11 = "Transparency"
v12 = 1
v10[v11] = v12
v11 = workspace
v13 = "FindFirstChild"
v13 = "Name"
v13 = v10[v13]
v11 = v11(v11, v13)
if v11 then
    if v11 ~= v10 then
        v14 = "Destroy"
        v12(v11)
    end
end
v11 = task
v12 = "spawn"
v11 = v11[v12]
v12 = function()
    while true do
        if not task.wait() then break end
        if v10 then
            if v10.Parent == workspace then
                if shouldTween then
                    getgenv().OnFarm = true
                    continue
                end
                getgenv().OnFarm = false
                continue
            end
        end
        getgenv().OnFarm = false
    end
end
v11(v12)
v11 = task
v12 = "spawn"
v11 = v11[v12]
v12 = function()
    local v0 = game
    v0 = v0.Players
    v0 = v0.LocalPlayer
    while true do
        task.wait()
        if not v0.Character then continue end
        if not v0.Character.PrimaryPart then continue end
        break
    end
    v10.CFrame = v0.Character.PrimaryPart.CFrame
    while true do
        if not task.wait() then break end
        local v2 = function()
            local v0 = getgenv()
            if v0.OnFarm then
                if not _G.WasOnFarm then
                    _G.WasOnFarm = true
                end
                if v10 then
                    local v1 = workspace
                    if v10.Parent == workspace then
                        v0 = v0.Character
                        if v0.Character then
                        end
                        if v0 then
                            if (v0.Position - v10.Position).Magnitude > 200 then goto L46 end
                            v0.CFrame = CFrame.new(v10.Position)
                        else
                            v10.CFrame = v0.CFrame
                        end
                    end
                end
                v0 = v0.Character
                if not v0.Character then goto L94 end
                for v4, v5 in pairs(v0:GetChildren()) do
                    if v5:IsA("BasePart") then
                        v5.CanCollide = false
                    end
                end
                goto L58
            else
                if _G.WasOnFarm then
                    _G.WasOnFarm = false
                    if v0.Character then
                        for v4, v5 in pairs(v0:GetChildren()) do
                            if v5:IsA("BasePart") then
                                v5.CanCollide = true
                            end
                        end
                        goto L85
                    end
                end
            end
        end
        pcall(v2)
    end
end
v11(v12)
v11 = game
v13 = "ReplicatedStorage"
v11 = v11:GetService(v13)
v12 = game
v14 = "TweenService"
v12:GetService(v14)
v12 = game
v14 = "RunService"
v12:GetService(v14)
v12 = game
v14 = "Players"
v12 = v12:GetService(v14)
v12 = v12.LocalPlayer
v13 = game
v13 = v13.PlaceId
v14 = 2753915549
if v13 ~= v14 then
    v13 = game
    v13 = v13.PlaceId
    v14 = 85211729168715
    if v13 ~= v14 then
        v13 = false
    end
end
v13 = true
sea1 = v13
v13 = game
v13 = v13.PlaceId
v14 = 4442272183
if v13 ~= v14 then
    v13 = game
    v13 = v13.PlaceId
    v14 = 79091703265657
    if v13 ~= v14 then
        v13 = false
    end
end
v13 = true
sea2 = v13
v13 = game
v13 = v13.PlaceId
v14 = 7449423635
if v13 ~= v14 then
    v13 = game
    v13 = v13.PlaceId
    v14 = 100117331123089
    if v13 ~= v14 then
        v13 = false
    end
end
v13 = true
sea3 = v13
v13 = { [v14] = v15, [v14] = v15, [v14] = v15, [v14] = v15, [v14] = v15 }
v14 = "Tween Speed"
v15 = 200
v14 = "Bypass Teleport"
v15 = false
v14 = "Up Y"
v15 = false
v14 = "Up Y When Low Health"
v15 = false
v14 = "Same Y"
v15 = false
v14 = CFrame
v14 = v14.new
v15 = 10641.0918
local v16 = -1953.92981
local v17 = 9825.07031
local v18 = -0.652825892
local v19 = -9.2805891e-08
local v20 = -0.757508039
local v21 = -2.73638356e-08
local v22 = 1
local v23 = -9.89323823e-08
local v24 = 0.757508039
local v25 = -4.38572947e-08
local v26 = -0.652825892
v14 = v14(v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26)
v15 = CFrame
v15 = v15.new
v16 = -16271.126
v17 = 25.5847301
v18 = 1371.98755
v19 = 0.999396622
v20 = -5.78875188e-08
v21 = -0.0347310975
v22 = 5.52972779e-08
v23 = 1
v24 = -8.7544322e-08
v25 = 0.034731105
v26 = 8.28877091e-08
local v27 = 0.999396741
v15 = v15(v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27)
v16 = function(a0)
    if not a0 then
        return
    end
    local v1 = typeof(a0)
    if v1 == "Vector3" then
        return CFrame.new(a0)
        return v1
    end
    v1 = typeof(a0)
    if v1 == "CFrame" then
        return a0
    end
    v1 = typeof(a0)
    if v1 == "Model" then
        return a0:GetPivot()
        return v1
    end
    if a0.CFrame then
        return a0.CFrame
    end
    return nil
end
Convert_CFrame = function(a0)
    if not a0 then
        return
    end
    local v1 = typeof(a0)
    if v1 == "Vector3" then
        return CFrame.new(a0)
        return v1
    end
    v1 = typeof(a0)
    if v1 == "CFrame" then
        return a0
    end
    v1 = typeof(a0)
    if v1 == "Model" then
        return a0:GetPivot()
        return v1
    end
    if a0.CFrame then
        return a0.CFrame
    end
    return nil
end
v16 = function(a0, a1, a2)
    if a0 == nil then
        return 9000000000
    end
    if not v12.Character then
        return 9000000000
    end
    local v4 = v3:FindFirstChild("Humanoid")
    if v4 then
        if v4.Health <= 0 then goto L22 end
    else
        return 9000000000
    end
    if a1 == nil then
        local v5 = v3:FindFirstChild("HumanoidRootPart")
        if not v5 then
            return 9000000000
        end
    end
    local v5 = Convert_CFrame(a0)
    local v6 = Convert_CFrame(a1)
    if a2 then
        local v7 = Vector3.new(v5.X, 0, v5.Z)
        local v8 = Vector3.new(v6.X, 0, v6.Z)
        return (v7 - v8).Magnitude
    end
    return (v5.Position - v6.Position).Magnitude
end
GetDistance = v16
v16 = function(a0)
    local v1 = workspace:FindFirstChild("_WorldOrigin")
    if not v1 then
        local v2 = { Name = "" }
        return v2
    end
    v3, v4 = v1.Locations:GetChildren()
    for v8, v9 in next, v3, v4 do
        if v9:FindFirstChild("Mesh") then
            if (v2.Position - v9.Position).Magnitude <= v9.Mesh.Scale.X then
                return v9
            end
        end
    end
    goto L20
    local v5 = { Name = "" }
    return v5
end
InArea = function(a0)
    local v1 = workspace:FindFirstChild("_WorldOrigin")
    if not v1 then
        local v2 = { Name = "" }
        return v2
    end
    v3, v4 = v1.Locations:GetChildren()
    for v8, v9 in next, v3, v4 do
        if v9:FindFirstChild("Mesh") then
            if (v2.Position - v9.Position).Magnitude <= v9.Mesh.Scale.X then
                return v9
            end
        end
    end
    goto L20
    local v5 = { Name = "" }
    return v5
end
v16 = function(a0)
    local v1 = workspace:FindFirstChild("_WorldOrigin")
    if v1 then
        if workspace._WorldOrigin:FindFirstChild("PlayerSpawns") then
            v1 = workspace._WorldOrigin.PlayerSpawns:FindFirstChild("Pirates")
        end
    end
    if not v1 then
        return
    end
    v2, v3 = v1:GetChildren()
    for v7, v8 in next, v2, v3 do
        if v8:FindFirstChild("Part") then
            if (v8.Part.Position - a0.Position).Magnitude <= 2500 then
                return v8
            end
        end
    end
    goto L29
end
GetSpawnPoint = function(a0)
    local v1 = workspace:FindFirstChild("_WorldOrigin")
    if v1 then
        if workspace._WorldOrigin:FindFirstChild("PlayerSpawns") then
            v1 = workspace._WorldOrigin.PlayerSpawns:FindFirstChild("Pirates")
        end
    end
    if not v1 then
        return
    end
    v2, v3 = v1:GetChildren()
    for v7, v8 in next, v2, v3 do
        if v8:FindFirstChild("Part") then
            if (v8.Part.Position - a0.Position).Magnitude <= 2500 then
                return v8
            end
        end
    end
    goto L29
end
v16 = function()
    local v0 = function(a0)
        v1, v2 = v12.Backpack:GetChildren()
        for v6, v7 in next, v1, v2 do
            if v7:IsA("Tool") then
                if v7.Name == a0 then
                    return v7
                end
                if string.find(v7.Name, a0) then
                    return v7
                end
            end
        end
        goto L9
        v3, v4 = v12.Character:GetChildren()
        for v8, v9 in next, v3, v4 do
            if v9:IsA("Tool") then
                if v9.Name ~= a0 then
                    if string.find(v9.Name, a0) then goto L54 end
                else
        ::L54::
                    return v9
                end
            end
        end
        goto L38
    end
    if not v0("God's Chalice") then
        if v0("Fist of Darkness") or v0("Sweet Chalice") or v0("Hallow Essence") then goto L31 end
        if not v0("Flower1") then goto L33 end
    else
        return true
    end
    return false
end
CheckLegendaryItems = v16
v16 = function()
    if not v12.Character then
        return nil
    end
    local v1 = v0:FindFirstChild("Humanoid")
    if v1 then
        return v1
    end
    local v2 = tick()
    v2 = v2 + 5
    local v3 = nil
    while true do
        local v4 = tick()
        if v4 >= v2 then
            return nil
        end
        v4 = v0:FindFirstChild("Humanoid")
        if v4 then break end
        task.wait(0.1)
    end
    return v3
end
WaitForHumanoid = v16
v16 = function(a0)
    if a0 then
        for v4, v5 in pairs(v11.Remotes.CommF_:InvokeServer("getInventory")) do
            if v5.Name == a0 then
                return true
            end
        end
        goto L12
    end
    return false
end
checkinventory = v16
v16 = function(a0, a1)
    if a1 then v2 = a1; goto L7 end
    local v2 = v12.Character.HumanoidRootPart.CFrame
    local v3 = CFrame.new(a0.X, v12.Character.HumanoidRootPart.CFrame.Y, a0.Z)
    v3 = v3.Position
    local v4 = CFrame.new(v2.X, v2.Y, v2.Z)
    return (v3 - v4.Position).Magnitude
end
getdis = v16
v16 = function(a0)
    local v1 = InArea(a0)
    if v1.Name == "" then
        return false
    end
    if v13["Bypass Teleport"] then
        if not v1:find("Dimension") then
            local v2 = v1:find("Submerged")
            if not v2 then
                if v1 ~= "Sealed Cavern" then
                    v2 = v1:lower()
                    if not v2:find("under") then
                        if not CheckLegendaryItems() then
                            if v12.Data then
                                if v12.Data.LastSpawnPoint then
                                    if v12.Data.LastSpawnPoint.Value == "SubmergedIsland" then
                                        return false
                                    end
                                end
                            end
                            v2 = GetDistance(a0.Position)
                            if v2 <= 3500 then
                                return false
                            end
                            return true
                        end
                    end
                end
            end
        end
    end
    return false
end
CanBypassTeleport = v16
v16 = function(a0)
    local v1 = math.huge
    local v2 = nil
    local v3 = workspace._WorldOrigin.PlayerSpawns.Pirates:GetChildren()
    local v4 = v12.Character
    if v12.Character then
        v4 = v12.Character:FindFirstChild("HumanoidRootPart")
    end
    if not v4 then
        return nil
    end
    for v8, v9 in next, v3 do
        if v9:FindFirstChild("Part") then
            if 3000 <= (a0.Position - v4.Position).Magnitude then
                local v10 = GetSpawnPoint(v9.Part)
                local v11 = GetSpawnPoint(v4)
                if v10 ~= v11 then
                    if (v9.Part.Position - v4.Position).Magnitude <= 10000 then
                        if (v9.Part.Position - a0.Position).Magnitude <= v1 then
                        end
                    end
                end
            end
        end
    end
    goto L28
    return v2
end
GetBypassCFrame = v16
v16 = function(a0)
    if not v12.Character then
        return
    end
    local v2 = WaitForHumanoid()
    if v2 then
        if v2.Health <= 0 then goto L15 end
    else
    ::L15::
        return
    end
    if CanBypassTeleport(a0) then
        if GetBypassCFrame(a0) then
            local v3 = GetBypassCFrame(a0)
            if v3 then
                if v3:FindFirstChild("Part") then
                    v1.LastSpawnPoint.Disabled = true
                    v11.Remotes.CommF_:InvokeServer("SetLastSpawnPoint", v3.Name)
                    v11.Remotes.CommF_:InvokeServer("SetSpawnPoint")
                    v1:PivotTo(v3.Part.CFrame)
                    v2:ChangeState(15)
                    while true do
                        task.wait()
                        if not v12.Character then
                            continue
                        end
                        if not WaitForHumanoid() then continue end
                        local v4 = WaitForHumanoid()
                        if 0 >= v4.Health then continue end
                        break
                    end
                end
            end
        end
    end
end
BypassTP = v16
v16 = function()
    local v0 = getdis(CFrame.new(28310.0234, 14895.1123, 109.456741))
    if 1500 < v0 then
        v11.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(28310.0234, 14895.1123, 109.456741))
        wait(0.3)
    end
    v0 = CFrame.new(28607.5352, 14896.5449, 106.011726)
    _tp(v0)
    while true do
        wait()
        local v1 = getdis(v0)
        if v1 <= 5 then break end
    end
    wait(0.5)
    for v4 = 1, 4 do
        v11.Remotes.CommF_:InvokeServer("RaceV4Progress", "TeleportBack")
    end
end
totopofgreattree = v16
v16 = function(a0)
    local v1 = a0
    local v2 = typeof(a0)
    if v2 == "CFrame" then
    end
    if sea1 then
        local v3 = {
            Sky3 = Vector3.new(-7894, 5547, -380),
            Sky3Exit = Vector3.new(-4607, 874, -1667),
            UnderWater = Vector3.new(61163, 11, 1819),
            ["Underwater City"] = Vector3.new(61165.19140625, 0.18704631924629211, 1897.379150390625),
            ["Pirate Village"] = Vector3.new(-1242.4625244140625, 4.787059783935547, 3901.282958984375),
            UnderwaterExit = Vector3.new(4050, -1, -1814)
        }
    else
        if sea2 then
            local v3 = {
                ["Swan Mansion"] = Vector3.new(-390, 332, 673),
                ["Swan Room"] = Vector3.new(2285, 15, 905),
                ["Cursed Ship"] = Vector3.new(923, 126, 32852),
                ["Zombie Island"] = Vector3.new(-6509, 83, -133)
            }
        else
            local v3 = {
                ["Hydra Island"] = Vector3.new(5657.88623046875, 1013.0790405273438, -335.4996337890625),
                Mansion = Vector3.new(-12462, 375, -7552),
                Castle = Vector3.new(-5036, 315, -3179),
                ["Temple of Time"] = Vector3.new(28286, 14897, 103),
                ["Greate Tree"] = Vector3.new(3024.1709, 2280.69434, -7325.12793)
            }
            if not checkinventory("Valkyrie Helm") then
                return
            end
        end
    end
    local v3 = nil
    local v4 = math.huge
    for v8, v9 in pairs(v2) do
        local v10 = typeof(v9)
        if v10 == "Vector3" then
            if not (v9 - v1).Magnitude then goto L155 end
        else
        end
        if v10 < v4 then
        end
    end
    goto L144
    if v3 then
        if v4 then
            local v5 = getdis(a0)
            if v4 < v5 then
                pcall(function()
                    if _G.TweenCache then
                        _G.TweenCache:Cancel()
                    end
                end)
                v5 = typeof(v3)
                if v5 == "Vector3" then
                    if v3.X == 3024.1709 then
                        if v3.Y == 2280.69434 then
                            if v3.Z == -7325.12793 then
                                v5 = false
                            end
                        end
                    end
                end
                v5 = true
                if not true then
                    local v6 = v11.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")
                    if 2 <= v6 then
                        v5 = false
                    end
                end
                if v5 then
                    local v6 = getdis(a0)
                    if v4 >= v6 then goto L242 end
                    v6 = v11.Remotes.CommF_.InvokeServer
                    local v7 = v11.Remotes.CommF_
                    local v8 = "requestEntrance"
                    local v9 = typeof(v3)
                    if v9 == "Vector3" then
                        if v3 then v9 = v3; goto L232 end
                    else
                    end
    ::L232::
                    v11.Remotes.CommF_:InvokeServer(v8, v9)
                    wait(1)
                else
                    totopofgreattree()
                    wait(1)
                end
            end
        end
    end
end
requestentrance = v16
v16 = function(a0)
    local v3 = a0
    local v2 = typeof(v3)
    if v2 == "Vector3" then
        v3 = a0
        v2 = CFrame.new(v3)
        local v1 = v2
    else
        v3 = a0
        v2 = typeof(v3)
        if v2 == "CFrame" then
            local v1 = a0
        else
            if not a0 then v1 = a0; goto L23 end
            local v1 = a0.CFrame
        end
    end
    ::L23::
    if not v1 then
        return
    end
    if plr.Character then
        if plr.Character:FindFirstChild("HumanoidRootPart") then goto L40 end
    else
        return
    end
    v3 = getgenv
    v2 = plr.Character.HumanoidRootPart
    v3 = v3()
    v3.OnFarm = false
    v3 = pcall
    local v4 = function()
        if CanBypassTeleport(v1) then
            BypassTP(v1)
            task.wait(0.5)
        end
    end
    v3(v4)
    v3 = pcall
    v4 = function()
        requestentrance(a0)
    end
    v3(v4)
    v3 = sea3
    if v3 then
        v3 = getdis
        local v5 = v14
        v5 = v5.Position
        v3 = v3(v1.Position, v5)
        if v3 < 2000 then
            v3 = plr
            v3 = v3.Character
            v3 = v3.HumanoidRootPart
            v5 = v14
            v5 = v5.Position
            v5 = v5.Y
            v5 = v5 - v3.CFrame.Y
            local v6 = v3.CFrame.Y
            v4 = math.abs(v5)
            if 1000 < v4 then
                while true do
                    task.wait()
                    v5 = v15
                    old_tp(v5)
                    v5 = v15
                    v4 = getdis(v5)
                    if v4 < 10 then
                        v5 = v11.Modules.Net["RF/SubmarineWorkerSpeak"]
                        v4 = v11.Modules.Net
                        v5:InvokeServer("AskKilledTikiBoss")
                        v5 = task
                        v5 = v5.wait
                        v5(0.5)
                        v5 = v4["RF/SubmarineWorkerSpeak"]
                        v5:InvokeServer("TravelToSubmergedIsland")
                    end
                    v5 = v1.Position
                    v4 = getdis(v5)
                    if v4 < 2000 then break end
                end
                v5 = 0.6
                task.wait(v5)
                v5 = function()
                    if v3:FindFirstChild("BodyClip") then
                        v3.BodyClip:Destroy()
                    end
                end
                pcall(v5)
            end
        end
    end
    v3 = v1.Position
    v3 = v3 - v2.Position
    v3 = v3.Magnitude
    v4 = TweenInfo.new
    if v3 <= 15 then
        local v5 = getgenv
        v5 = v5()
        v5 = v5.TweenSpeedNear
        if v5 then goto L145 end
        v5 = 180
        if v5 then goto L145 end
    else
        local v5 = getgenv
        v5 = v5()
        v5 = v5.TweenSpeedFar
        if not v5 then
            v5 = 150
        end
    end
    ::L145::
    local v5 = v3 / v5
    v4 = v4(v5, Enum.EasingStyle.Linear)
    v5 = game
    v5 = v5:GetService("TweenService")
    local v9 = { CFrame = v10 }
    local v6 = v5
    v5 = v5.Create
    local v7 = v10
    local v8 = v4
    local v10 = CFrame.new(v1.Position)
    v5 = v5:Create(v7, v8, v9)
    if plr.Character.Humanoid.Sit == true then
        v10.CFrame = CFrame.new(v10.Position.X, v1.Y, v10.Position.Z)
    end
    v5:Play()
    v7 = function()
        while v5.PlaybackState == Enum.PlaybackState.Playing do
            if shouldTween then
                task.wait(0.1)
                continue
            end
            v5:Cancel()
            break
        end
        getgenv().OnFarm = true
    end
    task.spawn(v7)
    return v5
end
_tp = v16
v12 = function(a0)
    if plr.Character then
        if plr.Character:FindFirstChild("HumanoidRootPart") then
            plr.Character.HumanoidRootPart.CFrame = a0
        end
    end
end
old_tp = function(a0)
    if plr.Character then
        if plr.Character:FindFirstChild("HumanoidRootPart") then
            plr.Character.HumanoidRootPart.CFrame = a0
        end
    end
end
v12 = function(a0)
    local v1 = _tp(a0)
    if v1 then
        v1.Completed:Wait()
    end
    task.wait(0.1)
end
TeleportToTarget = function(a0)
    local v1 = _tp(a0)
    if v1 then
        v1.Completed:Wait()
    end
    task.wait(0.1)
end
v12 = function(a0)
    plr.Character.HumanoidRootPart.CFrame = a0
end
notween = function(a0)
    plr.Character.HumanoidRootPart.CFrame = a0
end
v12 = function(a0)
    ::L11::
    local v1 = game.Players.LocalPlayer
    local v2 = game.Players.LocalPlayer.Character.HumanoidRootPart
    local v3 = game.Players.LocalPlayer.Character.Humanoid
    local v4 = game.Players.LocalPlayer.PlayerGui.Main
    local v5 = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    game.Players.LocalPlayer.Character.Humanoid.Health = 0
    v2.CFrame = a0
    v4.Quest.Visible = false
    if 1 < (v2.Position - v5).Magnitude then
        v2.CFrame = a0
    end
    task.wait(0.5)
    if (a0.Position - v2.Position).Magnitude > 2000 then goto L11 end
end
BTP = function(a0)
    ::L11::
    local v1 = game.Players.LocalPlayer
    local v2 = game.Players.LocalPlayer.Character.HumanoidRootPart
    local v3 = game.Players.LocalPlayer.Character.Humanoid
    local v4 = game.Players.LocalPlayer.PlayerGui.Main
    local v5 = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    game.Players.LocalPlayer.Character.Humanoid.Health = 0
    v2.CFrame = a0
    v4.Quest.Visible = false
    if 1 < (v2.Position - v5).Magnitude then
        v2.CFrame = a0
    end
    task.wait(0.5)
    if (a0.Position - v2.Position).Magnitude > 2000 then goto L11 end
end
v12 = spawn
v12(function()
    while task.wait() do
        pcall(function()
            if not _G.Auto_StartRaid then
                if
                    _G.SailBoat_Hydra or
                    _G.WardenBoss or
                    _G.AutoFactory or
                    _G.HighestMirage or
                    _G.HCM or
                    _G.PGB or
                    _G.Leviathan1 or
                    _G.UPGDrago or
                    _G.Complete_Trials or
                    _G.TpDrago_Prehis or
                    _G.BuyDrago or
                    _G.AutoFireFlowers or
                    _G.DT_Uzoth or
                    _G.AutoBerry or
                    _G.Prefully or
                    _G.Prehis_Find or
                    _G.Prehis_Skills or
                    _G.Prehis_DB or
                    _G.Prehis_DE or
                    _G.FarmBlazeEM or
                    _G.Dojoo or
                    _G.CollectPresent or
                    _G.AutoLawKak or
                    _G.TpLab or
                    _G.AutoPhoenixF or
                    _G.AutoFarmChest or
                    _G.AutoHytHallow or
                    _G.LongsWord or
                    _G.BlackSpikey or
                    _G.AutoHolyTorch or
                    _G.TrainDrago or
                    _G.AutoSaber or
                    _G.FarmMastery_Dev or
                    _G.CitizenQuest or
                    _G.AutoEctoplasm or
                    _G.KeysRen or
                    _G.Auto_Rainbow_Haki or
                    _G.obsFarm or
                    _G.AutoBigmom or
                    _G.Doughv2 or
                    _G.AuraBoss or
                    _G.Raiding or
                    _G.Auto_Cavender or
                    _G.TpPly or
                    _G.Bartilo_Quest or
                    _G.Level or
                    _G.FarmEliteHunt or
                    _G.AutoZou or
                    _G.AutoFarm_Bone
                then goto L778 end
                local v0 = getgenv()
                if
                    v0.AutoMaterial or
                    _G.CraftVM or
                    _G.FrozenTP or
                    _G.TPDoor or
                    _G.AcientOne or
                    _G.AutoFarmNear or
                    _G.AutoRaidCastle or
                    _G.DarkBladev3 or
                    _G.AutoFarmRaid or
                    _G.Auto_Cake_Prince or
                    _G.Addealer or
                    _G.TPNpc or
                    _G.TwinHook or
                    _G.FindMirage or
                    _G.FarmChestM or
                    _G.Shark or
                    _G.TerrorShark or
                    _G.Piranha or
                    _G.MobCrew or
                    _G.SeaBeast1 or
                    _G.FishBoat or
                    _G.AutoPole or
                    _G.AutoPoleV2 or
                    _G.Auto_SuperHuman or
                    _G.AutoDeathStep or
                    _G.Auto_SharkMan_Karate or
                    _G.Auto_Electric_Claw or
                    _G.AutoDragonTalon or
                    _G.Auto_Def_DarkCoat or
                    _G.Auto_God_Human or
                    _G.Auto_Tushita or
                    _G.AutoMatSoul or
                    _G.AutoKenVTWO or
                    _G.AutoSerpentBow or
                    _G.AutoFMon or
                    _G.Auto_Soul_Guitar or
                    _G.TPGEAR or
                    _G.AutoSaw or
                    _G.AutoTridentW2 or
                    _G.AutoEvoRace or
                    _G.AutoGetQuestBounty or
                    _G.MarinesCoat or
                    _G.TravelDres or
                    _G.Defeating or
                    _G.DummyMan or
                    _G.Auto_Yama or
                    _G.Auto_SwanGG or
                    _G.SwanCoat or
                    _G.AutoEcBoss or
                    _G.Auto_Mink or
                    _G.Auto_Human or
                    _G.Auto_Skypiea or
                    _G.Auto_Fish or
                    _G.CDK_TS or
                    _G.CDK_YM or
                    _G.CDK or
                    _G.AutoFarmGodChalice or
                    _G.AutoFistDarkness or
                    _G.AutoMiror or
                    _G.Teleport or
                    _G.AutoKilo or
                    _G.AutoGetUsoap or
                    _G.Praying or
                    _G.TryLucky or
                    _G.AutoColShad or
                    _G.AutoUnHaki or
                    _G.Auto_DonAcces or
                    _G.AutoRipIngay or
                    _G.DragoV3 or
                    _G.DragoV1 or
                    _G.SailBoats or
                    NextIs or
                    _G.FarmGodChalice or
                    _G.IceBossRen or
                    senth or
                    senth2 or
                    _G.Lvthan or
                    _G.beasthunter or
                    _G.DangerLV or
                    _G.Relic123 or
                    _G.tweenKitsune or
                    _G.Collect_Ember or
                    _G.AutofindKitIs or
                    _G.snaguine or
                    _G.TwFruits or
                    _G.tweenKitShrine or
                    _G.Tp_LgS or
                    _G.Tp_MasterA or
                    _G.tweenShrine or
                    _G.FarmMastery_G or
                    _G.FarmMastery_S or
                    _G.FarmBoss or
                    _G.AutoFarmAllBoss or
                    _G.AutoFishSlap or
                    _G.FarmTyrant or
                    _G.FarmPhaBinh or
                    _G.AutoSpawnCP or
                    _G.AutoBerryH or
                    _G.AutoChestBP or
                    _G.FarmEliteHop or
                    _G.AutoHop_Dough or
                    _G.AutoDoughKing or
                    _G.AutoAttackDoughKing or
                    _G.StartEvent or
                    _G.AutoMysticIsland or
                    _G.AutoPlayerHunter or
                    _G.SafeMode or
                    _G.AutoKillMob or
                    _G.AutoStartPrehistoric or
                    _G.AutoUnHaki or
                    _G.AutoAttackRipIndra or
                    _G.AutoFarmIsland or
                    _G.AutoFarmDungeon or
                    _G.AutoFarmCandy or
                    _G.AutoTP_Gift or
                    _G.AutoTPGift or
                    _G.AutoTPAndCollect or
                    _G.MasterAutoLevel or
                    _G.MasterAutoCandy or
                    _G.TPFloor1 or
                    _G.TPFloor2 or
                    _G.TPFloor3 or
                    _G.TPFloor4
                then goto L778 end
                if not _G.AutoMagnetToken then goto L866 end
            else
                shouldTween = true
                if not plr.Character.HumanoidRootPart:FindFirstChild("BodyClip") then
                    local v0 = Instance.new("BodyVelocity")
                    v0.Name = "BodyClip"
                    v0.Parent = plr.Character.HumanoidRootPart
                    v0.MaxForce = Vector3.new(100000, 100000, 100000)
                    v0.Velocity = Vector3.new(0, 0, 0)
                end
                local v0 = plr.Character
                if plr.Character then
                    local v1 = v0:FindFirstChild("highlight")
                    if not v1 then
                        local v2 = Instance.new("Highlight")
                        v1 = v2
                        v2.Name = "highlight"
                        v1.Parent = v0
                    end
                    v1.Enabled = true
                    v1.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    v1.FillColor = Color3.fromRGB(255, 255, 255)
                    v1.OutlineColor = Color3.fromRGB(255, 255, 255)
                    v1.FillTransparency = 0.45
                    v1.OutlineTransparency = 0
                end
                for v3, v4 in pairs(plr.Character:GetDescendants()) do
                    if v4:IsA("BasePart") then
                        v4.CanCollide = false
                    end
                end
                goto L856
                goto L900
            end
            shouldTween = false
            if plr.Character.HumanoidRootPart:FindFirstChild("BodyClip") then
                local v0 = plr.Character.HumanoidRootPart:FindFirstChild("BodyClip")
                v0:Destroy()
            end
            if plr.Character:FindFirstChild("highlight") then
                local v0 = plr.Character:FindFirstChild("highlight")
                v0:Destroy()
            end
        end)
    end
end)
v12 = function()
    if World1 then
        if _G.FindBoss == "The Gorilla King" then
            bMon = "The Gorilla King"
            Qname = "JungleQuest"
            Qdata = 3
            PosQBoss = CFrame.new(-1601.6553955078, 36.85213470459, 153.38809204102)
            PosB = CFrame.new(-1088.75977, 8.13463783, -488.559906, -0.707134247, 0, 0.707079291, 0, 1, 0, -0.707079291, 0, -0.707134247)
        else
            if _G.FindBoss == "Bobby" then
                bMon = "Bobby"
                Qname = "BuggyQuest1"
                Qdata = 3
                PosQBoss = CFrame.new(-1140.1761474609, 4.752049446106, 3827.4057617188)
                PosB = CFrame.new(-1087.3760986328, 46.949409484863, 4040.1462402344)
            else
                if _G.FindBoss == "The Saw" then
                    bMon = "The Saw"
                    PosB = CFrame.new(-784.89715576172, 72.427383422852, 1603.5822753906)
                else
                    if _G.FindBoss == "Yeti" then
                        bMon = "Yeti"
                        Qname = "SnowQuest"
                        Qdata = 3
                        PosQBoss = CFrame.new(1386.8073730469, 87.272789001465, -1298.3576660156)
                        PosB = CFrame.new(1218.7956542969, 138.01184082031, -1488.0262451172)
                    else
                        if _G.FindBoss == "Mob Leader" then
                            bMon = "Mob Leader"
                            PosB = CFrame.new(-2844.7307128906, 7.4180502891541, 5356.6723632813)
                        else
                            if _G.FindBoss == "Vice Admiral" then
                                bMon = "Vice Admiral"
                                Qname = "MarineQuest2"
                                Qdata = 2
                                PosQBoss = CFrame.new(-5036.2465820313, 28.677835464478, 4324.56640625)
                                PosB = CFrame.new(-5006.5454101563, 88.032081604004, 4353.162109375)
                            else
                                if _G.FindBoss == "Saber Expert" then
                                    bMon = "Saber Expert"
                                    PosB = CFrame.new(-1458.89502, 29.8870335, -50.633564)
                                else
                                    if _G.FindBoss == "Warden" then
                                        bMon = "Warden"
                                        Qname = "ImpelQuest"
                                        Qdata = 1
                                        PosB = CFrame.new(5278.04932, 2.15167475, 944.101929, 0.220546961, -4.49946401e-06, 0.975376427, -1.95412576e-05, 1, 9.03162072e-06, -0.975376427, -2.10519756e-05, 0.220546961)
                                        PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
                                    else
                                        if _G.FindBoss == "Chief Warden" then
                                            bMon = "Chief Warden"
                                            Qname = "ImpelQuest"
                                            Qdata = 2
                                            PosB = CFrame.new(5206.92578, 0.997753382, 814.976746, 0.342041343, -0.00062915677, 0.939684749, 0.00191645394, 0.999998152, -2.80422337e-05, -0.939682961, 0.00181045406, 0.342041939)
                                            PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
                                        else
                                            if _G.FindBoss == "Swan" then
                                                bMon = "Swan"
                                                Qname = "ImpelQuest"
                                                Qdata = 3
                                                PosB = CFrame.new(5325.09619, 7.03906584, 719.570679, -0.309060812, 0, 0.951042235, 0, 1, 0, -0.951042235, 0, -0.309060812)
                                                PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
                                            else
                                                if _G.FindBoss == "Magma Admiral" then
                                                    bMon = "Magma Admiral"
                                                    Qname = "MagmaQuest"
                                                    Qdata = 3
                                                    PosQBoss = CFrame.new(-5314.6220703125, 12.262420654297, 8517.279296875)
                                                    PosB = CFrame.new(-5765.8969726563, 82.92064666748, 8718.3046875)
                                                else
                                                    if _G.FindBoss == "Fishman Lord" then
                                                        bMon = "Fishman Lord"
                                                        Qname = "FishmanQuest"
                                                        Qdata = 3
                                                        PosQBoss = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
                                                        PosB = CFrame.new(61260.15234375, 30.950881958008, 1193.4329833984)
                                                    else
                                                        if _G.FindBoss == "Wysper" then
                                                            bMon = "Wysper"
                                                            Qname = "SkyExp1Quest"
                                                            Qdata = 3
                                                            PosQBoss = CFrame.new(-7861.947265625, 5545.517578125, -379.85974121094)
                                                            PosB = CFrame.new(-7866.1333007813, 5576.4311523438, -546.74816894531)
                                                        else
                                                            if _G.FindBoss == "Thunder God" then
                                                                bMon = "Thunder God"
                                                                Qname = "SkyExp2Quest"
                                                                Qdata = 3
                                                                PosQBoss = CFrame.new(-7903.3828125, 5635.9897460938, -1410.923828125)
                                                                PosB = CFrame.new(-7994.984375, 5761.025390625, -2088.6479492188)
                                                            else
                                                                if _G.FindBoss == "Cyborg" then
                                                                    bMon = "Cyborg"
                                                                    Qname = "FountainQuest"
                                                                    Qdata = 3
                                                                    PosQBoss = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875)
                                                                    PosB = CFrame.new(6094.0249023438, 73.770050048828, 3825.7348632813)
                                                                else
                                                                    if _G.FindBoss == "Ice Admiral" then
                                                                        bMon = "Ice Admiral"
                                                                        Qdata = nil
                                                                        PosQBoss = CFrame.new(1266.08948, 26.1757946, -1399.57678, -0.573599219, 0, -0.81913656, 0, 1, 0, 0.81913656, 0, -0.573599219)
                                                                        PosB = CFrame.new(1266.08948, 26.1757946, -1399.57678, -0.573599219, 0, -0.81913656, 0, 1, 0, 0.81913656, 0, -0.573599219)
                                                                    else
                                                                        if _G.FindBoss == "Greybeard" then
                                                                            bMon = "Greybeard"
                                                                            Qdata = nil
                                                                            PosQBoss = CFrame.new(-5081.3452148438, 85.221641540527, 4257.3588867188)
                                                                            PosB = CFrame.new(-5081.3452148438, 85.221641540527, 4257.3588867188)
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if World2 then
        if _G.FindBoss == "Diamond" then
            bMon = "Diamond"
            Qname = "Area1Quest"
            Qdata = 3
            PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
            PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
        else
            if _G.FindBoss == "Jeremy" then
                bMon = "Jeremy"
                Qname = "Area2Quest"
                Qdata = 3
                PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
                PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
            else
                if _G.FindBoss == "Orbitus" then
                    bMon = "Orbitus"
                    Qname = "MarineQuest3"
                    Qdata = 3
                    PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
                    PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
                else
                    if _G.FindBoss == "Don Swan" then
                        bMon = "Don Swan"
                        PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
                    else
                        if _G.FindBoss == "Smoke Admiral" then
                            bMon = "Smoke Admiral"
                            Qname = "IceSideQuest"
                            Qdata = 3
                            PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
                            PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
                        else
                            if _G.FindBoss == "Awakened Ice Admiral" then
                                bMon = "Awakened Ice Admiral"
                                Qname = "FrostQuest"
                                Qdata = 3
                                PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
                                PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
                            else
                                if _G.FindBoss == "Tide Keeper" then
                                    bMon = "Tide Keeper"
                                    Qname = "ForgottenQuest"
                                    Qdata = 3
                                    PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
                                    PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
                                else
                                    if _G.FindBoss == "Darkbeard" then
                                        bMon = "Darkbeard"
                                        Qdata = nil
                                        PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
                                        PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
                                    else
                                        if _G.FindBoss == "Cursed Captaim" then
                                            bMon = "Cursed Captain"
                                            Qdata = nil
                                            PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
                                            PosB = CFrame.new(916.928589, 181.092773, 33422)
                                        else
                                            if _G.FindBoss == "Order" then
                                                bMon = "Order"
                                                Qdata = nil
                                                PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
                                                PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if World3 then
        if _G.FindBoss == "Stone" then
            bMon = "Stone"
            Qname = "PiratePortQuest"
            Qdata = 3
            PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
            PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
        else
            if _G.FindBoss == "Hydra Leader" then
                bMon = "Hydra Leader"
                Qname = "VenomCrewQuest"
                Qdata = 3
                PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.1847534179688)
                PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.71923065185547)
            else
                if _G.FindBoss == "Kilo Admiral" then
                    bMon = "Kilo Admiral"
                    Qname = "MarineTreeIsland"
                    Qdata = 3
                    PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
                    PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
                else
                    if _G.FindBoss == "Captain Elephant" then
                        bMon = "Captain Elephant"
                        Qname = "DeepForestIsland"
                        Qdata = 3
                        PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
                        PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
                    else
                        if _G.FindBoss == "Beautiful Pirate" then
                            bMon = "Beautiful Pirate"
                            Qname = "DeepForestIsland2"
                            Qdata = 3
                            PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
                            PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
                        else
                            if _G.FindBoss == "Cake Queen" then
                                bMon = "Cake Queen"
                                Qname = "IceCreamIslandQuest"
                                Qdata = 3
                                PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
                                PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
                            else
                                if _G.FindBoss == "Longma" then
                                    bMon = "Longma"
                                    Qdata = nil
                                    PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
                                    PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
                                else
                                    if _G.FindBoss == "Soul Reaper" then
                                        bMon = "Soul Reaper"
                                        Qdata = nil
                                        PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
                                        PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
QuestB = function()
    if World1 then
        if _G.FindBoss == "The Gorilla King" then
            bMon = "The Gorilla King"
            Qname = "JungleQuest"
            Qdata = 3
            PosQBoss = CFrame.new(-1601.6553955078, 36.85213470459, 153.38809204102)
            PosB = CFrame.new(-1088.75977, 8.13463783, -488.559906, -0.707134247, 0, 0.707079291, 0, 1, 0, -0.707079291, 0, -0.707134247)
        else
            if _G.FindBoss == "Bobby" then
                bMon = "Bobby"
                Qname = "BuggyQuest1"
                Qdata = 3
                PosQBoss = CFrame.new(-1140.1761474609, 4.752049446106, 3827.4057617188)
                PosB = CFrame.new(-1087.3760986328, 46.949409484863, 4040.1462402344)
            else
                if _G.FindBoss == "The Saw" then
                    bMon = "The Saw"
                    PosB = CFrame.new(-784.89715576172, 72.427383422852, 1603.5822753906)
                else
                    if _G.FindBoss == "Yeti" then
                        bMon = "Yeti"
                        Qname = "SnowQuest"
                        Qdata = 3
                        PosQBoss = CFrame.new(1386.8073730469, 87.272789001465, -1298.3576660156)
                        PosB = CFrame.new(1218.7956542969, 138.01184082031, -1488.0262451172)
                    else
                        if _G.FindBoss == "Mob Leader" then
                            bMon = "Mob Leader"
                            PosB = CFrame.new(-2844.7307128906, 7.4180502891541, 5356.6723632813)
                        else
                            if _G.FindBoss == "Vice Admiral" then
                                bMon = "Vice Admiral"
                                Qname = "MarineQuest2"
                                Qdata = 2
                                PosQBoss = CFrame.new(-5036.2465820313, 28.677835464478, 4324.56640625)
                                PosB = CFrame.new(-5006.5454101563, 88.032081604004, 4353.162109375)
                            else
                                if _G.FindBoss == "Saber Expert" then
                                    bMon = "Saber Expert"
                                    PosB = CFrame.new(-1458.89502, 29.8870335, -50.633564)
                                else
                                    if _G.FindBoss == "Warden" then
                                        bMon = "Warden"
                                        Qname = "ImpelQuest"
                                        Qdata = 1
                                        PosB = CFrame.new(5278.04932, 2.15167475, 944.101929, 0.220546961, -4.49946401e-06, 0.975376427, -1.95412576e-05, 1, 9.03162072e-06, -0.975376427, -2.10519756e-05, 0.220546961)
                                        PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
                                    else
                                        if _G.FindBoss == "Chief Warden" then
                                            bMon = "Chief Warden"
                                            Qname = "ImpelQuest"
                                            Qdata = 2
                                            PosB = CFrame.new(5206.92578, 0.997753382, 814.976746, 0.342041343, -0.00062915677, 0.939684749, 0.00191645394, 0.999998152, -2.80422337e-05, -0.939682961, 0.00181045406, 0.342041939)
                                            PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
                                        else
                                            if _G.FindBoss == "Swan" then
                                                bMon = "Swan"
                                                Qname = "ImpelQuest"
                                                Qdata = 3
                                                PosB = CFrame.new(5325.09619, 7.03906584, 719.570679, -0.309060812, 0, 0.951042235, 0, 1, 0, -0.951042235, 0, -0.309060812)
                                                PosQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, -0.731384635, 0, 0.681965172, 0, 1, 0, -0.681965172, 0, -0.731384635)
                                            else
                                                if _G.FindBoss == "Magma Admiral" then
                                                    bMon = "Magma Admiral"
                                                    Qname = "MagmaQuest"
                                                    Qdata = 3
                                                    PosQBoss = CFrame.new(-5314.6220703125, 12.262420654297, 8517.279296875)
                                                    PosB = CFrame.new(-5765.8969726563, 82.92064666748, 8718.3046875)
                                                else
                                                    if _G.FindBoss == "Fishman Lord" then
                                                        bMon = "Fishman Lord"
                                                        Qname = "FishmanQuest"
                                                        Qdata = 3
                                                        PosQBoss = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734)
                                                        PosB = CFrame.new(61260.15234375, 30.950881958008, 1193.4329833984)
                                                    else
                                                        if _G.FindBoss == "Wysper" then
                                                            bMon = "Wysper"
                                                            Qname = "SkyExp1Quest"
                                                            Qdata = 3
                                                            PosQBoss = CFrame.new(-7861.947265625, 5545.517578125, -379.85974121094)
                                                            PosB = CFrame.new(-7866.1333007813, 5576.4311523438, -546.74816894531)
                                                        else
                                                            if _G.FindBoss == "Thunder God" then
                                                                bMon = "Thunder God"
                                                                Qname = "SkyExp2Quest"
                                                                Qdata = 3
                                                                PosQBoss = CFrame.new(-7903.3828125, 5635.9897460938, -1410.923828125)
                                                                PosB = CFrame.new(-7994.984375, 5761.025390625, -2088.6479492188)
                                                            else
                                                                if _G.FindBoss == "Cyborg" then
                                                                    bMon = "Cyborg"
                                                                    Qname = "FountainQuest"
                                                                    Qdata = 3
                                                                    PosQBoss = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875)
                                                                    PosB = CFrame.new(6094.0249023438, 73.770050048828, 3825.7348632813)
                                                                else
                                                                    if _G.FindBoss == "Ice Admiral" then
                                                                        bMon = "Ice Admiral"
                                                                        Qdata = nil
                                                                        PosQBoss = CFrame.new(1266.08948, 26.1757946, -1399.57678, -0.573599219, 0, -0.81913656, 0, 1, 0, 0.81913656, 0, -0.573599219)
                                                                        PosB = CFrame.new(1266.08948, 26.1757946, -1399.57678, -0.573599219, 0, -0.81913656, 0, 1, 0, 0.81913656, 0, -0.573599219)
                                                                    else
                                                                        if _G.FindBoss == "Greybeard" then
                                                                            bMon = "Greybeard"
                                                                            Qdata = nil
                                                                            PosQBoss = CFrame.new(-5081.3452148438, 85.221641540527, 4257.3588867188)
                                                                            PosB = CFrame.new(-5081.3452148438, 85.221641540527, 4257.3588867188)
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if World2 then
        if _G.FindBoss == "Diamond" then
            bMon = "Diamond"
            Qname = "Area1Quest"
            Qdata = 3
            PosQBoss = CFrame.new(-427.5666809082, 73.313781738281, 1835.4208984375)
            PosB = CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407)
        else
            if _G.FindBoss == "Jeremy" then
                bMon = "Jeremy"
                Qname = "Area2Quest"
                Qdata = 3
                PosQBoss = CFrame.new(636.79943847656, 73.413787841797, 918.00415039063)
                PosB = CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109)
            else
                if _G.FindBoss == "Orbitus" then
                    bMon = "Orbitus"
                    Qname = "MarineQuest3"
                    Qdata = 3
                    PosQBoss = CFrame.new(-2441.986328125, 73.359344482422, -3217.5324707031)
                    PosB = CFrame.new(-2172.7399902344, 103.32216644287, -4015.025390625)
                else
                    if _G.FindBoss == "Don Swan" then
                        bMon = "Don Swan"
                        PosB = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875)
                    else
                        if _G.FindBoss == "Smoke Admiral" then
                            bMon = "Smoke Admiral"
                            Qname = "IceSideQuest"
                            Qdata = 3
                            PosQBoss = CFrame.new(-5429.0473632813, 15.977565765381, -5297.9614257813)
                            PosB = CFrame.new(-5275.1987304688, 20.757257461548, -5260.6669921875)
                        else
                            if _G.FindBoss == "Awakened Ice Admiral" then
                                bMon = "Awakened Ice Admiral"
                                Qname = "FrostQuest"
                                Qdata = 3
                                PosQBoss = CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813)
                                PosB = CFrame.new(6403.5439453125, 340.29766845703, -6894.5595703125)
                            else
                                if _G.FindBoss == "Tide Keeper" then
                                    bMon = "Tide Keeper"
                                    Qname = "ForgottenQuest"
                                    Qdata = 3
                                    PosQBoss = CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625)
                                    PosB = CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188)
                                else
                                    if _G.FindBoss == "Darkbeard" then
                                        bMon = "Darkbeard"
                                        Qdata = nil
                                        PosQBoss = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
                                        PosB = CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531)
                                    else
                                        if _G.FindBoss == "Cursed Captaim" then
                                            bMon = "Cursed Captain"
                                            Qdata = nil
                                            PosQBoss = CFrame.new(916.928589, 181.092773, 33422)
                                            PosB = CFrame.new(916.928589, 181.092773, 33422)
                                        else
                                            if _G.FindBoss == "Order" then
                                                bMon = "Order"
                                                Qdata = nil
                                                PosQBoss = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
                                                PosB = CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if World3 then
        if _G.FindBoss == "Stone" then
            bMon = "Stone"
            Qname = "PiratePortQuest"
            Qdata = 3
            PosQBoss = CFrame.new(-289.76705932617, 43.819011688232, 5579.9384765625)
            PosB = CFrame.new(-1027.6512451172, 92.404174804688, 6578.8530273438)
        else
            if _G.FindBoss == "Hydra Leader" then
                bMon = "Hydra Leader"
                Qname = "VenomCrewQuest"
                Qdata = 3
                PosQBoss = CFrame.new(5211.021484375, 1004.35778859375, 758.1847534179688)
                PosB = CFrame.new(5821.89794921875, 1019.0950927734375, -73.71923065185547)
            else
                if _G.FindBoss == "Kilo Admiral" then
                    bMon = "Kilo Admiral"
                    Qname = "MarineTreeIsland"
                    Qdata = 3
                    PosQBoss = CFrame.new(2179.3010253906, 28.731239318848, -6739.9741210938)
                    PosB = CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125)
                else
                    if _G.FindBoss == "Captain Elephant" then
                        bMon = "Captain Elephant"
                        Qname = "DeepForestIsland"
                        Qdata = 3
                        PosQBoss = CFrame.new(-13232.682617188, 332.40396118164, -7626.01171875)
                        PosB = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
                    else
                        if _G.FindBoss == "Beautiful Pirate" then
                            bMon = "Beautiful Pirate"
                            Qname = "DeepForestIsland2"
                            Qdata = 3
                            PosQBoss = CFrame.new(-12682.096679688, 390.88653564453, -9902.1240234375)
                            PosB = CFrame.new(5283.609375, 22.56223487854, -110.78285217285)
                        else
                            if _G.FindBoss == "Cake Queen" then
                                bMon = "Cake Queen"
                                Qname = "IceCreamIslandQuest"
                                Qdata = 3
                                PosQBoss = CFrame.new(-819.376709, 64.9259796, -10967.2832, -0.766061664, 0, 0.642767608, 0, 1, 0, -0.642767608, 0, -0.766061664)
                                PosB = CFrame.new(-678.648804, 381.353943, -11114.2012, -0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, -0.417492568, 0.0167988986, -0.90852499)
                            else
                                if _G.FindBoss == "Longma" then
                                    bMon = "Longma"
                                    Qdata = nil
                                    PosQBoss = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
                                    PosB = CFrame.new(-10238.875976563, 389.7912902832, -9549.7939453125)
                                else
                                    if _G.FindBoss == "Soul Reaper" then
                                        bMon = "Soul Reaper"
                                        Qdata = nil
                                        PosQBoss = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
                                        PosB = CFrame.new(-9524.7890625, 315.80429077148, 6655.7192382813)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
v12 = function()
    QuestB()
    local v0 = { bMon, Qdata, Qname, PosB, PosQBoss, [0] = _G.FindBoss }
    return v0
end
QuestBeta = function()
    QuestB()
    local v0 = { bMon, Qdata, Qname, PosB, PosQBoss, [0] = _G.FindBoss }
    return v0
end
v12 = require
v13 = game
v15 = "ReplicatedStorage"
v13 = v13:GetService(v15)
v15 = "Quests"
v12 = v12(v13:WaitForChild(v15))
v13 = require
v14 = game
v16 = "ReplicatedStorage"
v14 = v14:GetService(v16)
v16 = "GuideModule"
v13 = v13(v14:WaitForChild(v16))
v14 = { v15, v16, v17, v18 }
v15 = "MarineQuest"
v16 = "BartiloQuest"
v17 = "CitizenQuest"
v18 = "Trainees"
v15 = function(a0)
    if game.PlaceId ~= 2753915549 then
        if game.PlaceId == 85211729168715 then goto L10 end
    else
    ::L10::
        if a0 == 1 then
            return true
        end
    end
    local v1 = game.PlaceId
    if game.PlaceId ~= 4442272183 then
        if game.PlaceId ~= 79091703265657 then goto L29 end
    else
        if a0 == 2 then
            return true
        end
    end
    v1 = game.PlaceId
    if game.PlaceId ~= 7449423635 then
        if game.PlaceId == 100117331123089 then goto L39 end
    else
    ::L39::
        if a0 == 3 then
            return true
        end
    end
    return false
end
CheckSea = function(a0)
    if game.PlaceId ~= 2753915549 then
        if game.PlaceId == 85211729168715 then goto L10 end
    else
    ::L10::
        if a0 == 1 then
            return true
        end
    end
    local v1 = game.PlaceId
    if game.PlaceId ~= 4442272183 then
        if game.PlaceId ~= 79091703265657 then goto L29 end
    else
        if a0 == 2 then
            return true
        end
    end
    v1 = game.PlaceId
    if game.PlaceId ~= 7449423635 then
        if game.PlaceId == 100117331123089 then goto L39 end
    else
    ::L39::
        if a0 == 3 then
            return true
        end
    end
    return false
end
v15 = function(a0)
    for v4, v5 in pairs(workspace.NPCs:GetChildren()) do
        if v5.Name == a0 then
            if v5:FindFirstChild("HumanoidRootPart") then
                return v5.HumanoidRootPart.CFrame
            end
        end
    end
    goto L8
    for v4, v5 in pairs(replicated.NPCs:GetChildren()) do
        if v5.Name == a0 then
            if v5:FindFirstChild("HumanoidRootPart") then
                return v5.HumanoidRootPart.CFrame
            end
        end
    end
    goto L30
    return nil
end
GetQuestPointFromNPC = function(a0)
    for v4, v5 in pairs(workspace.NPCs:GetChildren()) do
        if v5.Name == a0 then
            if v5:FindFirstChild("HumanoidRootPart") then
                return v5.HumanoidRootPart.CFrame
            end
        end
    end
    goto L8
    for v4, v5 in pairs(replicated.NPCs:GetChildren()) do
        if v5.Name == a0 then
            if v5:FindFirstChild("HumanoidRootPart") then
                return v5.HumanoidRootPart.CFrame
            end
        end
    end
    goto L30
    return nil
end
v15 = function()
    local v2 = {}
    local v0 = plr.Data.Level.Value
    local v1 = 0
    if 700 <= plr.Data.Level.Value then
        if not CheckSea(1) then goto L20 end
        v2.Mob = "Galley Captain"
        v2.NameQuest = "FountainQuest"
        v2.ID = 2
        v2.LevelReq = 700
    else
    ::L20::
        if 1500 <= v0 then
            if not CheckSea(2) then goto L32 end
            v2.Mob = "Water Fighter"
            v2.NameQuest = "ForgottenQuest"
            v2.ID = 2
            v2.LevelReq = 1450
        else
            for v6, v7 in pairs(v12) do
                for v11, v12 in pairs(v7) do
                    local v13 = v12.LevelReq
                    for v17 in pairs(v12.Task) do
    ::L45::
                        if v13 <= v0 then
                            if v1 <= v13 then
                                if 1 < v12.Task[v17] then
                                    if not table.find(v14, v6) then
                                        v2.Mob = v17
                                        v2.NameQuest = v6
                                        v2.ID = v11
                                        v2.LevelReq = v13
                                    end
                                end
                            end
                        end
                    end
                    goto L45
                end
                goto L40
            end
            goto L36
        end
    end
    return v2
end
GetQuests = v15
v15 = function()
    if v13 then
        if v13.Data then
            if v13.Data.LastClosestNPC then
                return GetQuestPointFromNPC(v13.Data.LastClosestNPC)
                return v0
            end
        end
    end
    return nil
end
GetQuestPoint = v15
v12 = function()
    local v1 = game.Players.LocalPlayer.Character
    local v0 = game.Players.LocalPlayer
    if v1 then
        v1 = v0.Character
        v1 = v1:FindFirstChild("HumanoidRootPart")
    end
    if not v1 then
        return
    end
    local v2 = function(a0, a1)
        if a1 <= (v1.Position - a0).Magnitude then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", a0)
        end
    end
    shouldRequestEntrance = v2
    if World1 then
        if SelectMaterial == "Angel Wings" then
            v2 = { "Shanda", "Royal Squad", "Royal Soldier", "Wysper", "Thunder God" }
            MMon = v2
            MPos = CFrame.new(-4698, 845, -1912)
            SP = "Default"
            v2 = shouldRequestEntrance
            local v3 = Vector3.new(-4607.82275, 872.54248, -1667.55688)
            v2(v3, 10000)
            goto L368
        end
        if SelectMaterial == "Leather + Scrap Metal" then
            v2 = { "Brute", "Pirate" }
            MMon = v2
            MPos = CFrame.new(-1145, 15, 4350)
            SP = "Default"
            goto L368
        end
        if SelectMaterial == "Magma Ore" then
            v2 = { "Military Soldier", "Military Spy", "Magma Admiral" }
            MMon = v2
            MPos = CFrame.new(-5815, 84, 8820)
            SP = "Default"
            goto L368
        end
        if SelectMaterial ~= "Fish Tail" then goto L368 end
        v2 = { "Fishman Warrior", "Fishman Commando", "Fishman Lord" }
        MMon = v2
        MPos = CFrame.new(61123, 19, 1569)
        SP = "Default"
        v2 = shouldRequestEntrance
        local v3 = Vector3.new(61163.8515625, 5.342342376708984, 1819.7841796875)
        v2(v3, 17000)
    else
        if World2 then
            if SelectMaterial == "Leather + Scrap Metal" then
                v2 = { "Marine Captain" }
                MMon = v2
                MPos = CFrame.new(-2010.5059814453125, 73.00115966796875, -3326.620849609375)
                SP = "Default"
                goto L368
            end
            if SelectMaterial == "Magma Ore" then
                v2 = { "Magma Ninja", "Lava Pirate" }
                MMon = v2
                MPos = CFrame.new(-5428, 78, -5959)
                SP = "Default"
                goto L368
            end
            if SelectMaterial == "Ectoplasm" then
                v2 = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" }
                MMon = v2
                MPos = CFrame.new(911.35827636719, 125.95812988281, 33159.5390625)
                SP = "Default"
                v2 = shouldRequestEntrance
                local v3 = Vector3.new(61163.8515625, 5.342342376708984, 1819.7841796875)
                v2(v3, 18000)
                goto L368
            end
            if SelectMaterial == "Mystic Droplet" then
                v2 = { "Water Fighter" }
                MMon = v2
                MPos = CFrame.new(-3385, 239, -10542)
                SP = "Default"
                goto L368
            end
            if SelectMaterial == "Radioactive Material" then
                v2 = { "Factory Staff" }
                MMon = v2
                MPos = CFrame.new(295, 73, -56)
                SP = "Default"
                goto L368
            end
            if SelectMaterial ~= "Vampire Fang" then goto L368 end
            v2 = { "Vampire" }
            MMon = v2
            MPos = CFrame.new(-6033, 7, -1317)
            SP = "Default"
        else
            if World3 then
                if SelectMaterial == "Scrap Metal" then
                    v2 = { "Jungle Pirate", "Forest Pirate" }
                    MMon = v2
                    MPos = CFrame.new(-11975.78515625, 331.7734069824219, -10620.0302734375)
                    SP = "Default"
                else
                    if SelectMaterial == "Fish Tail" then
                        v2 = { "Fishman Raider", "Fishman Captain" }
                        MMon = v2
                        MPos = CFrame.new(-10993, 332, -8940)
                        SP = "Default"
                    else
                        if SelectMaterial == "Conjured Cocoa" then
                            v2 = { "Chocolate Bar Battler", "Cocoa Warrior" }
                            MMon = v2
                            MPos = CFrame.new(620.6344604492188, 78.93644714355469, -12581.369140625)
                            SP = "Default"
                        else
                            if SelectMaterial == "Dragon Scale" then
                                v2 = { "Dragon Crew Archer", "Dragon Crew Warrior" }
                                MMon = v2
                                MPos = CFrame.new(6594, 383, 139)
                                SP = "Default"
                            else
                                if SelectMaterial == "Gunpowder" then
                                    v2 = { "Pistol Billionaire" }
                                    MMon = v2
                                    MPos = CFrame.new(-84.8556900024414, 85.62061309814453, 6132.0087890625)
                                    SP = "Default"
                                else
                                    if SelectMaterial == "Mini Tusk" then
                                        v2 = { "Mythological Pirate" }
                                        MMon = v2
                                        MPos = CFrame.new(-13545, 470, -6917)
                                        SP = "Default"
                                    else
                                        if SelectMaterial == "Demonic Wisp" then
                                            v2 = { "Demonic Soul" }
                                            MMon = v2
                                            MPos = CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125)
                                            SP = "Default"
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
MaterialMon = function()
    local v1 = game.Players.LocalPlayer.Character
    local v0 = game.Players.LocalPlayer
    if v1 then
        v1 = v0.Character
        v1 = v1:FindFirstChild("HumanoidRootPart")
    end
    if not v1 then
        return
    end
    local v2 = function(a0, a1)
        if a1 <= (v1.Position - a0).Magnitude then
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", a0)
        end
    end
    shouldRequestEntrance = v2
    if World1 then
        if SelectMaterial == "Angel Wings" then
            v2 = { "Shanda", "Royal Squad", "Royal Soldier", "Wysper", "Thunder God" }
            MMon = v2
            MPos = CFrame.new(-4698, 845, -1912)
            SP = "Default"
            v2 = shouldRequestEntrance
            local v3 = Vector3.new(-4607.82275, 872.54248, -1667.55688)
            v2(v3, 10000)
            goto L368
        end
        if SelectMaterial == "Leather + Scrap Metal" then
            v2 = { "Brute", "Pirate" }
            MMon = v2
            MPos = CFrame.new(-1145, 15, 4350)
            SP = "Default"
            goto L368
        end
        if SelectMaterial == "Magma Ore" then
            v2 = { "Military Soldier", "Military Spy", "Magma Admiral" }
            MMon = v2
            MPos = CFrame.new(-5815, 84, 8820)
            SP = "Default"
            goto L368
        end
        if SelectMaterial ~= "Fish Tail" then goto L368 end
        v2 = { "Fishman Warrior", "Fishman Commando", "Fishman Lord" }
        MMon = v2
        MPos = CFrame.new(61123, 19, 1569)
        SP = "Default"
        v2 = shouldRequestEntrance
        local v3 = Vector3.new(61163.8515625, 5.342342376708984, 1819.7841796875)
        v2(v3, 17000)
    else
        if World2 then
            if SelectMaterial == "Leather + Scrap Metal" then
                v2 = { "Marine Captain" }
                MMon = v2
                MPos = CFrame.new(-2010.5059814453125, 73.00115966796875, -3326.620849609375)
                SP = "Default"
                goto L368
            end
            if SelectMaterial == "Magma Ore" then
                v2 = { "Magma Ninja", "Lava Pirate" }
                MMon = v2
                MPos = CFrame.new(-5428, 78, -5959)
                SP = "Default"
                goto L368
            end
            if SelectMaterial == "Ectoplasm" then
                v2 = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" }
                MMon = v2
                MPos = CFrame.new(911.35827636719, 125.95812988281, 33159.5390625)
                SP = "Default"
                v2 = shouldRequestEntrance
                local v3 = Vector3.new(61163.8515625, 5.342342376708984, 1819.7841796875)
                v2(v3, 18000)
                goto L368
            end
            if SelectMaterial == "Mystic Droplet" then
                v2 = { "Water Fighter" }
                MMon = v2
                MPos = CFrame.new(-3385, 239, -10542)
                SP = "Default"
                goto L368
            end
            if SelectMaterial == "Radioactive Material" then
                v2 = { "Factory Staff" }
                MMon = v2
                MPos = CFrame.new(295, 73, -56)
                SP = "Default"
                goto L368
            end
            if SelectMaterial ~= "Vampire Fang" then goto L368 end
            v2 = { "Vampire" }
            MMon = v2
            MPos = CFrame.new(-6033, 7, -1317)
            SP = "Default"
        else
            if World3 then
                if SelectMaterial == "Scrap Metal" then
                    v2 = { "Jungle Pirate", "Forest Pirate" }
                    MMon = v2
                    MPos = CFrame.new(-11975.78515625, 331.7734069824219, -10620.0302734375)
                    SP = "Default"
                else
                    if SelectMaterial == "Fish Tail" then
                        v2 = { "Fishman Raider", "Fishman Captain" }
                        MMon = v2
                        MPos = CFrame.new(-10993, 332, -8940)
                        SP = "Default"
                    else
                        if SelectMaterial == "Conjured Cocoa" then
                            v2 = { "Chocolate Bar Battler", "Cocoa Warrior" }
                            MMon = v2
                            MPos = CFrame.new(620.6344604492188, 78.93644714355469, -12581.369140625)
                            SP = "Default"
                        else
                            if SelectMaterial == "Dragon Scale" then
                                v2 = { "Dragon Crew Archer", "Dragon Crew Warrior" }
                                MMon = v2
                                MPos = CFrame.new(6594, 383, 139)
                                SP = "Default"
                            else
                                if SelectMaterial == "Gunpowder" then
                                    v2 = { "Pistol Billionaire" }
                                    MMon = v2
                                    MPos = CFrame.new(-84.8556900024414, 85.62061309814453, 6132.0087890625)
                                    SP = "Default"
                                else
                                    if SelectMaterial == "Mini Tusk" then
                                        v2 = { "Mythological Pirate" }
                                        MMon = v2
                                        MPos = CFrame.new(-13545, 470, -6917)
                                        SP = "Default"
                                    else
                                        if SelectMaterial == "Demonic Wisp" then
                                            v2 = { "Demonic Soul" }
                                            MMon = v2
                                            MPos = CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125)
                                            SP = "Default"
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
v12 = function()
    local v0 = GetQuests()
    local v1 = { v2, v3, v4, v5, v6, v7 }
    local v2 = v0.Mob
    local v3 = v0.ID
    local v4 = v0.NameQuest
    local v5 = v0.LevelReq
    local v6 = v0.Mob
    local v7 = GetQuestPoint()
    return v1
end
QuestNeta = function()
    local v0 = GetQuests()
    local v1 = { v2, v3, v4, v5, v6, v7 }
    local v2 = v0.Mob
    local v3 = v0.ID
    local v4 = v0.NameQuest
    local v5 = v0.LevelReq
    local v6 = v0.Mob
    local v7 = GetQuestPoint()
    return v1
end
v12 = loadstring
v13 = game
v15 = "HttpGet"
v15 = "https://raw.githubusercontent.com/bloxfruitsnokey/Banana/refs/heads/main/Banana/ui.luau"
v12 = v12(v13(v13, v15))
v12 = v12()
v15 = "CreateWindow"
v15 = { [v16] = v17, [v16] = v17, [v16] = v17 }
v16 = "Title"
v17 = "Banana Cat Hub"
v16 = "Subtitle"
v17 = ":Blox fruit"
v16 = "Image"
v17 = "rbxassetid://5009915795"
v13 = v13(v12, v15)
v14 = {
    [v15] = v16,
    Main = v15,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16,
    [v15] = v16
}
v15 = "Info"
v18 = "AddTab"
v18 = "Info And Status"
v16 = v16(v13, v18)
v17 = "AddTab"
v17 = "Main"
v15 = v15(v13, v17)
v15 = "Settings"
v18 = "AddTab"
v18 = "Setting"
v16 = v16(v13, v18)
v15 = "Esp"
v18 = "AddTab"
v18 = "Stats And Esp"
v16 = v16(v13, v18)
v15 = "Raids"
v18 = "AddTab"
v18 = "Fruit And Raid"
v16 = v16(v13, v18)
v15 = "Combat"
v18 = "AddTab"
v18 = "Local Player"
v16 = v16(v13, v18)
v15 = "Travel"
v18 = "AddTab"
v18 = "Teleport"
v16 = v16(v13, v18)
v15 = "Shop"
v18 = "AddTab"
v18 = "Shop"
v16 = v16(v13, v18)
v15 = "Misc"
v18 = "AddTab"
v18 = "Miscellaneous"
v16 = v16(v13, v18)
v15 = "ToggleUI"
v15 = v12[v15]
v15()
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Time Zone"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = ""
v15 = v15(v15, v17)
v16 = function()
    local v0 = os.date("*t")
    local v1 = v0.hour % 24
    if v0.hour % 24 < 12 then
    else
        local v2 = false
    end
    local v5 = v1 - 1
    v5 = v5 % 12
    v5 = v5 + 1
    local v6 = v0.min
    local v3 = string.format
    local v4 = "%02i:%02i:%02i %s"
    local v7 = v0.sec
    if v2 then v8 = v2; goto L25 end
    ::L25::
    v3 = v3(v4, v5, v6, v7, "PM")
    v5 = "%02d/%02d/%04d"
    v6 = v0.day
    v4 = string.format(v5, v6, v0.month, v0.year)
    v5 = game
    v5 = v5:GetService("LocalizationService")
    v6 = game
    v6 = v6:GetService("Players")
    v6 = v6.LocalPlayer
    v7 = nil
    local v8 = getgenv()
    if v8.countryRegionCode then
    else
        local v10 = function()
            return v5:GetCountryRegionForPlayerAsync(v6)
            return v0
        end
        v9, v10 = pcall(v10)
        if v9 then
            getgenv().countryRegionCode = v7
        else
            getgenv().countryRegionCode = "Unknown"
        end
    end
    v15:SetText(v4 .. " - " .. v3 .. " [ " .. v7 .. " ]")
end
UpdateOS = v16
v15 = spawn
v15(function()
    while true do
        UpdateOS()
        wait(1)
    end
end)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Game Time"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = ""
v15 = v15(v15, v17)
v16 = function()
    local v0 = math.floor(workspace.DistributedGameTime + 0.5)
    local v1 = v15.SetText
    local v2 = v15
    local v3 = math.floor(v0 / 3600)
    v3 = v3 % 24
    local v4 = " Hour (h) "
    local v5 = math.floor(v0 / 60)
    v5 = v5 % 60
    local v6 = " Minute (m) "
    local v7 = math.floor(v0 / 1)
    v15:SetText(v3 .. v4 .. v5 .. v6 .. v7 % 60 .. " Second (s)")
end
UpdateGameTime = v16
v15 = spawn
v15(function()
    while true do
        UpdateGameTime()
        wait(1)
    end
end)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Mirage Island"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = "Status: "
v15 = v15(v15, v17)
v16 = ""
v17 = spawn
v18 = function()
    local v1 = function()
        while true do
            wait(1)
            local v0 = game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island")
            if v0 ~= nil then
                if not "✅" then goto L18 end
            else
            end
            if v0 == v16 then continue end
            v15:SetText("Status: " .. v0)
            v16 = v0
        end
    end
    pcall(v1)
end
v17(v18)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Kitsune Island"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = "Status: "
v15 = v15(v15, v17)
v16 = ""
v17 = spawn
v18 = function()
    while task.wait(1) do
        local v0 = game:GetService("Workspace")
        if v0.Map:FindFirstChild("KitsuneIsland") then
            if not "✅" then goto L23 end
        else
        end
        if v0 == v16 then continue end
        v15:SetText("Status: " .. v0)
        v16 = v0
    end
end
v17(v18)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Prehistoric Island"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = "Status: "
v15 = v15(v15, v17)
v16 = ""
v17 = task
v18 = "spawn"
v17 = v17[v18]
v18 = function()
    while true do
        if not task.wait(1) then break end
        if game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
            if not "✅" then goto L21 end
        else
        end
        if not (v0 ~= v16) then continue end
        v15:SetText("Status: " .. v0)
        v16 = v0
    end
end
v17(v18)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Frozen Dimension"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = "Status: "
v15 = v15(v15, v17)
v16 = ""
v17 = spawn
v18 = function()
    while wait(1) do
        if game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
            if not "✅" then goto L21 end
        else
        end
        if not (v0 ~= v16) then continue end
        v15:SetText("Status: " .. v0)
        v16 = v0
    end
end
v17(v18)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Cake Prince Status"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = ""
v15 = v15(v15, v17)
v16 = spawn
v17 = function()
    while wait(1) do
        local v0 = game:GetService("ReplicatedStorage")
        v0 = v0.Remotes.CommF_:InvokeServer("CakePrinceSpawner")
        local v1 = "Cake Prince: ✅"
        local v2 = string.len(v0)
        if 86 <= v2 then
            v2 = "Killed: "
            local v3 = string.sub(v0, 39, 41)
        end
        v15:SetText(v1)
    end
end
v16(v17)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Rip Indra"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = "Status: "
v15 = v15(v15, v17)
v16 = ""
v17 = spawn
v18 = function()
    while wait(1) do
        local v0 = game:GetService("ReplicatedStorage")
        v0 = v0:FindFirstChild("rip_indra True Form")
        if not v0:FindFirstChild("rip_indra True Form") then
            local v1 = game:GetService("Workspace")
            v1 = v1.Enemies:FindFirstChild("rip_indra")
            if not v1 then v0 = v1; goto L27 end
        else
        end
    ::L27::
        if not v0 then
        end
        if v0 == v16 then continue end
        v15:SetText("Status: " .. v0)
        v16 = v0
    end
end
v17(v18)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Dough King"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = "Status: "
v15 = v15(v15, v17)
v16 = ""
v17 = spawn
v18 = function()
    while true do
        if not wait(1) then break end
        local v0 = game:GetService("ReplicatedStorage")
        if not v0:FindFirstChild("Dough King") then
            v0 = game:GetService("Workspace")
            if not v0.Enemies:FindFirstChild("Dough King") then goto L30 end
        else
            if "✅" then goto L31 end
        end
        v0 = "❌"
        if "❌" == v16 then continue end
        v15:SetText("Status: " .. v0)
        v16 = v0
    end
end
v17(v18)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Full Moon"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = ""
v15 = v15(v15, v17)
v16 = task
v17 = "spawn"
v16 = v16[v17]
v17 = function()
    while task.wait(1) do
        local v0 = game:GetService("Lighting")
        if v0.Sky.MoonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
        else
            if v0 == "http://www.roblox.com/asset/?id=9709149052" then
            else
                if v0 == "http://www.roblox.com/asset/?id=9709143733" then
                else
                    if v0 == "http://www.roblox.com/asset/?id=9709150401" then
                    else
                        if v0 == "http://www.roblox.com/asset/?id=9709149680" then
                        end
                    end
                end
            end
        end
        v15:SetText(v1)
    end
end
v16(v17)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Legendary Sword"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = "Status: "
v15 = v15(v15, v17)
v16 = spawn
v17 = function()
    while true do
        if not wait(1) then break end
        local v0 = "Not Found"
        local v1 = game:GetService("ReplicatedStorage")
        if v1.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1") then
        else
            v1 = game:GetService("ReplicatedStorage")
            if v1.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2") then
            else
                v1 = game:GetService("ReplicatedStorage")
                if v1.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3") then
                end
            end
        end
        v15:SetText(v0)
    end
end
v16(v17)
v15 = "Info"
v15 = v14[v15]
v17 = "AddLeftGroupbox"
v17 = "Bone"
v15 = v15(v15, v17)
v17 = "AddLabel"
v17 = ""
v15 = v15(v15, v17)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Select Weapon"
v16 = v16(v16, v18)
GRP_Main_Select_Weapon = v16
v16 = GRP_Main_Select_Weapon
v18 = "AddDropdown"
v18 = "Select_Weapon"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.ChooseWP = a0
    end
}
v20 = "Text"
v21 = "Select Weapon"
v20 = "Values"
v21 = { v22, v23, v24, v25 }
v22 = "Melee"
v23 = "Sword"
v24 = "Blox Fruit"
v25 = "Gun"
v20 = "Default"
v21 = "Melee"
v20 = "Callback"
v16 = v16(v16, v18, v19)
WeaponDropdown = v16
-- Custom Float Height slider: vertical offset above the target during auto-farm.
v16 = GRP_Main_Select_Weapon
v18 = "AddSlider"
v18 = {
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = function(a0)
        _G.FloatHeight = a0
    end
}
v19 = "Text"
v20 = "Float Height"
v19 = "Min"
v20 = 0
v19 = "Max"
v20 = 50
v19 = "Default"
v20 = 10
v19 = "Rounding"
v20 = 1
v19 = "Callback"
FloatHeightSlider = v16(v16, v18)
v16 = spawn
v16(function()
    while true do
        if not task.wait(0.5) then break end
        pcall(function()
            if _G.ChooseWP == "Melee" then
                for v3, v4 in pairs(plr.Backpack:GetChildren()) do
                    if v4.ToolTip == "Melee" then
                        _G.SelectWeapon = v4.Name
                    end
                end
                goto L13
            else
                if _G.ChooseWP == "Sword" then
                    for v3, v4 in pairs(plr.Backpack:GetChildren()) do
                        if v4.ToolTip == "Sword" then
                            _G.SelectWeapon = v4.Name
                        end
                    end
                    goto L34
                else
                    if _G.ChooseWP == "Gun" then
                        for v3, v4 in pairs(plr.Backpack:GetChildren()) do
                            if v4.ToolTip == "Gun" then
                                _G.SelectWeapon = v4.Name
                            end
                        end
                        goto L56
                    else
                        if _G.ChooseWP == "Blox Fruit" then
                            for v3, v4 in pairs(plr.Backpack:GetChildren()) do
                                if v4.ToolTip == "Blox Fruit" then
                                    _G.SelectWeapon = v4.Name
                                end
                            end
                            goto L77
                        end
                    end
                end
            end
        end)
    end
end)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farming"
v16 = v16(v16, v18)
GRP_Main_Farming = v16
getgenv().FloatHeight = getgenv().FloatHeight or 10
v16 = GRP_Main_Farming
v18 = "AddToggle"
v18 = "Auto_Farm_Level"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        local v1 = _G
        _G.Level = a0
        if not a0 then
            alreadyTeleported = false
            teleporting = false
        end
    end
}
v20 = "Text"
v21 = "Auto Farm Level"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
FarmLevel = v16
v16 = false
v17 = false
v18 = _G
v19 = "CheckQuestVisible"
v18[v19] = function(a0)
    if a0 then v1 = a0; goto L6 end
    ::L6::
    local v2 = game.Players.LocalPlayer.PlayerGui
    local v4 = "Main"
    local v1 = game.Players.LocalPlayer
    v2 = v2:FindFirstChild(v4)
    if v2 then
        v2 = v1.PlayerGui
        v2 = v2.Main
        v4 = "Quest"
        v2 = v2:FindFirstChild(v4)
    end
    local v3 = v1.PlayerGui
    v3 = v3:FindFirstChild("TrackedQuestFrame")
    if v2 then
        v4 = v2.Visible
        if v4 then
            v4 = ""
            local v6 = function()
                v4 = v2.Container.QuestTitle.Title.Text
            end
            pcall(v6)
            return true, v4
        end
    end
    if v3 then
        v4 = v3.Enabled
        if v4 then
            v4 = ""
            local v6 = function()
                v4 = v3.Frame.header.textLabel.Text
            end
            pcall(v6)
            if v4 == "" then
                v6 = function()
                    v4 = v3.Frame.header.textLabel.textLabel.Text
                end
                pcall(v6)
            end
            return true, v4
        end
    end
    v4 = false
    return v4, ""
end
v18 = function()
    if not plr.Character then
        return false
    end
    local v0 = plr.Character:FindFirstChild("HumanoidRootPart")
    if not plr.Character:FindFirstChild("HumanoidRootPart") then
        return false
    end
    if v0.Position.Y < -1000 then
        return true
    end
    local v1 = Vector3.new(10533.28, 0, 9940.48)
    local v2 = Vector3.new(v0.Position.X, 0, v0.Position.Z)
    if (v2 - v1).Magnitude >= 4500 then
        v2 = false
    end
    return true
end
v19 = function(...)
    local v1 = game.Players.LocalPlayer.PlayerGui:FindFirstChild("Main")
    if not v1 then
        return nil
    end
    local v4 = { ... }
    local v2 = v1
    for v6, v7 in ipairs(v4) do
    ::L19::
        if v2 then
            local v8 = v2:FindFirstChild(v7)
        else
            return nil
        end
    end
    goto L19
    return v2
end
v20 = function(...)
    local v1 = select("#", ...)
    if v1 == 1 then
        v1 = select(1, ...)
        if v1 == "Quest" then
            v1 = game.Players.LocalPlayer.PlayerGui:FindFirstChild("TrackedQuestFrame")
            if v1 then
                local v2 = v1:FindFirstChild("Frame")
                if v2 then
                    local v3 = v1.Enabled
                    if v1.Enabled then
                    end
                    return v3
                end
            end
        end
    end
    v1 = v19(...)
    if v1 ~= nil then
        if v1.Visible == true then goto L44 end
    else
        local v2 = false
    end
    return true
end
v21 = function()
    local v0 = game.Players.LocalPlayer.PlayerGui:FindFirstChild("TrackedQuestFrame")
    if v0 then
        local v1 = v0:FindFirstChild("Frame")
        if v0:FindFirstChild("Frame") then
            if v1.Visible then
                local v2 = v1:FindFirstChild("header")
                if not v2 then v3 = v2; goto L27 end
    ::L27::
                local v3 = v2:FindFirstChild("textLabel")
                if v2:FindFirstChild("textLabel") then
                    if v3:IsA("TextLabel") then
                        return tostring(v3.Text)
                        return v4
                    end
                end
            end
        end
    end
    local v1 = v19("Quest", "Container", "QuestTitle", "Title")
    if v19("Quest", "Container", "QuestTitle", "Title") then
        return tostring(v1.Text)
        return v2
    end
    return ""
end
v22 = function(a0)
    if not a0 then
        return false
    end
    if not v20("Quest") then
        return false
    end
    local v1 = v21()
    if v1 == "" then
        return false
    end
    local v2 = string.find
    local v3 = string.lower(v1)
    local v4 = string.lower(a0)
    v2 = v2(v3, v4, 1, true)
    if v2 == nil then
        v2 = false
    end
    return true
end
v23 = function(a0, a1, a2)
    local v3 = v22
    v3 = v3(a2)
    if v3 then
        v3 = true
        return v3
    end
    v3 = game
    v3 = v3:GetService("ReplicatedStorage")
    v3 = v3:FindFirstChild("Remotes")
    if v3 then
        v3 = game
        v3 = v3:GetService("ReplicatedStorage")
        v3 = v3.Remotes
        v3 = v3:FindFirstChild("CommF_")
    end
    if not v3 then
        return false
    end
    local v4 = function()
        return v3:InvokeServer("StartQuest", a0, a1)
        return v0
    end
    local v5 = pcall(v4)
    if not pcall(v4) then
        return false
    end
    local v6 = os.clock()
    v6 = v6 + 3
    while true do
        if v22(a2) then
            return true
        end
        task.wait(0.25)
        local v7 = os.clock()
        if v6 <= v7 then break end
    end
    return v22(a2)
    return v7
end
v24 = task
v25 = "spawn"
v24 = v24[v25]
v25 = function()
    while task.wait(Sec) do
        if _G.Level then
            while true do
                local v2 = function()
                    local v0 = plr.Character
                    if not plr.Character then
                        v0 = plr.CharacterAdded:Wait()
                    end
                    local v1 = v0:WaitForChild("HumanoidRootPart")
                    if not v0:WaitForChild("HumanoidRootPart") then
                        return
                    end
                    local v2 = plr.Data.Level.Value
                    local v3 = v18()
                    v20("Quest")
                    v21()
                    local v4 = World3
                    if World3 then
                        if 2600 > v2 or v3 or v17 or v16 then goto L134 end
                        v17 = true
                        v4 = CFrame.new(-16269.7041, 25.2288494, 1373.65955)
                        local v5 = 0
                        while true do
                            task.wait(Sec)
                            _tp(v4)
                            if not _G.Level then break end
                            if not ((v1.Position - v4.Position).Magnitude > 8) then break end
                            if 20 >= v5 then continue end
                            break
                            continue
                            break
                        end
                        if not _G.Level then
                            v17 = false
                            return
                        end
                        task.wait(1)
                        pcall(function()
                            local v0 = game:GetService("ReplicatedStorage")
                            v0 = v0.Modules.Net:FindFirstChild("RF/SubmarineWorkerSpeak")
                            local v3 = { "TravelToSubmergedIsland" }
                            v0:InvokeServer(unpack(v3))
                        end)
                        local v6 = tick()
                        while true do
                            task.wait(0.5)
                            local v7 = v18()
                            local v9 = v4.Position
                            if 50 >= (v1.Position - v4.Position).Magnitude then
                                local v8 = false
                            end
                            if v7 then
                                break
                                continue
                            end
                            if v8 then break end
                            if not _G.Level then break end
                            v9 = tick()
                            if not (15 < v9 - v6) then continue end
                            break
                        end
                        task.wait(2)
                        v16 = true
                        v17 = false
                    else
                    ::L134::
                        if not v3 then
                            if v2 < 2600 then goto L142 end
                            if World3 then goto L401 end
                        else
                            v16 = true
                            v17 = false
                            v4 = QuestNeta()
                            if QuestNeta() then
                                if not v4[1] then goto L154 end
                            else
                                task.wait(1)
                                return
                            end
                            local v5 = v20("Quest")
                            if v5 then
                                local v6 = v22
                                if not v4[5] then
                                end
                                v6 = v6(v7)
                            end
                            local v6 = v20("Quest")
                            if v6 then
                                if not v5 then
                                    replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                                    task.wait(0.2)
                                    return
                                end
                            end
                            if not v5 then
                                v6 = v4[6]
                                if v4[6] then
                                    _tp(v6)
                                    task.wait(2)
                                    if (v1.Position - v6.Position).Magnitude > 10 then goto L226 end
                                    local v7 = v23
                                    local v8 = v4[3]
                                    local v9 = v4[2]
                                    local v10 = v4[5]
                                    if not v4[5] then
                                    end
                                    v7(v8, v9, v10)
                                else
                                    local v7 = v23
                                    local v8 = v4[3]
                                    local v9 = v4[2]
                                    if not v4[5] then
                                    end
                                    v7(v8, v9, v10)
                                end
                    ::L226::
                                return
                            end
                            v6 = v4[1]
                            local v7 = false
                            v8, v9, v10 = pairs(workspace.Enemies:GetChildren())
                            local v11 = v0(v8, v9, v10)
                            local v12 = nil
                            local v13 = nil
                            while true do
                                local v14 = table.pack(v11())
                                if not v14[1] then break end
                                v13 = v14[3]
                                if not string.find(v14[3].Name, v6) then continue end
                                if not v9.Alive(v13) then continue end
                                break
                            end
                            if v12 == 1 then
                                v7 = true
                                while true do
                                    task.wait(Sec)
                                    local v14 = _tp
                                    local v15 = v13.HumanoidRootPart.CFrame
                                    local v16 = CFrame.new(0, _G.FloatHeight or 10, 0)
                                    v14(v15 * v16)
                                    v9.Kill(v13, _G.Level)
                                    if not v20("Quest") then break end
                                    if not _G.Level then break end
                                    if not v13.Parent then break end
                                    if v13.Humanoid.Health > 0 then continue end
                                    break
                                    continue
                                    break
                                end
                            end
                            if not v7 then
                                v14, v15, v16 = pairs(replicated:GetChildren())
                                local v17 = v0(v14, v15, v16)
                                while true do
                                    local v18 = table.pack(v17())
                                    if not v18[1] then
                                        break
                                    end
                                    if not string.find(v18[3].Name, v6) then continue end
                                    if not v9.Alive(v19) then continue end
                                    local v20 = _tp
                                    local v21 = v19.HumanoidRootPart.CFrame
                                    local v22 = CFrame.new(0, _G.FloatHeight or 10, 0)
                                    v20(v21 * v22)
                                    break
                                end
                            end
                            if not v7 then
                                v14, v15, v16 = pairs(workspace._WorldOrigin.EnemySpawns:GetChildren())
                                for v20, v21 in v14, v15, v16 do
                                    if string.find(v21.Name, v6) then
                                        local v22 = _tp
                                        local v23 = v21.CFrame
                                        local v24 = CFrame.new(0, _G.FloatHeight or 10, 0)
                                        v22(v23 * v24)
                                        goto L401
                                    end
                                end
                                goto L380
                            end
                        end
                    end
                end
                pcall(v2)
                local v0 = nil
                while task.wait(Sec) do
                    if _G.Level then
                        break
                    end
                    v17 = false
                    v16 = false
                end
                if v0 ~= 1 then break end
            end
            return
        end
        v17 = false
        v16 = false
    end
end
v24(v25)
v16 = GRP_Main_Farming
v18 = "AddToggle"
v18 = "Auto_Farm_Nearest"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoFarmNear = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Nearest"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
ClosetMons = v16
v16 = spawn
v17 = function()
    if wait() then
        local v1 = function()
            if _G.AutoFarmNear then
                for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
                    if not v4:FindFirstChild("Humanoid") then
                        if not v4:FindFirstChild("HumanoidRootPart") then continue end
                    else
                        if 0 < v4.Humanoid.Health then
                            while true do
                                wait()
                                v9.Kill(v4, _G.AutoFarmNear)
                                if not _G.AutoFarmNear then break end
                                if not v4.Parent then break end
                                if not (v4.Humanoid.Health <= 0) then continue end
                                break
                                continue
                                break
                            end
                        end
                    end
                end
                goto L12
            end
        end
        pcall(v1)
        if wait() then goto L5 end
    end
end
v16(v17)
v16 = GRP_Main_Farming
v18 = "AddToggle"
v18 = "Auto_Factory_Raid"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoFactory = a0
    end
}
v20 = "Text"
v21 = "Auto Factory Raid"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
FactoryRaids = v16
v16 = spawn
v16(function()
    while true do
        if not wait(Sec) then break end
        pcall(function()
            if _G.AutoFactory then
                local v0 = GetConnectionEnemies("Core")
                if v0 then
                    while true do
                        wait()
                        EquipWeapon(_G.SelectWeapon)
                        _tp(CFrame.new(448.46756, 199.356781, -441.389252))
                        if v0.Humanoid.Health <= 0 then
                            goto L47
                            continue
                        end
                        if _G.AutoFactory ~= false then continue end
                        goto L47
                    end
                else
                    _tp(CFrame.new(448.46756, 199.356781, -441.389252))
                end
            end
        end)
    end
end)
v16 = GRP_Main_Farming
v18 = "AddToggle"
v18 = "Auto_Pirate_Raid"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoRaidCastle = a0
    end
}
v20 = "Text"
v21 = "Auto Pirate Raid"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
CastleRaids = v16
v16 = spawn
v17 = function()
    while wait(Sec) do
        if not _G.AutoRaidCastle then continue end
        local v1 = function()
            local v0 = CFrame.new(-5496.17432, 313.768921, -2841.53027, 0.924894512, 7.37058015e-09, 0.380223751, 3.5881019e-08, 1, -1.06665446e-07, -0.380223751, 1.12297109e-07, 0.924894512)
            local v1 = CFrame.new(-5539.3115234375, 313.800537109375, -2972.372314453125)
            if (v1.Position - Root.Position).Magnitude <= 500 then
                for v4, v5 in pairs(workspace.Enemies:GetChildren()) do
                    if v5:FindFirstChild("HumanoidRootPart") then
                        if v5:FindFirstChild("Humanoid") then
                            if 0 < v5.Humanoid.Health then
                                if v5.Name then
                                    if (v5.HumanoidRootPart.Position - Root.Position).Magnitude <= 2000 then
                                        while true do
                                            wait()
                                            v9.Kill(v5, _G.AutoRaidCastle)
                                            if not _G.AutoRaidCastle then break end
                                            if not v5.Parent then break end
                                            if v5.Humanoid.Health <= 0 then break end
                                            if workspace.Enemies:FindFirstChild(v5.Name) then continue end
                                            break
                                            continue
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                goto L37
            else
                v1 = {
                    "Galley Pirate",
                    "Galley Captain",
                    "Raider",
                    "Mercenary",
                    "Vampire",
                    "Zombie",
                    "Snow Trooper",
                    "Winter Warrior",
                    "Lab Subordinate",
                    "Horned Warrior",
                    "Magma Ninja",
                    "Lava Pirate",
                    "Ship Deckhand",
                    "Ship Engineer",
                    "Ship Steward",
                    "Ship Officer",
                    "Arctic Warrior",
                    "Snow Lurker",
                    "Sea Soldier",
                    "Water Fighter"
                }
                for v5 = 1, #v1 do
                    if replicated:FindFirstChild(v1[v5]) then
                        for v9, v10 in pairs(replicated:GetChildren()) do
                            if table.find(v1, v10.Name) then
                                _tp(v0)
                            end
                        end
                        goto L135
                    end
                end
            end
        end
        pcall(v1)
    end
end
v16(v17)
v16 = GRP_Main_Farming
v18 = "AddToggle"
v18 = "Auto_Farm_Ectoplasm"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoEctoplasm = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Ectoplasm"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
Ecto = v16
v16 = spawn
v17 = function()
    while wait(Sec) do
        local v1 = function()
            if _G.AutoEctoplasm then
                local v1 = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Arctic Warrior" }
                local v0 = GetConnectionEnemies(v1)
                if v9.Alive(v0) then
                    while true do
                        wait()
                        v9.Kill(v0, _G.AutoEctoplasm)
                        if not _G.AutoEctoplasm or not v0.Parent then goto L60 end
                        if not (v0.Humanoid.Health <= 0) then continue end
                        goto L60
                        continue
                        goto L60
                    end
                else
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                end
            end
        end
        pcall(v1)
    end
end
v16(v17)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Chest"
v16 = v16(v16, v18)
GRP_Main_Chest = v16
v16 = GRP_Main_Chest
v18 = "AddToggle"
v18 = "Auto_Farm_Chest"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoFarmChest = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Chest"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
ChestTW = v16
v16 = spawn
v16(function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoFarmChest then continue end
        pcall(function()
            local v0 = game:GetService("CollectionService")
            local v1 = game:GetService("Players")
            v1 = v1.LocalPlayer
            local v2 = v1.LocalPlayer.Character
            if not v1.LocalPlayer.Character then
                v2 = v1.CharacterAdded:Wait()
            end
            if not v2 then
                return
            end
            local v3 = v2:GetPivot()
            v3 = v3.Position
            local v4 = v0:GetTagged("_ChestTagged")
            local v5 = math.huge
            local v6 = nil
            for v10 = 1, #v4 do
                local v11 = v4[v10]
                local v12 = v4[v10]:GetPivot()
                v12 = (v12.Position - v3).Magnitude
                if SelectedIsland then
                    if v11:IsDescendantOf(SelectedIsland) then goto L48 end
                else
                    local v13 = v11:GetAttribute("IsDisabled")
                    if not v11:GetAttribute("IsDisabled") then
                        if v12 < v5 then
                        end
                    end
                end
            end
            if v6 then
                _tp(v6:GetPivot())
            end
        end)
    end
end)
v16 = GRP_Main_Chest
v18 = "AddToggle"
v18 = "Auto_Chest_Bypass"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        local v1 = _G
        v1.AutoChestBP = a0
        if a0 then
            v1 = game
            local v3 = "Players"
            v1 = v1:GetService(v3)
            v1 = v1.LocalPlayer
            local v2 = false
            v3 = {}
            local v4 = true
            local v5 = function()
                if not v1.Character then
                    v1.CharacterAdded:Wait()
                end
                v1.Character:WaitForChild("HumanoidRootPart")
                return v1.Character
            end
            local v6 = function()
                if v4 then
                    v4 = false
                    local v1 = game
                    for v3, v4 in pairs(v1:GetDescendants()) do
                        if v4.Name:find("Chest") then
                            if v4.ClassName == "Part" then
                                table.insert(v3, v4)
                            end
                        end
                    end
                    goto L13
                end
                local v0 = {}
                local v1 = pairs
                for v4, v5 in v1(v3) do
                    if v5:FindFirstChild("TouchInterest") then
                        table.insert(v0, v5)
                    end
                end
                goto L36
                v1 = v5
                v1 = v1()
                v1 = v1.LowerTorso
                local v4 = function(a0, a1)
                    if (v1.Position - a0.Position).Magnitude >= (v1.Position - a1.Position).Magnitude then
                        local v2 = false
                    end
                    return true
                end
                table.sort(v0, v4)
                return v0
            end
            local v7 = function()
                if v2 then
                    return
                end
                v2 = true
                local v1 = function()
                    while true do
                        if not _G.AutoChestBP then break end
                        if not v1.Character then break end
                        if not v1.Character.Parent then
                            break
                        end
                        local v0 = v6()
                        if 0 < #v0 then
                            local v1 = v5()
                            v1.HumanoidRootPart.CFrame = v0[1].CFrame
                        end
                        task.wait(0.1)
                    end
                    v2 = false
                end
                task.spawn(v1)
            end
            local v10 = function()
                v5()
                task.wait(0.5)
                if _G.AutoChestBP then
                    v7()
                end
            end
            v1.CharacterAdded:Connect(v10)
            v7()
        end
    end
}
v20 = "Text"
v21 = "Auto Chest Bypass"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
ChestBP = v16
v16 = GRP_Main_Chest
v18 = "AddToggle"
v18 = "Stop_Items"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.StopWhenChalice = a0
    end
}
v20 = "Text"
v21 = "Stop Items"
v20 = "Default"
v21 = true
v20 = "Callback"
v16 = v16(v16, v18, v19)
StopI = v16
v16 = spawn
v16(function()
    while true do
        if not wait(0.2) then break end
        if not _G.StopWhenChalice then continue end
        if not _G.AutoFarmChest then
            if not _G.AutoChestBP then continue end
        end
        while true do
            pcall(function()
                if not GetBP("God's Chalice") then
                    if not GetBP("Sweet Chalice") then goto L17 end
                else
                    _G.AutoFarmChest = false
                    _G.AutoChestBP = false
                    goto L28
                end
                if GetBP("Fist of Darkness") then
                    _G.AutoFarmChest = false
                    _G.AutoChestBP = false
                    return
                end
            end)
            local v0 = nil
            while wait(0.2) do
                if not _G.StopWhenChalice then continue end
                if not _G.AutoFarmChest then
                    if not _G.AutoChestBP then continue end
                end
                break
            end
            if v0 ~= 1 then break end
        end
        return
    end
end)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Collect Berry"
v16 = v16(v16, v18)
GRP_Main_Collect_Berry = v16
v16 = GRP_Main_Collect_Berry
v18 = "AddToggle"
v18 = "Auto_Farm_Berry"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoBerry = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Berry"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
Berry = v16
v16 = spawn
v16(function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoBerry then continue end
        local v0 = game:GetService("CollectionService")
        local v1 = game:GetService("Players")
        v1 = v1.LocalPlayer
        local v2 = v0:GetTagged("BerryBush")
        if 1 > #v2 then continue end
        continue
        if not (v4 <= v3) then continue end
    end
end)
v16 = GRP_Main_Collect_Berry
v18 = "AddToggle"
v18 = "Auto_Farm_Berry_+_Hop"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoBerryH = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Berry + Hop"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
BerryH = v16
v16 = spawn
v16(function()
    while wait(Sec) do
        if not _G.AutoBerryH then continue end
        local v0 = game:GetService("CollectionService")
        local v1 = game:GetService("Players")
        local v4 = "BerryBush"
        v1 = v1.LocalPlayer
        local v2 = v0:GetTagged(v4)
        if #v2 == 0 then
            local v3 = game:GetService("TeleportService")
            v4 = {}
            local v6 = function()
                local v0 = game:GetService("HttpService")
                v4 = v0:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
            end
            local v5 = pcall(v6)
            if v5 then
                if v4.data then
                    for v9, v10 in pairs(v4.data) do
                        if v10.playing < v10.maxPlayers then
                            if v10.id ~= game.JobId then
                                v3:TeleportToPlaceInstance(game.PlaceId, v10.id, v1)
                                goto L66
                            end
                        end
                    end
                    goto L47
                end
            end
            continue
        end
        v4 = #v2
        for v6 = 1, v4 do
            for v11, v12 in pairs(v2[v6]:GetAttributes()) do
                if BerryArray then
                    if table.find(BerryArray, v12) then goto L89 end
                else
                    _tp(v7.Parent:GetPivot())
                    for v16 = 1, #v2 do
                        for v20, v21 in pairs(v2[v16]:GetChildren()) do
                            if BerryArray then
                                if not table.find(BerryArray, v21.Name) then continue end
                            else
                                _tp(v21.WorldPivot)
                                fireproximityprompt(v21.ProximityPrompt, math.huge)
                            end
                        end
                        goto L104
                    end
                end
            end
            goto L78
        end
    end
end)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farm Mob"
v16 = v16(v16, v18)
GRP_Main_Farm_Mob = v16
v16 = World1
if v16 then
    v16 = GRP_Main_Farm_Mob
    v18 = "AddDropdown"
    v18 = "Select_Mob"
    v19 = {
        [v20] = v21,
        [v20] = v21,
        [v20] = v21,
        [v20] = function(a0)
                getgenv().SelectMob = a0
            end
    }
    v20 = "Text"
    v21 = "Select Mob"
    v20 = "Values"
    v21 = {
        v22,
        v23,
        v24,
        v25,
        v26,
        v27,
        v28,
        v29,
        v30,
        v31,
        v32,
        v33,
        "Toga Warrior",
        v35,
        v36,
        "Military Spy",
        v38,
        "Fishman Commando",
        "God's Guard",
        "Shanda",
        "Royal Squad",
        "Royal Soldier",
        "Galley Pirate",
        "Galley Captain"
    }
    v22 = "Bandit"
    v23 = "Monkey"
    v24 = "Gorilla"
    v25 = "Pirate"
    v26 = "Brute"
    v27 = "Desert Bandit"
    local v28 = "Desert Officer"
    local v29 = "Snow Bandit"
    local v30 = "Snowman"
    local v31 = "Chief Petty Officer"
    local v32 = "Sky Bandit"
    local v33 = "Dark Master"
    local v35 = "Gladiator"
    local v36 = "Military Soldier"
    local v38 = "Fishman Warrior"
    v20 = "Default"
    v21 = 1
    v20 = "Callback"
    v16(v16, v18, v19)
end
v16 = World2
if v16 then
    v16 = GRP_Main_Farm_Mob
    v18 = "AddDropdown"
    v18 = "Select_Mob"
    v19 = {
        [v20] = v21,
        [v20] = v21,
        [v20] = v21,
        [v20] = function(a0)
                getgenv().SelectMob = a0
            end
    }
    v20 = "Text"
    v21 = "Select Mob"
    v20 = "Values"
    v21 = {
        v22,
        v23,
        v24,
        v25,
        v26,
        v27,
        v28,
        v29,
        v30,
        v31,
        v32,
        v33,
        "Magma Ninja",
        v35,
        v36,
        "Ship Engineer",
        v38,
        "Ship Officer",
        "Arctic Warrior",
        "Snow Lurker",
        "Sea Soldier",
        "Water Fighter"
    }
    v22 = "Raider"
    v23 = "Mercenary"
    v24 = "Swan Pirate"
    v25 = "Factory Staff"
    v26 = "Marine Lieutenant"
    v27 = "Marine Captain"
    local v28 = "Zombie"
    local v29 = "Vampire"
    local v30 = "Snow Trooper"
    local v31 = "Winter Warrior"
    local v32 = "Lab Subordinate"
    local v33 = "Horned Warrior"
    local v35 = "Lava Pirate"
    local v36 = "Ship Deckhand"
    local v38 = "Ship Steward"
    v20 = "Default"
    v21 = 1
    v20 = "Callback"
    v16(v16, v18, v19)
end
v16 = World3
if v16 then
    v16 = GRP_Main_Farm_Mob
    v18 = "AddDropdown"
    v18 = "Select_Mob"
    v19 = {
        [v20] = v21,
        [v20] = v21,
        [v20] = v21,
        [v20] = function(a0)
                getgenv().SelectMob = a0
            end
    }
    v20 = "Text"
    v21 = "Select Mob"
    v20 = "Values"
    v21 = {
        v22,
        v23,
        v24,
        v25,
        v26,
        v27,
        v28,
        v29,
        v30,
        v31,
        v32,
        v33,
        "Musketeer Pirate",
        v35,
        v36,
        "Demonic Soul",
        v38,
        "Peanut Scout",
        "Peanut President",
        "Ice Cream Chef",
        "Ice Cream Commander",
        "Cookie Crafter",
        "Cake Guard",
        "Baking Staff",
        "Head Baker",
        "Cocoa Warrior",
        "Chocolate Bar Battler",
        "Sweet Thief",
        "Candy Rebel",
        "Candy Pirate",
        "Snow Demon",
        "Isle Outlaw",
        "Island Boy",
        "Sun-kissed Warrior",
        "Isle Champion"
    }
    v22 = "Pirate Millionaire"
    v23 = "Dragon Crew Warrior"
    v24 = "Dragon Crew Archer"
    v25 = "Female Islander"
    v26 = "Giant Islander"
    v27 = "Marine Commodore"
    local v28 = "Marine Rear Admiral"
    local v29 = "Fishman Raider"
    local v30 = "Fishman Captain"
    local v31 = "Forest Pirate"
    local v32 = "Mythological Pirate"
    local v33 = "Jungle Pirate"
    local v35 = "Reborn Skeleton"
    local v36 = "Living Zombie"
    local v38 = "Posessed Mummy"
    v20 = "Default"
    v21 = 1
    v20 = "Callback"
    v16(v16, v18, v19)
end
v16 = GRP_Main_Farm_Mob
v18 = "AddToggle"
v18 = "Auto_Kill_Mob"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoKillMob = a0
    end
}
v20 = "Text"
v21 = "Auto Kill Mob"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = spawn
v17 = function()
    while true do
        if not wait() then break end
        if not _G.AutoKillMob then continue end
        local v1 = function()
            local v0 = game:GetService("Workspace")
            v0 = v0.Enemies.FindFirstChild
            local v1 = v0.Enemies
            local v2 = getgenv()
            if v0.Enemies:FindFirstChild(v2.SelectMob) then
                v0 = pairs
                v1 = game:GetService("Workspace")
                for v3, v4 in v0(v1.Enemies:GetChildren()) do
                    local v5 = v4.Name
                    local v6 = getgenv()
                    if v5 == v6.SelectMob then
                        if v4:FindFirstChild("Humanoid") then
                            if v4:FindFirstChild("HumanoidRootPart") then
                                if 0 < v4.Humanoid.Health then
                                    while true do
                                        v5 = game:GetService("RunService")
                                        v5.Heartbeat:Wait()
                                        v9.Kill(v4, _G.AutoKillMob)
                                        if not _G.AutoKillMob then break end
                                        if not v4.Parent then break end
                                        if not (v4.Humanoid.Health <= 0) then continue end
                                        break
                                        continue
                                        break
                                    end
                                end
                            end
                        end
                    end
                end
                goto L23
            end
        end
        pcall(v1)
    end
end
v16(v17)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farm All Island"
v16 = v16(v16, v18)
GRP_Main_Farm_All_Island = v16
v16 = {
    Pirates = v17,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18,
    [v17] = v18
}
v17 = { CFrame = v18, [v18] = v19 }
v18 = CFrame
v18 = v18.new
v19 = -2709.67944
v20 = 24.5206585
v21 = 2104.24585
v22 = -0.744724929
v23 = -3.97967455e-08
v24 = -0.667371571
v25 = 4.32403588e-08
v26 = 1
v27 = -1.07884304e-07
local v28 = 0.667371571
local v29 = -1.09201515e-07
local v30 = -0.744724929
v18 = v18(v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30)
v18 = "Mobs"
v19 = { v20 }
v20 = "Bandit"
v17 = "Marine"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = -2709.67944
v21 = 24.5206585
v22 = 2104.24585
v23 = -0.744724929
v24 = -3.97967455e-08
v25 = -0.667371571
v26 = 4.32403588e-08
v27 = 1
v28 = -1.07884304e-07
v29 = 0.667371571
v30 = -1.09201515e-07
local v31 = -0.744724929
v19 = v19(v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31)
v19 = "Mobs"
v20 = { v21 }
v21 = "Trainee"
v17 = "Jungle"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = -1600
v21 = 36
v22 = 150
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22 }
v21 = "Monkey"
v22 = "Gorilla"
v17 = "Pirate Village"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = -1100
v21 = 4
v22 = 3850
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22 }
v21 = "Pirate"
v22 = "Brute"
v17 = "Desert"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = 1090
v21 = 7
v22 = 4370
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22 }
v21 = "Desert Bandit"
v22 = "Desert Officer"
v17 = "Frozen Village"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = 1200
v21 = 28
v22 = -1500
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22 }
v21 = "Snow Bandit"
v22 = "Snowman"
v17 = "Marine Fortress"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = -4500
v21 = 20
v22 = 4250
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21 }
v21 = "Chief Petty Officer"
v17 = "Skylands Lower"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = -5000
v21 = 700
v22 = -2500
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22 }
v21 = "Sky Bandit"
v22 = "Dark Master"
v17 = "Prison"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = 4875
v21 = 6
v22 = 735
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22 }
v21 = "Prisoner"
v22 = "Dangerous Prisoner"
v17 = "Colosseum"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = -1500
v21 = 60
v22 = -290
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22 }
v21 = "Toga Warrior"
v22 = "Gladiator"
v17 = "Magma Village"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = -5200
v21 = 8
v22 = 8400
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22 }
v21 = "Military Soldier"
v22 = "Military Spy"
v17 = "Underwater City"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = 61160
v21 = 5
v22 = 1819
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22 }
v21 = "Fishman Warrior"
v22 = "Fishman Commando"
v17 = "Skylands Upper"
v18 = { CFrame = v19, [v19] = v20 }
v19 = CFrame
v19 = v19.new
v20 = -7880
v21 = 5545
v22 = -380
v19 = v19(v20, v21, v22)
v19 = "Mobs"
v20 = { v21, v22, v23 }
v21 = "Shanda"
v22 = "Royal Squad"
v23 = "Royal Soldier"
v17 = {
    [v18] = v19,
    [v18] = v19,
    [v18] = v19,
    [v18] = v19,
    [v18] = v19,
    [v18] = v19,
    [v18] = v19,
    [v18] = v19,
    [v18] = v19
}
v18 = "Kingdom of Rose"
v19 = { CFrame = v20, [v20] = v21 }
v20 = CFrame
v20 = v20.new
v21 = -321
v22 = 73
v23 = 297
v20 = v20(v21, v22, v23)
v20 = "Mobs"
v21 = { v22, v23, v24, v25 }
v22 = "Raider"
v23 = "Mercenary"
v24 = "Swan Pirate"
v25 = "Factory Staff"
v18 = "Green Zone"
v19 = { CFrame = v20, [v20] = v21 }
v20 = CFrame
v20 = v20.new
v21 = -2447
v22 = 73
v23 = -3211
v20 = v20(v21, v22, v23)
v20 = "Mobs"
v21 = { v22, v23 }
v22 = "Marine Lieutenant"
v23 = "Marine Captain"
v18 = "Graveyard Island"
v19 = { CFrame = v20, [v20] = v21 }
v20 = CFrame
v20 = v20.new
v21 = -9515
v22 = 142
v23 = 5536
v20 = v20(v21, v22, v23)
v20 = "Mobs"
v21 = { v22, v23 }
v22 = "Zombie"
v23 = "Vampire"
v18 = "Snow Mountain"
v19 = { CFrame = v20, [v20] = v21 }
v20 = CFrame
v20 = v20.new
v21 = 561
v22 = 401
v23 = -5306
v20 = v20(v21, v22, v23)
v20 = "Mobs"
v21 = { v22, v23 }
v22 = "Snow Trooper"
v23 = "Winter Warrior"
v18 = "Hot and Cold (Cold)"
v19 = { CFrame = v20, [v20] = v21 }
v20 = CFrame
v20 = v20.new
v21 = -6026
v22 = 15
v23 = -5062
v20 = v20(v21, v22, v23)
v20 = "Mobs"
v21 = { v22, v23 }
v22 = "Lab Subordinate"
v23 = "Horned Warrior"
v18 = "Hot and Cold (Hot)"
v19 = { CFrame = v20, [v20] = v21 }
v20 = CFrame
v20 = v20.new
v21 = -5478
v22 = 15
v23 = -5240
v20 = v20(v21, v22, v23)
v20 = "Mobs"
v21 = { v22, v23 }
v22 = "Magma Ninja"
v23 = "Lava Pirate"
v18 = "Cursed Ship"
v19 = { CFrame = v20, [v20] = v21 }
v20 = CFrame
v20 = v20.new
v21 = 902
v22 = 126
v23 = 33071
v20 = v20(v21, v22, v23)
v20 = "Mobs"
v21 = { v22, v23, v24, v25 }
v22 = "Ship Deckhand"
v23 = "Ship Engineer"
v24 = "Ship Steward"
v25 = "Ship Officer"
v18 = "Ice Castle"
v19 = { CFrame = v20, [v20] = v21 }
v20 = CFrame
v20 = v20.new
v21 = 6137
v22 = 294
v23 = -6747
v20 = v20(v21, v22, v23)
v20 = "Mobs"
v21 = { v22, v23 }
v22 = "Arctic Warrior"
v23 = "Snow Lurker"
v18 = "Forgotten Island"
v19 = { CFrame = v20, [v20] = v21 }
v20 = CFrame
v20 = v20.new
v21 = -3043
v22 = 238
v23 = -10191
v20 = v20(v21, v22, v23)
v20 = "Mobs"
v21 = { v22, v23 }
v22 = "Sea Soldier"
v23 = "Water Fighter"
v18 = {
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20
}
v19 = "Port Town"
v20 = { CFrame = v21, [v21] = v22 }
v21 = CFrame
v21 = v21.new
v22 = -290
v23 = 44
v24 = 5450
v21 = v21(v22, v23, v24)
v21 = "Mobs"
v22 = { v23, v24 }
v23 = "Pirate Millionaire"
v24 = "Pistol Billionaire"
v19 = "Hydra Island"
v20 = { CFrame = v21, [v21] = v22 }
v21 = CFrame
v21 = v21.new
v22 = 5228
v23 = 604
v24 = 345
v21 = v21(v22, v23, v24)
v21 = "Mobs"
v22 = { v23, v24, v25, v26, v27 }
v23 = "Dragon Crew Warrior"
v24 = "Dragon Crew Archer"
v25 = "Female Islander"
v26 = "Giant Islander"
v27 = "Training Dummy"
v19 = "Great Tree"
v20 = { CFrame = v21, [v21] = v22 }
v21 = CFrame
v21 = v21.new
v22 = 2682
v23 = 1682
v24 = -7190
v21 = v21(v22, v23, v24)
v21 = "Mobs"
v22 = { v23, v24 }
v23 = "Marine Commodore"
v24 = "Marine Rear Admiral"
v19 = "Floating Turtle"
v20 = { CFrame = v21, [v21] = v22 }
v21 = CFrame
v21 = v21.new
v22 = -12000
v23 = 331
v24 = -8500
v21 = v21(v22, v23, v24)
v21 = "Mobs"
v22 = { v23, v24, v25, v26, v27, v28 }
v23 = "Forest Pirate"
v24 = "Mythological Pirate"
v25 = "Jungle Pirate"
v26 = "Musketeer Pirate"
v27 = "Fishman Raider"
v28 = "Fishman Captain"
v19 = "Haunted Castle"
v20 = { CFrame = v21, [v21] = v22 }
v21 = CFrame
v21 = v21.new
v22 = -9515
v23 = 142
v24 = 5536
v21 = v21(v22, v23, v24)
v21 = "Mobs"
v22 = { v23, v24, v25, v26 }
v23 = "Reborn Skeleton"
v24 = "Living Zombie"
v25 = "Demonic Soul"
v26 = "Posessed Mummy"
v19 = "Sea of Treats"
v20 = { CFrame = v21, [v21] = v22 }
v21 = CFrame
v21 = v21.new
v22 = -1145
v23 = 13
v24 = -14450
v21 = v21(v22, v23, v24)
v21 = "Mobs"
v22 = { v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33 }
v23 = "Peanut Scout"
v24 = "Peanut President"
v25 = "Ice Cream Commander"
v26 = "Cookie Crafter"
v27 = "Cake Guard"
v28 = "Baking Staff"
v29 = "Head Baker"
v30 = "Cocoa Warrior"
v31 = "Chocolate Bar Battler"
local v32 = "Sweet Thief"
local v33 = "Candy Rebel"
v19 = "Tiki Outpost"
v20 = { CFrame = v21, [v21] = v22 }
v21 = CFrame
v21 = v21.new
v22 = -16200
v23 = 90
v24 = -17300
v21 = v21(v22, v23, v24)
v21 = "Mobs"
v22 = { v23, v24, v25, v26 }
v23 = "Isle Outlaw"
v24 = "Island Boy"
v25 = "Sun-kissed Warrior"
v26 = "Isle Champion"
v19 = "Submerged Island"
v20 = { CFrame = v21, [v21] = v22 }
v21 = CFrame
v21 = v21.new
v22 = -3200
v23 = -10
v24 = -10000
v21 = v21(v22, v23, v24)
v21 = "Mobs"
v22 = { v23, v24, v25, v26, v27, v28 }
v23 = "Reef Bandit"
v24 = "Coral Pirate"
v25 = "Sea Chanter"
v26 = "Ocean Prophet"
v27 = "High Disciple"
v28 = "Grand Devotee"
v19 = World1
if v19 then
    v19 = GRP_Main_Farm_All_Island
    v21 = "AddDropdown"
    v21 = "Select_Island"
    v22 = {
        [v23] = v24,
        [v23] = v24,
        [v23] = v24,
        [v23] = function(a0)
                _G.SelectIsland = a0
            end
    }
    v23 = "Text"
    v24 = "Select Island"
    v23 = "Values"
    v24 = { v25, v26, v27, v28, v29, v30, v31, v32, v33, "Colosseum", v35, v36, "Skylands Upper" }
    v25 = "Pirates"
    v26 = "Marine"
    v27 = "Jungle"
    v28 = "Pirate Village"
    v29 = "Desert"
    v30 = "Frozen Village"
    v31 = "Marine Fortress"
    v32 = "Skylands Lower"
    v33 = "Prison"
    local v35 = "Magma Village"
    local v36 = "Underwater City"
    v23 = "Default"
    v24 = 1
    v23 = "Callback"
    v19(v19, v21, v22)
end
v19 = World2
if v19 then
    v19 = GRP_Main_Farm_All_Island
    v21 = "AddDropdown"
    v21 = "Select_Island"
    v22 = {
        [v23] = v24,
        [v23] = v24,
        [v23] = v24,
        [v23] = function(a0)
                _G.SelectIsland = a0
            end
    }
    v23 = "Text"
    v24 = "Select Island"
    v23 = "Values"
    v24 = { v25, v26, v27, v28, v29, v30, v31, v32, v33 }
    v25 = "Kingdom of Rose"
    v26 = "Green Zone"
    v27 = "Graveyard Island"
    v28 = "Snow Mountain"
    v29 = "Hot and Cold (Cold)"
    v30 = "Hot and Cold (Hot)"
    v31 = "Cursed Ship"
    v32 = "Ice Castle"
    v33 = "Forgotten Island"
    v23 = "Default"
    v24 = 1
    v23 = "Callback"
    v19(v19, v21, v22)
end
v19 = World3
if v19 then
    v19 = GRP_Main_Farm_All_Island
    v21 = "AddDropdown"
    v21 = "Select_Island"
    v22 = {
        [v23] = v24,
        [v23] = v24,
        [v23] = v24,
        [v23] = function(a0)
                _G.SelectIsland = a0
            end
    }
    v23 = "Text"
    v24 = "Select Island"
    v23 = "Values"
    v24 = { v25, v26, v27, v28, v29, v30, v31, v32 }
    v25 = "Port Town"
    v26 = "Hydra Island"
    v27 = "Great Tree"
    v28 = "Floating Turtle"
    v29 = "Haunted Castle"
    v30 = "Sea of Treats"
    v31 = "Tiki Outpost"
    v32 = "Submerged Island"
    v23 = "Default"
    v24 = 1
    v23 = "Callback"
    v19(v19, v21, v22)
end
v19 = nil
v20 = World1
if v20 then
    v19 = v16
else
    v20 = World2
    if v20 then
        v19 = v17
    else
        v20 = World3
        if v20 then
            v19 = v18
        end
    end
end
v20 = GRP_Main_Farm_All_Island
v22 = "AddToggle"
v22 = "Auto_Farm_All_Island"
v23 = {
    [v24] = v25,
    [v24] = v25,
    [v24] = function(a0)
        _G.AutoFarmIsland = a0
    end
}
v24 = "Text"
v25 = "Auto Farm All Island"
v24 = "Default"
v25 = false
v24 = "Callback"
v20(v20, v22, v23)
v20 = task
v21 = "spawn"
v20 = v20[v21]
v21 = function()
    while task.wait(0.2) do
        if not _G.AutoFarmIsland then continue end
        if not _G.SelectIsland then continue end
        if not v19 then continue end
        local v0 = v19[_G.SelectIsland]
        if not v19[_G.SelectIsland] then continue end
        local v2 = {}
        for v6, v7 in ipairs(v0.Mobs) do
    ::L33::
            v2[v7] = true
        end
        goto L33
        local v3 = false
        for v7, v8 in pairs(workspace.Enemies:GetChildren()) do
            if v2[v8.Name] then
                if v8:FindFirstChild("Humanoid") then
                    if v8:FindFirstChild("HumanoidRootPart") then
                        if 0 < v8.Humanoid.Health then
                            v3 = true
                            while true do
                                task.wait()
                                local v9 = _tp
                                local v10 = v8.HumanoidRootPart.CFrame
                                local v11 = CFrame.new(0, 10, 0)
                                v9(v10 * v11)
                                v9.Kill(v8, true)
                                if not _G.AutoFarmIsland then
                                    break
                                end
                                if not v8.Parent then break end
                                if v8.Humanoid.Health <= 0 then break end
                                continue
                                break
                            end
                        end
                    end
                end
            end
        end
        goto L44
        if v3 then continue end
        _tp(v1)
    end
end
v20(v21)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farm Elite Hunter"
v16 = v16(v16, v18)
GRP_Main_Farm_Elite_Hunter = v16
v16 = GRP_Main_Farm_Elite_Hunter
v18 = "AddLabel"
v18 = "Elite Progress : 0"
v16 = v16(v16, v18)
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        local v1 = function()
            local v0 = v16.SetText
            local v1 = v16
            local v2 = "Elite Progress : "
            local v3 = replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
            v16:SetText(v2 .. v3)
        end
        pcall(v1)
    end
end
v17(v18)
v16 = GRP_Main_Farm_Elite_Hunter
v18 = "AddLabel"
v18 = "Status: Not Found"
v16 = v16(v16, v18)
v17 = spawn
v18 = function()
    local v0 = ""
    while true do
        if not wait(1) then break end
        local v1 = game:GetService("ReplicatedStorage")
        if not v1:FindFirstChild("Diablo") then
            v1 = game:GetService("ReplicatedStorage")
            if v1:FindFirstChild("Deandre") then goto L69 end
            v1 = game:GetService("ReplicatedStorage")
            if v1:FindFirstChild("Urban") then goto L69 end
            v1 = game:GetService("Workspace")
            if v1.Enemies:FindFirstChild("Diablo") then goto L69 end
            v1 = game:GetService("Workspace")
            if v1.Enemies:FindFirstChild("Deandre") then goto L69 end
            v1 = game:GetService("Workspace")
            if v1.Enemies:FindFirstChild("Urban") then goto L69 end
        else
            if "✅" then goto L73 end
        end
        v1 = "❌"
        local v2 = game:GetService("ReplicatedStorage")
        v2 = v2.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
        if v1 == v0 then continue end
        v16:SetText("Status: " .. v1 .. " | Killed: " .. v2)
    end
end
v17(v18)
v16 = GRP_Main_Farm_Elite_Hunter
v18 = "AddToggle"
v18 = "Auto_Farm_Elite"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.FarmEliteHunt = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Elite"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
EliteQ = v16
v16 = spawn
v17 = function()
    while true do
        if not wait(1) then break end
        local v1 = function()
            if _G.FarmEliteHunt then
                local v0 = plr.PlayerGui.Main.Quest
                local v1 = plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
                if plr.PlayerGui.Main.Quest.Visible then
                    local v4 = { "Diablo", "Urban", "Deandre" }
                    local v2 = nil
                    v3, v4, v5 = pairs(v4)
                    local v6 = v0(v3, v4, v5)
                    while true do
                        local v7 = table.pack(v6())
                        if not v7[1] then break end
                        if not string.find(v1, v7[3]) then continue end
                        break
                    end
                    if v2 then
                        local v7 = nil
                        v8, v9, v10 = pairs(replicated:GetChildren())
                        local v11 = v0(v8, v9, v10)
                        while true do
                            local v12 = table.pack(v11())
                            if not v12[1] then
                                break
                            end
                            if not (v12[3].Name == v2) then continue end
                            if not v13:FindFirstChild("HumanoidRootPart") then continue end
                            break
                        end
                        v12, v13, v14 = pairs(Enemies:GetChildren())
                        for v18, v19 in v12, v13, v14 do
                            if v19.Name == v2 then
                                if v9.Alive(v19) then goto L111 end
                            end
                        end
                        goto L98
            ::L111::
                        if v7 then
                            if v7:FindFirstChild("HumanoidRootPart") then
                                local v15 = _tp
                                local v16 = v7.HumanoidRootPart.CFrame
                                local v17 = CFrame.new(0, 30, 0)
                                v15(v16 * v17)
                                while true do
                                    wait()
                                    v9.Kill(v7, _G.FarmEliteHunt)
                                    if not _G.FarmEliteHunt or not v7.Parent or v7.Humanoid.Health <= 0 then goto L194 end
                                    if v0.Visible then continue end
                                    goto L194
                                    continue
                                    goto L194
                                end
                                goto L194
                            end
                        end
                        wait(5)
                        goto L194
                    end
                    replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                else
                    local v2 = replicated.Remotes.CommF_:InvokeServer("EliteHunter")
                    if v2 ~= nil then
                        if not string.find(v2, "Cooldown") then goto L190 end
                    else
                        wait(10)
                        return
                    end
                    task.wait(1)
                end
            end
        end
        pcall(v1)
    end
end
v16(v17)
v16 = GRP_Main_Farm_Elite_Hunter
v18 = "AddToggle"
v18 = "Auto_Farm_Elite_+_Hop"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.FarmEliteH = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Elite + Hop"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
EliteH = v16
v16 = function()
    local v2 = "HttpService"
    local v0 = game:GetService(v2)
    local v1 = game:GetService("TeleportService")
    v2 = ""
    local v5 = function()
        return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. v2)
        return v0
    end
    local v3 = false
    v4, v5 = pcall(v5)
    if v4 then
        if v5 then
            local v6 = v0:JSONDecode(v5)
            if v6.data then
                for v10, v11 in pairs(v6.data) do
                    if v11.playing < v11.maxPlayers then
                        if v11.id ~= game.JobId then
                            v1:TeleportToPlaceInstance(game.PlaceId, v11.id)
                            goto L49
                        end
                    end
                end
                goto L30
                if v6.nextPageCursor then v2 = v6.nextPageCursor; goto L53 end
                v2 = ""
            end
        end
    end
    ::L53::
    if v2 then
        if not v3 then goto L11 end
    end
end
v17 = spawn
v18 = function()
    if task.wait(1) then
        while true do
            local v1 = function()
                if _G.FarmEliteH then
                    local v0 = plr.PlayerGui.Main.Quest
                    local v1 = plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
                    if plr.PlayerGui.Main.Quest.Visible then
                        local v4 = { "Diablo", "Urban", "Deandre" }
                        local v2 = nil
                        v3, v4, v5 = pairs(v4)
                        local v6 = v0(v3, v4, v5)
                        while true do
                            local v7 = table.pack(v6())
                            if not v7[1] then
                                break
                            end
                            local v8 = v7[3]
                            if not string.find(v1, v7[3]) then continue end
                            break
                        end
                        if v2 then
                            local v7 = nil
                            v8, v9, v10 = pairs(replicated:GetChildren())
                            local v11 = v0(v8, v9, v10)
                            while true do
                                local v12 = table.pack(v11())
                                if not v12[1] then
                                    break
                                end
                                if not (v12[3].Name == v2) then continue end
                                if not v13:FindFirstChild("HumanoidRootPart") then continue end
                                break
                            end
                            v12, v13, v14 = pairs(workspace.Enemies:GetChildren())
                            for v18, v19 in v12, v13, v14 do
                                if v19.Name == v2 then
                                    if v9.Alive(v19) then goto L112 end
                                end
                            end
                            goto L98
                ::L112::
                            if v7 then
                                if v7:FindFirstChild("HumanoidRootPart") then
                                    local v15 = _tp
                                    local v16 = v7.HumanoidRootPart.CFrame
                                    local v17 = CFrame.new(0, 30, 0)
                                    v15(v16 * v17)
                                    while true do
                                        wait()
                                        v9.Kill(v7, _G.FarmEliteH)
                                        if not _G.FarmEliteH or not v7.Parent or v7.Humanoid.Health <= 0 then goto L203 end
                                        if v0.Visible then continue end
                                        goto L203
                                        continue
                                        goto L203
                                    end
                                    goto L203
                                end
                            end
                            task.wait(5)
                            v16()
                            goto L203
                        end
                        replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                        task.wait(1)
                        v16()
                    else
                        local v2 = replicated.Remotes.CommF_:InvokeServer("EliteHunter")
                        if v2 ~= nil then
                            if string.find(v2, "Cooldown") then goto L196 end
                        else
                            v16()
                            return
                        end
                        task.wait(1)
                    end
                end
            end
            pcall(v1)
            if not task.wait(1) then break end
        end
    end
end
v17(v18)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farm Rip Indra"
v16 = v16(v16, v18)
GRP_Main_Farm_Rip_Indra = v16
v16 = GRP_Main_Farm_Rip_Indra
v18 = "AddToggle"
v18 = "Auto_Attack_Rip_Indra"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoRipIngay = a0
    end
}
v20 = "Text"
v21 = "Auto Attack Rip Indra"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = spawn
v17 = function()
    while wait(Sec) do
        local v1 = function()
            if _G.AutoRipIngay then
                local v0 = GetConnectionEnemies("rip_indra")
                if GetWP("Dark Dagger") then
                    local v1 = GetIn("Valkyrie")
                    if not GetIn("Valkyrie") then
                        if v0 then goto L54 end
                    end
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197, -1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
                    wait(0.1)
                    _tp(CFrame.new(-5344.822265625, 423.98541259766, -2725.0930175781))
                else
            ::L54::
                    while true do
                        wait()
                        v9.Kill(v0, _G.AutoRipIngay)
                        if not _G.AutoRipIngay then break end
                        if not v0.Parent then break end
                        if not (v0.Humanoid.Health <= 0) then continue end
                        break
                        continue
                        break
                    end
                end
            end
        end
        pcall(v1)
    end
end
v16(v17)
v16 = GRP_Main_Farm_Rip_Indra
v18 = "AddToggle"
v18 = "Auto_Unlocked_Haki"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoUnHaki = a0
    end
}
v20 = "Text"
v21 = "Auto Unlocked Haki"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = function(a0)
    local v1 = replicated:WaitForChild("Modules")
    v1 = v1:WaitForChild("Net")
    v1 = v1:WaitForChild("RF/FruitCustomizerRF")
    local v4 = { v5 }
    local v5 = { StorageName = a0, Type = "AuraSkin", Context = "Equip" }
    v1:InvokeServer(unpack(v4))
end
AuraSkin = function(a0)
    local v1 = replicated:WaitForChild("Modules")
    v1 = v1:WaitForChild("Net")
    v1 = v1:WaitForChild("RF/FruitCustomizerRF")
    local v4 = { v5 }
    local v5 = { StorageName = a0, Type = "AuraSkin", Context = "Equip" }
    v1:InvokeServer(unpack(v4))
end
v16 = function(a0)
    if a0 then
        if a0.BrickColor then
            local v1 = tostring(a0.BrickColor)
            if v1 ~= "Lime green" then
                v1 = false
            end
            return true
        end
    end
end
VaildColor = function(a0)
    if a0 then
        if a0.BrickColor then
            local v1 = tostring(a0.BrickColor)
            if v1 ~= "Lime green" then
                v1 = false
            end
            return true
        end
    end
end
v16 = function(a0)
    local v1 = { ["Really red"] = "Pure Red", Oyster = "Snow White", ["Hot pink"] = "Winter Sky" }
    if a0 then
        if a0.BrickColor then
            local v2 = tostring(a0.BrickColor)
            return v1[v2]
        end
    end
end
HakiCalculate = function(a0)
    local v1 = { ["Really red"] = "Pure Red", Oyster = "Snow White", ["Hot pink"] = "Winter Sky" }
    if a0 then
        if a0.BrickColor then
            local v2 = tostring(a0.BrickColor)
            return v1[v2]
        end
    end
end
v16 = spawn
v17 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoUnHaki then continue end
        local v1 = function()
            local v0 = workspace.Map["Boat Castle"]:FindFirstChild("Summoner")
            if workspace.Map["Boat Castle"]:FindFirstChild("Summoner") then
                if v0:FindFirstChild("Circle") then
                    local v1 = pairs
                    local v2 = v0:FindFirstChild("Circle")
                    v1, v2, v3 = v1(v2:GetChildren())
                    local v4 = v0(v1, v2, v3)
                    local v5 = nil
                    local v6 = nil
                    local v7 = nil
                    while true do
                        local v8 = table.pack(v4())
                        if not v8[1] then break end
                        if not (v8[3].Name == "Part") then continue end
                        local v9 = v6:FindFirstChild("Part")
                        v7 = v9
                        v9 = VaildColor(v9)
                        if v9 ~= false then continue end
                        break
                    end
                    if v5 == 1 then
                        local v8 = nil
                        AuraSkin(HakiCalculate(v6))
                        while true do
                            wait()
                            _tp(v6.CFrame)
                            local v9 = VaildColor(v7)
                            if v9 == true then
                                break
                                continue
                            end
                            if _G.AutoUnHaki then continue end
                            break
                        end
                        v8 = nil
                        while true do
                            local v9 = table.pack(v4())
                            if not v9[1] then break end
                            if not (v9[3].Name == "Part") then continue end
                            local v10 = v6:FindFirstChild("Part")
                            v7 = v10
                            v10 = VaildColor(v10)
                            if not (v10 == false) then continue end
                            break
                        end
                        if v8 == 1 then goto L56 end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v16(v17)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farming Cake"
v16 = v16(v16, v18)
GRP_Main_Farming_Cake = v16
v16 = GRP_Main_Farming_Cake
v18 = "AddLabel"
v18 = ""
v16 = v16(v16, v18)
v17 = spawn
v18 = function()
    while true do
        if not wait(0.2) then break end
        local v1 = function()
            local v0 = string.match
            local v1 = replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner")
            v0 = v0(v1, "%d+")
            if v0 then
                v1 = v16.SetText
                local v2 = v16
                local v3 = "Killed : "
                local v4 = tonumber(v0)
                if not (500 - v4) then
                end
                v16:SetText(v3 .. v4)
            end
        end
        pcall(v1)
    end
end
v17(v18)
v16 = GRP_Main_Farming_Cake
v18 = "AddToggle"
v18 = "Auto_Farm_Cake_Prince"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Auto_Cake_Prince = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Cake Prince"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
Cake = v16
v16 = spawn
v17 = function()
    while task.wait() do
        if not _G.Auto_Cake_Prince then continue end
        if _G.AutoRaidCastle then continue end
        local v2 = function()
            local v0 = game.Players.LocalPlayer
            local v1 = game.Players.LocalPlayer.Character
            if game.Players.LocalPlayer.Character then
                v1 = v0.Character:FindFirstChild("HumanoidRootPart")
            end
            local v2 = workspace.Map:FindFirstChild("CakeLoaf")
            if not v2 then v3 = v2; goto L22 end
            local v5 = "BigMirror"
            ::L22::
            local v3 = v2:FindFirstChild(v5)
            if not v1 then
                return
            end
            local v4 = _G.AcceptQuestC
            if _G.AcceptQuestC then
                v5 = v0
                if not _G.CheckQuestVisible(v5) then
                    v5 = -1927.92
                    local v6 = 37.8
                    v4 = CFrame.new(v5, v6, -12842.54)
                    v5 = _tp
                    v6 = v4
                    v5(v6)
                    while true do
                        v5 = v4.Position
                        v6 = v1.Position
                        v5 = v5 - v6
                        v5 = v5.Magnitude
                        if not (50 < v5) then break end
                        v5 = task
                        v5 = v5.wait
                        v6 = 0.2
                        v5(v6)
                    end
                    v5 = math
                    v5 = v5.random
                    v6 = 1
                    v5 = v5(v6, 4)
                    v6 = { v7, v8, v9, v10 }
                    local v7 = { "StartQuest", "CakeQuest2", 2 }
                    local v8 = { "StartQuest", "CakeQuest2", 1 }
                    local v9 = { "StartQuest", "CakeQuest1", 1 }
                    local v10 = { "StartQuest", "CakeQuest1", 2 }
                    v8 = function()
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(v6[v5]))
                    end
                    pcall(v8)
                end
            end
            if not v2 then
                v5 = CFrame
                v5 = v5.new
                local v6 = -2077
                _tp(v5(v6, 252, -12373))
                v5 = 2
                task.wait(v5)
                return
            end
            if v3 then
                if v3.Other.Transparency ~= 0 then
                    local v6 = "Cake Prince"
                    if not workspace.Enemies:FindFirstChild(v6) then goto L162 end
                end
                v5 = "Cake Prince"
                v4 = GetConnectionEnemies(v5)
                if v4 then
                    while true do
                        v5 = task
                        v5 = v5.wait
                        v5()
                        v5 = v9
                        v5 = v5.Kill2
                        local v6 = v4
                        v5(v6, _G.Auto_Cake_Prince)
                        v5 = _G
                        v5 = v5.Auto_Cake_Prince
                        if not v5 then goto L215 end
                        v5 = v4.Parent
                        if not v5 then goto L215 end
                        v5 = v4.Humanoid
                        v5 = v5.Health
                        if not (v5 <= 0) then continue end
                        goto L215
                        continue
                        goto L215
                    end
                    goto L215
                end
                v5 = _tp
                local v6 = CFrame
                v6 = v6.new
                v5(v6(-2151.82, 149.32, -12404.91))
            else
                v5 = { v6, "Cake Guard", "Baking Staff", "Head Baker" }
                local v6 = "Cookie Crafter"
                v4 = GetConnectionEnemies(v5)
                if v4 then
                    while true do
                        v5 = task
                        v5 = v5.wait
                        v5()
                        v5 = v9
                        v5 = v5.Kill
                        v6 = v4
                        v5(v6, _G.Auto_Cake_Prince)
                        v5 = _G
                        v5 = v5.Auto_Cake_Prince
                        if not v5 then goto L215 end
                        v5 = v4.Parent
                        if not v5 then goto L215 end
                        v5 = v4.Humanoid
                        v5 = v5.Health
                        if v5 <= 0 then goto L215 end
                        if not v3 then continue end
                        v5 = v3.Other
                        v5 = v5.Transparency
                        if v5 ~= 0 then continue end
                        goto L215
                        continue
                        goto L215
                    end
                else
                    v5 = _tp
                    v6 = CFrame
                    v6 = v6.new
                    v5(v6(-2077, 252, -12373))
                end
            end
        end
        pcall(v2)
        local v0 = nil
        while true do
            if not task.wait() then break end
            if not _G.Auto_Cake_Prince then continue end
            if _G.AutoRaidCastle then continue end
            break
        end
        if v0 == 1 then goto L16 end
        return
    end
end
v16(v17)
v16 = GRP_Main_Farming_Cake
v18 = "AddToggle"
v18 = "Accept_Quests"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AcceptQuestBoss = a0
    end
}
v20 = "Text"
v21 = "Accept Quests"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
CakeQ = v16
v16 = GRP_Main_Farming_Cake
v18 = "AddToggle"
v18 = "Auto_Summon_Cake_Prince"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoSpawnCP = a0
    end
}
v20 = "Text"
v21 = "Auto Summon Cake Prince"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
CakeSM = v16
v16 = spawn
v16(function()
    while task.wait(2) do
        if not _G.AutoSpawnCP then continue end
        pcall(function()
            local v0 = game.ReplicatedStorage.Remotes.CommF_
            local v1 = workspace.Map.CakeLoaf:FindFirstChild("BigMirror")
            if not v1 then
                return
            end
            if workspace.Enemies:FindFirstChild("Cake Prince") then
                return
            end
            if v1.Other.Transparency == 0 then
                return
            end
            v0:InvokeServer("CakePrinceSpawner", true)
        end)
    end
end)
v16 = GRP_Main_Farming_Cake
v18 = "AddToggle"
v18 = "Auto_Dough_King_[Fully]"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoDoughKing = a0
    end
}
v20 = "Text"
v21 = "Auto Dough King [Fully]"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = spawn
v17 = function()
    while wait() do
        if not _G.AutoDoughKing then continue end
        local v2 = function()
            if workspace.Map.CakeLoaf:FindFirstChild("RedDoor") then
                if workspace.Map.CakeLoaf:FindFirstChild("RedDoor") then
                    if not GetBP("Red Key") then goto L143 end
                    while true do
                        task.wait()
                        _tp(CFrame.new(-2681.97998, 64.3921585, -12853.7363, 0.149007782, -1.87902192e-08, 0.98883605, 3.60619588e-08, 1, 1.35681812e-08, -0.98883605, 3.36376011e-08, 0.149007782))
                        local v0 = getgenv()
                        if not v0.AutoDoughKing then break end
                        v0 = plr.Character.HumanoidRootPart.CFrame
                        local v1 = CFrame.new(-2681.97998, 64.3921585, -12853.7363, 0.149007782, -1.87902192e-08, 0.98883605, 3.60619588e-08, 1, 1.35681812e-08, -0.98883605, 3.36376011e-08, 0.149007782)
                        if (v0 - v1).Magnitude > 5 then continue end
                        break
                        continue
                        break
                    end
                    EquipWeapon("Red Key")
                    goto L143
                end
                if not GetConnectionEnemies("Dough King") then goto L143 end
                local v0 = GetConnectionEnemies("Dough King")
                if v0 then
                    while true do
                        task.wait()
                        v9.Kill(v0, _G.AutoDoughKing)
                        if not _G.AutoDoughKing or not v0.Parent then goto L143 end
                        if not (v0.Humanoid.Health <= 0) then continue end
                        goto L143
                        continue
                        goto L143
                    end
                    goto L143
                end
                _tp(CFrame.new(-1943.676513671875, 251.5095672607422, -12337.880859375))
            else
                if GetBP("Red Key") then
                    replicated.Remotes.CommF_:InvokeServer("CakeScientist", "Check")
                    replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
                end
            end
            if GetBP("Sweet Chalice") then
                replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner", true)
                _G.AutoAttackDoughKing = true
            else
                _G.AutoAttackDoughKing = false
            end
            if GetBP("God's Chalice") then
                local v0 = GetM("Conjured Cocoa")
                if 10 <= v0 then
                    replicated.Remotes.CommF_:InvokeServer("SweetChaliceNpc")
                end
            end
            local v0 = plr.Backpack:FindFirstChild("God's Chalice")
            v0 = not v0
            if v0 then
                local v1 = plr.Character:FindFirstChild("God's Chalice")
            end
            if v0 then
                _G.FarmEliteHunt = true
            else
                _G.FarmEliteHunt = false
            end
            local v1 = GetM("Conjured Cocoa")
            if v1 <= 10 then
                local v2 = { "Cocoa Warrior", "Chocolate Bar Battler" }
                v1 = GetConnectionEnemies(v2)
                if GetConnectionEnemies(v2) then
                    while true do
                        task.wait()
                        v9.Kill(v1, _G.AutoDoughKing)
                        if _G.AutoDoughKing == false then
                            goto L249
                            continue
                        end
                        if not v1.Parent then goto L249 end
                        if not (v1.Humanoid.Health <= 0) then continue end
                        goto L249
                    end
                else
                    _tp(CFrame.new(402.7189025878906, 81.06050109863281, -12259.54296875))
                end
            end
        end
        pcall(v2)
        local v0 = nil
        while wait() do
            if not _G.AutoDoughKing then continue end
            break
        end
        if v0 == 1 then goto L11 end
        return
    end
end
v16(v17)
v16 = GRP_Main_Farming_Cake
v18 = "AddToggle"
v18 = "Auto_Farm_Dough_King"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoAttackDoughKing = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Dough King"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = spawn
v17 = function()
    while wait() do
        if not _G.AutoAttackDoughKing then continue end
        while true do
            local v2 = function()
                local v0 = GetConnectionEnemies("Dough King")
                if GetConnectionEnemies("Dough King") then
                    while true do
                        task.wait()
                        v9.Kill(v0, _G.AutoAttackDoughKing)
                        if not _G.AutoAttackDoughKing or not v0.Parent then goto L42 end
                        if not (v0.Humanoid.Health <= 0) then continue end
                        goto L42
                        continue
                        goto L42
                    end
                else
                    _tp(CFrame.new(-1943.6765, 251.5095, -12337.8809))
                end
            end
            pcall(v2)
            local v0 = nil
            while true do
                if not wait() then break end
                if not _G.AutoAttackDoughKing then continue end
                break
            end
            if v0 ~= 1 then break end
        end
        return
    end
end
v16(v17)
v16 = GRP_Main_Farming_Cake
v18 = "AddToggle"
v18 = "Auto_Farm_Dough_King_+_Hop"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoHop_Dough = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Dough King + Hop"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = function()
    pcall(function()
        local v0 = game:GetService("HttpService")
        local v1 = {}
        local v2 = game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
        local v3 = pairs
        local v4 = v0:JSONDecode(v2)
        for v6, v7 in v3(v4.data) do
            if v7.playing < v7.maxPlayers then
                table.insert(v1, v7.id)
            end
        end
        goto L21
        if 0 < #v1 then
            v3 = game:GetService("TeleportService")
            v4 = v3
            v3 = v3.TeleportToPlaceInstance
            local v5 = game.PlaceId
            local v6 = math.random(1, #v1)
            v3:TeleportToPlaceInstance(v5, v1[v6], game.Players.LocalPlayer)
        end
    end)
end
v17 = spawn
v18 = function()
    while true do
        if not task.wait() then break end
        if not _G.AutoHop_Dough then continue end
        local v2 = function()
            local v0 = GetConnectionEnemies("Dough King")
            if v0 then
                while true do
                    task.wait()
                    v9.Kill(v0, _G.AutoHop_Dough)
                    if not _G.AutoHop_Dough or not v0.Parent then goto L56 end
                    if v0.Humanoid.Health > 0 then continue end
                    goto L56
                    continue
                    goto L56
                end
            else
                _tp(CFrame.new(-1943.6765, 251.5095, -12337.8809))
                task.wait(2)
                if not GetConnectionEnemies("Dough King") then
                    if _G.AutoHop_Dough then
                        v16()
                    end
                end
            end
        end
        pcall(v2)
        local v0 = nil
        while true do
            if not task.wait() then break end
            if not _G.AutoHop_Dough then continue end
            break
        end
        if v0 == 1 then goto L11 end
        return
    end
end
v17(v18)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farming Bone"
v16 = v16(v16, v18)
GRP_Main_Farming_Bone = v16
v16 = GRP_Main_Farming_Bone
v18 = "AddLabel"
v18 = ""
v16 = v16(v16, v18)
v17 = spawn
v18 = function()
    while wait(1) do
        local v0 = game:GetService("ReplicatedStorage")
        v0 = v0.Remotes.CommF_:InvokeServer("Bones", "Check")
        if not v0 then
        end
        local v1 = v16.SetText
        local v2 = v16
        local v3 = "You Have: "
        local v4 = tostring(v0)
        v16:SetText(v3 .. v4 .. " Bones")
        v1 = v15.SetText
        v2 = v15
        v3 = "You Have: "
        v4 = tostring(v0)
        v15:SetText(v3 .. v4 .. " Bones")
    end
end
v17(v18)
v16 = GRP_Main_Farming_Bone
v18 = "AddToggle"
v18 = "Auto_Farm_Bone"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoFarm_Bone = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Bone"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = spawn
v17 = function()
    local v0 = game
    v0 = v0.Players
    v0 = v0.LocalPlayer
    local v1 = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Possessed Mummy" }
    while wait(0.5) do
        if not _G.AutoFarm_Bone then continue end
        while true do
            local v4 = function()
                if not v0.Character then v1 = v0.Character; goto L8 end
                local v1 = v0:FindFirstChild("HumanoidRootPart")
                ::L8::
                if not v1 then
                    return
                end
                if v0.PlayerGui:FindFirstChild("Main") then
                    v0.PlayerGui.Main:FindFirstChild("Quest")
                end
                local v2 = GetConnectionEnemies(v1)
                local v3 = _G.AcceptQuestB
                if _G.AcceptQuestB then
                    if not _G.CheckQuestVisible(v0) then
                        v3 = CFrame.new(-9516.99316, 172.01718, 6078.46533)
                        _tp(v3)
                        while true do
                            wait(2)
                            if not _G.AutoFarm_Bone then break end
                            if not ((v3.Position - v1.Position).Magnitude <= 50) then continue end
                            break
                            continue
                            break
                        end
                        if not _G.AutoFarm_Bone then
                            return
                        end
                        local v4 = { v5, v6, v7, v8 }
                        local v5 = { "StartQuest", "HauntedQuest2", 2 }
                        local v6 = { "StartQuest", "HauntedQuest2", 1 }
                        local v7 = { "StartQuest", "HauntedQuest1", 1 }
                        local v8 = { "StartQuest", "HauntedQuest1", 2 }
                        v5 = game.ReplicatedStorage.Remotes.CommF_.InvokeServer
                        v6 = game.ReplicatedStorage.Remotes.CommF_
                        v7 = unpack
                        v8 = math.random(1, #v4)
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer(v7(v4[v8]))
                    end
                end
                if v2 then
                    while true do
                        wait()
                        v9.Kill(v2, true)
                        if not _G.AutoFarm_Bone or not v2.Parent then goto L141 end
                        if v2.Humanoid.Health > 0 then continue end
                        goto L141
                        continue
                        goto L141
                    end
                else
                    _tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))
                end
            end
            pcall(v4)
            local v2 = nil
            while true do
                if not wait(0.5) then break end
                if not _G.AutoFarm_Bone then continue end
                break
            end
            if v2 ~= 1 then break end
        end
        return
    end
end
v16(v17)
v16 = GRP_Main_Farming_Bone
v18 = "AddToggle"
v18 = "Accept_Quests"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AcceptQuestBoss = a0
    end
}
v20 = "Text"
v21 = "Accept Quests"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
BoneQ = v16
v16 = GRP_Main_Farming_Bone
v18 = "AddToggle"
v18 = "Auto_Soul_Reaper"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoHytHallow = a0
    end
}
v20 = "Text"
v21 = "Auto Soul Reaper"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = spawn
v17 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoHytHallow then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Soul Reaper")
            if v0 then
                while true do
                    task.wait()
                    v9.Kill(v0, _G.AutoHytHallow)
                    if v0.Humanoid.Health <= 0 then
                        goto L98
                        continue
                    end
                    if not (_G.AutoHytHallow == false) then continue end
                    goto L98
                end
            else
                if GetBP("Hallow Essence") then
                    while true do
                        wait(0.1)
                        _tp(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))
                        if _G.AutoHytHallow == false then
                            break
                            continue
                        end
                        local v1 = plr.Character.HumanoidRootPart.CFrame
                        local v2 = CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125)
                        if not (v1 == v2) then continue end
                        break
                    end
                    EquipWeapon("Hallow Essence")
                else
                    while true do
                        task.wait(0.1)
                        replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                        if _G.AutoHytHallow == false then
                            break
                            continue
                        end
                        if not GetBP("Hallow Essence") then continue end
                        break
                    end
                end
            end
        end
        pcall(v1)
    end
end
v16(v17)
v16 = GRP_Main_Farming_Bone
v18 = "AddToggle"
v18 = "Auto_Random_Bones"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Auto_Random_Bone = a0
    end
}
v20 = "Text"
v21 = "Auto Random Bones"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
RanBone = v16
v16 = spawn
v16(function()
    if wait(Sec) then
        while true do
            pcall(function()
                if _G.Auto_Random_Bone then
                    task.wait()
                    replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                    if _G.Auto_Random_Bone then goto L6 end
                end
            end)
            if not wait(Sec) then break end
        end
    end
end)
v16 = GRP_Main_Farming_Bone
v18 = "AddToggle"
v18 = "Auto_Try_Luck_Gravestone"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.TryLucky = a0
    end
}
v20 = "Text"
v21 = "Auto Try Luck Gravestone"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
Lucky = v16
v16 = spawn
v16(function()
    while true do
        if not wait(Sec) then break end
        if not _G.TryLucky then continue end
        local v0 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)
        if plr.Character.HumanoidRootPart.CFrame ~= v0 then
            _tp(CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813))
            continue
        end
        if plr.Character.HumanoidRootPart.CFrame ~= v0 then continue end
        replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 1)
    end
end)
v16 = GRP_Main_Farming_Bone
v18 = "AddToggle"
v18 = "Auto_Pray_Gravestone"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Praying = a0
    end
}
v20 = "Text"
v21 = "Auto Pray Gravestone"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
Pray = v16
v16 = spawn
v16(function()
    while wait(Sec) do
        if not _G.Praying then continue end
        local v0 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)
        if plr.Character.HumanoidRootPart.CFrame ~= v0 then
            _tp(CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813))
            local v1 = nil
            while wait(Sec) do
                if not _G.Praying then continue end
                local v2 = CFrame.new(-8761.3154296875, 164.85829162598, 6161.1567382813)
                if plr.Character.HumanoidRootPart.CFrame ~= v2 then
                    break
                    continue
                end
                if plr.Character.HumanoidRootPart.CFrame ~= v2 then continue end
                replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
            end
            if v1 == 1 then goto L25 end
            return
            continue
        end
        if plr.Character.HumanoidRootPart.CFrame ~= v0 then continue end
        replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
    end
end)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Tyrant of the Skies"
v16 = v16(v16, v18)
GRP_Main_Tyrant_of_the_Skies = v16
v16 = GRP_Main_Tyrant_of_the_Skies
v18 = "AddLabel"
v18 = "Tyrant of the Skies: "
v16 = v16(v16, v18)
v17 = spawn
v18 = function()
    local v1 = function()
        while true do
            if not wait(1) then break end
            if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                v16:SetText("Tyrant of the Skies: ✅")
                continue
            end
            v16:SetText("Tyrant of the Skies: ❌")
        end
    end
    pcall(v1)
end
v17(v18)
v16 = GRP_Main_Tyrant_of_the_Skies
v18 = "AddLabel"
v18 = "Eyes: 0/4"
v16 = v16(v16, v18)
v17 = function()
    local v3 = {
        workspace.Map.TikiOutpost.IslandModel.Eye1,
        workspace.Map.TikiOutpost.IslandModel.Eye2,
        workspace.Map.TikiOutpost.IslandModel.IslandChunks.E.Eye3,
        workspace.Map.TikiOutpost.IslandModel.IslandChunks.E.Eye4
    }
    local v1 = 0
    for v5, v6 in ipairs(v3) do
    ::L19::
        if v6 then
            if v6.Transparency ~= 1 then
            end
        end
    end
    goto L19
    local v2 = v1
    if v1 ~= 4 then
        v3 = false
    end
    return v2, true
end
Check_Eye = function()
    local v3 = {
        workspace.Map.TikiOutpost.IslandModel.Eye1,
        workspace.Map.TikiOutpost.IslandModel.Eye2,
        workspace.Map.TikiOutpost.IslandModel.IslandChunks.E.Eye3,
        workspace.Map.TikiOutpost.IslandModel.IslandChunks.E.Eye4
    }
    local v1 = 0
    for v5, v6 in ipairs(v3) do
    ::L19::
        if v6 then
            if v6.Transparency ~= 1 then
            end
        end
    end
    goto L19
    local v2 = v1
    if v1 ~= 4 then
        v3 = false
    end
    return v2, true
end
v17 = task
v18 = "spawn"
v17 = v17[v18]
v18 = function()
    local v0 = false
    while true do
        if not task.wait(1) then break end
        v1, v2 = Check_Eye()
        local v6 = v1
        local v7 = "/4"
        v16:SetText("Eyes: " .. v1 .. "/4")
        if v2 then
            if not v0 then
                continue
            end
        end
        if v2 then continue end
    end
end
v17(v18)
v16 = GRP_Main_Tyrant_of_the_Skies
v18 = "AddToggle"
v18 = "Auto_Farm_Boss_TOTS"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.FarmTyrant = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Boss TOTS"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
FarmTyrant = v16
v16 = spawn
v17 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.FarmTyrant then continue end
        local v1 = function()
            if not plr.Character then
                return
            end
            local v0 = plr.Character:FindFirstChild("HumanoidRootPart")
            if not v0 then
                return
            end
            local v1 = Vector3.new(-16268.287, 152.616, 1390.773)
            if 5 < (v0.Position - v1).Magnitude then
                _tp(CFrame.new(v1))
                while true do
                    wait()
                    if not _G.FarmTyrant then break end
                    if not plr.Character then continue end
                    if not plr.Character:FindFirstChild("HumanoidRootPart") then continue end
                    if not ((plr.Character.HumanoidRootPart.Position - v1).Magnitude > 5) then break end
                    continue
                    break
                    continue
                    break
                    break
                end
            end
            local v2 = workspace.Enemies:FindFirstChild("Tyrant of the Skies")
            if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                if v2:FindFirstChild("Humanoid") then
                    if 0 < v2.Humanoid.Health then
                        while _G.FarmTyrant do
                            if v9 then
                                if v9.Kill then
                                    v9.Kill(v2, _G.FarmTyrant)
                                end
                            end
                            wait()
                            if not _G.FarmTyrant then break end
                            if not v2.Parent then break end
                            if not (v2.Humanoid.Health <= 0) then continue end
                            break
                        end
                        return
                    end
                end
            end
            local v4 = { "Serpent Hunter", "Skull Slayer", "Isle Champion", "Sun-kissed Warrior" }
            for v6, v7 in ipairs(v4) do
                if not _G.FarmTyrant then goto L261 end
                for v11, v12 in pairs(workspace.Enemies:GetChildren()) do
                    local v13 = _G.FarmTyrant
                    if not _G.FarmTyrant then goto L259 end
                    if v12 then
                        if v12.Name == v7 then
                            if v12:FindFirstChild("HumanoidRootPart") then
                                if v12:FindFirstChild("Humanoid") then
                                    if 0 < v12.Humanoid.Health then
                                        if 5000 < (v0.Position - v12.HumanoidRootPart.Position).Magnitude then
                                            v13 = _tp
                                            local v14 = v12.HumanoidRootPart.CFrame
                                            local v15 = CFrame.new(0, 30, 0)
                                            v13(v14 * v15)
                                            v13 = tick()
                                            while true do
                                                wait()
                                                if not plr.Character then v0 = plr.Character; goto L202 end
                                                v14 = plr.Character:FindFirstChild("HumanoidRootPart")
                                                v0 = v14
                                                v14 = _G.FarmTyrant
                                                if not _G.FarmTyrant then break end
                                                if not v0 then break end
                                                v15 = v12.HumanoidRootPart.Position
                                                if (v0.Position - v12.HumanoidRootPart.Position).Magnitude <= 6 then break end
                                                v14 = tick()
                                                if 8 < v14 - v13 then break end
                                            end
                                        end
                                        while _G.FarmTyrant do
                                            if v9 then
                                                if v9.Kill then
                                                    v9.Kill(v12, _G.FarmTyrant)
                                                end
                                            end
                                            wait()
                                            if not _G.FarmTyrant then break end
                                            if not v12.Parent then break end
                                            if not (v12.Humanoid.Health <= 0) then continue end
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                goto L142
            end
            goto L129
        end
        pcall(v1)
    end
end
v16(v17)
v16 = GRP_Main_Tyrant_of_the_Skies
v18 = "AddToggle"
v18 = "Auto_Summon_Boss"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.FarmPhaBinh = a0
    end
}
v20 = "Text"
v21 = "Auto Summon Boss"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
FarmPhaBinh = v16
v16 = function(a0)
    local v1 = game:GetService("VirtualInputManager")
    v1:SendKeyEvent(true, a0, true, game)
    wait(0.05)
    v1:SendKeyEvent(false, a0, true, game)
end
v17 = function(a0)
    if plr.Character then
        if not plr.Character:FindFirstChild("Humanoid") then goto L20 end
        if 0 < plr.Character.Humanoid.Health then goto L21 end
    else
    ::L20::
        return
    end
    for v4, v5 in pairs(plr.Backpack:GetChildren()) do
        if v5:IsA("Tool") then
            if v5.ToolTip == a0 then
                v5.Parent = plr.Character
                wait(0.12)
                local v7 = { "Z", "X", v10, "V", "F" }
                local v10 = "C"
                for v9, v10 in ipairs(v7) do
                    if not _G.FarmPhaBinh then goto L70 end
                    local v12 = function()
                        v16(v10)
                    end
                    pcall(v12)
                    wait(0.12)
                end
                goto L53
                v5.Parent = plr.Backpack
                return
            end
        end
    end
    goto L28
end
v18 = { v19, v20, v21, v22, v23, v24, v25, v26(v27, v28, v29) }
v19 = CFrame
v19 = v19.new
v20 = -16332.5263671875
v21 = 158.07200622558594
v22 = 1440.324951171875
v19 = v19(v20, v21, v22)
v20 = CFrame
v20 = v20.new
v21 = -16288.609375
v22 = 158.16700744628906
v23 = 1470.3680419921875
v20 = v20(v21, v22, v23)
v21 = CFrame
v21 = v21.new
v22 = -16245.412109375
v23 = 158.43699645996094
v24 = 1463.365966796875
v21 = v21(v22, v23, v24)
v22 = CFrame
v22 = v22.new
v23 = -16212.46875
v24 = 158.16700744628906
v25 = 1466.343994140625
v22 = v22(v23, v24, v25)
v23 = CFrame
v23 = v23.new
v24 = -16211.9462890625
v25 = 158.07200622558594
v26 = 1322.39794921875
v23 = v23(v24, v25, v26)
v24 = CFrame
v24 = v24.new
v25 = -16260.921875
v26 = 154.92100524902344
v27 = 1323.615966796875
v24 = v24(v25, v26, v27)
v25 = CFrame
v25 = v25.new
v26 = -16297.0595703125
v27 = 159.322998046875
v28 = 1317.2239990234375
v25 = v25(v26, v27, v28)
v26 = CFrame
v26 = v26.new
v27 = -16335.0966796875
v28 = 159.33399963378906
v29 = 1324.885986328125
v19 = spawn
v20 = function()
    while wait(Sec) do
        if not _G.FarmPhaBinh then continue end
        local v1 = function()
            if plr then
                if plr.Character then
                    if plr.Character:FindFirstChild("HumanoidRootPart") then
                        if plr.Character:FindFirstChild("Humanoid") then
                            if 0 < plr.Character.Humanoid.Health then
                                for v3, v4 in ipairs(v18) do
                                    if not _G.FarmPhaBinh then goto L105 end
                                    _tp(v4)
                                    local v5 = false
                                    local v6 = tick()
                                    while true do
                                        local v7 = tick()
                                        if not (v7 - v6 < 12) then break end
                                        if not _G.FarmPhaBinh then break end
                                        if plr.Character then
                                            v7 = plr.Character:FindFirstChild("HumanoidRootPart")
                                        end
                                        if not v7 then
                                            break
                                        end
                                        if (v7.Position - v4.Position).Magnitude > 3 then
                                            wait(0.1)
                                            continue
                                        end
                                        break
                                        break
                                    end
                                    local v7 = _G.FarmPhaBinh
                                    if _G.FarmPhaBinh then
                                        if v5 then
                                            v17("Melee")
                                            v17("Sword")
                                            v17("Gun")
                                        end
                                    end
                                end
                                goto L37
            ::L105::
                                return
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v19(v20)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farm Material"
v16 = v16(v16, v18)
GRP_Main_Farm_Material = v16
v16 = GRP_Main_Farm_Material
v18 = "AddDropdown"
v18 = "Choose_Material"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        getgenv().SelectMaterial = a0
    end
}
v20 = "Text"
v21 = "Choose Material"
v20 = "Values"
v21 = MaterialList
v20 = "Default"
v21 = 1
v20 = "Callback"
v16 = v16(v16, v18, v19)
Test = v16
v16 = GRP_Main_Farm_Material
v18 = "AddToggle"
v18 = "Auto_Farm_Materials"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        getgenv().AutoMaterial = a0
    end
}
v20 = "Text"
v21 = "Auto Farm Materials"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
Toggle = v16
v16 = spawn
v17 = function()
    local v0 = function(a0, a1)
        if a0:FindFirstChild("Humanoid") then
            if a0:FindFirstChild("HumanoidRootPart") then
                if 0 < a0.Humanoid.Health then
                    if a0.Name == a1 then
                        while true do
                            wait()
                            local v2 = v9.Kill
                            local v3 = a0
                            local v4 = getgenv()
                            v2(v3, v4.AutoMaterial)
                            v2 = getgenv()
                            if not v2.AutoMaterial then break end
                            if not a0.Parent then break end
                            if not (a0.Humanoid.Health <= 0) then continue end
                            break
                            continue
                            break
                        end
                    end
                end
            end
        end
    end
    local v1 = function()
        local v0 = pairs
        local v1 = game:GetService("Workspace")
        for v3, v4 in v0(v1._WorldOrigin.EnemySpawns:GetChildren()) do
            for v8, v9 in ipairs(MMon) do
                if string.find(v4.Name, v9) then
                    if 10 <= (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v4.Position).Magnitude then
                        _tp(v4.CFrame * Pos)
                    end
                end
            end
            goto L16
        end
        goto L12
    end
    while true do
        if not wait() then break end
        local v2 = getgenv()
        if not v2.AutoMaterial then continue end
        local v3 = function()
            local v0 = getgenv()
            if v0.SelectMaterial then
                v0 = MaterialMon
                local v1 = getgenv()
                v0(v1.SelectMaterial)
                _tp(MPos)
            end
            for v3, v4 in ipairs(MMon) do
                for v8, v9 in pairs(workspace.Enemies:GetChildren()) do
                    v0(v9, v4)
                end
                goto L25
            end
            goto L18
            v1()
        end
        pcall(v3)
    end
end
v16(v17)
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farm Boss"
v16 = v16(v16, v18)
GRP_Main_Farm_Boss = v16
v16 = GRP_Main_Farm_Boss
v18 = "AddDropdown"
v18 = "Select_Boss"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.FindBoss = a0
    end
}
v20 = "Text"
v21 = "Select Boss"
v20 = "Values"
v21 = BossList
v20 = "Default"
v21 = 1
v20 = "Callback"
v16 = v16(v16, v18, v19)
BossDropdown = v16
v16 = GRP_Main_Farm_Boss
v18 = "AddToggle"
v18 = "Auto_Farm_Boss"
v19 = { [v20] = v21, [v20] = v21, [v20] = v21 }
v20 = "Text"
v21 = "Auto Farm Boss"
v20 = "Default"
v21 = false
v20 = "Callback"
v21 = function(a0)
    _G.FarmBoss = a0
    local v2 = function()
        while wait(Sec) do
            if not _G.FarmBoss then continue end
            while true do
                local v2 = function()
                    local v0 = QuestBeta()
                    if v0[2] == nil then
                        v0 = false
                    end
                    v0 = true
                    if true then
                        local v1 = QuestBeta()
                        if v1[3] == nil then
                            v0 = false
                        end
                    end
                    local v1 = plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text
                    local v2 = _G.AcceptQuestBoss
                    if _G.AcceptQuestBoss then
                        if not v0 then goto L203 end
                        v2 = string.find
                        local v3 = v1
                        local v4 = QuestBeta()
                        if not v2(v3, v4[0]) then
                            replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                        end
                        if plr.PlayerGui.Main.Quest.Visible == false then
                            v2 = _tp
                            v3 = QuestBeta()
                            v2(v3[5])
                            v2 = Root.Position
                            v3 = QuestBeta()
                            if (v2 - v3[5].Position).Magnitude > 5 then goto L291 end
                            v2 = replicated.Remotes.CommF_.InvokeServer
                            v3 = replicated.Remotes.CommF_
                            v4 = "StartQuest"
                            local v5 = QuestBeta()
                            v5 = v5[3]
                            local v6 = QuestBeta()
                            replicated.Remotes.CommF_:InvokeServer(v4, v5, v6[2])
                            goto L291
                        end
                        if plr.PlayerGui.Main.Quest.Visible ~= true then goto L291 end
                        v2 = workspace.Enemies.FindFirstChild
                        v3 = workspace.Enemies
                        v4 = QuestBeta()
                        if workspace.Enemies:FindFirstChild(v4[1]) then
                            for v5, v6 in pairs(workspace.Enemies:GetChildren()) do
                                if v9.Alive(v6) then
                                    local v7 = v6.Name
                                    local v8 = QuestBeta()
                                    if v7 == v8[1] then
                                        v7 = string.find
                                        v8 = v1
                                        local v9 = QuestBeta()
                                        if v7(v8, v9[0]) then
                                            while true do
                                                wait()
                                                v9.Kill(v6, _G.FarmBoss)
                                                if not _G.FarmBoss or v6.Humanoid.Health <= 0 or not v6.Parent then goto L168 end
                                                if plr.PlayerGui.Main.Quest.Visible ~= false then continue end
                                                goto L168
                                                continue
                                                goto L168
                                            end
                                        else
                                            replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                                        end
                                    end
                                end
                            end
                            goto L106
                            goto L291
                        end
                        v2 = _tp
                        v3 = QuestBeta()
                        v2(v3[4])
                        v2 = replicated.FindFirstChild
                        v3 = replicated
                        v4 = QuestBeta()
                        if not replicated:FindFirstChild(v4[1]) then goto L291 end
                        v2 = _tp
                        v3 = replicated.FindFirstChild
                        v4 = replicated
                        local v5 = QuestBeta()
                        v3 = replicated:FindFirstChild(v5[1])
                        v3 = v3.HumanoidRootPart.CFrame
                        v4 = CFrame.new(0, 30, 0)
                        v2(v3 * v4)
                    else
                        v2 = workspace.Enemies.FindFirstChild
                        local v3 = workspace.Enemies
                        local v4 = QuestBeta()
                        if workspace.Enemies:FindFirstChild(v4[1]) then
                            for v5, v6 in pairs(workspace.Enemies:GetChildren()) do
                                if v9.Alive(v6) then
                                    local v7 = v6.Name
                                    local v8 = QuestBeta()
                                    if v7 == v8[1] then
                                        while true do
                                            wait()
                                            v9.Kill(v6, _G.FarmBoss)
                                            if not _G.FarmBoss then break end
                                            if v6.Humanoid.Health <= 0 then break end
                                            if v6.Parent then continue end
                                            break
                                            continue
                                            break
                                        end
                                    end
                                end
                            end
                            goto L220
                        else
                            v2 = _tp
                            v3 = QuestBeta()
                            v2(v3[4])
                            v2 = replicated.FindFirstChild
                            v3 = replicated
                            v4 = QuestBeta()
                            if replicated:FindFirstChild(v4[1]) then
                                v2 = _tp
                                v3 = replicated.FindFirstChild
                                v4 = replicated
                                local v5 = QuestBeta()
                                v3 = replicated:FindFirstChild(v5[1])
                                v3 = v3.HumanoidRootPart.CFrame
                                v4 = CFrame.new(0, 30, 0)
                                v2(v3 * v4)
                            end
                        end
                    end
                end
                pcall(v2)
                local v0 = nil
                while wait(Sec) do
                    if not _G.FarmBoss then continue end
                    break
                end
                if v0 ~= 1 then break end
            end
            return
        end
    end
    spawn(v2)
end
v16 = v16(v16, v18, v19)
FarmBoss = v16
v16 = GRP_Main_Farm_Boss
v18 = "AddToggle"
v18 = "Accept_Quests"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AcceptQuestBoss = a0
    end
}
v20 = "Text"
v21 = "Accept Quests"
v20 = "Default"
v21 = true
v20 = "Callback"
v16 = v16(v16, v18, v19)
BossQ = v16
v16 = GRP_Main_Farm_Boss
v18 = "AddToggle"
v18 = "Auto_Farm_All_Boss"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.AutoFarmAllBoss = a0
    end
}
v20 = "Text"
v21 = "Auto Farm All Boss"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
FarmAllBoss = v16
v16 = task
v17 = "spawn"
v16 = v16[v17]
v17 = function()
    while task.wait(0.3) do
        if not _G.AutoFarmAllBoss then continue end
        local v1 = function()
            if game.Players.LocalPlayer.Character then
                if v0.Character:FindFirstChild("HumanoidRootPart") then
                    local v1 = v0.Character.HumanoidRootPart
                    local v2 = nil
                    local v3 = math.huge
                    for v7, v8 in pairs(workspace.Enemies:GetChildren()) do
                        if v8:FindFirstChild("HumanoidRootPart") then
                            if v8:FindFirstChild("Humanoid") then
                                if 0 < v8.Humanoid.Health then
                                    if table.find(BossList, v8.Name) then
                                        local v9 = (v1.Position - v8.HumanoidRootPart.Position).Magnitude
                                        if (v1.Position - v8.HumanoidRootPart.Position).Magnitude < v3 then
                                        end
                                    end
                                end
                            end
                        end
                    end
                    goto L27
                    if v2 then
                        if v2:FindFirstChild("HumanoidRootPart") then
                            local v4 = v2.HumanoidRootPart
                            local v5 = v2.Humanoid
                            while true do
                                task.wait(0.1)
                                if not _G.AutoFarmAllBoss then break end
                                local v6 = v4.CFrame
                                local v7 = CFrame.new(0, 5, 0)
                                v6 = v6 * v7
                                if 100 < (v1.Position - (v6 * v7).Position).Magnitude then
                                    v0.Character:PivotTo(v6)
                                else
                                    _tp(v6)
                                end
                                if v9 then
                                    v7 = typeof(v9.Kill)
                                    if v7 == "function" then
                                        v9.Kill(v2, true)
                                    end
                                end
                                if not v2.Parent then break end
                                if not (v5.Health > 0) then break end
                                if _G.AutoFarmAllBoss then continue end
                                break
                                continue
                                break
                            end
                        end
                    end
                    return
                end
            end
        end
        pcall(v1)
    end
end
v16(v17)
v16 = _G
v17 = "MasteryHealthPct"
v18 = 70
v16[v17] = v18
v16 = _G
v17 = "SelectedMasterySkills"
v18 = { [v19] = v20, [v19] = v20, [v19] = v20, [v19] = v20, [v19] = v20 }
v19 = "Z"
v20 = true
v19 = "X"
v20 = true
v19 = "C"
v20 = true
v19 = "V"
v20 = true
v19 = "F"
v20 = true
v16[v17] = v18
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Farming Mastery"
v16 = v16(v16, v18)
v17 = "Cake"
v20 = "AddDropdown"
v20 = "Choose_Island"
v21 = { [v22] = v23, [v22] = v23, [v22] = v23, [v22] = v23 }
v22 = "Text"
v23 = "Choose Island"
v22 = "Values"
v23 = { v24, v25 }
v24 = "Cake"
v25 = "Bone"
v22 = "Default"
v23 = 1
v22 = "Callback"
v23 = function(a0)
    v17 = a0
end
v18(v16, v20, v21)
v20 = "AddSlider"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = v22,
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.MasteryHealthPct = a0
    end
}
v21 = "Text"
v22 = "NPC Health % Switch to Weapon"
v21 = "Min"
v22 = 10
v21 = "Max"
v22 = 95
v21 = "Default"
v22 = 70
v21 = "Rounding"
v22 = 1
v21 = "Callback"
v18(v16, v20)
v20 = "AddDropdown"
v20 = "Select_Skills"
v21 = {
    [v22] = v23,
    [v22] = v23,
    [v22] = v23,
    [v22] = v23,
    [v22] = function(a0, a1)
        local v2 = type(a0)
        if v2 == "table" then
            _G.SelectedMasterySkills = a0
        else
            v2 = type(a0)
            if v2 == "string" then
                v2 = type(_G.SelectedMasterySkills)
                if v2 ~= "table" then
                    local v3 = {}
                    _G.SelectedMasterySkills = v3
                end
                v2 = _G.SelectedMasterySkills
                if not a1 then
                    goto L33
                    local v3 = false
                end
        ::L33::
                v2[a0] = true
            end
        end
    end
}
v22 = "Text"
v23 = "Select Skills to Use"
v22 = "Values"
v23 = { v24, v25, v26, v27, v28, v29 }
v24 = "Z"
v25 = "X"
v26 = "C"
v27 = "V"
v28 = "F"
v29 = "Y"
v22 = "Multi"
v23 = true
v22 = "Default"
v23 = { [v24] = v25, [v24] = v25, [v24] = v25, [v24] = v25, [v24] = v25 }
v24 = "Z"
v25 = true
v24 = "X"
v25 = true
v24 = "C"
v25 = true
v24 = "V"
v25 = true
v24 = "F"
v25 = true
v22 = "Callback"
v18(v16, v20, v21)
v20 = "AddToggle"
v20 = "Auto_Mastery_Fruits"
v21 = {
    [v22] = v23,
    [v22] = v23,
    [v22] = function(a0)
        _G.FarmMastery_Dev = a0
    end
}
v22 = "Text"
v23 = "Auto Mastery Fruits"
v22 = "Default"
v23 = false
v22 = "Callback"
v18(v16, v20, v21)
v18 = spawn
v18(function()
    RunSer.RenderStepped:Connect(function()
        pcall(function()
            if not _G.FarmMastery_Dev then
                if _G.FarmMastery_G then goto L15 end
                if not _G.FarmMastery_S then goto L39 end
            else
                for v3, v4 in pairs(plr.PlayerGui.Notifications:GetChildren()) do
                    if v4.Name == "NotificationTemplate" then
                        if string.find(v4.Text, "Skill locked!") then
                            v4:Destroy()
                        end
                    end
                end
                goto L23
            end
        end)
    end)
end)
v18 = spawn
v19 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.FarmMastery_Dev then continue end
        local v1 = function()
            if v17 == "Cake" then
                local v0 = GetConnectionEnemies(v5)
                if GetConnectionEnemies(v5) then
                    while true do
                        wait()
                        HealthM = v0.Humanoid.MaxHealth * _G.MasteryHealthPct / 100
                        MousePos = v0.HumanoidRootPart.Position
                        v9.Mas(v0, _G.FarmMastery_Dev)
                        if _G.FarmMastery_Dev == false then
                            goto L106
                            continue
                        end
                        if v0.Humanoid.Health <= 0 then goto L106 end
                        if v0.Parent then continue end
                        goto L106
                    end
                    goto L106
                end
                _tp(CFrame.new(-1943.676513671875, 251.5095672607422, -12337.880859375))
            else
                if v17 ~= "Bone" then
                    return
                end
                local v0 = GetConnectionEnemies(v6)
                if GetConnectionEnemies(v6) then
                    while true do
                        wait()
                        HealthM = v0.Humanoid.MaxHealth * _G.MasteryHealthPct / 100
                        MousePos = v0.HumanoidRootPart.Position
                        v9.Mas(v0, _G.FarmMastery_Dev)
                        if _G.FarmMastery_Dev == false then break end
                        if v0.Humanoid.Health <= 0 then
                            break
                            continue
                        end
                        if v0.Parent then continue end
                        break
                    end
                    return
                end
                _tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))
            end
        end
        pcall(v1)
    end
end
v18(v19)
v20 = "AddToggle"
v20 = "Auto_Mastery_Gun"
v21 = {
    [v22] = v23,
    [v22] = v23,
    [v22] = function(a0)
        _G.FarmMastery_G = a0
    end
}
v22 = "Text"
v23 = "Auto Mastery Gun"
v22 = "Default"
v23 = false
v22 = "Callback"
v18(v16, v20, v21)
v18 = spawn
v19 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.FarmMastery_G then continue end
        local v1 = function()
            if v17 == "Cake" then
                local v0 = GetConnectionEnemies(v5)
                if GetConnectionEnemies(v5) then
                    HealthM = v0.Humanoid.MaxHealth * _G.MasteryHealthPct / 100
                    wait()
                    MousePos = v0.HumanoidRootPart.Position
                    v9.Masgun(v0, _G.FarmMastery_G)
                    local v1 = replicated:FindFirstChild("Modules")
                    v1 = v1:FindFirstChild("Net")
                    v1 = v1:FindFirstChild("RE/ShootGunEvent")
                    local v2 = plr.Character:FindFirstChildOfClass("Tool")
                    if v2.ToolTip ~= "Gun" then
                        return
                    end
                    local v3 = nil
                    if plr.Character:FindFirstChildOfClass("Tool") then
                        local v4 = plr.Character:FindFirstChildOfClass("Tool")
                        if v4.Name == "Skull Guitar" then
                            SoulGuitar = true
                            v4 = plr.Character:FindFirstChildOfClass("Tool")
                            v4.RemoteEvent:FireServer("TAP", MousePos)
                            if not _G.FarmMastery_G then goto L228 end
                            vim1:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                            wait(0.05)
                            vim1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                            wait(0.05)
                            goto L228
                        end
                        v2 = plr.Character
                        if not plr.Character:FindFirstChildOfClass("Tool") then goto L228 end
                        v3 = plr.Character
                        v4 = plr.Character:FindFirstChildOfClass("Tool")
                        if v4.Name == "Skull Guitar" then goto L228 end
                        SoulGuitar = false
                        local v7 = { v0.HumanoidRootPart }
                        v1:FireServer(MousePos, v7)
                        if not _G.FarmMastery_G then goto L228 end
                        vim1:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                        wait(0.05)
                        vim1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                        wait(0.05)
                    else
                        v2 = plr.Character
                        if plr.Character:FindFirstChildOfClass("Tool") then
                            v3 = plr.Character
                            local v4 = plr.Character:FindFirstChildOfClass("Tool")
                            if v4.Name ~= "Skull Guitar" then
                                SoulGuitar = false
                                local v7 = { v0.HumanoidRootPart }
                                v1:FireServer(MousePos, v7)
                                if _G.FarmMastery_G then
                                    vim1:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                                    wait(0.05)
                                    vim1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                                    wait(0.05)
                                end
                            end
                        end
                        if _G.FarmMastery_G == false or v0.Humanoid.Health <= 0 or not v0.Parent then goto L240 end
                    end
                    if _G.FarmMastery_G ~= false then
                        if v0.Humanoid.Health > 0 then
                            if v0.Parent then goto L17 end
                        end
                    end
                    SoulGuitar = false
                    goto L502
                end
                _tp(CFrame.new(-1943.676513671875, 251.5095672607422, -12337.880859375))
            else
                if v17 == "Bone" then
                    local v0 = GetConnectionEnemies(v6)
                    if v0 then
                        HealthM = v0.Humanoid.MaxHealth * _G.MasteryHealthPct / 100
                        while true do
                            wait()
                            MousePos = v0.HumanoidRootPart.Position
                            v9.Masgun(v0, _G.FarmMastery_G)
                            local v1 = replicated:FindFirstChild("Modules")
                            v1 = v1:FindFirstChild("Net")
                            v1 = v1:FindFirstChild("RE/ShootGunEvent")
                            local v2 = plr.Character:FindFirstChildOfClass("Tool")
                            if v2.ToolTip ~= "Gun" then
                                return
                            end
                            local v3 = nil
                            if plr.Character:FindFirstChildOfClass("Tool") then
                                local v4 = plr.Character:FindFirstChildOfClass("Tool")
                                if v4.Name == "Skull Guitar" then
                                    SoulGuitar = true
                                    v4 = plr.Character:FindFirstChildOfClass("Tool")
                                    v4.RemoteEvent:FireServer("TAP", MousePos)
                                    if not _G.FarmMastery_G then goto L478 end
                                    vim1:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                                    wait(0.05)
                                    vim1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                                    wait(0.05)
                                    goto L478
                                end
                                if not plr.Character:FindFirstChildOfClass("Tool") then goto L478 end
                                v3 = plr.Character
                                v4 = plr.Character:FindFirstChildOfClass("Tool")
                                if v4.Name == "Skull Guitar" then goto L478 end
                                SoulGuitar = false
                                local v7 = { v0.HumanoidRootPart }
                                v1:FireServer(MousePos, v7)
                                if not _G.FarmMastery_G then goto L478 end
                                vim1:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                                wait(0.05)
                                vim1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                                wait(0.05)
                            else
                                v2 = plr.Character
                                if plr.Character:FindFirstChildOfClass("Tool") then
                                    v3 = plr.Character
                                    local v4 = plr.Character:FindFirstChildOfClass("Tool")
                                    if v4.Name ~= "Skull Guitar" then
                                        SoulGuitar = false
                                        local v7 = { v0.HumanoidRootPart }
                                        v1:FireServer(MousePos, v7)
                                        if _G.FarmMastery_G then
                                            vim1:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                                            wait(0.05)
                                            vim1:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                                            wait(0.05)
                                        end
                                    end
                                end
                                if not (_G.FarmMastery_G ~= false) then break end
                                if not (v0.Humanoid.Health > 0) then break end
                                if not v0.Parent then break end
                            end
                            if _G.FarmMastery_G == false then break end
                            if not (v0.Humanoid.Health > 0) then break end
                            if not v0.Parent then break end
                        end
                        SoulGuitar = false
                    else
                        _tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))
                    end
                end
            end
        end
        pcall(v1)
    end
end
v18(v19)
v20 = "AddToggle"
v20 = "Auto_Mastery_All_Sword"
v21 = {
    [v22] = v23,
    [v22] = v23,
    [v22] = function(a0)
        _G.FarmMastery_S = a0
    end
}
v22 = "Text"
v23 = "Auto Mastery All Sword"
v22 = "Default"
v23 = false
v22 = "Callback"
v18(v16, v20, v21)
v18 = spawn
v19 = function()
    while wait(Sec) do
        local v1 = function()
            if not _G.FarmMastery_S then
                return
            end
            if v17 == "Cake" then
                local v0 = next
                v1, v2 = replicated.Remotes.CommF_:InvokeServer("getInventory")
                local v3 = nil
                local v4 = nil
                for v8, v9 in v0, v1, v2 do
                    local v10 = type(v9)
                    if v10 == "table" then
                        if v9.Type == "Sword" then goto L37 end
                    end
                end
                goto L22
            ::L37::
                if v3 ~= 1 then goto L246 end
                SwordName = v4.Name
                local v5 = tonumber(v4.Mastery)
                if 1 > v5 then
                    v5 = tonumber(v4.Mastery)
                    if v5 > 599 then goto L105 end
                else
                    v5 = GetConnectionEnemies(v5)
                    local v6 = GetBP(SwordName)
                    if not v6 then
                        replicated.Remotes.CommF_:InvokeServer("LoadItem", SwordName)
                        return
                    end
                    if v5 then
                        while true do
                            wait()
                            v9.Sword(v5, _G.FarmMastery_S)
                            if _G.FarmMastery_S == false then
                                goto L103
                                continue
                            end
                            if not v5.Parent then goto L103 end
                            if v5.Humanoid.Health > 0 then continue end
                            goto L103
                        end
                    else
                        _tp(CFrame.new(-1943.676513671875, 251.5095672607422, -12337.880859375))
                    end
            ::L103::
                    return
                    goto L246
                end
                v5 = tonumber(v4.Mastery)
                if 600 > v5 then goto L246 end
                if GetBP(SwordName) then
                    return nil
                end
                replicated.Remotes.CommF_:InvokeServer("LoadItem", SwordName)
            else
                if v17 ~= "Bone" then
                    return
                end
                local v0 = next
                v1, v2 = replicated.Remotes.CommF_:InvokeServer("getInventory")
                local v3 = nil
                local v4 = nil
                for v8, v9 in v0, v1, v2 do
                    local v10 = type(v9)
                    if v10 == "table" then
                        if v9.Type == "Sword" then goto L155 end
                    end
                end
                goto L141
            ::L155::
                if v3 == 1 then
                    SwordName = v4.Name
                    local v5 = tonumber(v4.Mastery)
                    if 1 > v5 then
                        v5 = tonumber(v4.Mastery)
                        if v5 <= 599 then goto L171 end
                    else
                        v5 = GetConnectionEnemies(v6)
                        local v6 = GetBP(SwordName)
                        if not GetBP(SwordName) then
                            replicated.Remotes.CommF_:InvokeServer("LoadItem", SwordName)
                            return
                        end
                        if v5 then
                            while true do
                                wait()
                                v9.Sword(v5, _G.FarmMastery_S)
                                if _G.FarmMastery_S == false then
                                    break
                                    continue
                                end
                                if not v5.Parent then break end
                                if v5.Humanoid.Health > 0 then continue end
                                break
                            end
                            return
                        end
                        _tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))
                        return
                    end
                    v5 = tonumber(v4.Mastery)
                    if 600 <= v5 then
                        if GetBP(SwordName) then
                            return nil
                        end
                        replicated.Remotes.CommF_:InvokeServer("LoadItem", SwordName)
                    end
                end
            end
        end
        pcall(v1)
    end
end
v18(v19)
v16 = require
v17 = game
v17 = v17.ReplicatedStorage
v18 = "EventConfig"
v17 = v17[v18]
v18 = "MagnetEvent26"
v17 = v17[v18]
v16 = v16(v17)
v17 = function()
    local v0 = workspace:GetServerTimeNow()
    local v1 = v16.START_AT._Value
    local v2 = v16.ENABLED
    if v16.ENABLED then
        if v1 <= v0 then
            if v0 < v16.NO_MORE_GAMEPLAY_AT._Value then goto L20 end
        else
            v2 = false
        end
    end
    return v2
end
v16 = v14.Main
v18 = "AddLeftGroupbox"
v18 = "Update 30 / Magnet Token"
v16 = v16(v16, v18)
GRP_Main_Update_30_Magnet_Token = v16
v16 = GRP_Main_Update_30_Magnet_Token
v18 = "AddLabel"
v18 = "Loading..."
v16 = v16(v16, v18)
v17 = GRP_Main_Update_30_Magnet_Token
v19 = "AddLabel"
v19 = "Idle"
v17 = v17(v17, v19)
v18 = function(a0)
    v17:SetText(a0)
end
v19 = task
v20 = "spawn"
v19 = v19[v20]
v20 = function()
    while task.wait(1) do
        local v1 = function()
            local v0 = os.time()
            local v1 = os.date("*t", v0)
            if 0 <= v1.min then
                if v2 < 10 then goto L17 end
            else
                local v4 = false
            end
            local v4 = true
            local v5 = false
            for v9, v10 in pairs(workspace.Enemies:GetChildren()) do
                if v10:IsA("Model") then
                    local v11 = v10:GetAttribute("MagnetEnemy")
                    if v11 ~= true then
                        v11 = string.find
                        local v12 = string.lower(v10.Name)
                        if v11(v12, "magnetized") then goto L48 end
                    else
                        goto L52
                    end
                end
            end
            goto L26
            local v6 = "🔴"
            local v7 = nil
            if v5 then
                local v8 = "🟢"
                local v9 = (10 - v2) * 60 - v3
                if (10 - v2) * 60 - v3 < 0 then
                end
                local v10 = string.format
                local v11 = "%s ACTIVE - Time Left: %02d:%02d (✅ Enemies Found)"
                local v12 = v8
                local v13 = math.floor(v9 / 60)
                v10 = v10(v11, v12, v13, v9 % 60)
            else
                if v4 then
                    local v8 = "🟢"
                    if (10 - v2) * 60 - v3 < 0 then
                    end
                    local v10 = string.format
                    local v11 = "%s ACTIVE - Time Left: %02d:%02d"
                    local v12 = v8
                    local v13 = math.floor(v9 / 60)
                    v10 = v10(v11, v12, v13, v9 % 60)
                else
                    local v8 = (60 - v2) * 60 - v3
                    if (60 - v2) * 60 - v3 <= 0 then
                    end
                    local v9 = string.format
                    local v10 = "%s INACTIVE - Next Event: %02d:%02d"
                    local v11 = v6
                    local v12 = math.floor(v8 / 60)
                    v9 = v9(v10, v11, v12, v8 % 60)
                end
            end
            v16:SetText(v7)
        end
        pcall(v1)
    end
end
v19(v20)
v19 = _G
v20 = "MagnetEventSpawnIndex"
v21 = _G
v22 = "MagnetEventSpawnIndex"
v21 = v21[v22]
if not v21 then
    v21 = 1
end
v19[v20] = v21
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = v21,
    [v20] = v21,
    [v20] = v21,
    [v20] = v21,
    [v20] = v21,
    [v20] = v21
}
v20 = "sky"
v21 = true
v20 = "skyarea2"
v21 = true
v20 = "uppersky"
v21 = true
v20 = "upper sky"
v21 = true
v20 = "underwater city"
v21 = true
v20 = "fishman island"
v21 = true
v20 = "sewers"
v21 = true
v20 = "sewer gangs"
v21 = true
v20 = {}
v21 = function(a0)
    if not a0 then
        return
    end
    if a0:IsA("BasePart") then
        return a0.Position
    end
    local v2 = function()
        return a0:GetPivot()
        return v0
    end
    v1, v2 = pcall(v2)
    if v1 then
        local v3 = typeof(v2)
        if v3 ~= "CFrame" or not v2.Position then goto L28 end
    else
    end
    return v3
end
v22 = function(a0)
    local v1 = workspace:FindFirstChild("_WorldOrigin")
    if v1 then
        v1 = workspace._WorldOrigin:FindFirstChild("Locations")
    end
    if not v1 then
        return "unknown"
    end
    local v2 = nil
    local v3 = nil
    for v7, v8 in ipairs(v1:GetChildren()) do
        if v8:IsA("BasePart") then
            local v9 = (v8.Position - a0).Magnitude
            if v2 then
                if v9 < v3 then goto L37 end
            else
            end
        end
    end
    goto L23
    if v2 then
        if not string.lower(v2) then goto L50 end
    else
    end
    return v4
end
v23 = function(a0, a1)
    local v2 = string.lower
    local v3 = tostring
    if a1 then v4 = a1; goto L7 end
    v2 = v2(v3(""))
    v3 = string.lower
    local v4 = tostring
    if not a0.Name then
    end
    v3 = v3(v4(v5))
    v4 = string.lower
    local v5 = tostring
    local v6 = a0:GetAttribute("DisplayName")
    if not v6 then
    end
    v4 = v4(v5(v6))
    v5 = v3 .. " " .. v4
    if not v19[v2] then
        if v2:find("fishman", 1, true) or v2:find("underwater", 1, true) or v2:find("sewer", 1, true) or v5:find("boss", 1, true) then goto L68 end
    else
        return true
    end
    if not v20[v3] then
    end
    return v6
end
v24 = function()
    local v0 = {}
    local v1 = {}
    local v2 = workspace:FindFirstChild("_WorldOrigin")
    if not v2 then v3 = v2; goto L12 end
    ::L12::
    local v3 = v2:FindFirstChild("EnemySpawns")
    if not v2:FindFirstChild("EnemySpawns") then
        return v0
    end
    for v7, v8 in ipairs(v3:GetChildren()) do
        local v9 = v21(v8)
        if v21(v8) then
            local v10 = v22(v9)
            local v11 = tostring
            local v12 = v8:GetAttribute("DisplayName")
            if not v8:GetAttribute("DisplayName") then
                if not v8.Name then
                end
            end
            v11 = v11(v12)
            if v11 ~= "" then
                if not v23(v8, v10) then
                    v12 = v1[v10]
                    if not v1[v10] then
                        v12 = {}
                    end
                    v1[v10] = v12
                    v12 = v1[v10]
                    local v13 = v1[v10][v11]
                    if not v1[v10][v11] then
                        v13 = {}
                    end
                    v12[v11] = v13
                    v1[v10][v11][#v1[v10][v11] + 1] = v9
                end
            end
        end
    end
    goto L21
    local v4 = {}
    for v8 in pairs(v1) do
        v4[#v4 + 1] = v8
    end
    goto L79
    table.sort(v4)
    for v8, v9 in ipairs(v4) do
        local v11 = {}
        v12, v13, v14 = pairs(v1[v9])
        for v18 in v12, v13, v14 do
            v11[#v11 + 1] = v18
        end
        goto L101
        table.sort(v11)
        local v15 = nil
        if not v2 then v16 = v2; goto L116 end
    ::L116::
        local v16 = v2:FindFirstChild("Locations")
        if v2:FindFirstChild("Locations") then
            v17, v18, v19 = ipairs(v16:GetChildren())
            local v20 = v0(v17, v18, v19)
            while true do
                local v21 = table.pack(v20())
                if not v21[1] then
                    break
                end
                local v22 = v21[3]
                if not v21[3]:IsA("BasePart") then continue end
                local v23 = string.lower(v22.Name)
                if v23 ~= v9 then continue end
                break
            end
        end
        v17, v18, v19 = ipairs(v11)
        for v23, v24 in v17, v18, v19 do
            local v25 = v10[v24][1]
            if 1 < #v11 then
                local v27 = { Island = v9, Name = v24, CFrame = v28(v25 + v29) }
                local v26 = #v0 + 1
                local v28 = CFrame.new
                local v29 = Vector3.new(0, 40, 0)
                v0[v26] = v27
            else
                local v26 = Vector3.new(1, 0, 0)
                if v15 then
                    local v31 = v15.Z
                    local v27 = Vector3.new(v25.X - v15.X, 0, v25.Z - v15.Z)
                    if 0.01 < v27.Magnitude then
                    end
                end
                local v28 = { Island = v9, Name = v24, CFrame = v29(v30 + v31) }
                local v27 = #v0 + 1
                local v29 = CFrame.new
                local v30 = v25 + v26 * 60
                local v31 = Vector3.new(0, 40, 0)
                v0[v27] = v28
                v28 = { Island = v9, Name = v24, CFrame = v29(v30 + v31) }
                v27 = #v0 + 1
                v29 = CFrame.new
                v30 = v25 - v26 * 60
                v31 = Vector3.new(0, 40, 0)
                v0[v27] = v28
            end
        end
        goto L159
    end
    goto L92
    return v0
end
v25 = function()
    local v0 = workspace:FindFirstChild("Enemies")
    if not v0 then
        return
    end
    if not game.Players.LocalPlayer.Character then v2 = game.Players.LocalPlayer.Character; goto L17 end
    local v2 = v1:FindFirstChild("HumanoidRootPart")
    local v3 = nil
    local v4 = nil
    for v8, v9 in ipairs(v0:GetChildren()) do
        if v9:IsA("Model") then
            local v10 = v9:GetAttribute("MagnetEnemy")
            if v10 ~= true then
                v10 = string.find
                local v11 = string.lower(v9.Name)
                if v10(v11, "magnetized") then goto L45 end
            else
                if v9:FindFirstChild("Humanoid") then
                    if 0 < v9.Humanoid.Health then
                        v10 = v9:FindFirstChild("HumanoidRootPart")
                        if v9:FindFirstChild("HumanoidRootPart") then
                            if v2 then
                                if not (v9.HumanoidRootPart.Position - v2.Position).Magnitude then goto L72 end
                            else
                            end
                            if v3 then
                                if v10 >= v4 then continue end
                            else
                            end
                        end
                    end
                end
            end
        end
    end
    goto L23
    return v3
end
v26 = function(a0)
    if a0 then
        local v1 = typeof(a0.CFrame)
        if v1 == "CFrame" then goto L10 end
    else
        return false
    end
    local v1 = game.Players.LocalPlayer
    if not game.Players.LocalPlayer.Character then v3 = game.Players.LocalPlayer.Character; goto L19 end
    ::L19::
    local v3 = v2:FindFirstChild("HumanoidRootPart")
    if not v2:FindFirstChild("HumanoidRootPart") then
        return false
    end
    local v4 = v18
    local v5 = "Patrolling - "
    local v6 = tostring(a0.Island)
    v4(v5 .. v6)
    v5 = function()
        _tp(a0.CFrame)
    end
    pcall(v5)
    v4 = tick()
    v5 = nil
    v6 = nil
    while true do
        if not _G.AutoMagnetToken then
            break
        end
        local v7 = v25()
        v6 = v7
        if v7 then
            break
        end
        if not v1.Character then v8 = v1.Character; goto L59 end
        local v8 = v7:FindFirstChild("HumanoidRootPart")
    ::L59::
        if not v8 then break end
        if (a0.CFrame.Position - v8.Position).Magnitude > 15 then
            local v9 = tick()
            if 10 >= v9 - v4 then
                task.wait(0.1)
                continue
            end
        end
        break
        break
    end
    if v5 ~= 1 then
        if v5 == 2 then
            return v6
        end
        return false
    end
    if not _G.AutoMagnetToken then
        return false
    end
    local v7 = v18
    local v8 = "Searching - "
    local v9 = tostring(a0.Island)
    v7(v8 .. v9)
    v7 = tick()
    while _G.AutoMagnetToken do
        v8 = tick()
        if v8 - v7 >= 1 then break end
        v8 = v25()
        if v8 then
            return v8
        end
        task.wait(0.05)
    end
    v8 = v25()
    if not v25() then
    end
    return v8
end
v27 = GRP_Main_Update_30_Magnet_Token
v29 = "AddToggle"
v29 = "Auto_Farm_Magnet_Token"
v30 = { [v31] = v32, [v31] = v32, [v31] = v32 }
v31 = "Text"
v32 = "Auto Farm Magnet Token"
v31 = "Default"
v32 = false
v31 = "Callback"
v32 = function(a0)
    _G.AutoMagnetToken = a0
    local v1 = v18
    if a0 then
        if not "Starting..." then goto L10 end
    else
    end
    v1(v2)
    if not a0 then
        _G.MagnetEventSpawnIndex = 1
    end
end
v27(v27, v29, v30)
v27 = task
v28 = "spawn"
v27 = v27[v28]
v28 = function()
    local v0 = {}
    local v1 = 1
    local v2 = true
    while task.wait() do
        local v3 = _G.AutoMagnetToken
        if _G.AutoMagnetToken then
            if not v2 then
                if #v0 ~= 0 then goto L44 end
            else
                v3 = v24()
                v0 = v3
                if #v3 == 0 then
                    task.wait(5)
                    continue
                end
                if _G.MagnetEventSpawnIndex then v1 = _G.MagnetEventSpawnIndex; goto L37 end
                if #v0 < 1 then
                end
                _G.MagnetEventSpawnRoute = v0
            end
            v3 = v0[v1]
            if not v0[v1] then
            end
            local v4 = v26(v3)
            if v4 then
                local v5 = v18
                local v6 = "Farming - "
                local v7 = tostring(v4.Name)
                v5(v6 .. v7)
                while true do
                    task.wait(0.1)
                    if not v4.Parent then break end
                    if not v4:FindFirstChild("HumanoidRootPart") then break end
                    v5 = _tp
                    v6 = v4.HumanoidRootPart.CFrame
                    v7 = CFrame.new(0, 30, 0)
                    v5(v6 * v7)
                    v9.Kill(v4, _G.AutoMagnetToken)
                    if not _G.AutoMagnetToken then break end
                    if v4.Humanoid.Health <= 0 then break end
                    if v4.Parent then continue end
                    break
                    continue
                    break
                end
                if #v0 < v1 + 1 then
                end
                _G.MagnetEventSpawnIndex = v1
                continue
            end
            if #v0 < v1 + 1 then
            end
            _G.MagnetEventSpawnIndex = v1
            task.wait(0.2)
            continue
        end
        v18("Idle")
        _G.MagnetEventSpawnIndex = v1
        task.wait(1)
    end
end
v27(v28)
v16 = "Settings"
v16 = v14[v16]
v18 = "AddLeftGroupbox"
v18 = "Settings / Configure"
v16 = v16(v16, v18)
GRP_Settings_Settings_Configure = v16
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Fast_Attack"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Seriality = a0
    end
}
v20 = "Text"
v21 = "Fast Attack"
v20 = "Default"
v21 = true
v20 = "Callback"
v16 = v16(v16, v18, v19)
Initialize = v16
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Bring_Mobs"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _B = a0
    end
}
v20 = "Text"
v21 = "Bring Mobs"
v20 = "Default"
v21 = true
v20 = "Callback"
v16 = v16(v16, v18, v19)
Bringmob = v16
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Auto_Hop_Server_with_time"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        local v1 = _G
        _G.AutoHopServer = a0
        if not a0 then
            _G.HopTimer = nil
        end
    end
}
v20 = "Text"
v21 = "Auto Hop Server with time"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = Spawn
v16(function()
    while Wait(1) do
        if not _G.AutoHopServer then continue end
        pcall(function()
            if not _G.HopTimer then
                _G.HopTimer = tick()
            end
            local v0 = _G.HopDelay
            local v1 = tick()
            local v2 = _G.HopTimer
            if v0 <= v1 - _G.HopTimer then
                v0 = _G
                v1 = tick()
                v0.HopTimer = v1
                if syn then
                    if syn.queue_on_teleport then
                        syn.queue_on_teleport("loadstring(game:HttpGet('https://raw.githubusercontent.com/bloxfruitsnokey/Redz/refs/heads/main/Chest'))()")
                    end
                end
                v0 = game:GetService("TeleportService")
                v0:Teleport(game.PlaceId, game.Players.LocalPlayer)
            end
        end)
    end
end)
v16 = GRP_Settings_Settings_Configure
v18 = "AddSlider"
v18 = {
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = function(a0)
        _G.HopDelay = a0 * 60
    end
}
v19 = "Text"
v20 = "Hop Delay (Minutes)"
v19 = "Min"
v20 = 5
v19 = "Max"
v20 = 120
v19 = "Default"
v20 = 30
v19 = "Rounding"
v20 = 0
v19 = "Callback"
v16(v16, v18)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Auto_Set_Spawn_Point"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        local v1 = getgenv()
        v1.Set = a0
        if a0 then
            pcall(function()
                local v0 = game:GetService("ReplicatedStorage")
                v0.Remotes.CommF_:InvokeServer("SetSpawnPoint")
            end)
        end
    end
}
v20 = "Text"
v21 = "Auto Set Spawn Point"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Auto_Turn_on_Buso"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        Boud = a0
    end
}
v20 = "Text"
v21 = "Auto Turn on Buso"
v20 = "Default"
v21 = true
v20 = "Callback"
v16 = v16(v16, v18, v19)
BusuAura = v16
v16 = spawn
v16(function()
    while true do
        if not wait(Sec) then break end
        pcall(function()
            if Boud then
                local v0 = { "HasBuso", "Buso" }
                if not plr.Character:FindFirstChild(v0[1]) then
                    replicated.Remotes.CommF_:InvokeServer(v0[2])
                end
            end
        end)
    end
end)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Auto_Haki_Observation"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        getgenv().Observation = a0
    end
}
v20 = "Text"
v21 = "Auto Haki Observation"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = spawn
v16(function()
    while true do
        if not wait() then break end
        local v0 = getgenv()
        if not v0.Observation then continue end
        pcall(function()
            local v0 = game:GetService("ReplicatedStorage")
            v0.Remotes.CommE:FireServer("Ken", true)
        end)
    end
end)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "AutoTurnonRaceV3"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.RaceClickAutov3 = a0
    end
}
v20 = "Text"
v21 = "Auto Turn on Race V3"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
RaceV3Aura = v16
v16 = spawn
v16(function()
    while true do
        if not wait(0.2) then break end
        pcall(function()
            if _G.RaceClickAutov3 then
                replicated.Remotes.CommE:FireServer("ActivateAbility")
                wait(30)
                if _G.RaceClickAutov3 then goto L5 end
            end
        end)
    end
end)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Auto_Turn_on_Race_V4"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.RaceClickAutov4 = a0
    end
}
v20 = "Text"
v21 = "Auto Turn on Race V4"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
RaceV4Aura = v16
v16 = spawn
v16(function()
    while true do
        if not wait(0.2) then break end
        pcall(function()
            if _G.RaceClickAutov4 then
                if plr.Character:FindFirstChild("RaceEnergy") then
                    local v0 = plr.Character:FindFirstChild("RaceEnergy")
                    if v0.Value == 1 then
                        Useskills("nil", "Y")
                    end
                end
            end
        end)
    end
end)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Auto_Turn_on_Spin__xyz"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        RandomCFrame = a0
    end
}
v20 = "Text"
v21 = "Auto Turn on Spin  xyz"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
RandomAround = v16
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Safe_Mode"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Safemode = a0
    end
}
v20 = "Text"
v21 = "Safe Mode"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
SafeModes = v16
v16 = spawn
v16(function()
    while task.wait(Sec) do
        pcall(function()
            if _G.Safemode then
                if plr.Character.Humanoid.Health / plr.Character.Humanoid.MaxHealth * 100 < Num_self then
                    shouldTween = true
                    local v0 = _tp
                    local v1 = Root.CFrame
                    local v2 = CFrame.new(0, 500, 0)
                    v0(v1 * v2)
                else
                    shouldTween = false
                end
            end
        end)
    end
end)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Remove_Hit_VFX"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.DestroyHit = a0
    end
}
v20 = "Text"
v21 = "Remove Hit VFX"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
DisableHitVFX = v16
v16 = { v17, v18, v19, v20 }
v17 = "SlashHit"
v18 = "CurvedRing"
v19 = "SwordSlash"
v20 = "SlashTail"
v17 = task
v18 = "spawn"
v17 = v17[v18]
v18 = function()
    while task.wait(Sec) do
        if not _G.DestroyHit then continue end
        local v1 = function()
            for v3, v4 in pairs(workspace._WorldOrigin:GetChildren()) do
                if table.find(v16, v4.Name) then
                    v4:Destroy()
                end
            end
            goto L8
        end
        pcall(v1)
    end
end
v17(v18)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Remove_Death_&_Respawned_VFX"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        RDeath = a0
    end
}
v20 = "Text"
v21 = "Remove Death & Respawned VFX"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
RmvVFX = v16
v16 = spawn
v16(function()
    while true do
        if not wait(Sec) then break end
        pcall(function()
            if RDeath then
                if replicated.Effect.Container:FindFirstChild("Death") then
                    replicated.Effect.Container.Death:Destroy()
                end
                if replicated.Effect.Container:FindFirstChild("Respawn") then
                    replicated.Effect.Container.Respawn:Destroy()
                end
            end
        end)
    end
end)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Disable_Notify"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        RemoveDamage = a0
    end
}
v20 = "Text"
v21 = "Disable Notify"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
DisblesNotify = v16
v16 = spawn
v16(function()
    if wait(Sec) then
        pcall(function()
            if RemoveDamage then
                replicated.Assets.GUI.DamageCounter.Enabled = false
                plr.PlayerGui.Notifications.Enabled = false
            else
                replicated.Assets.GUI.DamageCounter.Enabled = true
                plr.PlayerGui.Notifications.Enabled = true
            end
        end)
        if wait(Sec) then goto L6 end
    end
end)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Anti_AFK"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        if a0 then
            local v1 = game
            v1 = v1:GetService("VirtualUser")
            wait()
            if not game:IsLoaded() then goto L7 end
            local v2 = game:GetService("Players")
            local v4 = function()
                local v0 = v1.Button2Down
                local v1 = v1
                local v2 = Vector2.new(0, 0)
                v1:Button2Down(v2, workspace.CurrentCamera.CFrame)
                wait(1)
                v0 = v1.Button2Up
                v1 = v1
                v2 = Vector2.new(0, 0)
                v1:Button2Up(v2, workspace.CurrentCamera.CFrame)
            end
            v2.LocalPlayer.Idled:Connect(v4)
        end
    end
}
v20 = "Text"
v21 = "Anti AFK"
v20 = "Default"
v21 = true
v20 = "Callback"
v16(v16, v18, v19)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "Auto_Anti_-_Admin_Join_Server"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        getgenv().HopServerAdmin = a0
    end
}
v20 = "Text"
v21 = "Auto Anti - Admin Join Server"
v20 = "Default"
v21 = true
v20 = "Callback"
v16(v16, v18, v19)
v16 = spawn
v16(function()
    while wait() do
        pcall(function()
            local v0 = getgenv()
            if v0.HopServerAdmin then
                for v3, v4 in pairs(game.Players:GetPlayers()) do
                    local v6 = {
                        "red_game43",
                        "rip_indra",
                        "Axiore",
                        "Polkster",
                        "wenlocktoad",
                        "Daigrock",
                        "toilamvidamme",
                        "oofficialnoobie",
                        "Uzoth",
                        "Azarth",
                        "arlthmetic",
                        "Death_King",
                        "Lunoven",
                        "TheGreateAced",
                        "rip_fud",
                        "drip_mama",
                        "layandikit12",
                        "Hingoi"
                    }
                    if table.find(v6, v4.Name) then
                        Hop()
                    end
                end
                goto L14
            end
        end)
    end
end)
v16 = GRP_Settings_Settings_Configure
v18 = "AddToggle"
v18 = "No_Clip"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        getgenv().NoClip = a0
    end
}
v20 = "Text"
v21 = "No Clip"
v20 = "Default"
v21 = false
v20 = "Callback"
v16(v16, v18, v19)
v16 = spawn
v16(function()
    pcall(function()
        local v0 = game:GetService("RunService")
        v0.Stepped:Connect(function()
            local v0 = getgenv()
            if v0.NoClip then
                for v3, v4 in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                    if not v4:IsA("BasePart") then
                        if v4:IsA("Part") then goto L26 end
                    else
            ::L26::
                        v4.CanCollide = false
                    end
                end
                goto L15
            end
        end)
    end)
end)
v16 = "Esp"
v16 = v14[v16]
v18 = "AddLeftGroupbox"
v18 = "Stats Upgrade"
v16 = v16(v16, v18)
GRP_Esp_Stats_Upgrade = v16
v16 = GRP_Esp_Stats_Upgrade
v18 = "AddSlider"
v18 = {
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = v20,
    [v19] = function(a0)
        pSats = a0
    end
}
v19 = "Text"
v20 = "Stats Value"
v19 = "Min"
v20 = 0
v19 = "Max"
v20 = 1000
v19 = "Default"
v20 = 10
v19 = "Rounding"
v20 = 0
v19 = "Callback"
v16 = v16(v16, v18)
StatusSelect = v16
v16 = GRP_Esp_Stats_Upgrade
v18 = "AddToggle"
v18 = "Auto_Melee"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Auto_Melee = a0
    end
}
v20 = "Text"
v21 = "Auto Melee"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
StatsUpg = v16
v16 = spawn
v16(function()
    while wait(Sec) do
        pcall(function()
            if _G.Auto_Melee then
                statsSetings("Melee", pSats)
            end
        end)
    end
end)
v16 = GRP_Esp_Stats_Upgrade
v18 = "AddToggle"
v18 = "Auto_Swords"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Auto_Sword = a0
    end
}
v20 = "Text"
v21 = "Auto Swords"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
StatsUpg = v16
v16 = spawn
v16(function()
    while true do
        if not wait(Sec) then break end
        pcall(function()
            if _G.Auto_Sword then
                statsSetings("Sword", pSats)
            end
        end)
    end
end)
v16 = GRP_Esp_Stats_Upgrade
v18 = "AddToggle"
v18 = "Auto_Gun"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Auto_Gun = a0
    end
}
v20 = "Text"
v21 = "Auto Gun"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
StatsUpg = v16
v16 = spawn
v16(function()
    while wait(Sec) do
        pcall(function()
            if _G.Auto_Gun then
                statsSetings("Gun", pSats)
            end
        end)
    end
end)
v16 = GRP_Esp_Stats_Upgrade
v18 = "AddToggle"
v18 = "Auto_Blox_Fruit"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Auto_DevilFruit = a0
    end
}
v20 = "Text"
v21 = "Auto Blox Fruit"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
StatsUpg = v16
v16 = spawn
v16(function()
    while true do
        if not wait(Sec) then break end
        pcall(function()
            if _G.Auto_DevilFruit then
                statsSetings("Devil", pSats)
            end
        end)
    end
end)
v16 = GRP_Esp_Stats_Upgrade
v18 = "AddToggle"
v18 = "Auto_Defense"
v19 = {
    [v20] = v21,
    [v20] = v21,
    [v20] = function(a0)
        _G.Auto_Defense = a0
    end
}
v20 = "Text"
v21 = "Auto Defense"
v20 = "Default"
v21 = false
v20 = "Callback"
v16 = v16(v16, v18, v19)
StatsUpg = v16
v16 = spawn
v16(function()
    while wait(Sec) do
        pcall(function()
            if _G.Auto_Defense then
                statsSetings("Defense", pSats)
            end
        end)
    end
end)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Auto Quest Sea 2"
v17 = v17(v17, v19)
GRP_Quests_Auto_Quest_Sea_2 = v17
v17 = GRP_Quests_Auto_Quest_Sea_2
v19 = "AddToggle"
v19 = "Auto_Quest_Sea_2"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.TravelDres = a0
    end
}
v21 = "Text"
v22 = "Auto Quest Sea 2"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
TravelDress = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        local v1 = function()
            if _G.TravelDres then
                if 700 <= plr.Data.Level.Value then
                    if workspace.Map.Ice.Door.CanCollide == true then
                        if workspace.Map.Ice.Door.Transparency ~= 0 then goto L67 end
                        replicated.Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
                        EquipWeapon("Key")
                        while true do
                            wait()
                            _tp(CFrame.new(1347.7124, 37.3751602, -1325.6488))
                            if not _G.TravelDres then goto L161 end
                            local v0 = Root.Position
                            local v1 = CFrame.new(1347.7124, 37.3751602, -1325.6488)
                            if not (v0 == v1.Position) then continue end
                            goto L161
                            continue
                            goto L161
                        end
                    else
                        if workspace.Map.Ice.Door.CanCollide ~= false then
                            replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                            return
                        end
                        if workspace.Map.Ice.Door.Transparency == 1 then
                            if Enemies:FindFirstChild("Ice Admiral") then
                                for v3, v4 in pairs(Enemies:GetChildren()) do
                                    if v4.Name == "Ice Admiral" then
                                        if v9.Alive(v4) then
                                            while true do
                                                task.wait()
                                                v9.Kill(v4, _G.TravelDres)
                                                if _G.TravelDres == false then
                                                    break
                                                    continue
                                                end
                                                if not (v4.Humanoid.Health <= 0) then continue end
                                                break
                                            end
                                            replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                                        end
                                    end
                                end
                                goto L103
                                goto L161
                            end
                            _tp(CFrame.new(1347.7124, 37.3751602, -1325.6488))
                        else
                            replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Auto_Quest_Sea_2
v19 = "AddToggle"
v19 = "Auto_Quest_Sea_3"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoZou = a0
    end
}
v21 = "Text"
v22 = "Auto Quest Sea 3"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Zou = v17
v17 = spawn
v18 = function()
    while wait(Sec) do
        local v1 = function()
            local v0 = _G
            v0 = v0.AutoZou
            if v0 then
                v0 = plr
                v0 = v0.Data
                v0 = v0.Level
                v0 = v0.Value
                if 1500 <= v0 then
                    v0 = replicated
                    v0 = v0.Remotes
                    v0 = v0.CommF_
                    v0 = v0:InvokeServer("BartiloQuestProgress", "Bartilo")
                    if v0 == 3 then
                        v0 = replicated
                        v0 = v0.Remotes
                        v0 = v0.CommF_
                        v0 = v0:InvokeServer("GetUnlockables")
                        v0 = v0.FlamingoAccess
                        if v0 ~= nil then
                            v0 = replicated
                            v0 = v0.Remotes
                            v0 = v0.CommF_
                            v0:InvokeServer("F_", "TravelZou")
                            v0 = replicated
                            v0 = v0.Remotes
                            v0 = v0.CommF_
                            v0 = v0:InvokeServer("ZQuestProgress", "Check")
                            if v0 == 0 then
                                v0 = GetConnectionEnemies
                                v0 = v0("rip_indra")
                                if v0 then
                                    while true do
                                        wait()
                                        v9.Kill(v0, _G.AutoZou)
                                        if not _G.AutoZou then break end
                                        if not v0.Parent then break end
                                        if v0.Humanoid.Health > 0 then continue end
                                        break
                                        continue
                                        break
                                    end
                                    Check = 2
                                    wait()
                                    replicated.Remotes.CommF_:InvokeServer("F_", "TravelZou")
                                    if Check ~= 1 then goto L77 end
                                    goto L626
                                end
                                replicated.Remotes.CommF_:InvokeServer("F_", "ZQuestProgress", "Check")
                                wait(0.1)
                                replicated.Remotes.CommF_:InvokeServer("F_", "ZQuestProgress", "Begin")
                                goto L626
                            end
                            v0 = replicated
                            v0 = v0.Remotes
                            v0 = v0.CommF_
                            v0 = v0:InvokeServer("ZQuestProgress", "Check")
                            if v0 == 1 then
                                v0 = replicated
                                v0 = v0.Remotes
                                v0 = v0.CommF_
                                v0:InvokeServer("F_", "TravelZou")
                                goto L626
                            end
                            v0 = GetConnectionEnemies
                            v0 = v0("Don Swan")
                            if v0 then
                                while true do
                                    wait()
                                    v9.Kill(v0, _G.AutoZou)
                                    if not _G.AutoZou or not v0.Parent then goto L626 end
                                    if v0.Humanoid.Health > 0 then continue end
                                    goto L626
                                    continue
                                    goto L626
                                end
                                goto L626
                            end
                            while true do
                                wait()
                                _tp(CFrame.new(2288.802, 15.1870775, 863.034607))
                                if not _G.AutoZou then break end
                                local v1 = Root.Position
                                local v2 = CFrame.new(2288.802, 15.1870775, 863.034607)
                                if v1 ~= v2.Position then continue end
                                break
                                continue
                                break
                            end
                            local v1 = Root.CFrame
                            local v2 = CFrame.new(2288.802, 15.1870775, 863.034607)
                            if v1 ~= v2 then goto L626 end
                            notween(CFrame.new(2288.802, 15.1870775, 863.034607))
                            goto L626
                        end
                        v0 = replicated
                        v0 = v0.Remotes
                        v0 = v0.CommF_
                        v0 = v0:InvokeServer("GetUnlockables")
                        v0 = v0.FlamingoAccess
                        if v0 ~= nil then goto L626 end
                        v0 = {}
                        TabelDevilFruitStore = v0
                        v0 = {}
                        TabelDevilFruitOpen = v0
                        v0 = pairs
                        for v3, v4 in v0(replicated.Remotes.CommF_:InvokeServer("getInventoryFruits")) do
                            for v8, v9 in pairs(v4) do
            ::L232::
                                if v8 == "Name" then
                                    table.insert(TabelDevilFruitStore, v9)
                                end
                            end
                            goto L232
                        end
                        goto L228
                        v0 = next
                        local v1 = game.ReplicatedStorage:WaitForChild("Remotes")
                        v1, v2 = v1.CommF_:InvokeServer("GetFruits")
                        for v6, v7 in v0, v1, v2 do
                            if 1000000 <= v7.Price then
                                table.insert(TabelDevilFruitOpen, v7.Name)
                            end
                        end
                        goto L258
                        for v6, v7 in pairs(TabelDevilFruitOpen) do
                            for v11, v12 in pairs(TabelDevilFruitStore) do
            ::L276::
                                if v7 == v12 then
                                    local v13 = replicated.Remotes.CommF_:InvokeServer("GetUnlockables")
                                    if v13.FlamingoAccess == nil then
                                        if plr.Backpack:FindFirstChild(v12) then
                                            replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "1")
                                            replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "2")
                                            replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "3")
                                        else
                                            replicated.Remotes.CommF_:InvokeServer("F_", "LoadFruit", v12)
                                        end
                                    end
                                end
                            end
                            goto L276
                        end
                        goto L272
                        replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "1")
                        replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "2")
                        replicated.Remotes.CommF_:InvokeServer("F_", "TalkTrevor", "3")
                    else
                        v0 = replicated
                        v0 = v0.Remotes
                        v0 = v0.CommF_
                        v0 = v0:InvokeServer("BartiloQuestProgress", "Bartilo")
                        if v0 == 0 then
                            v0 = string
                            v0 = v0.find
                            v0 = v0(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Swan Pirates")
                            if v0 then
                                v0 = string
                                v0 = v0.find
                                v0 = v0(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "50")
                                if v0 then
                                    v0 = plr
                                    v0 = v0.PlayerGui
                                    v0 = v0.Main
                                    v0 = v0.Quest
                                    v0 = v0.Visible
                                    if v0 == true then
                                        v0 = GetConnectionEnemies
                                        v0 = v0("Swan Pirate")
                                        if v0 then
                                            local v2 = function()
                                                while true do
                                                    wait()
                                                    v9.Kill(v0, _G.AutoZou)
                                                    if not v0.Parent then break end
                                                    if not (v0.Humanoid.Health > 0) then break end
                                                    if not (_G.AutoZou ~= false) then break end
                                                    if not (plr.PlayerGui.Main.Quest.Visible == false) then continue end
                                                    break
                                                    continue
                                                    break
                                                end
                                            end
                                            pcall(v2)
                                        else
                                            _tp(CFrame.new(1057.92761, 137.614319, 1242.08069))
                                        end
                                        goto L626
                                    end
                                end
                            end
                            v0 = _tp
                            v0(CFrame.new(-456.28952, 73.0200958, 299.895966))
                        else
                            v0 = replicated
                            v0 = v0.Remotes
                            v0 = v0.CommF_
                            v0 = v0:InvokeServer("BartiloQuestProgress", "Bartilo")
                            if v0 == 1 then
                                v0 = GetConnectionEnemies
                                v0 = v0("Jeremy")
                                if v0 then
                                    while true do
                                        wait()
                                        v9.Kill(v0, _G.AutoZou)
                                        if not v0.Parent or v0.Humanoid.Health <= 0 then goto L626 end
                                        if not (_G.AutoZou == false) then continue end
                                        goto L626
                                        continue
                                        goto L626
                                    end
                                    goto L626
                                end
                                _tp(CFrame.new(2099.88159, 448.931, 648.997375))
                            else
                                v0 = replicated
                                v0 = v0.Remotes
                                v0 = v0.CommF_
                                v0 = v0:InvokeServer("BartiloQuestProgress", "Bartilo")
                                if v0 == 2 then
                                    while true do
                                        v0 = wait
                                        v0()
                                        v0 = _tp
                                        v0(CFrame.new(-1836, 11, 1714))
                                        v0 = _G
                                        v0 = v0.AutoZou
                                        if not v0 then break end
                                        v0 = Root
                                        v0 = v0.Position
                                        local v1 = CFrame.new(-1836, 11, 1714)
                                        if v0 ~= v1.Position then continue end
                                        break
                                        continue
                                        break
                                    end
                                    v0 = Root
                                    v0 = v0.CFrame
                                    local v1 = CFrame.new(-1836, 11, 1714)
                                    if v0 == v1 then
                                        v0 = notween
                                        v0(CFrame.new(-1836, 11, 1714))
                                    end
                                    v0 = notween
                                    v0(CFrame.new(-1850.49329, 13.1789551, 1750.89685))
                                    v0 = wait
                                    v0(0.1)
                                    v0 = notween
                                    v0(CFrame.new(-1858.87305, 19.3777466, 1712.01807))
                                    v0 = wait
                                    v0(0.1)
                                    v0 = notween
                                    v0(CFrame.new(-1803.94324, 16.5789185, 1750.89685))
                                    v0 = wait
                                    v0(0.1)
                                    v0 = notween
                                    v0(CFrame.new(-1858.55835, 16.8604317, 1724.79541))
                                    v0 = wait
                                    v0(0.1)
                                    v0 = notween
                                    v0(CFrame.new(-1869.54224, 15.987854, 1681.00659))
                                    v0 = wait
                                    v0(0.1)
                                    v0 = notween
                                    v0(CFrame.new(-1800.0979, 16.4978027, 1684.52368))
                                    v0 = wait
                                    v0(0.1)
                                    v0 = notween
                                    v0(CFrame.new(-1819.26343, 14.795166, 1717.90625))
                                    v0 = wait
                                    v0(0.1)
                                    v0 = notween
                                    v0(CFrame.new(-1813.51843, 14.8604736, 1724.79541))
                                end
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Tushita + Yama"
v17 = v17(v17, v19)
GRP_Quests_Tushita_Yama = v17
v17 = GRP_Quests_Tushita_Yama
v19 = "AddToggle"
v19 = "Auto_Tushita_Sword"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_Tushita = a0
    end
}
v21 = "Text"
v22 = "Auto Tushita Sword"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(Sec) do
        local v1 = function()
            if _G.Auto_Tushita then
                if workspace.Map.Turtle:FindFirstChild("TushitaGate") then
                    if GetBP("Holy Torch") then
                        EquipWeapon("Holy Torch")
                        task.wait(1)
                        while true do
                            task.wait()
                            _tp(CFrame.new(-10752, 417, -9366))
                            if not _G.Auto_Tushita then break end
                            local v0 = CFrame.new(-10752, 417, -9366)
                            if not ((v0.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10) then continue end
                            break
                            continue
                            break
                        end
                        wait(0.7)
                        while true do
                            task.wait()
                            _tp(CFrame.new(-11672, 334, -9474))
                            if not _G.Auto_Tushita then break end
                            local v0 = CFrame.new(-11672, 334, -9474)
                            if not ((v0.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 10) then continue end
                            break
                            continue
                            break
                        end
                        wait(0.7)
                        while true do
                            task.wait()
                            _tp(CFrame.new(-12132, 521, -10655))
                            if not _G.Auto_Tushita then break end
                            local v0 = CFrame.new(-12132, 521, -10655)
                            if (v0.Position - plr.Character.HumanoidRootPart.Position).Magnitude > 10 then continue end
                            break
                            continue
                            break
                        end
                        wait(0.7)
                        while true do
                            task.wait()
                            _tp(CFrame.new(-13336, 486, -6985))
                            if not _G.Auto_Tushita then break end
                            local v0 = CFrame.new(-13336, 486, -6985)
                            if (v0.Position - plr.Character.HumanoidRootPart.Position).Magnitude > 10 then continue end
                            break
                            continue
                            break
                        end
                        wait(0.7)
                        while true do
                            task.wait()
                            _tp(CFrame.new(-13489, 332, -7925))
                            if not _G.Auto_Tushita then goto L280 end
                            local v0 = CFrame.new(-13489, 332, -7925)
                            if (v0.Position - plr.Character.HumanoidRootPart.Position).Magnitude > 10 then continue end
                            goto L280
                            continue
                            goto L280
                        end
                        goto L280
                    end
                    _tp(CFrame.new(5148.03613, 162.352493, 910.548218))
                    wait(0.7)
                else
                    local v0 = GetConnectionEnemies("Longma")
                    if v0 then
                        while true do
                            task.wait()
                            v9.Kill(v0, _G.Auto_Tushita)
                            if v0.Humanoid.Health <= 0 then
                                goto L280
                                continue
                            end
                            if not _G.Auto_Tushita then goto L280 end
                            if v0.Parent then continue end
                            goto L280
                        end
                    else
                        if replicated:FindFirstChild("Longma") then
                            local v1 = _tp
                            local v2 = replicated:FindFirstChild("Longma")
                            v2 = v2.HumanoidRootPart.CFrame
                            local v3 = CFrame.new(0, 40, 0)
                            v1(v2 * v3)
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Tushita_Yama
v19 = "AddToggle"
v19 = "Auto_Yama_Sword"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_Yama = a0
    end
}
v21 = "Text"
v22 = "Auto Yama Sword"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        local v1 = function()
            if _G.Auto_Yama then
                local v0 = replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
                if v0 < 30 then
                    _G.FarmEliteHunt = true
                else
                    v0 = replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
                    if 30 < v0 then
                        _G.FarmEliteHunt = false
                        if 20 <= (workspace.Map.Waterfall.SealedKatana.Handle.Position - plr.Character.HumanoidRootPart.Position).Magnitude then
                            _tp(workspace.Map.Waterfall.SealedKatana.Handle.CFrame)
                            v0 = GetConnectionEnemies("Ghost")
                            if v0 then
                                while true do
                                    wait()
                                    v9.Kill(v0, _G.Auto_Yama)
                                    if v0.Humanoid.Health <= 0 then
                                        break
                                        continue
                                    end
                                    if not v0.Parent then break end
                                    if _G.Auto_Yama then continue end
                                    break
                                end
                                fireclickdetector(workspace.Map.Waterfall.SealedKatana.Handle.ClickDetector)
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Skull Guitars / Misc"
v17 = v17(v17, v19)
GRP_Quests_Skull_Guitars_Misc = v17
v17 = GRP_Quests_Skull_Guitars_Misc
v19 = "AddLabel"
v19 = ""
v17 = v17(v17, v19)
v18 = spawn
v19 = function()
    while wait(0.2) do
        local v1 = function()
            if Quest1 == true then
                v17:SetText("Quest Number : Quest1")
            else
                if Quest2 == true then
                    v17:SetText("Quest Number : Quest2")
                else
                    if Quest3 == true then
                        v17:SetText("Quest Number : Quest3")
                    else
                        if Quest4 == true then
                            v17:SetText("Quest Number : Quest4")
                        else
                            if GetWP("Skull Guitar") then
                                v17:SetText("Quest Number : Collect!!")
                            else
                                v17:SetText("Quest Number : No Quest!!")
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v18(v19)
v17 = GRP_Quests_Skull_Guitars_Misc
v19 = "AddToggle"
v19 = "Auto_Skull_Guitar"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_Soul_Guitar = a0
    end
}
v21 = "Text"
v22 = "Auto Skull Guitar"
v21 = "Default"
v22 = false
v21 = "Callback"
v17(v17, v19, v20)
v17 = task
v18 = "spawn"
v17 = v17[v18]
v17(function()
    while true do
        if not wait() then break end
        if not _G.Auto_Soul_Guitar then continue end
        pcall(function()
            local v0 = GetConnectionEnemies("Living Zombie")
            if GetConnectionEnemies("Living Zombie") then
                v0.HumanoidRootPart.CFrame = CFrame.new(-10138.3974609375, 138.6524658203125, 5902.89208984375)
                v0.Head.CanCollide = false
                v0.Humanoid.Sit = false
                v0.HumanoidRootPart.CanCollide = false
                v0.Humanoid.JumpPower = 0
                v0.Humanoid.WalkSpeed = 0
                if v0.Humanoid:FindFirstChild("Animator") then
                    local v1 = v0.Humanoid:FindFirstChild("Animator")
                    v1:Destroy()
                end
            end
        end)
    end
end)
v17 = function(a0)
    if a0 == 1 then
    else
        if a0 == 3 then
        else
            if a0 == 4 then
            else
                if a0 == 7 then
                else
                    if a0 == 10 then
                    end
                end
            end
        end
    end
    if v1 then
        return v1.Z
    end
end
getT = function(a0)
    if a0 == 1 then
    else
        if a0 == 3 then
        else
            if a0 == 4 then
            else
                if a0 == 7 then
                else
                    if a0 == 10 then
                    end
                end
            end
        end
    end
    if v1 then
        return v1.Z
    end
end
v17 = function(a0)
    for v5, v6 in pairs(workspace.Map["Haunted Castle"].Trophies.Quest:GetChildren()) do
    ::L11::
        if a0 == 1 then
            if v6.Name ~= "Trophy1" or not v6:FindFirstChild("Handle") then goto L26 end
        else
    ::L26::
            if a0 == 2 then
                if v6.Name ~= "Trophy2" or not v6:FindFirstChild("Handle") then goto L41 end
            else
    ::L41::
                if a0 == 3 then
                    if v6.Name ~= "Trophy3" or not v6:FindFirstChild("Handle") then goto L54 end
                else
    ::L54::
                    if a0 == 4 then
                        if v6.Name ~= "Trophy4" or not v6:FindFirstChild("Handle") then goto L68 end
                    else
    ::L68::
                        if a0 == 5 then
                            if v6.Name == "Trophy5" then
                                if v6:FindFirstChild("Handle") then
                                end
                            end
                        end
                    end
                end
            end
        end
        if v1 then
            return v1.Z
        end
    end
    goto L11
end
getRT = function(a0)
    for v5, v6 in pairs(workspace.Map["Haunted Castle"].Trophies.Quest:GetChildren()) do
    ::L11::
        if a0 == 1 then
            if v6.Name ~= "Trophy1" or not v6:FindFirstChild("Handle") then goto L26 end
        else
    ::L26::
            if a0 == 2 then
                if v6.Name ~= "Trophy2" or not v6:FindFirstChild("Handle") then goto L41 end
            else
    ::L41::
                if a0 == 3 then
                    if v6.Name ~= "Trophy3" or not v6:FindFirstChild("Handle") then goto L54 end
                else
    ::L54::
                    if a0 == 4 then
                        if v6.Name ~= "Trophy4" or not v6:FindFirstChild("Handle") then goto L68 end
                    else
    ::L68::
                        if a0 == 5 then
                            if v6.Name == "Trophy5" then
                                if v6:FindFirstChild("Handle") then
                                end
                            end
                        end
                    end
                end
            end
        end
        if v1 then
            return v1.Z
        end
    end
    goto L11
end
v17 = function(a0, a1)
    local v4 = "Placard" .. a0
    local v5 = a0
    local v2 = tostring(workspace.Map["Haunted Castle"]["Placard" .. a0][a1].Indicator.BrickColor)
    if v2 ~= "Pearl" then
        fireclickdetector(workspace.Map["Haunted Castle"]["Placard" .. a0][a1].ClickDetector)
    end
end
GetFirePlacard = function(a0, a1)
    local v4 = "Placard" .. a0
    local v5 = a0
    local v2 = tostring(workspace.Map["Haunted Castle"]["Placard" .. a0][a1].Indicator.BrickColor)
    if v2 ~= "Pearl" then
        fireclickdetector(workspace.Map["Haunted Castle"]["Placard" .. a0][a1].ClickDetector)
    end
end
v17 = spawn
v18 = function()
    while true do
        task.wait()
        if _G.Auto_Soul_Guitar then break end
    end
    while wait(Sec) do
        local v1 = function()
            if _G.Auto_Soul_Guitar then
                if World3 then
                    replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
                    replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2, true)
                    local v0 = replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check")
                    if v0 == nil then
                        _tp(CFrame.new(-8655.0166015625, 141.3166961669922, 6160.0224609375))
                        replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
                        replicated.Remotes.CommF_:InvokeServer("gravestoneEvent", 2, true)
                    else
                        v0 = replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check")
                        if v0.Swamp == false then
                            Quest1 = true
                            Quest2 = false
                            Quest3 = false
                            Quest4 = false
                            v0 = GetConnectionEnemies("Living Zombie")
                            if GetConnectionEnemies("Living Zombie") then
                                while true do
                                    task.wait()
                                    v9.Kill(v0, _G.Auto_Soul_Guitar)
                                    if not _G.Auto_Soul_Guitar or v0.Humanoid.Health <= 0 or not v0.Parent then goto L656 end
                                    local v1 = workspace.Map["Haunted Castle"].SwampWater.Color
                                    local v2 = Color3.fromRGB(117, 0, 0)
                                    if v1 == v2 then continue end
                                    goto L656
                                    continue
                                    goto L656
                                end
                                goto L656
                            end
                            _tp(CFrame.new(-10170.7275390625, 138.6524658203125, 5934.26513671875))
                        else
                            v0 = replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check")
                            if v0.Gravestones == false then
                                Quest1 = false
                                Quest2 = true
                                Quest3 = false
                                Quest4 = false
                                GetFirePlacard("7", "Left")
                                GetFirePlacard("6", "Left")
                                GetFirePlacard("5", "Left")
                                GetFirePlacard("4", "Right")
                                GetFirePlacard("3", "Left")
                                GetFirePlacard("2", "Right")
                                GetFirePlacard("1", "Right")
                            else
                                v0 = replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check")
                                if v0.Ghost == false then
                                    replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Ghost")
                                    replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Ghost", true)
                                else
                                    v0 = replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check")
                                    if v0.Trophies == false then
                                        Quest1 = false
                                        Quest2 = false
                                        Quest3 = true
                                        Quest4 = false
                                        _tp(CFrame.new(-9532.8232421875, 6.471667766571045, 6078.068359375))
                                        while true do
                                            wait()
                                            local v2 = getRT(1)
                                            local v1 = v2
                                            v2 = getT(1)
                                            v0 = v2
                                            if v1 then
                                                if v0 then
                                                    fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment1:FindFirstChild("ClickDetector"))
                                                end
                                            end
                                            if v1 == v0 then break end
                                        end
                                        wait()
                                        local v4 = getRT(2)
                                        local v3 = v4
                                        v4 = getT(3)
                                        local v2 = v4
                                        if v3 then
                                            if v2 then
                                                fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment3:FindFirstChild("ClickDetector"))
                                            end
                                        end
                                        if v3 ~= v2 then goto L263 end
                                        while true do
                                            wait()
                                            local v6 = getRT(3)
                                            local v5 = v6
                                            v6 = getT(4)
                                            v4 = v6
                                            if v5 then
                                                if v4 then
                                                    fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment4:FindFirstChild("ClickDetector"))
                                                end
                                            end
                                            if v5 == v4 then break end
                                        end
                                        while true do
                                            wait()
                                            local v8 = getRT(4)
                                            local v7 = v8
                                            v8 = getT(7)
                                            local v6 = v8
                                            if v7 then
                                                if v6 then
                                                    fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment7:FindFirstChild("ClickDetector"))
                                                end
                                            end
                                            if v7 == v6 then break end
                                        end
                                        wait()
                                        local v10 = getRT(5)
                                        local v9 = v10
                                        v10 = getT(10)
                                        local v8 = v10
                                        if v9 then
                                            if v8 then
                                                fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment10:FindFirstChild("ClickDetector"))
                                            end
                                        end
                                        if v9 ~= v8 then goto L351 end
                                        while true do
                                            wait()
                                            fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment2:FindFirstChild("ClickDetector"))
                                            fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment5:FindFirstChild("ClickDetector"))
                                            fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment6:FindFirstChild("ClickDetector"))
                                            fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment8:FindFirstChild("ClickDetector"))
                                            fireclickdetector(workspace.Map["Haunted Castle"].Tablet.Segment9:FindFirstChild("ClickDetector"))
                                            if workspace.Map["Haunted Castle"].Tablet.Segment2.Line.Rotation.Z == 0 then
                                                goto L656
                                                continue
                                            end
                                            if workspace.Map["Haunted Castle"].Tablet.Segment5.Line.Rotation.Z == 0 or workspace.Map["Haunted Castle"].Tablet.Segment6.Line.Rotation.Z == 0 or workspace.Map["Haunted Castle"].Tablet.Segment8.Line.Rotation.Z == 0 then goto L656 end
                                            if not (workspace.Map["Haunted Castle"].Tablet.Segment9.Line.Rotation.Z == 0) then continue end
                                            goto L656
                                        end
                                    else
                                        v0 = replicated.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Check")
                                        if v0.Pipes == false then
                                            Quest1 = false
                                            Quest2 = false
                                            Quest3 = false
                                            Quest4 = true
                                            _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part3.CFrame)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part3.ClickDetector)
                                            _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.CFrame)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.ClickDetector)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.ClickDetector)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part4.ClickDetector)
                                            _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part6.CFrame)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part6.ClickDetector)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part6.ClickDetector)
                                            _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part8.CFrame)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part8.ClickDetector)
                                            _tp(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.CFrame)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.ClickDetector)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.ClickDetector)
                                            fireclickdetector(workspace.Map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model.Part10.ClickDetector)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Skull_Guitars_Misc
v19 = "AddToggle"
v19 = "Auto_Farm_Material_Skull_Guitar"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoMatSoul = a0
    end
}
v21 = "Text"
v22 = "Auto Farm Material Skull Guitar"
v21 = "Default"
v22 = false
v21 = "Callback"
v17(v17, v19, v20)
v17 = spawn
v18 = function()
    while wait(Sec) do
        local v1 = function()
            if _G.AutoMatSoul then
                local v0 = GetWP("Skull Guitar")
                if v0 == false then
                    v0 = GetM("Bones")
                    if 500 <= v0 then
                        v0 = GetM("Ectoplasm")
                        if 250 > v0 then goto L37 end
                        v0 = GetM("Dark Fragment")
                        if 1 > v0 then goto L37 end
                        replicated.Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
                    else
                        v0 = GetM("Ectoplasm")
                        if v0 > 250 then
                            v0 = GetM("Dark Fragment")
                            if v0 < 1 then
                                if _G.AutoMatSoul then
                                    if not World2 then goto L95 end
                                    v0 = GetConnectionEnemies("Darkbeard")
                                    if GetConnectionEnemies("Darkbeard") then
                                        while true do
                                            task.wait()
                                            v9.Kill(v0, _G.AutoMatSoul)
                                            if _G.AutoMatSoul then
                                                goto L101
                                                continue
                                            end
                                            if not (v0.Humanoid.Health <= 0) then continue end
                                            goto L101
                                        end
                                        goto L101
                                    end
                                    _tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
                                else
                                    replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                                end
                                if GetConnectionEnemies("Darkbeard") then goto L246 end
                                Hop()
                                goto L246
                            end
                            v0 = GetM("Bones")
                            if v0 > 500 then goto L246 end
                            if _G.AutoMatSoul then
                                if World3 then
                                    local v1 = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
                                    v0 = GetConnectionEnemies(v1)
                                    if GetConnectionEnemies(v1) then
                                        while true do
                                            task.wait()
                                            v9.Kill(v0, _G.AutoMatSoul)
                                            if not _G.AutoMatSoul or v0.Humanoid.Health <= 0 or not v0.Parent then goto L246 end
                                            if not (v0.Humanoid.Health <= 0) then continue end
                                            goto L246
                                            continue
                                            goto L246
                                        end
                                        goto L246
                                    end
                                    _tp(CFrame.new(-9504.8564453125, 172.14292907714844, 6057.259765625))
                                    goto L246
                                end
                            end
                            replicated.Remotes.CommF_:InvokeServer("TravelZou")
                        else
                            if _G.AutoMatSoul then
                                if not World2 then goto L240 end
                                local v1 = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Arctic Warrior" }
                                v0 = GetConnectionEnemies(v1)
                                if GetConnectionEnemies(v1) then
                                    while true do
                                        task.wait()
                                        v9.Kill(v0, _G.AutoMatSoul)
                                        if not _G.AutoMatSoul or not v0.Parent then goto L246 end
                                        if not (v0.Humanoid.Health <= 0) then continue end
                                        goto L246
                                        continue
                                        goto L246
                                    end
                                    goto L246
                                end
                                replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                            else
                                replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Cursed Dual Katana"
v17 = v17(v17, v19)
GRP_Quests_Cursed_Dual_Katana = v17
v17 = GRP_Quests_Cursed_Dual_Katana
v19 = "AddLabel"
v19 = "Quest Numbers :"
v17 = v17(v17, v19)
v18 = spawn
v19 = function()
    while wait(0.2) do
        if QuestYama_1 == true then
            v17:SetText("Quest Numbers : yama quest 1")
            continue
        end
        if QuestYama_2 == true then
            v17:SetText("Quest Numbers : yama quest 2")
            continue
        end
        if QuestYama_3 == true then
            v17:SetText("Quest Numbers : yama quest 3")
            continue
        end
        if QuestTushita_1 == true then
            v17:SetText("Quest Numbers : tushita quest 1")
            continue
        end
        if QuestTushita_2 == true then
            v17:SetText("Quest Numbers : tushita quest 2")
            continue
        end
        if not GetWP("Cursed Dual Katana") then continue end
        v17:SetText("Quest Numbers : CDK done!!")
    end
end
v18(v19)
v17 = GRP_Quests_Cursed_Dual_Katana
v19 = "AddToggle"
v19 = "Auto_Get_CDK_[_Last_Quest_]"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.CDK = a0
    end
}
v21 = "Text"
v22 = "Auto Get CDK [ Last Quest ]"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v17(function()
    if wait(Sec) then
        pcall(function()
            if _G.CDK then
                replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Good")
                replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", "Evil")
                replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Boss")
                local v0 = GetConnectionEnemies("Cursed Skeleton Boss")
                if v0 then
                    while true do
                        wait()
                        if plr.Character:FindFirstChild("Yama") then
                            EquipWeapon("Yama")
                        else
                            if plr.Backpack:FindFirstChild("Yama") then
                                EquipWeapon("Yama")
                                local v1 = _tp
                                local v2 = v0.HumanoidRootPart.CFrame
                                local v3 = CFrame.new(0, 20, 0)
                                v1(v2 * v3)
                                if not _G.CDK or not v0.Parent or v0.Humanoid.Health <= 0 then goto L175 end
                            end
                            if plr.Character:FindFirstChild("Tushita") then
                                EquipWeapon("Tushita")
                            else
                                if plr.Backpack:FindFirstChild("Tushita") then
                                    EquipWeapon("Tushita")
                                    local v1 = _tp
                                    local v2 = v0.HumanoidRootPart.CFrame
                                    local v3 = CFrame.new(0, 20, 0)
                                    v1(v2 * v3)
                                    if not _G.CDK or not v0.Parent or v0.Humanoid.Health <= 0 then goto L175 end
                                end
                            end
                        end
                        local v1 = _tp
                        local v2 = v0.HumanoidRootPart.CFrame
                        local v3 = CFrame.new(0, 20, 0)
                        v1(v2 * v3)
                        if not _G.CDK or not v0.Parent then goto L175 end
                        if v0.Humanoid.Health <= 0 then break end
                    end
                else
                    _tp(CFrame.new(-12318.193359375, 601.9518432617188, -6538.662109375))
                    wait(0.5)
                    _tp(workspace.Map.Turtle.Cursed.BossDoor.CFrame)
                end
            end
        end)
        if wait(Sec) then goto L6 end
    end
end)
v17 = GRP_Quests_Cursed_Dual_Katana
v19 = "AddToggle"
v19 = "Auto_Yama_CDK"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.CDK_YM = a0
    end
}
v21 = "Text"
v22 = "Auto Yama CDK"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait() then break end
        local v1 = function()
            if _G.CDK_YM then
                local v0 = tostring(replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor"))
                if v0 ~= "opened" then
                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor")
                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor", true)
                else
                    v0 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                    if v0.Finished == nil then
                        replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
                        replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Evil")
                    else
                        v0 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                        if v0.Finished == false then
                            v0 = tonumber
                            local v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                            v0 = v0(v1.Evil)
                            if v0 == -3 then
                                QuestYama_1 = true
                                QuestYama_2 = false
                                QuestYama_3 = false
                                task.wait()
                                if workspace.Enemies:FindFirstChild("Forest Pirate") then
                                    if not GetConnectionEnemies("Forest Pirate") then goto L123 end
                                    v0 = _tp
                                    v1 = workspace.Enemies:FindFirstChild("Forest Pirate")
                                    v0(v1.HumanoidRootPart.CFrame)
                                else
                                    _tp(CFrame.new(-13223.521484375, 428.1938171386719, -7766.06787109375))
                                end
                                v0 = tonumber
                                v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                v0 = v0(v1.Evil)
                                if v0 == 1 then goto L675 end
                                if _G.CDK_YM then goto L89 end
                            else
                                v0 = tonumber
                                v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                v0 = v0(v1.Evil)
                                if v0 == -4 then
                                    QuestYama_1 = false
                                    QuestYama_2 = true
                                    QuestYama_3 = false
                                    v0 = pairs
                                    v1 = game:GetService("Players")
                                    for v3, v4 in v0(v1.LocalPlayer.QuestHaze:GetChildren()) do
                                        for v8, v9 in pairs(v7) do
                                            if string.find(v8, v4.Name) then
                                                if 0 < v4.Value then
                                                    if (v9.Position - Root.Position).Magnitude <= 1000 then
                                                        if not workspace.Enemies:FindFirstChild(v8) then goto L269 end
                                                        for v13, v14 in pairs(workspace.Enemies:GetChildren()) do
                                                            if v14:FindFirstChild("HumanoidRootPart") then
                                                                if v14:FindFirstChild("Humanoid") then
                                                                    local v15 = v14:FindFirstChild("Humanoid")
                                                                    if 0 < v15.Health then
                                                                        if v14:FindFirstChild("HazeESP") then
                                                                            while true do
                                                                                wait()
                                                                                v9.Kill(v14, _G.CDK_YM)
                                                                                if not _G.CDK_YM then break end
                                                                                v15 = tonumber
                                                                                local v16 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                                                                v15 = v15(v16.Evil)
                                                                                if v15 == 2 then break end
                                                                                if not v14:FindFirstChild("HazeESP") then break end
                                                                                if v14.Humanoid.Health > 0 then continue end
                                                                                break
                                                                                continue
                                                                                break
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                        goto L206
                                                    else
                                                        _tp(v9)
                                                    end
                                                end
                                            end
                                        end
                                        goto L174
                                    end
                                    goto L170
                                else
                                    v0 = tonumber
                                    v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                    v0 = v0(v1.Evil)
                                    if v0 == -5 then
                                        QuestYama_1 = false
                                        QuestYama_2 = false
                                        QuestYama_3 = true
                                        if workspace.Map:FindFirstChild("HellDimension") then
                                            if (Root.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude <= 1000 then
                                                for v3 in pairs(workspace.Map.HellDimension.Exit:GetChildren()) do
                                                    local v4 = tonumber(v3)
                                                    if v4 == 2 then
                                                        while true do
                                                            task.wait()
                                                            Root.CFrame = workspace.Map.HellDimension.Exit.CFrame
                                                            if not _G.CDK_YM then break end
                                                            v4 = tonumber
                                                            local v5 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                                            v4 = v4(v5.Evil)
                                                            if not (v4 == 3) then continue end
                                                            break
                                                            continue
                                                            break
                                                        end
                                                    end
                                                end
                                                goto L323
                                                EquipWeapon(_G.SelectWeapon)
                                                v0 = tonumber
                                                v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                                v0 = v0(v1.Evil)
                                                if v0 ~= 3 then
                                                    while true do
                                                        task.wait()
                                                        task.wait()
                                                        _tp(workspace.Map.HellDimension.Torch1.Particles.CFrame)
                                                        for v3, v4 in pairs(workspace.Map.HellDimension:GetDescendants()) do
                                                            if v4:IsA("ProximityPrompt") then
                                                                fireproximityprompt(v4)
                                                            end
                                                        end
                                                        goto L399
                                                        if (workspace.Map.HellDimension.Torch1.Particles.Position - Root.Position).Magnitude >= 5 then goto L380 end
                                                        wait(2)
                                                        _G.T1Yama = true
                                                        if not _G.CDK_YM then break end
                                                        if _G.T1Yama then break end
                                                        v0 = tonumber
                                                        v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                                        v0 = v0(v1.Evil)
                                                        if v0 == 3 then break end
                                                        continue
                                                        break
                                                    end
                                                    while true do
                                                        task.wait()
                                                        task.wait()
                                                        _tp(workspace.Map.HellDimension.Torch2.Particles.CFrame)
                                                        for v3, v4 in pairs(workspace.Map.HellDimension:GetDescendants()) do
                                                            if v4:IsA("ProximityPrompt") then
                                                                fireproximityprompt(v4)
                                                            end
                                                        end
                                                        goto L471
                                                        if (workspace.Map.HellDimension.Torch2.Particles.Position - Root.Position).Magnitude >= 5 then goto L452 end
                                                        wait(2)
                                                        _G.T2Yama = true
                                                        if _G.T2Yama then break end
                                                        if _G.CDK_YM == false then break end
                                                        v0 = tonumber
                                                        v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                                        v0 = v0(v1.Evil)
                                                        if not (v0 ~= 3) then break end
                                                        continue
                                                        break
                                                    end
                                                    while true do
                                                        wait()
                                                        task.wait()
                                                        _tp(workspace.Map.HellDimension.Torch3.Particles.CFrame)
                                                        for v3, v4 in pairs(workspace.Map.HellDimension:GetDescendants()) do
                                                            if v4:IsA("ProximityPrompt") then
                                                                fireproximityprompt(v4)
                                                            end
                                                        end
                                                        goto L544
                                                        if (workspace.Map.HellDimension.Torch3.Particles.Position - Root.Position).Magnitude >= 5 then goto L525 end
                                                        wait(2)
                                                        _G.T3Yama = true
                                                        if _G.T3Yama then break end
                                                        if not (_G.CDK_YM ~= false) then break end
                                                        v0 = tonumber
                                                        v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                                        v0 = v0(v1.Evil)
                                                        if v0 == 3 then break end
                                                        continue
                                                        break
                                                    end
                                                end
                                                for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
                                                    local v5 = v4:FindFirstChild("HumanoidRootPart")
                                                    if (v5.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude <= 300 then
                                                        if v4:FindFirstChild("HumanoidRootPart") then
                                                            if v4:FindFirstChild("Humanoid") then
                                                                v5 = v4:FindFirstChild("Humanoid")
                                                                if 0 < v5.Health then
                                                                    while true do
                                                                        task.wait()
                                                                        v9.Kill(v4, _G.CDK_YM)
                                                                        if not _G.CDK_YM then break end
                                                                        if v4.Humanoid.Health <= 0 then break end
                                                                        if not v4.Parent then break end
                                                                        v5 = tonumber
                                                                        local v6 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                                                        v5 = v5(v6.Evil)
                                                                        if not (v5 == 3) then continue end
                                                                        break
                                                                        continue
                                                                        break
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                                goto L603
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = spawn
v18 = function()
    while true do
        if not wait() then break end
        local v1 = function()
            if _G.CDK_YM then
                local v0 = tonumber
                local v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                v0 = v0(v1.Evil)
                if v0 == -5 then
                    if workspace.Map:FindFirstChild("HellDimension") then
                        if 1000 >= (Root.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude then goto L381 end
                    else
                        v0 = GetConnectionEnemies("Soul Reaper")
                        if v0 then
                            while true do
                                task.wait()
                                _tp(v0.HumanoidRootPart.CFrame)
                                if v0.Humanoid.Health <= 0 or not _G.CDK_YM or not v0.Parent then goto L381 end
                                v1 = tonumber
                                local v2 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                v1 = v1(v2.Evil)
                                if v1 == 3 then goto L381 end
                                if not workspace.Map:FindFirstChild("HellDimension") then continue end
                                if (Root.Position - workspace.Map.HellDimension.Spawn.Position).Magnitude <= 1000 then goto L381 end
                                continue
                                goto L381
                                goto L381
                            end
                        else
                            if plr.Backpack:FindFirstChild("Hallow Essence") then
                                while true do
                                    _tp(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))
                                    task.wait()
                                    v1 = CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125)
                                    if (v1.Position - Root.Position).Magnitude <= 8 then break end
                                end
                                EquipWeapon("Hallow Essence")
                            else
                                if plr.Character:FindFirstChild("Hallow Essence") then
                                    while true do
                                        _tp(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))
                                        task.wait()
                                        v1 = CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125)
                                        if (v1.Position - Root.Position).Magnitude <= 8 then break end
                                    end
                                    EquipWeapon("Hallow Essence")
                                    return
                                end
                                v1 = replicated:FindFirstChild("Soul Reaper")
                                v1 = not v1
                                if v1 then
                                    local v2 = replicated:FindFirstChild("Soul Reaper")
                                    if 0 < v2.Humanoid.Health then
                                        v1 = false
                                    end
                                end
                                if v1 then
                                    local v2 = replicated.Remotes.CommF_:InvokeServer("Bones", "Check")
                                    if v2 >= 50 then
                                        replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                                        return
                                    end
                                    if workspace.Enemies:FindFirstChild("Soul Reaper") then
                                        replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                                        goto L381
                                    end
                                    if replicated:FindFirstChild("Soul Reaper") then
                                        replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                                        return
                                    end
                                    if workspace.Map:FindFirstChild("HellDimension") then
                                        replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                                        return
                                    end
                                    v2 = workspace.Enemies:FindFirstChild("Reborn Skeleton")
                                    if not v2 then
                                        local v3 = workspace.Enemies:FindFirstChild("Living Zombie")
                                    end
                                    local v3 = v2
                                    if not v2 then
                                        local v4 = workspace.Enemies:FindFirstChild("Domenic Soul")
                                    end
                                    if not v3 then
                                        local v5 = workspace.Enemies:FindFirstChild("Posessed Mummy")
                                    end
                                    if v4 then
                                        for v8, v9 in pairs(workspace.Enemies:GetChildren()) do
                                            if v9.Name ~= "Reborn Skeleton" then
                                                if v9.Name == "Living Zombie" or v9.Name == "Demonic Soul" then goto L317 end
                                                if v9.Name ~= "Posessed Mummy" then continue end
                                            else
                                                if v9:FindFirstChild("HumanoidRootPart") then
                                                    if v9:FindFirstChild("Humanoid") then
                                                        local v10 = v9:FindFirstChild("Humanoid")
                                                        if 0 < v10.Health then
                                                            while true do
                                                                task.wait()
                                                                v9.Kill(v9, _G.CDK_YM)
                                                                if not _G.CDK_YM then break end
                                                                if not (v9.Humanoid.Health > 0) then break end
                                                                if v9.Parent then continue end
                                                                break
                                                                continue
                                                                break
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                        goto L305
                                        goto L381
                                    end
                                    _tp(CFrame.new(-9515.2255859375, 164.0062255859375, 5785.38330078125))
                                else
                                    local v2 = _tp
                                    local v3 = replicated:FindFirstChild("Soul Reaper")
                                    v2(v3.HumanoidRootPart.CFrame)
                                end
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Cursed_Dual_Katana
v19 = "AddToggle"
v19 = "Auto_Tushita_CDK"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.CDK_TS = a0
    end
}
v21 = "Text"
v22 = "Auto Tushita CDK"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait() then break end
        local v1 = function()
            if _G.CDK_TS then
                local v0 = tostring(replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor"))
                if v0 ~= "opened" then
                    wait(0.7)
                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor")
                    wait(0.3)
                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor", true)
                else
                    v0 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                    if v0.Finished == nil then
                        replicated.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Good")
                    else
                        v0 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                        if v0.Finished == false then
                            v0 = tonumber
                            local v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                            v0 = v0(v1.Good)
                            if v0 == -3 then
                                QuestTushita_1 = true
                                QuestTushita_2 = false
                                QuestTushita_3 = false
                                while true do
                                    wait()
                                    _tp(CFrame.new(-4602.5107421875, 16.446542739868164, -2880.998046875))
                                    v0 = CFrame.new(-4602.5107421875, 16.446542739868164, -2880.998046875)
                                    v0 = v0.Position
                                    v1 = game:GetService("Players")
                                    if not ((v0 - v1.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3) then break end
                                    if not _G.CDK_TS then break end
                                    v0 = tonumber
                                    v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                    v0 = v0(v1.Good)
                                    if v0 ~= 1 then continue end
                                    break
                                    continue
                                    break
                                end
                                v0 = CFrame.new(-4602.5107421875, 16.446542739868164, -2880.998046875)
                                v0 = v0.Position
                                v1 = game:GetService("Players")
                                if (v0 - v1.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                                    wait(0.7)
                                    v0 = replicated.Remotes.CommF_.InvokeServer
                                    v1 = replicated.Remotes.CommF_
                                    local v2 = "CDKQuest"
                                    local v3 = "BoatQuest"
                                    local v4 = workspace.NPCs:FindFirstChild("Luxury Boat Dealer")
                                    replicated.Remotes.CommF_:InvokeServer(v2, v3, v4, "Check")
                                    wait(0.5)
                                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"))
                                end
                                wait(1)
                                while true do
                                    wait()
                                    _tp(CFrame.new(4001.185302734375, 10.089399337768555, -2654.86328125))
                                    v0 = CFrame.new(4001.185302734375, 10.089399337768555, -2654.86328125)
                                    v0 = v0.Position
                                    v1 = game:GetService("Players")
                                    if not ((v0 - v1.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3) then break end
                                    if not _G.CDK_TS then break end
                                    v0 = tonumber
                                    v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                    v0 = v0(v1.Good)
                                    if v0 ~= 1 then continue end
                                    break
                                    continue
                                    break
                                end
                                v0 = CFrame.new(4001.185302734375, 10.089399337768555, -2654.86328125)
                                v0 = v0.Position
                                v1 = game:GetService("Players")
                                if (v0 - v1.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                                    wait(0.7)
                                    v0 = replicated.Remotes.CommF_.InvokeServer
                                    v1 = replicated.Remotes.CommF_
                                    local v2 = "CDKQuest"
                                    local v3 = "BoatQuest"
                                    local v4 = workspace.NPCs:FindFirstChild("Luxury Boat Dealer")
                                    replicated.Remotes.CommF_:InvokeServer(v2, v3, v4, "Check")
                                    wait(0.5)
                                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"))
                                end
                                wait(1)
                                while true do
                                    wait()
                                    _tp(CFrame.new(-9530.763671875, 7.245208740234375, -8375.5087890625))
                                    v0 = CFrame.new(-9530.763671875, 7.245208740234375, -8375.5087890625)
                                    v0 = v0.Position
                                    v1 = game:GetService("Players")
                                    v1 = v1.LocalPlayer.Character.HumanoidRootPart.Position
                                    if (v0 - v1.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3 then break end
                                    if not _G.CDK_TS then break end
                                    v0 = tonumber
                                    v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                    v0 = v0(v1.Good)
                                    if v0 ~= 1 then continue end
                                    break
                                    continue
                                    break
                                end
                                v0 = CFrame.new(-9530.763671875, 7.245208740234375, -8375.5087890625)
                                v0 = v0.Position
                                v1 = game:GetService("Players")
                                if (v0 - v1.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 10 then
                                    wait(0.7)
                                    v0 = replicated.Remotes.CommF_.InvokeServer
                                    v1 = replicated.Remotes.CommF_
                                    local v2 = "CDKQuest"
                                    local v3 = "BoatQuest"
                                    local v4 = workspace.NPCs:FindFirstChild("Luxury Boat Dealer")
                                    replicated.Remotes.CommF_:InvokeServer(v2, v3, v4, "Check")
                                    wait(0.5)
                                    replicated.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", workspace.NPCs:FindFirstChild("Luxury Boat Dealer"))
                                end
                                wait(1)
                            else
                                v0 = tonumber
                                v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                v0 = v0(v1.Good)
                                if v0 == -4 then
                                    QuestTushita_1 = false
                                    QuestTushita_2 = true
                                    QuestTushita_3 = false
                                    while true do
                                        wait()
                                        _G.AutoRaidCastle = true
                                        if not _G.CDK_TS then break end
                                        v0 = tonumber
                                        v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                        v0 = v0(v1.Good)
                                        if v0 ~= 2 then continue end
                                        break
                                        continue
                                        break
                                    end
                                    _G.AutoRaidCastle = false
                                else
                                    v0 = tonumber
                                    v1 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                    v0 = v0(v1.Good)
                                    if v0 == -5 then
                                        QuestTushita_1 = false
                                        QuestTushita_2 = false
                                        QuestTushita_3 = true
                                        if workspace.Enemies:FindFirstChild("Cake Queen") then
                                            for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
                                                if v4.Name == "Cake Queen" then
                                                    if v4:FindFirstChild("Humanoid") then
                                                        if v4:FindFirstChild("HumanoidRootPart") then
                                                            if 0 < v4.Humanoid.Health then
                                                                while true do
                                                                    wait()
                                                                    v9.Kill(v4, _G.CDK_TS)
                                                                    if not _G.CDK_TS then break end
                                                                    if not v4.Parent then break end
                                                                    if not (v4.Humanoid.Health > 0) then break end
                                                                    local v5 = tonumber
                                                                    local v6 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                                                    v5 = v5(v6.Good)
                                                                    if not (v5 == 3) then continue end
                                                                    break
                                                                    continue
                                                                    break
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                            goto L480
                                        else
                                            v0 = replicated:FindFirstChild("Cake Queen")
                                            v0 = not v0
                                            if v0 then
                                                v1 = replicated:FindFirstChild("Cake Queen")
                                                if 0 < v1.Humanoid.Health then
                                                    v0 = false
                                                end
                                            end
                                            if v0 then
                                                if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - workspace.Map.HeavenlyDimension.Spawn.Position).Magnitude > 1000 then goto L901 end
                                                for v4 in pairs(workspace.Map.HeavenlyDimension.Exit:GetChildren()) do
            ::L584::
                                                    Ex = v4
                                                end
                                                goto L584
                                                if Ex == 2 then
                                                    while true do
                                                        wait()
                                                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Map.HeavenlyDimension.Exit.CFrame
                                                        if not _G.CDK_TS then break end
                                                        v1 = tonumber
                                                        local v2 = replicated.Remotes.CommF_:InvokeServer("CDKQuest", "Progress")
                                                        v1 = v1(v2.Good)
                                                        if v1 ~= 3 then continue end
                                                        break
                                                        continue
                                                        break
                                                    end
                                                end
                                                wait()
                                                wait()
                                                _tp(CFrame.new(-22529.6171875, 5275.77392578125, 3873.5712890625))
                                                for v4, v5 in pairs(workspace.Map.HeavenlyDimension:GetDescendants()) do
                                                    if v5:IsA("ProximityPrompt") then
                                                        fireproximityprompt(v5)
                                                    end
                                                end
                                                goto L644
                                                v1 = CFrame.new(-22529.6171875, 5275.77392578125, 3873.5712890625)
                                                if (v1.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude >= 5 then goto L626 end
                                                wait(2)
                                                _G.DoneT1 = true
                                                if _G.CDK_TS then
                                                    if not _G.DoneT1 then goto L624 end
                                                end
                                                wait()
                                                wait()
                                                _tp(CFrame.new(-22637.291015625, 5281.365234375, 3749.28857421875))
                                                for v4, v5 in pairs(workspace.Map.HeavenlyDimension:GetDescendants()) do
                                                    if v5:IsA("ProximityPrompt") then
                                                        fireproximityprompt(v5)
                                                    end
                                                end
                                                goto L705
                                                v1 = CFrame.new(-22637.291015625, 5281.365234375, 3749.28857421875)
                                                if (v1.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude >= 5 then goto L687 end
                                                wait(2)
                                                _G.DoneT2 = true
                                                if not _G.DoneT2 then
                                                    if _G.CDK_TS ~= false then goto L685 end
                                                end
                                                while true do
                                                    wait()
                                                    while true do
                                                        task.wait()
                                                        _tp(CFrame.new(-22791.14453125, 5277.16552734375, 3764.570068359375))
                                                        for v4, v5 in pairs(workspace.Map.HeavenlyDimension:GetDescendants()) do
                                                            if v5:IsA("ProximityPrompt") then
                                                                fireproximityprompt(v5)
                                                            end
                                                        end
                                                        goto L767
                                                        v1 = CFrame.new(-22791.14453125, 5277.16552734375, 3764.570068359375)
                                                        if (v1.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 5 then break end
                                                    end
                                                    wait(2)
                                                    _G.DoneT3 = true
                                                    if _G.DoneT3 then break end
                                                    if _G.CDK_TS == false then break end
                                                end
                                                for v4, v5 in pairs(workspace.Enemies:GetChildren()) do
                                                    local v6 = v5:FindFirstChild("HumanoidRootPart")
                                                    v6 = v6.Position
                                                    local v7 = CFrame.new(-22695.7012, 5270.93652, 3814.42847, 0.11794927, 3.32185834e-08, 0.99301964, -8.73070718e-08, 1, -2.30819008e-08, -0.99301964, -8.3975138e-08, 0.11794927)
                                                    if (v6 - v7.Position).Magnitude <= 300 then
                                                        if v5:FindFirstChild("HumanoidRootPart") then
                                                            if v5:FindFirstChild("Humanoid") then
                                                                v6 = v5:FindFirstChild("Humanoid")
                                                                if 0 < v6.Health then
                                                                    while true do
                                                                        wait()
                                                                        v9.Kill(v5, _G.CDK_TS)
                                                                        if not _G.CDK_TS then break end
                                                                        if not (v5.Humanoid.Health > 0) then break end
                                                                        if v5.Parent then continue end
                                                                        break
                                                                        continue
                                                                        break
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                                goto L817
                                            else
                                                v1 = _tp
                                                local v2 = replicated:FindFirstChild("Cake Queen")
                                                v2 = v2.HumanoidRootPart.CFrame
                                                local v3 = CFrame.new(0, 30, 0)
                                                v1(v2 * v3)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "True Triple Katana Sword"
v17 = v17(v17, v19)
GRP_Quests_True_Triple_Katana_Sword = v17
v17 = GRP_Quests_True_Triple_Katana_Sword
v19 = "AddButton"
v19 = {
    [v20] = v21,
    [v20] = function()
        for v3 = 1, 3 do
            replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", tostring(v3))
            task.wait(0.3)
        end
    end
}
v20 = "Text"
v21 = "Buy Legendary Sword"
v20 = "Func"
v17(v17, v19)
v17 = GRP_Quests_True_Triple_Katana_Sword
v19 = "AddButton"
v19 = {
    [v20] = v21,
    [v20] = function()
        replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
    end
}
v20 = "Text"
v21 = "Buy True Triple Katana Sword"
v20 = "Func"
v17(v17, v19)
v17 = GRP_Quests_True_Triple_Katana_Sword
v19 = "AddToggle"
v19 = "Tween_to_Legendary_Sword_Dealer"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Tp_LgS = a0
    end
}
v21 = "Text"
v22 = "Tween to Legendary Sword Dealer"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v17(function()
    while wait(Sec) do
        if not _G.Tp_LgS then continue end
        pcall(function()
            for v3, v4 in pairs(replicated.NPCs:GetChildren()) do
                if v4.Name == "Legendary Sword Dealer " then
                    _tp(v4.HumanoidRootPart.CFrame)
                end
            end
            goto L8
        end)
    end
end)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Pole / God Enal's"
v17 = v17(v17, v19)
GRP_Quests_Pole_God_Enal_s = v17
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Pole_V1"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoPole = a0
    end
}
v21 = "Text"
v22 = "Auto Pole V1"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoPole then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Thunder God")
            if GetConnectionEnemies("Thunder God") then
                while true do
                    task.wait()
                    v9.Kill(v0, _G.AutoPole)
                    if not _G.AutoPole or not v0.Parent then goto L40 end
                    if not (v0.Humanoid.Health <= 0) then continue end
                    goto L40
                    continue
                    goto L40
                end
            else
                _tp(CFrame.new(-7994.984375, 5761.025390625, -2088.6479492188))
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Pole_V2_[Beta]"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoPoleV2 = a0
    end
}
v21 = "Text"
v22 = "Auto Pole V2 [Beta]"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v17(function()
    while wait(Sec) do
        pcall(function()
            if _G.AutoPoleV2 then
                if not GetBP("Pole (1st Form)") then
                    replicated.Remotes.CommF_:InvokeServer("LoadItem", "Pole (1st Form)")
                end
                if not GetBP("Pole (2nd Form)") then
                    replicated.Remotes.CommF_:InvokeServer("LoadItem", "Pole (2nd Form)")
                end
                if GetBP("Pole (1st Form)") then
                    local v0 = GetBP("Pole (1st Form)")
                    if v0.Level.Value > 179 then goto L47 end
                    _G.Level = true
                else
                    if GetBP("Pole (1st Form)") then
                        local v0 = GetBP("Pole (1st Form)")
                        if 180 <= v0.Level.Value then
                            _G.Level = false
                        end
                    end
                end
                if not GetBP("Rumble Fruit") then
                    return
                end
                local v0 = GetBP("Rumble Fruit")
                v0 = v0.AwakenedMoves:FindFirstChild("Z")
                if v0 then
                    local v1 = GetBP("Rumble Fruit")
                    v1 = v1.AwakenedMoves:FindFirstChild("X")
                end
                if not v0 then
                    local v2 = GetBP("Rumble Fruit")
                    v2 = v2.AwakenedMoves:FindFirstChild("C")
                end
                local v2 = v1
                if not v1 then
                    local v3 = GetBP("Rumble Fruit")
                    v3 = v3.AwakenedMoves:FindFirstChild("V")
                end
                local v3 = v2
                if not v2 then
                    local v4 = GetBP("Rumble Fruit")
                    v4 = v4.AwakenedMoves:FindFirstChild("F")
                end
                if v3 then
                    local v4 = replicated.Remotes.CommF_:InvokeServer("Awakener", "Check")
                    if v4 ~= nil then
                        v4 = false
                    end
                    v4 = true
                    if not true then
                        local v5 = replicated.Remotes.CommF_:InvokeServer("Awakener", "Check")
                        if v5 ~= 0 then
                            v4 = false
                        end
                    end
                    if not v4 then goto L202 end
                    _G.SelectChip = "Rumble"
                    local v5 = replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
                    if replicated.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip) then
                        v5:Stop()
                    end
                    _G.Raiding = true
                    _G.Auto_Awakener = true
                else
                    _G.SelectChip = nil
                    _G.Raiding = false
                    _G.Auto_Awakener = false
                    if 5000 <= plr.Data.Fragments.Value then
                        replicated.Remotes.CommF_:InvokeServer("Thunder God", "Talk")
                        wait(Sec)
                        replicated.Remotes.CommF_:InvokeServer("Thunder God", "Sure")
                    end
                end
            end
        end)
    end
end)
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Saw_Sword"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoSaw = a0
    end
}
v21 = "Text"
v22 = "Auto Saw Sword"
v21 = "Default"
v22 = false
v21 = "Callback"
v17(v17, v19, v20)
v17 = spawn
v18 = function()
    while true do
        if not wait(0.2) then break end
        local v1 = function()
            if _G.AutoSaw then
                local v0 = GetConnectionEnemies("The Saw")
                if v0 then
                    while true do
                        task.wait()
                        v9.Kill(v0, _G.AutoSaw)
                        if _G.AutoSaw == false then
                            goto L42
                            continue
                        end
                        if v0.Humanoid.Health > 0 then continue end
                        goto L42
                    end
                else
                    _tp(CFrame.new(-784.89715576172, 72.427383422852, 1603.5822753906))
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Saber_Sword"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoSaber = a0
    end
}
v21 = "Text"
v22 = "Auto Saber Sword"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(0.2) then break end
        local v1 = function()
            if _G.AutoSaber then
                if 200 <= plr.Data.Level.Value then
                    if not plr.Backpack:FindFirstChild("Saber") then
                        if not plr.Character:FindFirstChild("Saber") then
                            if workspace.Map.Jungle.Final.Part.Transparency ~= 0 then
                                local v0 = workspace.Enemies:FindFirstChild("Saber Expert")
                                if not workspace.Enemies:FindFirstChild("Saber Expert") then
                                    local v1 = replicated:FindFirstChild("Saber Expert")
                                end
                                if v0 then
                                    for v4, v5 in pairs(workspace.Enemies:GetChildren()) do
                                        if v5.Name == "Saber Expert" then
                                            if v9.Alive(v5) then
                                                while true do
                                                    task.wait()
                                                    v9.Kill(v5, _G.AutoSaber)
                                                    if v5.Humanoid.Health <= 0 then
                                                        break
                                                        continue
                                                    end
                                                    if _G.AutoSaber ~= false then continue end
                                                    break
                                                end
                                                if v5.Humanoid.Health <= 0 then
                                                    replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "PlaceRelic")
                                                end
                                            end
                                        end
                                    end
                                    goto L59
                                    goto L571
                                end
                                _tp(CFrame.new(-1401.85046, 29.9773273, 8.81916237, 0.85820812, 8.76083845e-08, 0.513301849, -8.55007443e-08, 1, -2.77243419e-08, -0.513301849, -2.00944328e-08, 0.85820812))
                            else
                                if workspace.Map.Jungle.QuestPlates.Door.Transparency == 0 then
                                    local v0 = CFrame.new(-1612.55884, 36.9774132, 148.719543, 0.37091279, 3.0717151e-09, -0.928667724, 3.97099491e-08, 1, 1.91679348e-08, 0.928667724, -4.39869794e-08, 0.37091279)
                                    if (v0.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 100 then
                                        _tp(plr.Character.HumanoidRootPart.CFrame)
                                        wait(0.5)
                                        plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate1.Button.CFrame
                                        wait(0.5)
                                        plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate2.Button.CFrame
                                        wait(0.5)
                                        plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate3.Button.CFrame
                                        wait(0.5)
                                        plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate4.Button.CFrame
                                        wait(0.5)
                                        plr.Character.HumanoidRootPart.CFrame = workspace.Map.Jungle.QuestPlates.Plate5.Button.CFrame
                                        wait(0.5)
                                        goto L571
                                    end
                                    _tp(CFrame.new(-1612.55884, 36.9774132, 148.719543, 0.37091279, 3.0717151e-09, -0.928667724, 3.97099491e-08, 1, 1.91679348e-08, 0.928667724, -4.39869794e-08, 0.37091279))
                                else
                                    if workspace.Map.Desert.Burn.Part.Transparency == 0 then
                                        if plr.Backpack:FindFirstChild("Torch") then
                                            EquipWeapon("Torch")
                                            firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 0)
                                            firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 1)
                                            _tp(CFrame.new(1114.61475, 5.04679728, 4350.22803, -0.648466587, -1.28799094e-09, 0.761243105, -5.70652914e-10, 1, 1.20584542e-09, -0.761243105, 3.47544882e-10, -0.648466587))
                                            goto L571
                                        end
                                        if plr.Character:FindFirstChild("Torch") then
                                            EquipWeapon("Torch")
                                            firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 0)
                                            firetouchinterest(plr.Character.Torch.Handle, workspace.Map.Desert.Burn.Fire, 1)
                                            _tp(CFrame.new(1114.61475, 5.04679728, 4350.22803, -0.648466587, -1.28799094e-09, 0.761243105, -5.70652914e-10, 1, 1.20584542e-09, -0.761243105, 3.47544882e-10, -0.648466587))
                                            return
                                        end
                                        _tp(CFrame.new(-1610.00757, 11.5049858, 164.001587, 0.984807551, -0.167722285, -0.0449818149, 0.17364943, 0.951244235, 0.254912198, 3.42372805e-05, -0.258850515, 0.965917408))
                                    else
                                        local v0 = replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan")
                                        if v0 ~= 0 then
                                            replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "GetCup")
                                            wait(0.5)
                                            EquipWeapon("Cup")
                                            wait(0.5)
                                            replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "FillCup", plr.Character.Cup)
                                            wait(Sec)
                                            replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan")
                                        else
                                            v0 = replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                                            if v0 == nil then
                                                replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                                            else
                                                v0 = replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                                                if v0 == 0 then
                                                    v0 = workspace.Enemies:FindFirstChild("Mob Leader")
                                                    if not v0 then
                                                        local v1 = replicated:FindFirstChild("Mob Leader")
                                                    end
                                                    if not v0 then goto L571 end
                                                    _tp(CFrame.new(-2967.59521, -4.91089821, 5328.70703, 0.342208564, -0.0227849055, 0.939347804, 0.0251603816, 0.999569714, 0.0150796166, -0.939287126, 0.0184739735, 0.342634559))
                                                    for v4, v5 in pairs(workspace.Enemies:GetChildren()) do
                                                        if v5.Name == "Mob Leader" then
                                                            if v9.Alive(v5) then
                                                                while true do
                                                                    task.wait()
                                                                    v9.Kill(v5, _G.AutoSaber)
                                                                    if v5.Humanoid.Health <= 0 then
                                                                        break
                                                                        continue
                                                                    end
                                                                    if _G.AutoSaber ~= false then continue end
                                                                    break
                                                                end
                                                            end
                                                        end
                                                    end
                                                    goto L499
                                                else
                                                    v0 = replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                                                    if v0 == 1 then
                                                        replicated.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
                                                        EquipWeapon("Relic")
                                                        _tp(CFrame.new(-1404.91504, 29.9773273, 3.80598116, 0.876514494, 5.66906877e-09, 0.481375456, 2.53851997e-08, 1, -5.79995607e-08, -0.481375456, 6.30572643e-08, 0.876514494))
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Cybrog"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoColShad = a0
    end
}
v21 = "Text"
v22 = "Auto Cybrog"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(0.2) do
        if not _G.AutoColShad then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Cyborg")
            if GetConnectionEnemies("Cyborg") then
                while true do
                    task.wait()
                    v9.Kill(v0, _G.AutoColShad)
                    if _G.AutoColShad == false then
                        goto L41
                        continue
                    end
                    if not v0.Parent then goto L41 end
                    if not (v0.Humanoid.Health <= 0) then continue end
                    goto L41
                end
            else
                _tp(CFrame.new(6094.0249023438, 73.770050048828, 3825.7348632813))
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Usoap's_Hat"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoGetUsoap = a0
    end
}
v21 = "Text"
v22 = "Auto Usoap's Hat"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v17(function()
    while task.wait(Sec) do
        pcall(function()
            if _G.AutoGetUsoap then
                for v3, v4 in pairs(workspace.Characters:GetChildren()) do
                    if v4.Name ~= plr.Name then
                        if 0 < v4.Humanoid.Health then
                            if v4:FindFirstChild("HumanoidRootPart") then
                                if v4.Parent then
                                    if (Root.Position - v4.HumanoidRootPart.Position).Magnitude <= 230 then
                                        while true do
                                            task.wait()
                                            EquipWeapon(_G.SelectWeapon)
                                            local v5 = _tp
                                            local v6 = v4.HumanoidRootPart.CFrame
                                            local v7 = CFrame.new(1, 1, 2)
                                            v5(v6 * v7)
                                            if _G.AutoGetUsoap == false then
                                                break
                                                continue
                                            end
                                            if v4.Humanoid.Health <= 0 then break end
                                            if not v4.Parent then break end
                                            if not v4:FindFirstChild("HumanoidRootPart") then break end
                                            if v4:FindFirstChild("Humanoid") then continue end
                                            break
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                goto L13
            end
        end)
    end
end)
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Bisento_V2"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Greybeard = a0
    end
}
v21 = "Text"
v22 = "Auto Bisento V2"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.Greybeard then continue end
        local v1 = function()
            if GetWP("Bisento") then
                if not GetWP("Bisento") then goto L65 end
                replicated.Remotes.CommF_:InvokeServer("LoadItem", "Bisento")
                local v0 = GetConnectionEnemies("Greybeard")
                if GetConnectionEnemies("Greybeard") then
                    while true do
                        wait()
                        v9.Kill(v0, _G.Greybeard)
                        if _G.Greybeard == false then
                            goto L65
                            continue
                        end
                        if not v0.Parent then goto L65 end
                        if v0.Humanoid.Health > 0 then continue end
                        goto L65
                    end
                    goto L65
                end
                _tp(CFrame.new(-5023.38330078125, 28.65203285217285, 4332.3818359375))
            else
                replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Warden_Sword"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.WardenBoss = a0
    end
}
v21 = "Text"
v22 = "Auto Warden Sword"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(0.1) do
        if not _G.WardenBoss then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Chief Warden")
            if GetConnectionEnemies("Chief Warden") then
                while true do
                    wait()
                    v9.Kill(v0, _G.WardenBoss)
                    if _G.WardenBoss == false then
                        goto L50
                        continue
                    end
                    if not v0.Parent then goto L50 end
                    if not (v0.Humanoid.Health <= 0) then continue end
                    goto L50
                end
            else
                _tp(CFrame.new(5206.92578, 0.997753382, 814.976746, 0.342041343, -0.00062915677, 0.939684749, 0.00191645394, 0.999998152, -2.80422337e-05, -0.939682961, 0.00181045406, 0.342041939))
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Marine_Coat"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.MarinesCoat = a0
    end
}
v21 = "Text"
v22 = "Auto Marine Coat"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(0.1) do
        if not _G.MarinesCoat then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Vice Admiral")
            if v0 then
                while true do
                    wait()
                    v9.Kill(v0, _G.MarinesCoat)
                    if _G.MarinesCoat == false then
                        goto L41
                        continue
                    end
                    if not v0.Parent then goto L41 end
                    if not (v0.Humanoid.Health <= 0) then continue end
                    goto L41
                end
            else
                _tp(CFrame.new(-5006.5454101563, 88.032081604004, 4353.162109375))
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Pole_God_Enal_s
v19 = "AddToggle"
v19 = "Auto_Swan_Coat"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.SwanCoat = a0
    end
}
v21 = "Text"
v22 = "Auto Swan Coat"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(0.1) then break end
        if not _G.SwanCoat then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Swan")
            if v0 then
                while true do
                    wait()
                    v9.Kill(v0, _G.SwanCoat)
                    if _G.SwanCoat == false then
                        goto L49
                        continue
                    end
                    if not v0.Parent then goto L49 end
                    if v0.Humanoid.Health > 0 then continue end
                    goto L49
                end
            else
                _tp(CFrame.new(5325.09619, 7.03906584, 719.570679, -0.309060812, 0, 0.951042235, 0, 1, 0, -0.951042235, 0, -0.309060812))
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Rengoku Sword"
v17 = v17(v17, v19)
GRP_Quests_Rengoku_Sword = v17
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Rengoku_Sword"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.IceBossRen = a0
    end
}
v21 = "Text"
v22 = "Auto Rengoku Sword"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    local v1 = function()
        ::L1::
        while wait(0.1) do
            if not _G.IceBossRen then continue end
            local v0 = GetConnectionEnemies("Awakened Ice Admiral")
            if v0 then
                while true do
                    task.wait()
                    v9.Kill(v0, _G.IceBossRen)
                    if _G.IceBossRen == false then
                        goto L1
                        continue
                    end
                    if not v0.Parent then goto L1 end
                    if v0.Humanoid.Health > 0 then continue end
                    goto L1
                end
                continue
            end
            _tp(CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813))
        end
    end
    pcall(v1)
end
v17(v18)
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Key_Rengoku"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.KeysRen = a0
    end
}
v21 = "Text"
v22 = "Auto Key Rengoku"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(0.1) do
        local v1 = function()
            if _G.KeysRen then
                if plr.Backpack:FindFirstChild(v1[3]) then
                    EquipWeapon(v1[3])
                    wait(0.1)
                    _tp(CFrame.new(6571.1201171875, 299.23028564453, -6967.841796875))
                else
                    if plr.Character:FindFirstChild(v1[3]) then
                        EquipWeapon(v1[3])
                        wait(0.1)
                        _tp(CFrame.new(6571.1201171875, 299.23028564453, -6967.841796875))
                        return
                    end
                    local v0 = GetConnectionEnemies(v1)
                    if v0 then
                        while true do
                            task.wait()
                            v9.Kill(v0, _G.KeysRen)
                            if plr.Backpack:FindFirstChild(v1[3]) then
                                goto L106
                                continue
                            end
                            if _G.KeysRen == false or not v0.Parent then goto L106 end
                            if not (v0.Humanoid.Health <= 0) then continue end
                            goto L106
                        end
                    else
                        _tp(CFrame.new(5439.716796875, 84.420944213867, -6715.1635742188))
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Dragon_Trident"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoTridentW2 = a0
    end
}
v21 = "Text"
v22 = "Auto Dragon Trident"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(0.1) then break end
        local v1 = function()
            if _G.AutoTridentW2 then
                local v0 = GetConnectionEnemies("Tide Keeper")
                if v0 then
                    while true do
                        task.wait()
                        v9.Kill(v0, _G.AutoTridentW2)
                        if _G.AutoTridentW2 == false then
                            goto L46
                            continue
                        end
                        if not v0.Parent then goto L46 end
                        if v0.Humanoid.Health > 0 then continue end
                        goto L46
                    end
                else
                    _tp(CFrame.new(-3795.6423339844, 105.88877105713, -11421.307617188))
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Long_Sword"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.LongsWord = a0
    end
}
v21 = "Text"
v22 = "Auto Long Sword"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(0.1) then break end
        local v1 = function()
            if _G.LongsWord then
                local v0 = GetConnectionEnemies("Diamond")
                if GetConnectionEnemies("Diamond") then
                    while true do
                        task.wait()
                        v9.Kill(v0, _G.LongsWord)
                        if _G.LongsWord == false then
                            goto L43
                            continue
                        end
                        if not v0.Parent then goto L43 end
                        if v0.Humanoid.Health > 0 then continue end
                        goto L43
                    end
                else
                    _tp(CFrame.new(-1576.7166748047, 198.59265136719, 13.724286079407))
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Black_Spikey"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.BlackSpikey = a0
    end
}
v21 = "Text"
v22 = "Auto Black Spikey"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(0.1) do
        if not _G.BlackSpikey then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Jeremy")
            if v0 then
                while true do
                    wait()
                    v9.Kill(v0, _G.BlackSpikey)
                    if _G.BlackSpikey == false then
                        goto L40
                        continue
                    end
                    if not v0.Parent then goto L40 end
                    if v0.Humanoid.Health > 0 then continue end
                    goto L40
                end
            else
                _tp(CFrame.new(2006.9261474609, 448.95666503906, 853.98284912109))
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Dark_Blade_V3"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.DarkBladev3 = a0
    end
}
v21 = "Text"
v22 = "Auto Dark Blade V3"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v17(function()
    while wait(Sec) do
        pcall(function()
            if _G.DarkBladev3 then
                if World2 then
                    if not GetBP("Dark Blade") then
                        replicated.Remotes.CommF_:InvokeServer("LoadItem", "Dark Blade")
                    end
                    local v0 = GetBP("Fist of Darkness")
                    if 1 >= v0 then
                        _G.AutoFarmChest = true
                    else
                        if not workspace.Enemies:FindFirstChild("Darkbeard") then
                            _tp(CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531))
                        else
                            if GetConnectionEnemies("Darkbeard") then
                                v0 = GetBP("Fist of Darkness")
                                if 1 <= v0 then
                                    while true do
                                        wait()
                                        _tp(CFrame.new(-5719.36376953125, 48.50590515136719, -782.9759521484375))
                                        if not _G.DarkBladev3 then break end
                                        v0 = Root.Position
                                        local v1 = CFrame.new(-5719.36376953125, 48.50590515136719, -782.9759521484375)
                                        if v0 ~= v1.Position then continue end
                                        break
                                        continue
                                        break
                                    end
                                    fireclickdetector(workspace.Map.GraveIsland.Mountain.Rocks.Button.ClickDetector)
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Midnight_Blade"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoEcBoss = a0
    end
}
v21 = "Text"
v22 = "Auto Midnight Blade"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(Sec) do
        local v1 = function()
            if _G.AutoEcBoss then
                local v0 = GetM("Ectoplasm")
                if 99 <= v0 then
                    replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 3)
                else
                    v0 = GetM("Ectoplasm")
                    if v0 <= 99 then
                        v0 = GetConnectionEnemies("Cursed Captain")
                        if v0 then
                            while true do
                                wait()
                                v9.Kill(v0, _G.AutoEcBoss)
                                if not _G.AutoEcBoss or not v0.Parent then goto L81 end
                                if v0.Humanoid.Health > 0 then continue end
                                goto L81
                                continue
                                goto L81
                            end
                        else
                            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
                            wait(0.5)
                            _tp(CFrame.new(916.928589, 181.092773, 33422))
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Darkbeard"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_Def_DarkCoat = a0
    end
}
v21 = "Text"
v22 = "Auto Darkbeard"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(0.1) do
        if not _G.Auto_Def_DarkCoat then continue end
        local v1 = function()
            local v0 = GetBP("Fist of Darkness")
            if v0 then
                local v1 = workspace.Enemies:FindFirstChild("Darkbeard")
            end
            if not v0 then
                _tp(CFrame.new(3677.08203125, 62.751937866211, -3144.8332519531))
            else
                if GetConnectionEnemies("Darkbeard") then
                    local v1 = GetConnectionEnemies("Darkbeard")
                    if not GetConnectionEnemies("Darkbeard") then goto L99 end
                    while true do
                        wait()
                        v9.Kill(v1, _G.Auto_Def_DarkCoat)
                        if _G.Auto_Def_DarkCoat == false then
                            goto L99
                            continue
                        end
                        if not v1.Parent then goto L99 end
                        if not (v1.Humanoid.Helath <= 0) then continue end
                        goto L99
                    end
                else
                    if not GetBP("Fist of Darkness") then
                        if not GetConnectionEnemies("Darkbeard") then
                            while true do
                                wait(0.1)
                                _G.AutoFarmChest = true
                                if not _G.Auto_Def_DarkCoat then break end
                                if GetBP("Fist of Darkness") then break end
                                if not GetConnectionEnemies("Darkbeard") then continue end
                                break
                                continue
                                break
                            end
                            _G.AutoFarmChest = false
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Unlocked_DonSwan"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_DonAcces = a0
    end
}
v21 = "Text"
v22 = "Auto Unlocked DonSwan"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v17(function()
    while true do
        if not wait(0.1) then break end
        if not _G.Auto_DonAcces then continue end
        pcall(function()
            local v0 = replicated.Remotes.CommF_:InvokeServer("GetUnlockables")
            if v0.FlamingoAccess == nil then
                if 1500 <= plr.Data.Level.Value then
                    v0 = {}
                    FruitPrice = v0
                    v0 = {}
                    FruitStore = v0
                    v0 = next
                    local v1 = replicated:WaitForChild("Remotes")
                    v1, v2 = v1.CommF_:InvokeServer("GetFruits")
                    for v6, v7 in v0, v1, v2 do
                        if 1000000 <= v7.Price then
                            table.insert(FruitPrice, v7.Name)
                        end
                    end
                    goto L34
                    for v6, v7 in pairs(replicated.Remotes.CommF_:InvokeServer("getInventoryFruits")) do
                        for v11, v12 in pairs(v7) do
            ::L57::
                            if v11 == "Name" then
                                table.insert(FruitStore, v12)
                            end
                        end
                        goto L57
                        replicated.Remotes.CommF_:InvokeServer("Cousin", "Buy")
                        for v11, v12 in pairs(FruitPrice) do
                            for v16, v17 in pairs(FruitStore) do
            ::L82::
                                if v12 == v17 then
                                    local v18 = replicated.Remotes.CommF_:InvokeServer("GetUnlockables")
                                    if v18.FlamingoAccess == nil then
                                        _G.StoreF = false
                                        if plr.Backpack:FindFirstChild(FruitStore) then
                                            replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "1")
                                            replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                                            replicated.Remotes.CommF_:InvokeServer("TalkTrevor", "3")
                                        else
                                            replicated.Remotes.CommF_:InvokeServer("LoadFruit", tostring(v12))
                                        end
                                    end
                                end
                            end
                            goto L82
                        end
                        goto L78
                        local v8 = replicated.Remotes.CommF_:InvokeServer("GetUnlockables")
                        if v8.FlamingoAccess ~= nil then
                            _G.StoreF = true
                            _G.Auto_DonAcces = false
                        end
                    end
                    goto L53
                end
            end
        end)
    end
end)
v17 = GRP_Quests_Rengoku_Sword
v19 = "AddToggle"
v19 = "Auto_Swan_Glasses"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_SwanGG = a0
    end
}
v21 = "Text"
v22 = "Auto Swan Glasses"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(0.2) then break end
        if not _G.Auto_SwanGG then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Don Swan")
            if v0 then
                while true do
                    wait()
                    v9.Kill(v0, _G.Auto_SwanGG)
                    if _G.Auto_SwanGG == false then
                        goto L40
                        continue
                    end
                    if not v0.Parent then goto L40 end
                    if v0.Humanoid.Health > 0 then continue end
                    goto L40
                end
            else
                _tp(CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875))
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Cavender + Twin Hooks + Bigmom"
v17 = v17(v17, v19)
GRP_Quests_Cavender_Twin_Hooks_Bigmom = v17
v17 = GRP_Quests_Cavender_Twin_Hooks_Bigmom
v19 = "AddToggle"
v19 = "Auto_Bigmom"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoBigmom = a0
    end
}
v21 = "Text"
v22 = "Auto Bigmom"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoBigmom then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Cake Queen")
            if GetConnectionEnemies("Cake Queen") then
                while true do
                    task.wait()
                    v9.Kill(v0, _G.AutoBigmom)
                    if not _G.AutoBigmom or not v0.Parent then goto L40 end
                    if v0.Humanoid.Health > 0 then continue end
                    goto L40
                    continue
                    goto L40
                end
            else
                _tp(CFrame.new(-709.3132934570312, 381.6005859375, -11011.396484375))
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Cavender_Twin_Hooks_Bigmom
v19 = "AddToggle"
v19 = "Auto_Canvendish_Sword"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_Cavender = a0
        ender = v
    end
}
v21 = "Text"
v22 = "Auto Canvendish Sword"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(Sec) do
        local v1 = function()
            if _G.Auto_Cavender then
                local v0 = GetConnectionEnemies("Beautiful Pirate")
                if GetConnectionEnemies("Beautiful Pirate") then
                    while true do
                        wait()
                        v9.Kill(v0, _G.Auto_Cavender)
                        if not _G.Auto_Cavender then goto L41 end
                        if not (v0.Humanoid.Health <= 0) then continue end
                        goto L41
                        continue
                        goto L41
                    end
                else
                    _tp(CFrame.new(5283.609375, 22.56223487854, -110.78285217285))
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Cavender_Twin_Hooks_Bigmom
v19 = "AddToggle"
v19 = "Auto_Twin_Hooks"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.TwinHook = a0
    end
}
v21 = "Text"
v22 = "Auto Twin Hooks"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(Sec) do
        local v1 = function()
            if _G.TwinHook then
                local v0 = GetConnectionEnemies("Captain Elephant")
                if v0 then
                    while true do
                        wait()
                        v9.Kill(v0, _G.TwinHook)
                        if not _G.TwinHook then goto L57 end
                        if not (v0.Humanoid.Health <= 0) then continue end
                        goto L57
                        continue
                        goto L57
                    end
                else
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
                    wait(0.2)
                    _tp(CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125))
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Cavender_Twin_Hooks_Bigmom
v19 = "AddToggle"
v19 = "Auto_Serpent_Bow"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoSerpentBow = a0
    end
}
v21 = "Text"
v22 = "Auto Serpent Bow"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    ::L1::
    while wait(Sec) do
        if not _G.AutoSerpentBow then continue end
        local v0 = GetConnectionEnemies("Hydra Leader")
        if GetConnectionEnemies("Hydra Leader") then
            while true do
                wait()
                v9.Kill(v0, _G.AutoSerpentBow)
                if not _G.AutoSerpentBow or not v0.Parent then goto L1 end
                if v0.Humanoid.Health > 0 then continue end
                goto L1
                continue
                goto L1
            end
            continue
        end
        _tp(CFrame.new(5821.89794921875, 1019.0950927734375, -73.71923065185547))
    end
end
v17(v18)
v17 = GRP_Quests_Cavender_Twin_Hooks_Bigmom
v19 = "AddToggle"
v19 = "Auto_Lei_Accessory"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoKilo = a0
    end
}
v21 = "Text"
v22 = "Auto Lei Accessory"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while wait(0.2) do
        if not _G.AutoKilo then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Kilo Admiral")
            if v0 then
                while true do
                    task.wait()
                    v9.Kill(v0, _G.AutoKilo)
                    if not _G.AutoKilo or not v0.Parent then goto L42 end
                    if not (v0.Humanoid.Health <= 0) then continue end
                    goto L42
                    continue
                    goto L42
                end
            else
                _tp(CFrame.new(2764.2233886719, 432.46154785156, -7144.4580078125))
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Buso/Aura Colours"
v17 = v17(v17, v19)
GRP_Quests_Buso_Aura_Colours = v17
v17 = GRP_Quests_Buso_Aura_Colours
v19 = "AddToggle"
v19 = "Auto_Teleport_Barista_Cousin"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Tp_MasterA = a0
    end
}
v21 = "Text"
v22 = "Auto Teleport Barista Cousin"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v17(function()
    while true do
        if not wait() then break end
        if not _G.Tp_MasterA then continue end
        pcall(function()
            for v3, v4 in pairs(replicated.NPCs:GetChildren()) do
                if v4.Name == "Barista Cousin" then
                    _tp(v4.HumanoidRootPart.CFrame)
                end
            end
            goto L8
        end)
    end
end)
v17 = GRP_Quests_Buso_Aura_Colours
v19 = "AddButton"
v19 = {
    [v20] = v21,
    [v20] = function()
        replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
    end
}
v20 = "Text"
v21 = "Buy Buso Colors"
v20 = "Func"
v17(v17, v19)
v17 = GRP_Quests_Buso_Aura_Colours
v19 = "AddToggle"
v19 = "Auto_Rainbow_Colors"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_Rainbow_Haki = a0
    end
}
v21 = "Text"
v22 = "Auto Rainbow Colors"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    local v1 = function()
        ::L1::
        while true do
            if not wait(Sec) then break end
            if not _G.Auto_Rainbow_Haki then continue end
            if plr.PlayerGui.Main.Quest.Visible == false then
                if _G.GetQFast then
                    if not (plr.PlayerGui.Main.Quest.Visible == false) then continue end
                    replicated.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
                    continue
                end
                Rainbow1 = CFrame.new(-11892.0703125, 930.57672119141, -8760.1591796875)
                if plr.Character.HumanoidRootPart.CFrame ~= Rainbow1 then
                    _tp(Rainbow1)
                    continue
                end
                if plr.Character.HumanoidRootPart.CFrame ~= Rainbow1 then continue end
                wait(1)
                replicated.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
                continue
            end
            if plr.PlayerGui.Main.Quest.Visible == true then
                if string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Stone") then
                    local v0 = GetConnectionEnemies("Stone")
                    if v0 then
                        while true do
                            wait()
                            v9.Kill(v0, _G.Auto_Rainbow_Haki)
                            if _G.Auto_Rainbow_Haki == false then
                                goto L1
                                continue
                            end
                            if v0.Humanoid.Health <= 0 or not v0.Parent then goto L1 end
                            if plr.PlayerGui.Main.Quest.Visible ~= false then continue end
                            goto L1
                        end
                        continue
                    end
                    _tp(CFrame.new(-1086.11621, 38.8425903, 6768.71436, 0.0231462717, -0.592676699, 0.805107772, 2.03251839e-05, 0.805323839, 0.592835128, -0.999732077, -0.0137055516, 0.0186523199))
                    continue
                end
            end
            if plr.PlayerGui.Main.Quest.Visible == true then
                if string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Hydra Leader") then
                    local v0 = GetConnectionEnemies("Hydra Leader")
                    if v0 then
                        while true do
                            task.wait()
                            v9.Kill(v0, _G.Auto_Rainbow_Haki)
                            if _G.Auto_Rainbow_Haki == false then
                                goto L1
                                continue
                            end
                            if v0.Humanoid.Health <= 0 or not v0.Parent then goto L1 end
                            if not (plr.PlayerGui.Main.Quest.Visible == false) then continue end
                            goto L1
                        end
                        continue
                    end
                    replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625))
                    local v1 = Vector3.new(5643.45263671875, 1013.0858154296875, -340.51025390625)
                    local v2 = CFrame.new(5821.89794921875, 1019.0950927734375, -73.71923065185547)
                    if plr.Character.HumanoidRootPart.CFrame.Position ~= v1 then continue end
                    _tp(v2)
                    continue
                end
            end
            if plr.PlayerGui.Main.Quest.Visible == true then
                if string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Kilo Admiral") then
                    local v0 = GetConnectionEnemies("Kilo Admiral")
                    if GetConnectionEnemies("Kilo Admiral") then
                        while true do
                            task.wait()
                            v9.Kill(v0, _G.Auto_Rainbow_Haki)
                            if _G.Auto_Rainbow_Haki == false then
                                goto L1
                                continue
                            end
                            if v0.Humanoid.Health <= 0 or not v0.Parent then goto L1 end
                            if plr.PlayerGui.Main.Quest.Visible ~= false then continue end
                            goto L1
                        end
                        continue
                    end
                    _tp(CFrame.new(2877.61743, 423.558685, -7207.31006, -0.989591599, 0, -0.143904909, 0, 1.00000012, 0, 0.143904924, 0, -0.989591479))
                    continue
                end
            end
            if plr.PlayerGui.Main.Quest.Visible == true then
                if string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Captain Elephant") then
                    local v0 = GetConnectionEnemies("Captain Elephant")
                    if v0 then
                        while true do
                            task.wait()
                            v9.Kill(v0, _G.Auto_Rainbow_Haki)
                            if _G.Auto_Rainbow_Haki == false then
                                goto L1
                                continue
                            end
                            if v0.Humanoid.Health <= 0 or not v0.Parent then goto L1 end
                            if plr.PlayerGui.Main.Quest.Visible ~= false then continue end
                            goto L1
                        end
                        continue
                    end
                    local v1 = Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375)
                    local v2 = CFrame.new(-13376.7578125, 433.28689575195, -8071.392578125)
                    if plr.Character.HumanoidRootPart.CFrame.Position ~= v1 then
                        replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
                        continue
                    end
                    if plr.Character.HumanoidRootPart.CFrame.Position ~= v1 then continue end
                    _tp(v2)
                    continue
                end
            end
            if not (plr.PlayerGui.Main.Quest.Visible == true) then continue end
            if not string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Beautiful Pirate") then continue end
            local v0 = GetConnectionEnemies("Captain Elephant")
            if v0 then
                while true do
                    task.wait()
                    v9.Kill(v0, _G.Auto_Rainbow_Haki)
                    if _G.Auto_Rainbow_Haki == false then
                        goto L1
                        continue
                    end
                    if v0.Humanoid.Health <= 0 or not v0.Parent then goto L1 end
                    if plr.PlayerGui.Main.Quest.Visible ~= false then continue end
                    goto L1
                end
                continue
            end
            replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5314.54638671875, 22.562219619750977, -127.06755065917969))
        end
    end
    pcall(v1)
end
v17(v18)
v17 = GRP_Quests_Buso_Aura_Colours
v19 = "AddToggle"
v19 = "Accept_Rainbow_Quest_Faster"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.GetQFast = a0
    end
}
v21 = "Text"
v22 = "Accept Rainbow Quest Faster"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Instinct / Observation"
v17 = v17(v17, v19)
GRP_Quests_Instinct_Observation = v17
v17 = GRP_Quests_Instinct_Observation
v19 = "AddToggle"
v19 = "Auto_Farm_Observation"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.obsFarm = a0
    end
}
v21 = "Text"
v22 = "Auto Farm Observation"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v17(function()
    while wait(0.2) do
        pcall(function()
            if _G.obsFarm then
                replicated.Remotes.CommE:FireServer("Ken", true)
                local v0 = plr:GetAttribute("KenDodgesLeft")
                if v0 == 0 then
                    KenTest = false
                else
                    v0 = plr:GetAttribute("KenDodgesLeft")
                    if 0 < v0 then
                        replicated.Remotes.CommE:FireServer("Ken", true)
                        KenTest = true
                    end
                end
            end
        end)
    end
end)
v17 = spawn
v17(function()
    while wait(0.2) do
        pcall(function()
            if _G.obsFarm then
                if World1 then
                    if workspace.Enemies:FindFirstChild("Galley Captain") then
                        if KenTest then
                            while true do
                                wait()
                                local v0 = plr.Character.HumanoidRootPart
                                local v1 = workspace.Enemies:FindFirstChild("Galley Captain")
                                v1 = v1.HumanoidRootPart.CFrame
                                local v2 = CFrame.new(3, 0, 0)
                                v0.CFrame = v1 * v2
                                if _G.obsFarm == false then
                                    goto L269
                                    continue
                                end
                                if not (KenTest == false) then continue end
                                goto L269
                            end
                            goto L269
                        end
                        while true do
                            wait()
                            local v0 = plr.Character.HumanoidRootPart
                            local v1 = workspace.Enemies:FindFirstChild("Galley Captain")
                            v1 = v1.HumanoidRootPart.CFrame
                            local v2 = CFrame.new(0, 50, 0)
                            v0.CFrame = v1 * v2
                            if _G.obsFarm == false then
                                goto L269
                                continue
                            end
                            if not KenTest then continue end
                            goto L269
                        end
                        goto L269
                    end
                    _tp(CFrame.new(5533.29785, 88.1079102, 4852.3916))
                else
                    if World2 then
                        if workspace.Enemies:FindFirstChild("Lava Pirate") then
                            if KenTest then
                                while true do
                                    wait()
                                    local v0 = plr.Character.HumanoidRootPart
                                    local v1 = workspace.Enemies:FindFirstChild("Lava Pirate")
                                    v1 = v1.HumanoidRootPart.CFrame
                                    local v2 = CFrame.new(3, 0, 0)
                                    v0.CFrame = v1 * v2
                                    if _G.obsFarm == false then
                                        goto L269
                                        continue
                                    end
                                    if not (KenTest == false) then continue end
                                    goto L269
                                end
                                goto L269
                            end
                            while true do
                                wait()
                                local v0 = plr.Character.HumanoidRootPart
                                local v1 = workspace.Enemies:FindFirstChild("Lava Pirate")
                                v1 = v1.HumanoidRootPart.CFrame
                                local v2 = CFrame.new(0, 50, 0)
                                v0.CFrame = v1 * v2
                                if _G.obsFarm == false then
                                    goto L269
                                    continue
                                end
                                if not KenTest then continue end
                                goto L269
                            end
                            goto L269
                        end
                        _tp(CFrame.new(-5478.39209, 15.9775667, -5246.9126))
                    else
                        if World3 then
                            if workspace.Enemies:FindFirstChild("Venomous Assailant") then
                                if KenTest then
                                    while true do
                                        wait()
                                        local v0 = _tp
                                        local v1 = workspace.Enemies:FindFirstChild("Venomous Assailant")
                                        v1 = v1.HumanoidRootPart.CFrame
                                        local v2 = CFrame.new(3, 0, 0)
                                        v0(v1 * v2)
                                        if _G.obsFarm == false then
                                            goto L269
                                            continue
                                        end
                                        if KenTest ~= false then continue end
                                        goto L269
                                    end
                                    goto L269
                                end
                                while true do
                                    wait()
                                    local v0 = _tp
                                    local v1 = workspace.Enemies:FindFirstChild("Venomous Assailant")
                                    v1 = v1.HumanoidRootPart.CFrame
                                    local v2 = CFrame.new(0, 50, 0)
                                    v0(v1 * v2)
                                    if _G.obsFarm == false then
                                        goto L269
                                        continue
                                    end
                                    if not KenTest then continue end
                                    goto L269
                                end
                            else
                                _tp(CFrame.new(4530.3540039063, 656.75695800781, -131.60952758789))
                            end
                        end
                    end
                end
            end
        end)
    end
end)
v17 = GRP_Quests_Instinct_Observation
v19 = "AddToggle"
v19 = "Auto_Observation_V2"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoKenVTWO = a0
    end
}
v21 = "Text"
v22 = "Auto Observation V2"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoKenVTWO then continue end
        local v1 = function()
            local v0 = CFrame.new(-12444.78515625, 332.40396118164, -7673.1806640625)
            local v1 = CFrame.new(-10920.125, 624.20275878906, -10266.995117188)
            local v2 = CFrame.new(-13277.568359375, 370.34185791016, -7821.1572265625)
            local v3 = CFrame.new(-13493.12890625, 318.89553833008, -8373.7919921875)
            if plr.PlayerGui.Main.Quest.Visible == true then
                if not string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Defeat 50 Forest Pirates") then goto L84 end
                local v4 = GetConnectionEnemies("Forest Pirate")
                if GetConnectionEnemies("Forest Pirate") then
                    while true do
                        wait()
                        v9.Kill(v4, _G.AutoKenVTWO)
                        if not _G.AutoKenVTWO or v4.Humanoid.Health <= 0 then goto L155 end
                        if not (plr.PlayerGui.Main.Quest.Visible == false) then continue end
                        goto L155
                        continue
                        goto L155
                    end
                    goto L155
                end
                _tp(v2)
            else
                if plr.PlayerGui.Main.Quest.Visible == true then
                    local v4 = GetConnectionEnemies("Captain Elephant")
                    if GetConnectionEnemies("Captain Elephant") then
                        while true do
                            wait()
                            v9.Kill(v4, _G.AutoKenVTWO)
                            if not _G.AutoKenVTWO or v4.Humanoid.Health <= 0 then goto L155 end
                            if not (plr.PlayerGui.Main.Quest.Visible == false) then continue end
                            goto L155
                            continue
                            goto L155
                        end
                        goto L155
                    end
                    _tp(v3)
                else
                    if plr.PlayerGui.Main.Quest.Visible == false then
                        replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                        wait(0.1)
                        replicated.Remotes.CommF_:InvokeServer("StartQuest", "CitizenQuest", 1)
                    end
                end
            end
            local v4 = replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
            if v4 == 2 then
                _tp(CFrame.new(-12513.51953125, 340.1137390136719, -9873.048828125))
            end
            v4 = plr.Backpack:FindFirstChild("Fruit Bowl")
            if v4 then
                local v5 = plr.Character:FindFirstChild("Fruit Bowl")
            end
            if v4 then
                if not GetBP("Fruit Bowl") then
                    if not GetBP("Apple") then
                        replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
                        for v8, v9 in pairs(workspace:GetDescendants()) do
                            if v9.Name == "Apple" then
                                local v10 = v9.Handle
                                local v11 = plr.Character.HumanoidRootPart.CFrame
                                local v12 = CFrame.new(0, 1, 10)
                                v10.CFrame = v11 * v12
                                wait()
                                firetouchinterest(plr.Character.HumanoidRootPart, v9.Handle, 0)
                                wait()
                            end
                        end
                        goto L218
                    else
                        if GetBP("Banana") then
                            if GetBP("Pineapple") then goto L347 end
                            _tp(CFrame.new(-712.8272705078125, 98.5770492553711, 5711.9541015625))
                            for v8, v9 in pairs(workspace:GetDescendants()) do
                                if v9.Name == "Pineapple" then
                                    local v10 = v9.Handle
                                    local v11 = plr.Character.HumanoidRootPart.CFrame
                                    local v12 = CFrame.new(0, 1, 10)
                                    v10.CFrame = v11 * v12
                                    wait()
                                    firetouchinterest(plr.Character.HumanoidRootPart, v9.Handle, 0)
                                    wait()
                                end
                            end
                            goto L273
                        else
                            _tp(CFrame.new(2286.0078125, 73.13391876220703, -7159.80908203125))
                            for v8, v9 in pairs(workspace:GetDescendants()) do
                                if v9.Name == "Banana" then
                                    local v10 = v9.Handle
                                    local v11 = plr.Character.HumanoidRootPart.CFrame
                                    local v12 = CFrame.new(0, 1, 10)
                                    v10.CFrame = v11 * v12
                                    wait()
                                    firetouchinterest(plr.Character.HumanoidRootPart, v9.Handle, 0)
                                    wait()
                                end
                            end
                            goto L317
                        end
                    end
                end
                local v5 = plr.Backpack:FindFirstChild("Banana")
                if v5 then
                    local v6 = plr.Backpack:FindFirstChild("Apple")
                end
                if not v5 then
                    local v7 = plr.Backpack:FindFirstChild("Pineapple")
                end
                if not v6 then
                    while true do
                        wait()
                        _tp(v0)
                        local v7 = _G.AutoKenVTWO
                        if not _G.AutoKenVTWO then
                            local v8 = plr.Character.HumanoidRootPart.CFrame
                            if plr.Character.HumanoidRootPart.CFrame ~= v0 then
                                v7 = false
                            end
                            if not true then goto L394 end
                            break
                        end
            ::L394::
                        if v7 then break end
                    end
                end
                if plr:FindFirstChild("Banana") then
                    if plr:FindFirstChild("Apple") then
                        if plr:FindFirstChild("Pineapple") then
                            wait()
                            _tp(v0)
                            if _G.AutoKenVTWO then v7 = _G.AutoKenVTWO; goto L434 end
                            local v8 = plr.Character.HumanoidRootPart.CFrame
                            if plr.Character.HumanoidRootPart.CFrame ~= v0 then
                                local v7 = false
                            end
            ::L434::
                            if not true then goto L417 end
                            replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                        end
                    end
                end
                local v8 = plr.Backpack:FindFirstChild("Fruit Bowl")
                if not v8 then
                    local v9 = plr.Character:FindFirstChild("Fruit Bowl")
                end
                if v8 then
                    if plr.Character.HumanoidRootPart.CFrame ~= v1 then
                        _tp(v1)
                    else
                        if plr.Character.HumanoidRootPart.CFrame == v1 then
                            replicated.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
                            wait(0.1)
                            replicated.Remotes.CommF_:InvokeServer("KenTalk2", "Buy")
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Instinct_Observation
v19 = "AddToggle"
v19 = "Auto_Done_Bartilo_Quest"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Bartilo_Quest = a0
    end
}
v21 = "Text"
v22 = "Auto Done Bartilo Quest"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Bartilo = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(0.1) then break end
        local v1 = function()
            if _G.Bartilo_Quest then
                if 850 <= Lv then
                    local v0 = plr.PlayerGui.Main.Quest
                    local v1 = replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
                    if v1 == 0 then
                        _G.Level = false
                        if v0.Visible == true then
                            if GetConnectionEnemies("Swan Pirate") then
                                v1 = GetConnectionEnemies(v3)
                                if not GetConnectionEnemies(v3) then goto L432 end
                                task.wait()
                                if string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Swan Pirate") then
                                    v9.Kill(v1, _G.Bartilo_Quest)
                                else
                                    replicated.Remotes.CommF_:InvokeServer("AbandonQuest")
                                end
                                if _G.Bartilo_Quest == false or not v1.Parent or v1.Humanoid.Health <= 0 or v0.Visible == false then goto L432 end
                                if v1:FindFirstChild("HumanoidRootPart") then goto L37 end
                                goto L432
                            end
                            _tp(CFrame.nee(970.369446, 142.653198, 1217.3667, 0.162079468, -4.85452638e-08, -0.986777723, 1.03357589e-08, 1, -4.74980872e-08, 0.986777723, -2.50063148e-09, 0.162079468))
                            goto L432
                        end
                        while true do
                            wait()
                            _tp(CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, 0, -0.998706102, 0, 1, 0, 0.998706102, 0, 0.050853312))
                            v1 = CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, 0, -0.998706102, 0, 1, 0, 0.998706102, 0, 0.050853312)
                            local v2 = plr.Character.HumanoidRootPart.Position
                            if (v1.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 20 then
                                break
                                continue
                            end
                            if not (_G.Bartilo_Quest == false) then continue end
                            break
                        end
                        v1 = CFrame.new(-461.533203, 72.3478546, 300.311096, 0.050853312, 0, -0.998706102, 0, 1, 0, 0.998706102, 0, 0.050853312)
                        if (v1.Position - plr.Character.HumanoidRootPart.Position).Magnitude > 1 then goto L432 end
                        replicated.Remotes.CommF_:InvokeServer("StartQuest", "BartiloQuest", 1)
                    else
                        v1 = replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
                        if v1 == 1 then
                            _G.Level = false
                            v1 = GetConnectionEnemies("Jeremy")
                            if v1 then
                                while true do
                                    task.wait()
                                    v9.Kill(v1, _G.Bartilo_Quest)
                                    if _G.Bartilo_Quest == false then
                                        goto L432
                                        continue
                                    end
                                    if not v1.Parent or v1.Humanoid.Health <= 0 or v0.Visible == false then goto L432 end
                                    if v1:FindFirstChild("HumanoidRootPart") then continue end
                                    goto L432
                                end
                                goto L432
                            end
                            _tp(CFrame.new(2158.97412, 449.056244, 705.411682, -0.754199564, -4.17389057e-09, -0.656645238, -4.47752875e-08, 1, 4.50709301e-08, 0.656645238, 6.3393955e-08, -0.754199564))
                        else
                            v1 = replicated.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
                            if v1 == 2 then
                                while true do
                                    wait()
                                    _tp(CFrame.new(-1830.83972, 10.5578213, 1680.60229, 0.979988456, -2.02152783e-08, -0.199054286, 2.20792113e-08, 1, 7.1442483e-09, 0.199054286, -1.13962431e-08, 0.979988456))
                                    v1 = CFrame.new(-1830.83972, 10.5578213, 1680.60229, 0.979988456, -2.02152783e-08, -0.199054286, 2.20792113e-08, 1, 7.1442483e-09, 0.199054286, -1.13962431e-08, 0.979988456)
                                    if (v1.Position - plr.Character.HumanoidRootPart.Position).Magnitude <= 1 then
                                        break
                                        continue
                                    end
                                    if _G.Bartilo_Quest ~= false then continue end
                                    break
                                end
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate1.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate2.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate3.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate4.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate5.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate6.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate7.CFrame
                                wait(0.5)
                                plr.Character.HumanoidRootPart.CFrame = workspace.Map.Dressrosa.BartiloPlates.Plate8.CFrame
                                wait(2.5)
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Instinct_Observation
v19 = "AddToggle"
v19 = "Auto_Done_Citizen_Quest"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.CitizenQuest = a0
    end
}
v21 = "Text"
v22 = "Auto Done Citizen Quest"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
CitizenQ = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        local v1 = function()
            if _G.CitizenQuest then
                if 1800 <= Lv then
                    local v0 = false
                end
                local v0 = true
                if not true then
                    local v1 = replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress")
                    if v1.KilledBandits == false then
                        v0 = false
                    end
                end
                if v0 then
                    if 1800 <= Lv then
                        local v1 = false
                    end
                    local v1 = true
                    if not true then
                        local v2 = replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress")
                        if v2.KilledBoss == false then
                            v1 = false
                        end
                    end
                    if not v1 then
                        local v2 = GetConnectionEnemies("Captain Elephant")
                        if plr.PlayerGui.Main.Quest.Visible then
                            if string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Captain Elephant") then
                                local v3 = plr.PlayerGui.Main.Quest.Visible
                                if plr.PlayerGui.Main.Quest.Visible == true then
                                    if v2 then
                                        while true do
                                            task.wait()
                                            v9.Kill(v2, _G.CitizenQuest)
                                            if _G.CitizenQuest == false then
                                                goto L299
                                                continue
                                            end
                                            if v2.Humanoid.Health <= 0 or not v2.Parent then goto L299 end
                                            if plr.PlayerGui.Main.Quest.Visible ~= false then continue end
                                            goto L299
                                        end
                                        goto L299
                                    end
                                    _tp(CFrame.new(-13374.889648438, 421.27752685547, -8225.208984375))
                                    goto L299
                                end
                            end
                        end
                        _tp(CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125))
                        local v3 = CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125)
                        if (v3.Position - plr.Character.HumanoidRootPart.Position).Magnitude > 4 then goto L299 end
                        wait(1.5)
                        replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                        goto L299
                    end
                    if 1800 > Lv then goto L299 end
                    local v2 = replicated.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
                    if v2 ~= 2 then goto L299 end
                    _tp(CFrame.new(-12512.138671875, 340.39279174805, -9872.8203125))
                else
                    if string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Forest Pirate") then
                        if not string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "50") or plr.PlayerGui.Main.Quest.Visible ~= true then goto L265 end
                        local v1 = GetConnectionEnemies("Forest Pirate")
                        if GetConnectionEnemies("Forest Pirate") then
                            while true do
                                task.wait()
                                v9.Kill(v1, _G.CitizenQuest)
                                if _G.CitizenQuest == false then
                                    goto L299
                                    continue
                                end
                                if not v1.Parent or v1.Humanoid.Health <= 0 then goto L299 end
                                if not (plr.PlayerGui.Main.Quest.Visible == false) then continue end
                                goto L299
                            end
                            goto L299
                        end
                        _tp(CFrame.new(-13206.452148438, 425.89199829102, -7964.5537109375))
                    else
                        _tp(CFrame.new(-12443.8671875, 332.40396118164, -7675.4892578125))
                        local v1 = Vector3.new(-12443.8671875, 332.40396118164, -7675.4892578125)
                        if (v1 - plr.Character.HumanoidRootPart.Position).Magnitude <= 30 then
                            wait(1.5)
                            replicated.Remotes.CommF_:InvokeServer("StartQuest", "CitizenQuest", 1)
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Instinct_Observation
v19 = "AddToggle"
v19 = "Auto_Training_Dummy"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.DummyMan = a0
    end
}
v21 = "Text"
v22 = "Auto Training Dummy"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Q = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.DummyMan then continue end
        local v1 = function()
            if plr.PlayerGui.Main.Quest.Visible == false then
                local v0 = replicated:WaitForChild("Remotes")
                v0 = v0:WaitForChild("CommF_")
                local v3 = { "ArenaTrainer" }
                v0:InvokeServer(unpack(v3))
            else
                local v0 = GetConnectionEnemies("Training Dummy")
                if v0 then
                    while true do
                        wait()
                        v9.Kill(v0, _G.DummyMan)
                        if not _G.DummyMan or not v0.Parent then goto L62 end
                        if v0.Humanoid.Health > 0 then continue end
                        goto L62
                        continue
                        goto L62
                    end
                else
                    _tp(CFrame.new(3688.005126953125, 12.746943473815918, 170.20953369140625))
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = "Quests"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Fighting Melee Styles"
v17 = v17(v17, v19)
GRP_Quests_Fighting_Melee_Styles = v17
v17 = GRP_Quests_Fighting_Melee_Styles
v19 = "AddToggle"
v19 = "Auto_Superhuman"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_SuperHuman = a0
    end
}
v21 = "Text"
v22 = "Auto Superhuman"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
SuperHuman = v17
v17 = spawn
v17(function()
    while wait(Sec) do
        pcall(function()
            if _G.Auto_SuperHuman then
                if plr:FindFirstChild("WeaponAssetCache") then
                    if not GetBP("Superhuman") then
                        local v2 = GetBP("Black Leg")
                        if v2 then
                            if GetBP("Black Leg") then
                                v2 = GetBP("Black Leg")
                                if v2.Level.Value < 299 then
                                    _G.Level = true
                                    goto L71
                                end
                            end
                            if not GetBP("Black Leg") then goto L71 end
                            v2 = GetBP("Black Leg")
                            if 300 > v2.Level.Value then goto L71 end
                            _G.Level = false
                        else
                            if 150000 <= v0 then
                                replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
                            end
                        end
                        v2 = GetBP("Electro")
                        if v2 then
                            if GetBP("Electro") then
                                v2 = GetBP("Electro")
                                if v2.Level.Value < 299 then
                                    _G.Level = true
                                    goto L115
                                end
                            end
                            if not GetBP("Electro") then goto L115 end
                            v2 = GetBP("Electro")
                            if 300 > v2.Level.Value then goto L115 end
                            _G.Level = false
                        else
                            if 500000 <= v0 then
                                replicated.Remotes.CommF_:InvokeServer("BuyElectro")
                            end
                        end
                        v2 = GetBP("Fishman Karate")
                        if v2 then
                            if GetBP("Fishman Karate") then
                                v2 = GetBP("Fishman Karate")
                                if v2.Level.Value < 299 then
                                    _G.Level = true
                                    goto L161
                                end
                            end
                            if not GetBP("Fishman Karate") then goto L161 end
                            v2 = GetBP("Fishman Karate")
                            if 300 > v2.Level.Value then goto L161 end
                            _G.Level = false
                        else
                            if 750000 <= v0 then
                                replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
                            end
                        end
                        v2 = GetBP("Dragon Claw")
                        if v2 then
                            if GetBP("Dragon Claw") then
                                v2 = GetBP("Dragon Claw")
                                if v2.Level.Value < 299 then
                                    _G.Level = true
                                    goto L207
                                end
                            end
                            if not GetBP("Dragon Claw") then goto L207 end
                            v2 = GetBP("Dragon Claw")
                            if 300 > v2.Level.Value then goto L207 end
                            _G.Level = false
                        else
                            if 1500 <= v1 then
                                replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
                            end
                        end
                        replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
                    end
                end
            end
        end)
    end
end)
v17 = GRP_Quests_Fighting_Melee_Styles
v19 = "AddToggle"
v19 = "Auto_DeathStep"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoDeathStep = a0
    end
}
v21 = "Text"
v22 = "Auto DeathStep"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
DeathStep = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoDeathStep then continue end
        local v1 = function()
            if plr:FindFirstChild("WeaponAssetCache") then
                if not GetBP("Death Step") then
                    if not GetBP("Black Leg") then
                        replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
                    end
                    if GetBP("Black Leg") then
                        local v0 = GetBP("Black Leg")
                        if 400 > v0.Level.Value then goto L44 end
                        replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
                        _G.Level = false
                    else
                        if GetBP("Black Leg") then
                            local v0 = GetBP("Black Leg")
                            if v0.Level.Value < 399 then
                                _G.Level = true
                            end
                        end
                    end
                    if not GetBP("Black Leg") then
                        local v0 = GetBP("Black Leg")
                        if 400 <= v0.Level.Value then goto L73 end
                    else
                        if workspace.Map.IceCastle.Hall.LibraryDoor.PhoeyuDoor.Transparency == 0 then
                            if GetBP("Library Key") then
                                while true do
                                    wait()
                                    _tp(CFrame.new(6371.2001953125, 296.63433837890625, -6841.18115234375))
                                    if not _G.AutoDeathStep then break end
                                    local v0 = Root.Position
                                    local v1 = CFrame.new(6371.2001953125, 296.63433837890625, -6841.18115234375)
                                    if v0 ~= v1.Position then continue end
                                    break
                                    continue
                                    break
                                end
                                local v0 = Root.CFrame
                                local v1 = CFrame.new(6371.2001953125, 296.63433837890625, -6841.18115234375)
                                if v0 ~= v1 then goto L190 end
                                replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
                            else
                                if not GetBP("Library Key") then
                                    local v0 = GetConnectionEnemies("Awakened Ice Admiral")
                                    if GetConnectionEnemies("Awakened Ice Admiral") then
                                        while true do
                                            wait()
                                            v9.Kill(v0, _G.AutoDeathStep)
                                            if not v0.Parent or v0.Humanoid.Health <= 0 or _G.AutoDeathStep == false or GetBP("Library Key") then goto L190 end
                                            if not GetBP("Death Step") then continue end
                                            goto L190
                                            continue
                                            goto L190
                                        end
                                    else
                                        _tp(CFrame.new(5668.9780273438, 28.519989013672, -6483.3520507813))
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Fighting_Melee_Styles
v19 = "AddToggle"
v19 = "Auto_Sharkman_Karate"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_SharkMan_Karate = a0
    end
}
v21 = "Text"
v22 = "Auto Sharkman Karate"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
SharkManV2 = v17
v17 = spawn
v18 = function()
    while wait(Sec) do
        if not _G.Auto_SharkMan_Karate then continue end
        local v1 = function()
            if plr:FindFirstChild("WeaponAssetCache") then
                if not GetBP("Sharkman Karate") then
                    if not GetBP("Fishman Karate") then
                        replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
                    end
                    if GetBP("Fishman Karate") then
                        local v0 = GetBP("Fishman Karate")
                        if 400 > v0.Level.Value then goto L45 end
                        replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
                        _G.Level = false
                    else
                        if GetBP("Fishman Karate") then
                            local v0 = GetBP("Fishman Karate")
                            if v0.Level.Value < 399 then
                                _G.Level = true
                            end
                        end
                    end
                    if not GetBP("Fishman Karate") then
                        local v0 = GetBP("Fishman Karate")
                        if 400 <= v0.Level.Value then goto L73 end
                    else
                        if GetBP("Water Key") then
                            local v0 = string.find
                            local v1 = replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
                            if not v0(v1, "keys") or not GetBP("Water Key") then goto L208 end
                            while true do
                                wait()
                                _tp(CFrame.new(-2604.6958, 239.432526, -10315.1982, 0.0425701365, 0, -0.999093413, 0, 1, 0, 0.999093413, 0, 0.0425701365))
                                if not _G.Auto_SharkMan_Karate then break end
                                v0 = Root.Position
                                v1 = CFrame.new(-2604.6958, 239.432526, -10315.1982, 0.0425701365, 0, -0.999093413, 0, 1, 0, 0.999093413, 0, 0.0425701365)
                                if v0 ~= v1.Position then continue end
                                break
                                continue
                                break
                            end
                            replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
                        else
                            if not GetBP("Water Key") then
                                local v0 = GetConnectionEnemies("Tide Keeper")
                                if GetConnectionEnemies("Tide Keeper") then
                                    while true do
                                        wait()
                                        v9.Kill(v0, _G.Auto_SharkMan_Karate)
                                        if not v0.Parent or v0.Humanoid.Health <= 0 or _G.Auto_SharkMan_Karate == false or GetBP("Water Key") then goto L208 end
                                        if not GetBP("Sharkman Karate") then continue end
                                        goto L208
                                        continue
                                        goto L208
                                    end
                                else
                                    _tp(CFrame.new(-3053.9814453125, 237.18954467773, -10145.0390625))
                                end
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = GRP_Quests_Fighting_Melee_Styles
v19 = "AddToggle"
v19 = "Auto_ElectricClaw"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_Electric_Claw = a0
    end
}
v21 = "Text"
v22 = "Auto ElectricClaw"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
ElectricClaw = v17
v17 = spawn
v17(function()
    while wait(Sec) do
        if not _G.Auto_Electric_Claw then continue end
        pcall(function()
            if plr:FindFirstChild("WeaponAssetCache") then
                if not GetBP("Electro") then
                    replicated.Remotes.CommF_:InvokeServer("BuyElectro")
                end
                if GetBP("Electro") then
                    local v0 = GetBP("Electro")
                    if 400 > v0.Level.Value then goto L56 end
                    v0 = replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw", "Start")
                    if v0 == nil then
                        notween(CFrame.new(-12548, 337, -7481))
                    end
                    replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
                else
                    if GetBP("Electro") then
                        local v0 = GetBP("Electro")
                        if v0.Level.Value < 400 then
                            while true do
                                _G.AutoFarm_Bone = true
                                wait()
                                if not _G.Auto_Electric_Claw then break end
                                if not GetBP("Electric Claw") then continue end
                                break
                                continue
                                break
                            end
                            _G.AutoFarm_Bone = false
                        end
                    end
                end
            end
        end)
    end
end)
v17 = GRP_Quests_Fighting_Melee_Styles
v19 = "AddToggle"
v19 = "Auto_DragonTalon"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.AutoDragonTalon = a0
    end
}
v21 = "Text"
v22 = "Auto DragonTalon"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
DragonTalon = v17
v17 = spawn
v17(function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoDragonTalon then continue end
        pcall(function()
            if plr:FindFirstChild("WeaponAssetCache") then
                if not GetBP("Dragon Claw") then
                    replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
                end
                if GetBP("Dragon Claw") then
                    local v0 = GetBP("Dragon Claw")
                    if 400 > v0.Level.Value then goto L51 end
                    replicated.Remotes.CommF_:InvokeServer("Bones", "Buy", 1, 1)
                    replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
                else
                    if GetBP("Dragon Claw") then
                        local v0 = GetBP("Dragon Claw")
                        if v0.Level.Value < 400 then
                            while true do
                                _G.AutoFarm_Bone = true
                                wait()
                                if not _G.AutoDragonTalon then break end
                                if not GetBP("Dragon Talon") then continue end
                                break
                                continue
                                break
                            end
                            _G.AutoFarm_Bone = false
                        end
                    end
                end
            end
        end)
    end
end)
v17 = GRP_Quests_Fighting_Melee_Styles
v19 = "AddToggle"
v19 = "Auto_Godhuman"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Auto_God_Human = a0
    end
}
v21 = "Text"
v22 = "Auto Godhuman"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
Godhuman = v17
v17 = spawn
v17(function()
    while wait() do
        pcall(function()
            if _G.Auto_God_Human then
                local v0 = replicated.Remotes.CommF_:InvokeServer("BuyGodhuman", true)
                if v0 ~= "Bring me 20 Fish Tails, 20 Magma Ore, 10 Dragon Scales and 10 Mystic Droplets." then
                    v0 = replicated.Remotes.CommF_:InvokeServer("BuyGodhuman", true)
                    if v0 == 3 then
                        return nil
                    end
                    replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
                else
                    v0 = GetM("Dragon Scale")
                    if v0 ~= false then
                        v0 = GetM("Dragon Scale")
                        if v0 < 10 then goto L123 end
                        v0 = GetM("Fish Tail")
                        if v0 ~= false then
                            v0 = GetM("Fish Tail")
                            if v0 >= 20 then
                                v0 = GetM("Mystic Droplet")
                                if v0 ~= false then
                                    v0 = GetM("Mystic Droplet")
                                    if v0 >= 10 then
                                        v0 = GetM("Magma Ore")
                                        if v0 ~= false then
                                            v0 = GetM("Magma Ore")
                                            if v0 >= 20 then goto L138 end
                                        end
                                        if World2 then
                                            Lv = 1175
                                            _G.Level = true
                                            goto L138
                                        end
                                        replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                                        goto L138
                                    end
                                end
                                if World2 then
                                    Lv = 1425
                                    _G.Level = true
                                    goto L138
                                end
                                replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                                goto L138
                            end
                        end
                        if World3 then
                            Lv = 1775
                            _G.Level = true
                            goto L138
                        end
                        replicated.Remotes.CommF_:InvokeServer("TravelZou")
                    else
                        if World3 then
                            Lv = 1575
                            _G.Level = true
                        else
                            replicated.Remotes.CommF_:InvokeServer("TravelZou")
                        end
                    end
                end
            end
        end)
    end
end)
v17 = GRP_Quests_Fighting_Melee_Styles
v19 = "AddToggle"
v19 = "Auto_SanguineArt"
v20 = {
    [v21] = v22,
    [v21] = v22,
    [v21] = function(a0)
        _G.Snaguine = a0
    end
}
v21 = "Text"
v22 = "Auto SanguineArt"
v21 = "Default"
v22 = false
v21 = "Callback"
v17 = v17(v17, v19, v20)
SanguineArt = v17
v17 = spawn
v18 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.Snaguine then continue end
        local v1 = function()
            if not GetBP("Sanguine Art") then
                replicated.Remotes.CommF_:InvokeServer("Sanguine Art")
            end
            if GetBP("Sanguine Art") then
                replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
            else
                local v0 = GetM("Leviathan Heart")
                if 1 <= v0 then
                    print("Completed!!")
                else
                    if World3 then
                        _G.DangerSc = "Lv Infinite"
                        _G.SailBoats = true
                    else
                        _G.SailBoats = false
                    end
                end
                v0 = GetM("Vampire Fang")
                if v0 <= 19 then
                    if World2 then
                        v0 = GetConnectionEnemies("Vampire")
                        if GetConnectionEnemies("Vampire") then
                            while true do
                                task.wait()
                                v9.Kill(v0, _G.Snaguine)
                                if not _G.Snaguine or v0.Humanoid.Health <= 0 then goto L99 end
                                if v0.Parent then continue end
                                goto L99
                                continue
                                goto L99
                            end
                            goto L99
                        end
                        _tp(CFrame.new(-6041.29248046875, 6.402710914611816, -1304.63330078125))
                    else
                        replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                    end
                end
                v0 = GetM("Vampire Fang")
                if 20 <= v0 then
                    v0 = GetM("Demonic Wisp")
                    if v0 <= 19 then
                        if World3 then
                            v0 = GetConnectionEnemies("Demonic Soul")
                            if GetConnectionEnemies("Demonic Soul") then
                                while true do
                                    task.wait()
                                    v9.Kill(v0, _G.Snaguine)
                                    if not _G.Snaguine or v0.Humanoid.Health <= 0 then goto L160 end
                                    if v0.Parent then continue end
                                    goto L160
                                    continue
                                    goto L160
                                end
                                goto L160
                            end
                            _tp(CFrame.new(-9495.6806640625, 453.58624267578125, 5977.3486328125))
                        else
                            replicated.Remotes.CommF_:InvokeServer("TravelZou")
                        end
                    end
                end
                v0 = GetM("Vampire Fang")
                if 20 <= v0 then
                    v0 = GetM("Demonic Wisp")
                    if 20 <= v0 then
                        v0 = GetM("Dark Fragment")
                        if v0 <= 1 then
                            if World2 then
                                if GetConnectionEnemies("Darkbeard") then
                                    while true do
                                        task.wait()
                                        v9.Kill(black, _G.Snaguine)
                                        if _G.Snaguine then
                                            goto L228
                                            continue
                                        end
                                        if black.Humanoid.Health <= 0 then goto L228 end
                                        if black.Parent then continue end
                                        goto L228
                                    end
                                    goto L228
                                end
                                _tp(CFrame.new(3798.4575195313, 13.826690673828, -3399.806640625))
                            else
                                replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v17(v18)
v17 = "Esp"
v17 = v14[v17]
v19 = "AddLeftGroupbox"
v19 = "Esp"
v17 = v17(v17, v19)
GRP_Esp_Esp = v17
v17 = function(a0)
    if a0 ~= nil then
        local v1 = false
    end
    return true
end
isnil = function(a0)
    if a0 ~= nil then
        local v1 = false
    end
    return true
end
v17 = function(a0)
    local v1 = math.floor
    local v2 = tonumber(a0)
    return v1(v2 + 0.5)
    return v1
end
v18 = math
v19 = "random"
v18 = v18[v19]
v19 = 1
v20 = 1000000
v18 = v18(v19, v20)
Number = v18
v18 = game
v20 = "Players"
v18 = v18:GetService(v20)
v18 = v18.LocalPlayer
v19 = game
v21 = "ReplicatedStorage"
v19 = v19:GetService(v21)
v20 = v18.Team
v21 = function()
    v0, v1 = game.Players:GetChildren()
    for v5, v6 in next, v0, v1 do
        local v8 = function()
            if not isnil(v6.Character) then
                if PlayerEsp then
                    local v0 = isnil(v6.Character.Head)
                    if not isnil(v6.Character.Head) then
                        local v1 = v6.Character.Head:FindFirstChild("NameEsp" .. Number)
                    end
                    if v0 then
                        if not v6.Character.Head:FindFirstChild("NameEsp" .. Number) then goto L196 end
                        local v1 = v6.Character.Head["NameEsp" .. Number].TextLabel
                        local v2 = v6.Name
                        local v3 = " | "
                        local v4 = v17(((v18.Character.Head.Position - v6.Character.Head.Position).Magnitude) / 3)
                        local v5 = " M\nHealth : "
                        local v6 = v17(v6.Character.Humanoid.Health * 100 / v6.Character.Humanoid.MaxHealth)
                        v1.Text = v2 .. v3 .. v4 .. v5 .. v6 .. "%"
                        goto L196
                    end
                    local v1 = Instance.new("BillboardGui", v6.Character.Head)
                    v1.Name = "NameEsp" .. Number
                    v1.ExtentsOffset = Vector3.new(0, 1, 0)
                    v1.Size = UDim2.new(1, 200, 1, 30)
                    v1.Adornee = v6.Character.Head
                    v1.AlwaysOnTop = true
                    local v2 = Instance.new("TextLabel", v1)
                    v2.Font = Enum.Font.Code
                    v2.FontSize = "Size14"
                    v2.TextWrapped = true
                    local v3 = v6.Name
                    local v4 = " \n"
                    local v5 = v17(((v18.Character.Head.Position - v6.Character.Head.Position).Magnitude) / 3)
                    v2.Text = v3 .. v4 .. v5 .. " M"
                    v2.Size = UDim2.new(1, 0, 1, 0)
                    v2.TextYAlignment = "Top"
                    v2.BackgroundTransparency = 1
                    v2.TextStrokeTransparency = 0.5
                    if v6.Team == v20 then
                        v2.TextColor3 = Color3.new(0, 0, 254)
                        goto L196
                    end
                    v2.TextColor3 = Color3.new(255, 0, 0)
                else
                    if v6.Character.Head:FindFirstChild("NameEsp" .. Number) then
                        local v0 = v6.Character.Head:FindFirstChild("NameEsp" .. Number)
                        v0:Destroy()
                    end
                end
            end
        end
        pcall(v8)
    end
    goto L9
end
EspPly = v21
v21 = function()
    v0, v1 = workspace._WorldOrigin.Locations:GetChildren()
    for v5, v6 in next, v0, v1 do
        local v8 = function()
            if IslandESP then
                if v6.Name == "Sea" then goto L119 end
                if v6:FindFirstChild("NameEsp") then
                    local v0 = v6.NameEsp.TextLabel
                    local v1 = v6.Name
                    local v2 = "   \n"
                    local v3 = v17(((v18.Character.Head.Position - v6.Position).Magnitude) / 3)
                    v0.Text = v1 .. v2 .. v3 .. " M"
                    goto L119
                end
                local v0 = Instance.new("BillboardGui", v6)
                v0.Name = "NameEsp"
                v0.ExtentsOffset = Vector3.new(0, 1, 0)
                v0.Size = UDim2.new(1, 200, 1, 30)
                v0.Adornee = v6
                v0.AlwaysOnTop = true
                local v1 = Instance.new("TextLabel", v0)
                v1.Font = Enum.Font.Code
                v1.FontSize = "Size14"
                v1.TextWrapped = true
                v1.Size = UDim2.new(1, 0, 1, 0)
                v1.TextYAlignment = "Top"
                v1.BackgroundTransparency = 1
                v1.TextStrokeTransparency = 0.5
                v1.TextColor3 = Color3.fromRGB(98, 252, 252)
                local v2 = v6.Name
                local v3 = "   \n"
                local v4 = v17(((v18.Character.Head.Position - v6.Position).Magnitude) / 3)
                v1.Text = v2 .. v3 .. v4 .. " M"
            else
                if v6:FindFirstChild("NameEsp") then
                    local v0 = v6:FindFirstChild("NameEsp")
                    v0:Destroy()
                end
            end
        end
        pcall(v8)
    end
    goto L10
end
LocationEsp = v21
v21 = function()
    v0, v1 = workspace:GetChildren()
    for v5, v6 in next, v0, v1 do
        local v8 = function()
            if DevilFruitESP then
                if not string.find(v6.Name, "Fruit") then goto L151 end
                if v6.Handle:FindFirstChild("NameEsp" .. Number) then
                    local v0 = v6.Handle["NameEsp" .. Number].TextLabel
                    local v1 = "["
                    local v2 = v6.Name
                    local v3 = "]"
                    local v4 = "   \n"
                    local v5 = v17(((v18.Character.Head.Position - v6.Handle.Position).Magnitude) / 3)
                    v0.Text = v1 .. v2 .. v3 .. v4 .. v5 .. " M"
                    goto L151
                end
                local v0 = Instance.new("BillboardGui", v6.Handle)
                v0.Name = "NameEsp" .. Number
                v0.ExtentsOffset = Vector3.new(0, 1, 0)
                v0.Size = UDim2.new(1, 200, 1, 30)
                v0.Adornee = v6.Handle
                v0.AlwaysOnTop = true
                local v1 = Instance.new("TextLabel", v0)
                v1.Font = Enum.Font.Code
                v1.FontSize = "Size14"
                v1.TextWrapped = true
                v1.Size = UDim2.new(1, 0, 1, 0)
                v1.TextYAlignment = "Top"
                v1.BackgroundTransparency = 1
                v1.TextStrokeTransparency = 0.5
                v1.TextColor3 = Color3.fromRGB(255, 255, 255)
                local v2 = v6.Name
                local v3 = " \n"
                local v4 = v17(((v18.Character.Head.Position - v6.Handle.Position).Magnitude) / 3)
                v1.Text = v2 .. v3 .. v4 .. " M"
            else
                if v6:FindFirstChild("Handle") then
                    if v6.Handle:FindFirstChild("NameEsp" .. Number) then
                        local v0 = v6.Handle:FindFirstChild("NameEsp" .. Number)
                        v0:Destroy()
                    end
                end
            end
        end
        pcall(v8)
    end
    goto L8
end
DevEsp = v21
v21 = function()
    for v3, v4 in pairs(workspace:GetChildren()) do
        local v6 = function()
            if v4.Name ~= "Flower2" then
                if v4.Name ~= "Flower1" then goto L161 end
            else
                if FlowerESP then
                    if v4:FindFirstChild("NameEsp" .. Number) then
                        local v0 = v4["NameEsp" .. Number].TextLabel
                        local v1 = v4.Name
                        local v2 = "   \n"
                        local v3 = v17(((v18.Character.Head.Position - v4.Position).Magnitude) / 3)
                        v0.Text = v1 .. v2 .. v3 .. " M"
                        goto L161
                    end
                    local v0 = Instance.new("BillboardGui", v4)
                    v0.Name = "NameEsp" .. Number
                    v0.ExtentsOffset = Vector3.new(0, 1, 0)
                    v0.Size = UDim2.new(1, 200, 1, 30)
                    v0.Adornee = v4
                    v0.AlwaysOnTop = true
                    local v1 = Instance.new("TextLabel", v0)
                    v1.Font = Enum.Font.Code
                    v1.FontSize = "Size14"
                    v1.TextWrapped = true
                    v1.Size = UDim2.new(1, 0, 1, 0)
                    v1.TextYAlignment = "Top"
                    v1.BackgroundTransparency = 1
                    v1.TextStrokeTransparency = 0.5
                    v1.TextColor3 = Color3.fromRGB(88, 214, 252)
                    if v4.Name == "Flower1" then
                        local v2 = "Blue Flower"
                        local v3 = " \n"
                        local v4 = v17(((v18.Character.Head.Position - v4.Position).Magnitude) / 3)
                        v1.Text = v2 .. v3 .. v4 .. " M"
                        goto L161
                    end
                    if v4.Name ~= "Flower2" then goto L161 end
                    local v2 = "Red Flower"
                    local v3 = " \n"
                    local v4 = v17(((v18.Character.Head.Position - v4.Position).Magnitude) / 3)
                    v1.Text = v2 .. v3 .. v4 .. " M"
                else
                    if v4:FindFirstChild("NameEsp" .. Number) then
                        local v0 = v4:FindFirstChild("NameEsp" .. Number)
                        v0:Destroy()
                    end
                end
            end
        end
        pcall(v6)
    end
    goto L7
end
flowerEsp = v21
v21 = function()
    for v3, v4 in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
        local v6 = function()
            if EspEventIsland then
                if v4.Name ~= "Mirage Island" then
                    if v4.Name ~= "Prehistoric Island" then
                        if v4.Name ~= "Kitsune Island" then goto L126 end
                    end
                end
                if v4:FindFirstChild("NameEsp") then
                    local v0 = v4.NameEsp.TextLabel
                    local v1 = v4.Name
                    local v2 = "   \n"
                    local v3 = v17(((v18.Character.Head.Position - v4.Position).Magnitude) / 3)
                    v0.Text = v1 .. v2 .. v3 .. " M"
                    goto L126
                end
                local v0 = Instance.new("BillboardGui", v4)
                v0.Name = "NameEsp"
                v0.ExtentsOffset = Vector3.new(0, 1, 0)
                v0.Size = UDim2.new(1, 200, 1, 30)
                v0.Adornee = v4
                v0.AlwaysOnTop = true
                local v1 = Instance.new("TextLabel", v0)
                v1.Font = "Code"
                v1.FontSize = "Size14"
                v1.TextWrapped = true
                v1.Size = UDim2.new(1, 0, 1, 0)
                v1.TextYAlignment = "Top"
                v1.BackgroundTransparency = 1
                v1.TextStrokeTransparency = 0.5
                v1.TextColor3 = Color3.fromRGB(80, 245, 245)
                local v2 = v4.Name
                local v3 = "   \n"
                local v4 = v17(((v18.Character.Head.Position - v4.Position).Magnitude) / 3)
                v1.Text = v2 .. v3 .. v4 .. " M"
            else
                if v4:FindFirstChild("NameEsp") then
                    local v0 = v4:FindFirstChild("NameEsp")
                    v0:Destroy()
                end
            end
        end
        pcall(v6)
    end
    goto L9
end
EventIslandEsp = v21
v21 = function()
    local v0 = workspace.Map:FindFirstChild("MysticIsland")
    for v4, v5 in pairs(v0:GetDescendants()) do
        local v7 = function()
            if ESPGear then
                if v5.Name ~= "Part" or v5.Material ~= Enum.Material.Neon then goto L125 end
                if v5:FindFirstChild("NameEsp") then
                    local v0 = v5.NameEsp.TextLabel
                    local v1 = "Gear"
                    local v2 = "   \n"
                    local v3 = v17(((v18.Character.Head.Position - v5.Position).Magnitude) / 3)
                    v0.Text = v1 .. v2 .. v3 .. " M"
                    goto L125
                end
                local v0 = Instance.new("BillboardGui", v5)
                v0.Name = "NameEsp"
                v0.ExtentsOffset = Vector3.new(0, 1, 0)
                v0.Size = UDim2.new(1, 200, 1, 30)
                v0.Adornee = v5
                v0.AlwaysOnTop = true
                local v1 = Instance.new("TextLabel", v0)
                v1.Font = "Code"
                v1.FontSize = "Size14"
                v1.TextWrapped = true
                v1.Size = UDim2.new(1, 0, 1, 0)
                v1.TextYAlignment = "Top"
                v1.BackgroundTransparency = 1
                v1.TextStrokeTransparency = 0.5
                v1.TextColor3 = Color3.fromRGB(80, 245, 245)
                local v2 = "Gear"
                local v3 = "   \n"
                local v4 = v17(((v18.Character.Head.Position - v5.Position).Magnitude) / 3)
                v1.Text = v2 .. v3 .. v4 .. " M"
            else
                if v5:FindFirstChild("NameEsp") then
                    local v0 = v5:FindFirstChild("NameEsp")
                    v0:Destroy()
                end
            end
        end
        pcall(v7)
    end
    goto L11
end
gearEsp = v21
v21 = function()
    if advanEsp then
        for v3, v4 in pairs(v19.NPCs:GetChildren()) do
            if v4.Name == "Advanced Fruit Dealer" then
                if not workspace:FindFirstChild("Adv") then
                    Adv = Instance.new("Part")
                    Adv.Name = "Adv"
                    Adv.Transparency = 1
                    Adv.Size = Vector3.new(1, 1, 1)
                    Adv.Anchored = true
                    Adv.CanCollide = false
                    Adv.Parent = workspace
                    Adv.CFrame = v4.HumanoidRootPart.CFrame
                else
                    if workspace:FindFirstChild("Adv") then
                        if Adv:FindFirstChild("NameEsp") then
                            local v5 = Adv.NameEsp.TextLabel
                            local v6 = v4.Name
                            local v7 = "   \n"
                            local v8 = v17(((v18.Character.Head.Position - v4.HumanoidRootPart.Position).Magnitude) / 3)
                            v5.Text = v6 .. v7 .. v8 .. " M"
                        else
                            local v5 = Instance.new("BillboardGui", Adv)
                            v5.Name = "NameEsp"
                            v5.ExtentsOffset = Vector3.new(0, 1, 0)
                            v5.Size = UDim2.new(1, 200, 1, 30)
                            v5.Adornee = Adv
                            v5.AlwaysOnTop = true
                            local v6 = Instance.new("TextLabel", v5)
                            v6.Font = "Code"
                            v6.FontSize = "Size14"
                            v6.TextWrapped = true
                            v6.Size = UDim2.new(1, 0, 1, 0)
                            v6.TextYAlignment = "Top"
                            v6.BackgroundTransparency = 1
                            v6.TextStrokeTransparency = 0.5
                            v6.TextColor3 = Color3.fromRGB(80, 245, 245)
                            local v7 = v4.Name
                            local v8 = "   \n"
                            local v9 = v17(((v18.Character.Head.Position - v4.HumanoidRootPart.Position).Magnitude) / 3)
                            v6.Text = v7 .. v8 .. v9 .. " M"
                        end
                    end
                end
            end
        end
        goto L12
    else
        if workspace:FindFirstChild("Adv") then
            local v0 = workspace:FindFirstChild("Adv")
            v0:Destroy()
        end
    end
end
AdvanFruitEsp = v21
v21 = function()
    if ColorEsp then
        for v3, v4 in pairs(v19.NPCs:GetChildren()) do
            if v4.Name == "Barista Cousin" then
                if not workspace:FindFirstChild("Gay") then
                    Gay = Instance.new("Part")
                    Gay.Name = "Gay"
                    Gay.Transparency = 1
                    Gay.Size = Vector3.new(1, 1, 1)
                    Gay.Anchored = true
                    Gay.CanCollide = false
                    Gay.Parent = workspace
                    Gay.CFrame = v4.HumanoidRootPart.CFrame
                else
                    if workspace:FindFirstChild("Gay") then
                        if Gay:FindFirstChild("NameEsp") then
                            local v5 = Gay.NameEsp.TextLabel
                            local v6 = v4.Name
                            local v7 = "   \n"
                            local v8 = v17(((v18.Character.Head.Position - v4.HumanoidRootPart.Position).Magnitude) / 3)
                            v5.Text = v6 .. v7 .. v8 .. " M"
                        else
                            local v5 = Instance.new("BillboardGui", Gay)
                            v5.Name = "NameEsp"
                            v5.ExtentsOffset = Vector3.new(0, 1, 0)
                            v5.Size = UDim2.new(1, 200, 1, 30)
                            v5.Adornee = Gay
                            v5.AlwaysOnTop = true
                            local v6 = Instance.new("TextLabel", v5)
                            v6.Font = "Code"
                            v6.FontSize = "Size14"
                            v6.TextWrapped = true
                            v6.Size = UDim2.new(1, 0, 1, 0)
                            v6.TextYAlignment = "Top"
                            v6.BackgroundTransparency = 1
                            v6.TextStrokeTransparency = 0.5
                            v6.TextColor3 = Color3.fromRGB(80, 245, 245)
                            local v7 = v4.Name
                            local v8 = "   \n"
                            local v9 = v17(((v18.Character.Head.Position - v4.HumanoidRootPart.Position).Magnitude) / 3)
                            v6.Text = v7 .. v8 .. v9 .. " M"
                        end
                    end
                end
            end
        end
        goto L11
    else
        if workspace:FindFirstChild("Gay") then
            local v0 = workspace:FindFirstChild("Gay")
            v0:Destroy()
        end
    end
end
HakiClorEsp = v21
v21 = function()
    if LegenS then
        for v3, v4 in pairs(v19.NPCs:GetChildren()) do
            if v4.Name == "Legendary Sword Dealer" then
                if not workspace:FindFirstChild("Lgd") then
                    Lgd = Instance.new("Part")
                    Lgd.Name = "Lgd"
                    Lgd.Transparency = 1
                    Lgd.Size = Vector3.new(1, 1, 1)
                    Lgd.Anchored = true
                    Lgd.CanCollide = false
                    Lgd.Parent = workspace
                    Lgd.CFrame = v4.HumanoidRootPart.CFrame
                else
                    if workspace:FindFirstChild("Lgd") then
                        if Lgd:FindFirstChild("NameEsp") then
                            local v5 = Lgd.NameEsp.TextLabel
                            local v6 = v4.Name
                            local v7 = "   \n"
                            local v8 = v17(((v18.Character.Head.Position - v4.HumanoidRootPart.Position).Magnitude) / 3)
                            v5.Text = v6 .. v7 .. v8 .. " M"
                        else
                            local v5 = Instance.new("BillboardGui", Lgd)
                            v5.Name = "NameEsp"
                            v5.ExtentsOffset = Vector3.new(0, 1, 0)
                            v5.Size = UDim2.new(1, 200, 1, 30)
                            v5.Adornee = Lgd
                            v5.AlwaysOnTop = true
                            local v6 = Instance.new("TextLabel", v5)
                            v6.Font = "Code"
                            v6.FontSize = "Size14"
                            v6.TextWrapped = true
                            v6.Size = UDim2.new(1, 0, 1, 0)
                            v6.TextYAlignment = "Top"
                            v6.BackgroundTransparency = 1
                            v6.TextStrokeTransparency = 0.5
                            v6.TextColor3 = Color3.fromRGB(80, 245, 245)
                            local v7 = v4.Name
                            local v8 = "   \n"
                            local v9 = v17(((v18.Character.Head.Position - v4.HumanoidRootPart.Position).Magnitude) / 3)
                            v6.Text = v7 .. v8 .. v9 .. " M"
                        end
                    end
                end
            end
        end
        goto L12
    else
        if workspace:FindFirstChild("Lgd") then
            local v0 = workspace:FindFirstChild("Lgd")
            v0:Destroy()
        end
    end
end
LegenSword = v21
v21 = function()
    if ChestESP then
        local v0 = game:GetService("CollectionService")
        v0 = v0:GetTagged("_ChestTagged")
        for v4, v5 in ipairs(v0) do
            local v7 = function()
                local v0 = v5:GetPivot()
                v0 = (v0.Position - v18.Character.Head.Position).Magnitude
                local v1 = v5:GetFullName()
                v1:gsub("[^%w_]", "_")
                v1 = v5:FindFirstChild("ChestEspAttachment")
                if not v1 then
                    local v2 = Instance.new("Attachment")
                    v2.Name = "ChestEspAttachment"
                    v2.Parent = v5
                    v2.Position = Vector3.new(0, 3, 0)
                    local v3 = Instance.new("BillboardGui")
                    v3.Name = "NameEsp"
                    v3.Size = UDim2.new(0, 200, 0, 30)
                    v3.Adornee = v2
                    v3.ExtentsOffset = Vector3.new(0, 1, 0)
                    v3.AlwaysOnTop = true
                    v3.Parent = v2
                    local v4 = Instance.new("TextLabel")
                    v4.Font = Enum.Font.Code
                    v4.TextSize = 14
                    v4.TextWrapped = true
                    v4.Size = UDim2.new(1, 0, 1, 0)
                    v4.TextYAlignment = Enum.TextYAlignment.Top
                    v4.BackgroundTransparency = 1
                    v4.TextStrokeTransparency = 0.5
                    v4.TextColor3 = Color3.fromRGB(80, 245, 245)
                    v4.Parent = v3
                end
                if not v1 then v2 = v1; goto L99 end
                ::L99::
                local v2 = v1:FindFirstChild("NameEsp")
                if v1:FindFirstChild("NameEsp") then
                    local v3 = math.floor(v0 / 3)
                    local v4 = v2.TextLabel
                    local v5 = string.format
                    local v6 = "[%s] %d M"
                    local v7 = v5.Name:gsub("Label", "")
                    v4.Text = v5(v6, v7, v3)
                end
            end
            pcall(v7)
        end
        goto L16
    else
        local v0 = ipairs
        local v1 = game:GetService("CollectionService")
        for v3, v4 in v0(v1:GetTagged("_ChestTagged")) do
            local v5 = v4:FindFirstChild("ChestEspAttachment")
            if v5 then
                v5:Destroy()
            end
        end
        goto L35
    end
end
ChestEsp = v21
v21 = function()
    if BerryEsp then
        local v0 = game:GetService("CollectionService")
        v0 = v0:GetTagged("BerryBush")
        for v4, v5 in ipairs(v0) do
            local v7 = function()
                local v0 = v5.Parent:GetPivot().Position
                for v4, v5 in pairs(v5:GetAttributes()) do
                ::L12::
                    if v5 then
                        local v6 = "BerryEspPart_"
                        local v7 = v5
                        local v8 = "_"
                        local v9 = tostring(v0)
                        v6 = v6 .. v7 .. v8 .. v9
                        v7 = workspace:FindFirstChild(v6 .. v7 .. v8 .. v9)
                        if not v7 then
                            v8 = Instance.new("Part")
                            v7 = v8
                            v8.Name = v6
                            v7.Transparency = 1
                            v7.Size = Vector3.new(1, 1, 1)
                            v7.Anchored = true
                            v7.CanCollide = false
                            v7.Parent = workspace
                            v7.CFrame = CFrame.new(v0)
                        end
                        if not v7:FindFirstChild("NameEsp") then
                            v8 = Instance.new("BillboardGui", v7)
                            v8.Name = "NameEsp"
                            v8.ExtentsOffset = Vector3.new(0, 1, 0)
                            v8.Size = UDim2.new(0, 200, 0, 30)
                            v8.Adornee = v7
                            v8.AlwaysOnTop = true
                            v9 = Instance.new("TextLabel", v8)
                            v9.Font = Enum.Font.Code
                            v9.TextSize = 14
                            v9.TextWrapped = true
                            v9.Size = UDim2.new(1, 0, 1, 0)
                            v9.TextYAlignment = Enum.TextYAlignment.Top
                            v9.BackgroundTransparency = 1
                            v9.TextStrokeTransparency = 0.5
                            v9.TextColor3 = Color3.fromRGB(80, 245, 245)
                        end
                        v8 = v7:FindFirstChild("NameEsp")
                        if v8 then
                            local v10 = v8.TextLabel
                            local v11 = "["
                            local v12 = v5
                            local v13 = "]"
                            local v14 = " "
                            local v15 = math.round(v9)
                            v10.Text = v11 .. v12 .. v13 .. v14 .. v15 .. " M"
                        end
                    end
                end
                goto L12
            end
            pcall(v7)
        end
        goto L16
    else
        for v3, v4 in ipairs(workspace:GetChildren()) do
            local v5 = v4:IsA("Part")
            if v5 then
                v5 = v4.Name
                v5 = v5:match("BerryEspPart_.*")
                if v5 then
                    v4:Destroy()
                end
            end
        end
        goto L31
    end
end
berriesEsp = v21
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Berry"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        BerryEsp = a0
        if a0 then
            task.spawn(function()
                while true do
                    if not BerryEsp then break end
                    berriesEsp()
                    task.wait()
                end
            end)
        else
            for v4, v5 in ipairs(workspace:GetChildren()) do
                if v5:IsA("Part") then
                    if v5.Name:match("BerryEspPart_.*") then
                        v5:Destroy()
                    end
                end
            end
            goto L15
        end
    end
}
v25 = "Text"
v26 = "Esp Berry"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Player"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        PlayerEsp = a0
        if a0 then
            task.spawn(function()
                while true do
                    if not PlayerEsp then break end
                    EspPly()
                    task.wait()
                end
            end)
        else
            local v1 = next
            v2, v3 = game.Players:GetChildren()
            for v7, v8 in v1, v2, v3 do
                local v10 = function()
                    if not isnil(v8.Character) then
                        if not isnil(v8.Character.Head) then
                            if v8.Character.Head:FindFirstChild("NameEsp" .. Number) then
                                local v0 = v8.Character.Head:FindFirstChild("NameEsp" .. Number)
                                v0:Destroy()
                            end
                        end
                    end
                end
                pcall(v10)
            end
            goto L18
        end
    end
}
v25 = "Text"
v26 = "Esp Player"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Chest"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        ChestESP = a0
        if a0 then
            task.spawn(function()
                while true do
                    if not ChestESP then break end
                    ChestEsp()
                    task.wait()
                end
            end)
        else
            local v1 = ipairs
            local v2 = game:GetService("CollectionService")
            for v4, v5 in v1(v2:GetTagged("_ChestTagged")) do
                local v6 = v5:FindFirstChild("ChestEspAttachment")
                if v5:FindFirstChild("ChestEspAttachment") then
                    v6:Destroy()
                end
            end
            goto L19
        end
    end
}
v25 = "Text"
v26 = "Esp Chest"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Fruit"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        DevilFruitESP = a0
        if a0 then
            task.spawn(function()
                while DevilFruitESP do
                    DevEsp()
                    task.wait()
                end
            end)
        else
            local v1 = next
            v2, v3 = workspace:GetChildren()
            for v7, v8 in v1, v2, v3 do
                local v10 = function()
                    if v8:FindFirstChild("Handle") then
                        if v8.Handle:FindFirstChild("NameEsp" .. Number) then
                            local v0 = v8.Handle:FindFirstChild("NameEsp" .. Number)
                            v0:Destroy()
                        end
                    end
                end
                pcall(v10)
            end
            goto L18
        end
    end
}
v25 = "Text"
v26 = "Esp Fruit"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Island"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        IslandESP = a0
        if a0 then
            task.spawn(function()
                while true do
                    if not IslandESP then break end
                    LocationEsp()
                    task.wait()
                end
            end)
        else
            local v1 = next
            v2, v3 = workspace._WorldOrigin.Locations:GetChildren()
            for v7, v8 in v1, v2, v3 do
                local v10 = function()
                    if v8:FindFirstChild("NameEsp") then
                        local v0 = v8:FindFirstChild("NameEsp")
                        v0:Destroy()
                    end
                end
                pcall(v10)
            end
            goto L20
        end
    end
}
v25 = "Text"
v26 = "Esp Island"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Flower"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        FlowerESP = a0
        if a0 then
            task.spawn(function()
                while FlowerESP do
                    flowerEsp()
                    task.wait()
                end
            end)
        else
            for v4, v5 in pairs(workspace:GetChildren()) do
                local v7 = function()
                    if v5.Name ~= "Flower2" then
                        if v5.Name ~= "Flower1" then goto L26 end
                    else
                        if v5:FindFirstChild("NameEsp" .. Number) then
                            local v0 = v5:FindFirstChild("NameEsp" .. Number)
                            v0:Destroy()
                        end
                    end
                end
                pcall(v7)
            end
            goto L16
        end
    end
}
v25 = "Text"
v26 = "Esp Flower"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Legendary_Sword"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        LegenS = a0
        if a0 then
            task.spawn(function()
                while true do
                    if not LegenS then break end
                    LegenSword()
                    task.wait()
                end
            end)
        else
            if workspace:FindFirstChild("Lgd") then
                local v1 = workspace:FindFirstChild("Lgd")
                v1:Destroy()
            end
        end
    end
}
v25 = "Text"
v26 = "Esp Legendary Sword"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Haki_Color"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        ColorEsp = a0
        if a0 then
            task.spawn(function()
                while ColorEsp do
                    HakiClorEsp()
                    task.wait()
                end
            end)
        else
            if workspace:FindFirstChild("Gay") then
                local v1 = workspace:FindFirstChild("Gay")
                v1:Destroy()
            end
        end
    end
}
v25 = "Text"
v26 = "Esp Haki Color"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Gear"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        ESPGear = a0
        if a0 then
            task.spawn(function()
                while ESPGear do
                    gearEsp()
                    task.wait()
                end
            end)
        else
            local v1 = pairs
            local v2 = workspace.Map:FindFirstChild("MysticIsland")
            for v6, v7 in v1(v2:GetDescendants()) do
                local v9 = function()
                    if v7:FindFirstChild("NameEsp") then
                        local v0 = v7:FindFirstChild("NameEsp")
                        v0:Destroy()
                    end
                end
                pcall(v9)
            end
            goto L20
        end
    end
}
v25 = "Text"
v26 = "Esp Gear"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_SeaEvent_Island"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        EspEventIsland = a0
        if a0 then
            task.spawn(function()
                while EspEventIsland do
                    EventIslandEsp()
                    task.wait()
                end
            end)
        else
            for v4, v5 in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
                local v7 = function()
                    if v5:FindFirstChild("NameEsp") then
                        local v0 = v5:FindFirstChild("NameEsp")
                        v0:Destroy()
                    end
                end
                pcall(v7)
            end
            goto L17
        end
    end
}
v25 = "Text"
v26 = "Esp SeaEvent Island"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Esp_Esp
v23 = "AddToggle"
v23 = "Esp_Advanced_Dealer"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        advanEsp = a0
        if a0 then
            task.spawn(function()
                while advanEsp do
                    AdvanFruitEsp()
                    task.wait()
                end
            end)
        else
            if workspace:FindFirstChild("Adv") then
                local v1 = workspace:FindFirstChild("Adv")
                v1:Destroy()
            end
        end
    end
}
v25 = "Text"
v26 = "Esp Advanced Dealer"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = "Raids"
v21 = v14[v21]
v23 = "AddLeftGroupbox"
v23 = "Fruits Options"
v21 = v21(v21, v23)
GRP_Raids_Fruits_Options = v21
v21 = function(a0)
    local v1 = tostring(a0)
    v3, v4 = v1:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
    v1 = v3
    if v4 ~= 0 then goto L5 end
    return v1
end
v22 = function()
    local v2 = function()
        local v0 = game:GetService("ReplicatedStorage")
        return v0.Remotes.CommF_:InvokeServer("GetFruits", true)
        return v0
    end
    local v0 = "Advance Fruit Stock\n"
    v1, v2 = pcall(v2)
    if v1 then
        if not v2 then goto L34 end
        local v3 = false
        for v7, v8 in pairs(v2) do
            if v8.OnSale then
                local v9 = v0
                local v10 = v8.Name
                local v11 = " - $"
                local v12 = v21(v8.Price)
            end
        end
        goto L14
        if v3 then goto L37 end
    else
    end
    local v5 = function()
        local v0 = game:GetService("ReplicatedStorage")
        return v0.Remotes.CommF_:InvokeServer("GetFruits")
        return v0
    end
    local v3 = v0 .. "\nNormal Fruit Stock\n"
    v4, v5 = pcall(v5)
    if v4 then
        if not v5 then goto L73 end
        local v6 = false
        for v10, v11 in pairs(v5) do
            if v11.OnSale then
                local v12 = v3
                local v13 = v11.Name
                local v14 = " - $"
                local v15 = v21(v11.Price)
            end
        end
        goto L52
        if v6 then goto L76 end
    else
    end
    ::L76::
    return v3
end
v23 = GRP_Raids_Fruits_Options
v25 = "AddLabel"
v25 = "Loading..."
v23 = v23(v23, v25)
v24 = task
v25 = "spawn"
v24 = v24[v25]
v25 = function()
    while true do
        if not task.wait(60) then break end
        local v1 = function()
            v23:SetText(v22())
        end
        pcall(v1)
    end
end
v24(v25)
v24 = pcall
v25 = function()
    v23:SetText(v22())
end
v24(v25)
v21 = GRP_Raids_Fruits_Options
v23 = "AddToggle"
v23 = "Auto_Random_Fruit"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.Random_Auto = a0
    end
}
v25 = "Text"
v26 = "Auto Random Fruit"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
RandomFF = v21
v21 = spawn
v22 = function()
    while wait(Sec) do
        local v1 = function()
            if _G.Random_Auto then
                v19.Remotes.CommF_:InvokeServer("Cousin", "Buy")
            end
        end
        pcall(v1)
    end
end
v21(v22)
v21 = GRP_Raids_Fruits_Options
v23 = "AddToggle"
v23 = "Auto_Drop_Fruit"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.DropFruit = a0
    end
}
v25 = "Text"
v26 = "Auto Drop Fruit"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
DropF = v21
v21 = spawn
v21(function()
    while true do
        if not wait(Sec) then break end
        if not _G.DropFruit then continue end
        pcall(function()
            DropFruits()
        end)
    end
end)
v21 = GRP_Raids_Fruits_Options
v23 = "AddToggle"
v23 = "Auto_Store_Fruit"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.StoreF = a0
    end
}
v25 = "Text"
v26 = "Auto Store Fruit"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
StoredF = v21
v21 = spawn
v21(function()
    while wait(Sec) do
        if not _G.StoreF then continue end
        pcall(function()
            UpdStFruit()
        end)
    end
end)
v21 = GRP_Raids_Fruits_Options
v23 = "AddToggle"
v23 = "Auto_Tween_to_Fruit"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.TwFruits = a0
    end
}
v25 = "Text"
v26 = "Auto Tween to Fruit"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
TwF = v21
v21 = spawn
v21(function()
    while wait(Sec) do
        if not _G.TwFruits then continue end
        pcall(function()
            for v3, v4 in pairs(workspace:GetChildren()) do
                if string.find(v4.Name, "Fruit") then
                    _tp(v4.Handle.CFrame)
                end
            end
            goto L7
        end)
    end
end)
v21 = GRP_Raids_Fruits_Options
v23 = "AddToggle"
v23 = "Auto_Collect_Fruit"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.InstanceF = a0
    end
}
v25 = "Text"
v26 = "Auto Collect Fruit"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
BringF = v21
v21 = spawn
v21(function()
    while wait(Sec) do
        if not _G.InstanceF then continue end
        pcall(function()
            collectFruits(_G.InstanceF)
        end)
    end
end)
v21 = GRP_Raids_Fruits_Options
v23 = "AddDropdown"
v23 = "Select_Fruit_Shop"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        getgenv().SelectFruit = a0
    end
}
v25 = "Text"
v26 = "Select Fruit Shop"
v25 = "Values"
v26 = {
    v27,
    v28,
    v29,
    v30,
    v31,
    v32,
    v33,
    "Flame-Flame",
    v35,
    v36,
    "Dark-Dark",
    v38,
    "Diamond-Diamond",
    "Light-Light",
    "Rubber-Rubber",
    "Ghost-Ghost",
    "Magma-Magma",
    "Quake-Quake",
    "Buddha-Buddha",
    "Love-Love",
    "Creation-Creation",
    "Spider-Spider",
    "Sound-Sound",
    "Phoenix-Phoenix",
    "Portal-Portal",
    "Lightning-Lightning",
    "Pain-Pain",
    "Blizzard-Blizzard",
    "Gravity-Gravity",
    "T-Rex-T-Rex",
    "Mammoth-Mammoth",
    "Dough-Dough",
    "Shadow-Shadow",
    "Venom-Venom",
    "Gas-Gas",
    "Control-Control",
    "Spirit-Spirit",
    "Leopard-Leopard",
    "Yeti-Yeti",
    "Kitsune-Kitsune",
    "Dragon-Dragon"
}
v27 = "Rocket-Rocket"
v28 = "Spin-Spin"
v29 = "Blade-Blade"
v30 = "Spring-Spring"
v31 = "Bomb-Bomb"
v32 = "Smoke-Smoke"
v33 = "Spike-Spike"
local v35 = "Ice-Ice"
local v36 = "Sand-Sand"
local v38 = "Eagle-Eagle"
v25 = "Default"
v26 = 1
v25 = "Callback"
v21(v21, v23, v24)
v21 = GRP_Raids_Fruits_Options
v23 = "AddToggle"
v23 = "Auto_Buy_Fruit_Shop"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        getgenv().AutoBuyFruitSniper = a0
    end
}
v25 = "Text"
v26 = "Auto Buy Fruit Shop"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = spawn
v21(function()
    pcall(function()
        while wait() do
            local v0 = getgenv()
            if not v0.AutoBuyFruitSniper then continue end
            v0 = game:GetService("ReplicatedStorage")
            v0.Remotes.CommF_:InvokeServer("GetFruits")
            v0 = game:GetService("ReplicatedStorage")
            v0 = v0.Remotes.CommF_.InvokeServer
            local v1 = v0.Remotes.CommF_
            local v2 = "PurchaseRawFruit"
            local v3 = getgenv()
            v0.Remotes.CommF_:InvokeServer(v2, v3.SelectFruit)
        end
    end)
end)
v21 = "Raids"
v21 = v14[v21]
v23 = "AddLeftGroupbox"
v23 = "Dungeon Event / Raiding"
v21 = v21(v21, v23)
GRP_Raids_Dungeon_Event_Raiding = v21
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddDropdown"
v23 = "Select_Chip"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.SelectChip = a0
    end
}
v25 = "Text"
v26 = "Select Chip"
v25 = "Values"
v26 = { v27, v28, v29, v30, v31, v32, v33, "Magma", v35, v36, "Bird: Phoenix", v38 }
v27 = "Flame"
v28 = "Ice"
v29 = "Quake"
v30 = "Light"
v31 = "Dark"
v32 = "String"
v33 = "Rumble"
v35 = "Human: Buddha"
v36 = "Sand"
v38 = "Dough"
v25 = "Default"
v26 = 1
v25 = "Callback"
v21 = v21(v21, v23, v24)
Q = v21
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddToggle"
v23 = "Auto_Select_Dungeon_Chip"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.AutoSelectDungeon = a0
    end
}
v25 = "Text"
v26 = "Auto Select Dungeon Chip"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
Q = v21
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddToggle"
v23 = "Get_Fruit_In_Inventory_Below_1M"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        getgenv().AutoGetFruit = a0
    end
}
v25 = "Text"
v26 = "Get Fruit In Inventory Below 1M"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = spawn
v21(function()
    while true do
        if not wait() then break end
        pcall(function()
            local v0 = getgenv()
            if v0.AutoGetFruit then
                local v1 = {
                    "Rocket-Rocket",
                    "Spin-Spin",
                    "Chop-Chop",
                    "Spring-Spring",
                    "Bomb-Bomb",
                    "Smoke-Smoke",
                    "Spike-Spike",
                    "Flame-Flame",
                    "Falcon-Falcon",
                    "Ice-Ice",
                    "Sand-Sand",
                    "Dark-Dark",
                    "Ghost-Ghost",
                    "Diamond-Diamond",
                    "Light-Light",
                    "Rubber-Rubber",
                    "Barrier-Barrier"
                }
                for v3, v4 in ipairs(v1) do
                    local v5 = game:GetService("ReplicatedStorage")
                    local v8 = { "LoadFruit", v4 }
                    v5.Remotes.CommF_:InvokeServer(unpack(v8))
                end
                goto L28
            end
        end)
    end
end)
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddButton"
v23 = {
    [v24] = v25,
    [v24] = function()
    
    end
}
v24 = "Text"
v25 = "Buy Dungeon Chips [Beli]"
v24 = "Func"
v21(v21, v23)
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddButton"
v23 = {
    [v24] = v25,
    [v24] = function()
    
    end
}
v24 = "Text"
v25 = "Buy Dungeon Chips [Devil Fruit]"
v24 = "Func"
v21(v21, v23)
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddToggle"
v23 = "Auto_Buy_Chip_[Beli]"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function()
    
    end
}
v25 = "Text"
v26 = "Auto Buy Chip [Beli]"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
AutoChipBeli = v21
v21 = task
v22 = "spawn"
v21 = v21[v22]
v22 = function()
    while task.wait(1) do
        if not _G.AutoChipBeli then continue end
        local v1 = function()
            if not GetBP("Special Microchip") then
                v19.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
            end
        end
        pcall(v1)
    end
end
v21(v22)
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddToggle"
v23 = "Auto_Buy_Chip_[Devil_Fruit]"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.AutoChipFruit = a0
    end
}
v25 = "Text"
v26 = "Auto Buy Chip [Devil Fruit]"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
AutoChipFruit = v21
v21 = task
v22 = "spawn"
v21 = v21[v22]
v22 = function()
    while true do
        if not task.wait(1) then break end
        if not _G.AutoChipFruit then continue end
        local v1 = function()
            if not GetBP("Special Microchip") then
                local v0 = v19.Remotes.CommF_:InvokeServer("GetFruits")
                local v1 = nil
                for v5, v6 in pairs(v0) do
                    if v6.Price <= 490000 then goto L26 end
                end
                goto L18
            ::L26::
                if v1 then
                    v19.Remotes.CommF_:InvokeServer("LoadFruit", tostring(v1))
                    v19.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", _G.SelectChip)
                end
            end
        end
        pcall(v1)
    end
end
v21(v22)
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddToggle"
v23 = "Auto_Start_Raid"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.Auto_StartRaid = a0
    end
}
v25 = "Text"
v26 = "Auto Start Raid"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
StartR = v21
v21 = task
v22 = "spawn"
v21 = v21[v22]
v22 = function()
    while task.wait(Sec) do
        if not _G.Auto_StartRaid then continue end
        if not (v18.PlayerGui.Main.TopHUDList.RaidTimer.Visible == false) then continue end
        if not GetBP("Special Microchip") then continue end
        if World2 then
            _tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
            fireclickdetector(workspace.Map.CircleIsland.RaidSummon2.Button.Main.ClickDetector)
            continue
        end
        if not World3 then continue end
        _tp(CFrame.new(-5046, 314, -2960))
        task.wait(1.5)
        pcall(function()
            local v0 = workspace.Map["Boat Castle"].RaidSummon2.Button.Main
            if workspace.Map["Boat Castle"].RaidSummon2.Button.Main then
                if v0:FindFirstChild("ClickDetector") then
                    fireclickdetector(v0.ClickDetector)
                end
            end
        end)
    end
end
v21(v22)
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddToggle"
v23 = "Auto_Raid_+_Next_Island"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.Raiding = a0
    end
}
v25 = "Text"
v26 = "Auto Raid + Next Island"
v25 = "Default"
v26 = false
v25 = "Callback"
v21 = v21(v21, v23, v24)
Raiding = v21
v21 = spawn
v22 = function()
    local v1 = { "Island 1", "Island 2", "Island 3", "Island 4", "Island 5" }
    local v0 = workspace._WorldOrigin.Locations
    local v2 = nil
    while task.wait(0.3) do
        if not _G.Raiding then continue end
        if not v18.PlayerGui.Main.TopHUDList.RaidTimer.Visible then continue end
        local v3 = v18.Character
        if not v18.Character then continue end
        local v4 = v3:FindFirstChild("HumanoidRootPart")
        local v5 = v3:FindFirstChildOfClass("Humanoid")
        if not v4 then continue end
        if not v5 then continue end
        if v5.Health <= 0 then continue end
        if v5.Sit then continue end
        if v5.PlatformStand then continue end
        if v4.Anchored then continue end
        local v6 = 999999
        for v10, v11 in ipairs(v1) do
            local v12 = v0:FindFirstChild(v11)
            if v12 then
                if (v4.Position - v12.Position).Magnitude < v6 then
                end
            end
        end
        goto L70
        if not v2 then continue end
        if not v0:FindFirstChild(v2) then continue end
        local v8 = false
        for v12, v13 in ipairs(workspace.Enemies:GetChildren()) do
            local v14 = v13:FindFirstChild("Humanoid")
            local v15 = v13:FindFirstChild("HumanoidRootPart")
            if v14 then
                if v15 then
                    if 0 < v14.Health then
                        if (v15.Position - v7.Position).Magnitude < 450 then
                            v8 = true
                            while true do
                                task.wait()
                                v9.Kill(v13, _G.Raiding)
                                if not _G.Raiding then break end
                                if not v13.Parent then break end
                                if v14.Health > 0 then continue end
                                break
                                continue
                                break
                            end
                        end
                    end
                end
            end
        end
        goto L104
        if v8 then continue end
        local v9 = table.find(v1, v2)
        if not v9 then continue end
        if not v1[v9 + 1] then continue end
        local v10 = v0:FindFirstChild(v1[v9 + 1])
        if v0:FindFirstChild(v1[v9 + 1]) then
            local v11 = _tp
            local v12 = v10.CFrame
            local v13 = CFrame.new(0, 45, 120)
            v11(v12 * v13)
        end
        task.wait(1)
    end
end
v21(v22)
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddToggle"
v23 = "Auto_Awakening"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.Auto_Awakener = a0
    end
}
v25 = "Text"
v26 = "Auto Awakening"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = spawn
v22 = function()
    while wait(Sec) do
        local v1 = function()
            if _G.Auto_Awakener then
                v19.Remotes.CommF_:InvokeServer("Awakener", "Check")
                v19.Remotes.CommF_:InvokeServer("Awakener", "Awaken")
            end
        end
        pcall(v1)
    end
end
v21(v22)
v21 = GRP_Raids_Dungeon_Event_Raiding
v23 = "AddToggle"
v23 = "Auto_Teleport_To_Lab"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.TpLab = a0
        while _G.TpLab do
            wait()
            if not _G.TpLab then continue end
            if World2 then
                if _G.TpLab then
                    _tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
                    continue
                end
            end
            if not World3 then continue end
            if not _G.TpLab then continue end
            local v1 = _tp
            local v2 = CFrame.lookAt
            local v3 = Vector3.new(-5046, 314, -2960)
            v1(v2(v3, Vector3.new(-5055, 314, -2957)))
        end
    end
}
v25 = "Text"
v26 = "Auto Teleport To Lab"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = "Raids"
v21 = v14[v21]
v23 = "AddLeftGroupbox"
v23 = "Items Law/Order Sword"
v21 = v21(v21, v23)
GRP_Raids_Items_Law_Order_Sword = v21
v21 = GRP_Raids_Items_Law_Order_Sword
v23 = "AddButton"
v23 = {
    [v24] = v25,
    [v24] = function()
    
    end
}
v24 = "Text"
v25 = "Buy Microchip Law"
v24 = "Func"
v21(v21, v23)
v21 = GRP_Raids_Items_Law_Order_Sword
v23 = "AddButton"
v23 = {
    [v24] = v25,
    [v24] = function()
    
    end
}
v24 = "Text"
v25 = "Start Law Raids"
v24 = "Func"
v21(v21, v23)
v21 = GRP_Raids_Items_Law_Order_Sword
v23 = "AddToggle"
v23 = "Auto_Buy_Microchip_Law"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.AutoLawKak = a0
    end
}
v25 = "Text"
v26 = "Auto Buy Microchip Law"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = spawn
v21(function()
    while true do
        if not task.wait(1) then break end
        local v0 = getgenv()
        if not v0.AutoBuyMicrochipLaw then continue end
        pcall(function()
            local v0 = game:GetService("ReplicatedStorage")
            v0.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
        end)
    end
end)
v21 = GRP_Raids_Items_Law_Order_Sword
v23 = "AddToggle"
v23 = "Auto_Start_Law_Raids"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        getgenv().AutoStartLawRaids = a0
    end
}
v25 = "Text"
v26 = "Auto Start Law Raids"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = spawn
v21(function()
    while true do
        if not task.wait(1) then break end
        local v0 = getgenv()
        if not v0.AutoStartLawRaids then continue end
        pcall(function()
            fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
        end)
    end
end)
v21 = GRP_Raids_Items_Law_Order_Sword
v23 = "AddToggle"
v23 = "Auto_Kill_Law"
v24 = {
    [v25] = v26,
    [v25] = v26,
    [v25] = function(a0)
        _G.AutoLawKak = a0
    end
}
v25 = "Text"
v26 = "Auto Kill Law"
v25 = "Default"
v26 = false
v25 = "Callback"
v21(v21, v23, v24)
v21 = spawn
v22 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.AutoLawKak then continue end
        local v1 = function()
            local v0 = GetConnectionEnemies("Order")
            if v0 then
                while true do
                    task.wait()
                    v9.Kill(v0, _G.AutoLawKak)
                    if _G.AutoLawKak == false then
                        goto L40
                        continue
                    end
                    if not v0.Parent then goto L40 end
                    if v0.Humanoid.Health > 0 then continue end
                    goto L40
                end
            else
                _tp(CFrame.new(-6217.2021484375, 28.047645568848, -5053.1357421875))
            end
        end
        pcall(v1)
    end
end
v21(v22)
v21 = "Raids"
v21 = v14[v21]
v23 = "AddLeftGroupbox"
v23 = "Raids Dungeons"
v21 = v21(v21, v23)
GRP_Raids_Raids_Dungeons = v21
v21 = game
v21 = v21.Players
v21 = v21.LocalPlayer
v22 = function()
    if not v21.Character then v1 = v21.Character; goto L8 end
    ::L8::
    return v0:FindFirstChild("HumanoidRootPart")
end
v23 = GRP_Raids_Raids_Dungeons
v25 = "AddToggle"
v25 = "Auto_Farm_Dungeon"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.AutoFarmDungeon = a0
    end
}
v27 = "Text"
v28 = "Auto Farm Dungeon"
v27 = "Default"
v28 = false
v27 = "Callback"
v23(v23, v25, v26)
v23 = spawn
v24 = function()
    while true do
        if not task.wait(0.15) then break end
        if not _G.AutoFarmDungeon then continue end
        local v1 = function()
            if not game.Players.LocalPlayer.Character then v1 = game.Players.LocalPlayer.Character; goto L10 end
            local v1 = v0:FindFirstChild("HumanoidRootPart")
            ::L10::
            if not v0 then v2 = v0; goto L15 end
            local v2 = v0:FindFirstChildOfClass("Humanoid")
            ::L15::
            if v1 then
                if not v2 then goto L23 end
                if v2.Health > 0 then goto L24 end
            else
            ::L23::
                return
            end
            for v6, v7 in pairs(workspace.Enemies:GetChildren()) do
                if not _G.AutoFarmDungeon then goto L83 end
                local v8 = v7:FindFirstChild("Humanoid")
                local v9 = v7:FindFirstChild("HumanoidRootPart")
                if v8 then
                    if v9 then
                        if 0 < v8.Health then
                            if (v9.Position - v1.Position).Magnitude <= 5000 then
                                while true do
                                    task.wait()
                                    v9.Kill(v7, true)
                                    if not _G.AutoFarmDungeon then break end
                                    if not v7.Parent then break end
                                    if v8.Health > 0 then continue end
                                    break
                                    continue
                                    break
                                end
                            end
                        end
                    end
                end
            end
            goto L31
        end
        pcall(v1)
    end
end
v23(v24)
v23 = GRP_Raids_Raids_Dungeons
v25 = "AddToggle"
v25 = "TP_Exit_(1)"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.TPFloor1 = a0
    end
}
v27 = "Text"
v28 = "TP Exit (1)"
v27 = "Default"
v28 = false
v27 = "Callback"
v23(v23, v25, v26)
v23 = false
v24 = function()
    if not v22() then
        return
    end
    for v4, v5 in pairs(workspace.Map.Dungeon:GetChildren()) do
        local v6 = v5:FindFirstChild("ExitTeleporter")
        if v5:FindFirstChild("ExitTeleporter") then
            if v6:FindFirstChild("Root") then
                if (v0.Position - v6.Root.Position).Magnitude < 200 then
                    return v6.Root
                end
            end
        end
    end
    goto L15
end
v25 = task
v26 = "spawn"
v25 = v25[v26]
v26 = function()
    while true do
        if not task.wait(0.3) then break end
        if _G.TPFloor1 then
            if v23 then continue end
            local v0 = v24()
            if not v0 then continue end
            local v1 = v0.CFrame
            local v2 = CFrame.new(0, 3, 0)
            v22().CFrame = v1 * v2
            v23 = true
            continue
        end
        v23 = false
    end
end
v25(v26)
v25 = GRP_Raids_Raids_Dungeons
v27 = "AddToggle"
v27 = "TP_Exit_(2)"
v28 = {
    [v29] = v30,
    [v29] = v30,
    [v29] = function(a0)
        _G.TPFloor2 = a0
    end
}
v29 = "Text"
v30 = "TP Exit (2)"
v29 = "Default"
v30 = false
v29 = "Callback"
v25(v25, v27, v28)
v25 = false
v26 = task
v27 = "spawn"
v26 = v26[v27]
v27 = function()
    ::L1::
    while true do
        if not task.wait(0.3) then break end
        if _G.TPFloor2 then
            if v25 then continue end
            if not v22() then continue end
            for v4, v5 in pairs(workspace.Map.Dungeon:GetChildren()) do
                local v6 = v5:FindFirstChild("EntranceTeleporter")
                local v7 = v5:FindFirstChild("ExitTeleporter")
                if v6 then
                    if v7 then
                        if v6:FindFirstChild("Root") then
                            if v7:FindFirstChild("Root") then
                                if (v0.Position - v6.Root.Position).Magnitude < 100 then
                                    local v8 = v7.Root.CFrame
                                    local v9 = CFrame.new(0, 3, 0)
                                    v0.CFrame = v8 * v9
                                    v25 = true
                                    goto L1
                                end
                            end
                        end
                    end
                end
            end
            goto L28
            continue
        end
        v25 = false
    end
end
v26(v27)
v26 = GRP_Raids_Raids_Dungeons
v28 = "AddToggle"
v28 = "TP_Exit_(3)"
v29 = {
    [v30] = v31,
    [v30] = v31,
    [v30] = function(a0)
        _G.TPFloor3 = a0
    end
}
v30 = "Text"
v31 = "TP Exit (3)"
v30 = "Default"
v31 = false
v30 = "Callback"
v26(v26, v28, v29)
v26 = false
v27 = function()
    for v4, v5 in pairs(workspace.Map.Dungeon:GetChildren()) do
        local v6 = tonumber(v5.Name)
        if v6 then
            if v0 then
                local v7 = tonumber(v0.Name)
                if v7 < v6 then goto L24 end
            else
            end
        end
    end
    goto L9
    return v0
end
v28 = task
v29 = "spawn"
v28 = v28[v29]
v29 = function()
    while task.wait(0.3) do
        if _G.TPFloor3 then
            if v26 then continue end
            local v0 = v27()
            if not v0 then continue end
            if not v0:FindFirstChild("ExitTeleporter") then continue end
            if not v0.ExitTeleporter:FindFirstChild("Root") then continue end
            local v1 = v22()
            local v2 = v0.ExitTeleporter.Root.CFrame
            local v3 = CFrame.new(0, 3, 0)
            v1.CFrame = v2 * v3
            v26 = true
            continue
        end
        v26 = false
    end
end
v28(v29)
v28 = GRP_Raids_Raids_Dungeons
v30 = "AddToggle"
v30 = "TP_Exit_(4)"
v31 = {
    [v32] = v33,
    [v32] = v33,
    [v32] = function(a0)
        _G.TPFloor4 = a0
    end
}
v32 = "Text"
v33 = "TP Exit (4)"
v32 = "Default"
v33 = false
v32 = "Callback"
v28(v28, v30, v31)
v28 = false
v29 = function()
    if not v22() then
        return
    end
    local v1 = nil
    local v2 = math.huge
    for v6, v7 in pairs(workspace.Map.Dungeon:GetChildren()) do
        local v8 = v7:FindFirstChild("ExitTeleporter")
        if v7:FindFirstChild("ExitTeleporter") then
            if v8:FindFirstChild("Root") then
                local v9 = (v0.Position - v8.Root.Position).Magnitude
                if (v0.Position - v8.Root.Position).Magnitude < v2 then
                end
            end
        end
    end
    goto L18
    return v1
end
v30 = task
v31 = "spawn"
v30 = v30[v31]
v31 = function()
    while task.wait(0.3) do
        if _G.TPFloor4 then
            if v28 then continue end
            local v0 = v29()
            if not v0 then continue end
            local v1 = v22()
            local v2 = v0.CFrame
            local v3 = CFrame.new(0, 3, 0)
            v1.CFrame = v2 * v3
            v28 = true
            continue
        end
        v28 = false
    end
end
v30(v31)
v22 = "Combat"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Combat / AimBot"
v22 = v22(v22, v24)
GRP_Combat_Combat_AimBot = v22
v22 = GRP_Combat_Combat_AimBot
v24 = "AddLabel"
v24 = ""
v22 = v22(v22, v24)
v23 = spawn
v24 = function()
    while true do
        if not wait(Sec) then break end
        local v1 = function()
            local v0 = game:GetService("Players")
            v0 = v0:GetPlayers()
            v0 = #v0
            if #v0 == 12 then
                v22:SetText("All Players : " .. v0 .. " / 12 [Max]")
            else
                v22:SetText("All Players : " .. v0 .. " / 12")
            end
        end
        pcall(v1)
    end
end
v23(v24)
v22 = GRP_Combat_Combat_AimBot
v24 = "AddLabel"
v24 = ""
v22 = v22(v22, v24)
v23 = function()
    if _G.AimCam then
        return "Aimbot Camera"
    end
    if _G.AimbotGun then
        return "Aimbot Guns"
    end
    return ""
end
Checking_AimStatus = function()
    if _G.AimCam then
        return "Aimbot Camera"
    end
    if _G.AimbotGun then
        return "Aimbot Guns"
    end
    return ""
end
v23 = spawn
v24 = function()
    while true do
        if not wait(0.2) then break end
        local v1 = function()
            if _G.AimMethod then
                if not _G.AimCam then
                    if not _G.AimbotGun then goto L24 end
                else
                    local v0 = v22.SetText
                    local v1 = v22
                    local v2 = "Aimbot - "
                    local v3 = Checking_AimStatus()
                    v22:SetText(v2 .. v3 .. " : True")
                    goto L33
                end
                v22:SetText("Aimbot - Skills : True")
            else
                v22:SetText("Aimbot - Skills : False")
            end
        end
        pcall(v1)
    end
end
v23(v24)
v22 = {}
v23 = game
v25 = "Players"
v23 = v23:GetService(v25)
v24 = pairs
v27 = "GetChildren"
for v27, v28 in v24(v25(v23)) do
::L7585::
    v29 = table
    v30 = "insert"
    v29 = v29[v30]
    v30 = v22
    v31 = "Name"
    v31 = v28[v31]
    v29(v30, v31)
end
goto L7585
v24 = GRP_Combat_Combat_AimBot
v26 = "AddDropdown"
v26 = "Select_Players"
v27 = {
    [v28] = v29,
    [v28] = v22,
    [v28] = v29,
    [v28] = function(a0)
        _G.PlayersList = a0
    end
}
v28 = "Text"
v29 = "Select Players"
v28 = "Values"
v28 = "Default"
v29 = 1
v28 = "Callback"
v24(v24, v26, v27)
v22 = GRP_Combat_Combat_AimBot
v24 = "AddToggle"
v24 = "Teleport_To_Select_Players"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.TpPly = a0
        spawn(function()
            pcall(function()
                while true do
                    if not _G.TpPly then break end
                    wait()
                    local v0 = _tp
                    local v1 = game:GetService("Players")
                    v0(v1[_G.PlayersList].Character.HumanoidRootPart.CFrame)
                end
            end)
        end)
    end
}
v26 = "Text"
v27 = "Teleport To Select Players"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = GRP_Combat_Combat_AimBot
v24 = "AddToggle"
v24 = "Spectate_Select_Players"
v25 = { [v26] = v27, [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "Spectate Select Players"
v26 = "Default"
v27 = false
v26 = "Callback"
v27 = function(a0)
    SpectatePlys = a0
    local v2 = function()
        task.wait(0.1)
        if _G.PlayersList then
            local v0 = game:GetService("Players")
            if v0:FindFirstChild(_G.PlayersList) then
                v0 = workspace.Camera
                local v1 = game:GetService("Players")
                v1 = v1:FindFirstChild(_G.PlayersList)
                v0.CameraSubject = v1.Character.Humanoid
            end
        end
        if SpectatePlys then goto L1 end
        workspace.Camera.CameraSubject = v21.Character.Humanoid
    end
    spawn(v2)
end
v22(v22, v24, v25)
v22 = GRP_Combat_Combat_AimBot
v24 = "AddDropdown"
v24 = "Select_Aim_Method"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        ABmethod = a0
    end
}
v26 = "Text"
v27 = "Select Aim Method"
v26 = "Values"
v27 = { v28, v29 }
v28 = "Aim Player"
v29 = "Nearest Aim"
v26 = "Default"
v27 = 1
v26 = "Callback"
v22(v22, v24, v25)
v22 = GRP_Combat_Combat_AimBot
v24 = "AddToggle"
v24 = "Aimbot_Method_Skills"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.AimMethod = a0
    end
}
v26 = "Text"
v27 = "Aimbot Method Skills"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = spawn
v23 = function()
    while wait() do
        local v1 = function()
            if _G.AimMethod then
                if ABmethod == "Aim Player" then
                    local v0 = v16.FindFirstChild
                    local v1 = v16
                    local v2 = getgenv()
                    v0 = v16:FindFirstChild(v2.PlayersList)
                    if v16:FindFirstChild(v2.PlayersList) then
                        if v0.Character then
                            if v0.Character:FindFirstChild("HumanoidRootPart") then
                                if v0.Team ~= v21.Team then
                                    MousePos = v0.Character.HumanoidRootPart.Position
                                end
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v22(v23)
v22 = spawn
v23 = function()
    while true do
        if not wait() then break end
        local v1 = function()
            if _G.AimMethod then
                if ABmethod == "Nearest Aim" then
                    local v0 = math.huge
                    for v4, v5 in pairs(v16:GetPlayers()) do
                        if v5 ~= v21 then
                            local v7 = v21.Team
                            if v5.Team ~= v21.Team then
                                if v5.Character then
                                    if v5.Character:FindFirstChild("HumanoidRootPart") then
                                        local v6 = (v5.Character.HumanoidRootPart.Position - v21.Character.HumanoidRootPart.Position).Magnitude
                                        if (v5.Character.HumanoidRootPart.Position - v21.Character.HumanoidRootPart.Position).Magnitude < v0 then
                                            MousePos = v5.Character.HumanoidRootPart.Position
                                        end
                                    end
                                end
                            end
                        end
                    end
                    goto L17
                end
            end
        end
        pcall(v1)
    end
end
v22(v23)
v22 = GRP_Combat_Combat_AimBot
v24 = "AddToggle"
v24 = "Aimbot_Camera_Closet_Players"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.AimCam = a0
    end
}
v26 = "Text"
v27 = "Aimbot Camera Closet Players"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = task
v23 = "spawn"
v22 = v22[v23]
v23 = function()
    while task.wait(Sec) do
        local v1 = function()
            if _G.AimCam then
                local v1 = function()
                    v2, v3 = ply:GetPlayers()
                    for v7, v8 in next, v2, v3 do
                        if v8 ~= v21 then
                            if v8.Character then
                                if v8.Character:FindFirstChild("Head") then
                                    if _G.AimCam then
                                        if 0 < v8.Character.Humanoid.Health then
                                            if (v8.Character.Head.Position - v21.Character.Head.Position).Magnitude < v0 then
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    goto L11
                    return v1
                end
                local v0 = workspace.CurrentCamera
                closestplayer = v1
                while true do
                    task.wait()
                    v1 = CFrame.new
                    local v2 = v0.CFrame.Position
                    local v3 = closestplayer()
                    v0.CFrame = v1(v2, v3.Character.HumanoidRootPart.Position)
                    if _G.AimCam == false then
                        break
                        continue
                    end
                    if not (dist < Mag) then continue end
                    break
                end
            end
        end
        pcall(v1)
    end
end
v22(v23)
v22 = "Combat"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Quests Players"
v22 = v22(v22, v24)
GRP_Combat_Quests_Players = v22
v22 = GRP_Combat_Quests_Players
v24 = "AddButton"
v24 = {
    [v25] = v26,
    [v25] = function()
    
    end
}
v25 = "Text"
v26 = "Get player quests"
v25 = "Func"
v22(v22, v24)
v22 = GRP_Combat_Quests_Players
v24 = "AddToggle"
v24 = "Auto_Get_PlayerQuest"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.AutoReceivePlayerQuest = a0
    end
}
v26 = "Text"
v27 = "Auto Get PlayerQuest"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = spawn
v22(function()
    while true do
        if not task.wait(1) then break end
        if not _G.AutoReceivePlayerQuest then continue end
        pcall(function()
            local v0 = game:GetService("ReplicatedStorage")
            v0.Remotes.CommF_:InvokeServer("PlayerHunter")
        end)
        local v0 = nil
        while true do
            if not task.wait(1) then break end
            if not _G.AutoReceivePlayerQuest then continue end
            break
        end
        if v0 == 1 then goto L12 end
        return
    end
end)
v22 = GRP_Combat_Quests_Players
v24 = "AddToggle"
v24 = "Auto_Kill_Player_Quest"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.AutoPlayerHunter = a0
    end
}
v26 = "Text"
v27 = "Auto Kill Player Quest"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = spawn
v22(function()
    while true do
        if not task.wait() then break end
        if not _G.AutoPlayerHunter then continue end
        if game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible == false then
            task.wait(0.5)
            local v0 = game:GetService("ReplicatedStorage")
            v0.Remotes.CommF_:InvokeServer("PlayerHunter")
            continue
        end
        local v0 = pairs
        local v1 = game:GetService("Workspace")
        for v3, v4 in v0(v1.Characters:GetChildren()) do
            if string.find(game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, v4.Name) then
                task.wait()
                if AutoHaki then
                    AutoHaki()
                end
                if EquipWeapon then
                    EquipWeapon(_G.SelectWeapon)
                end
                Useskill = true
                local v5 = _tp
                local v6 = v4.HumanoidRootPart.CFrame
                local v7 = CFrame.new(1, 7, 3)
                v5(v6 * v7)
                v4.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                v5 = game:GetService("VirtualUser")
                v5:CaptureController()
                v5 = game:GetService("VirtualUser")
                v5:Button1Down(Vector2.new(1280, 672))
                if _G.AutoPlayerHunter ~= false then
                    if v4.Humanoid.Health > 0 then goto L61 end
                end
                Useskill = false
                v5 = game:GetService("ReplicatedStorage")
                v5.Remotes.CommF_:InvokeServer("AbandonQuest")
            end
        end
        goto L45
    end
end)
v22 = GRP_Combat_Quests_Players
v24 = "AddToggle"
v24 = "Auto_Enable_PvP"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.AutoPvP = a0
    end
}
v26 = "Text"
v27 = "Auto Enable PvP"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = spawn
v22(function()
    while true do
        if not task.wait(0.5) then break end
        if not _G.AutoPvP then continue end
        if not game.Players.LocalPlayer.PlayerGui then continue end
        if not v0.Main then continue end
        if not v0.Main:FindFirstChild("PvpDisabled") then continue end
        if not v0.Main.PvpDisabled.Visible then continue end
        pcall(function()
            local v0 = game:GetService("ReplicatedStorage")
            v0.Remotes.CommF_:InvokeServer("EnablePvp")
        end)
    end
end)
v22 = GRP_Combat_Quests_Players
v24 = "AddToggle"
v24 = "Auto_Safe_Mode"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.SafeMode = a0
    end
}
v26 = "Text"
v27 = "Auto Safe Mode"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = spawn
v22(function()
    while true do
        if not task.wait(0.1) then break end
        if not _G.SafeMode then continue end
        if not game.Players.LocalPlayer.Character then continue end
        while true do
            local v2 = v0:FindFirstChild("HumanoidRootPart")
            local v1 = nil
            while true do
                if v2 then
                    local v3 = _tp
                    local v4 = v2.CFrame
                    local v5 = CFrame.new(0, 1000, 0)
                    v3(v4 * v5)
                end
                local v3 = nil
                while true do
                    if not task.wait(0.1) then break end
                    if not _G.SafeMode then continue end
                    break
                end
                if v3 ~= 1 then
                    break
                end
                if not game.Players.LocalPlayer.Character then continue end
                break
            end
            if v1 ~= 1 then break end
        end
        return
    end
end)
v22 = "Combat"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "LocalPlayer Settings"
v22 = v22(v22, v24)
GRP_Combat_LocalPlayer_Settings = v22
v22 = game
v24 = "Players"
v22 = v22:GetService(v24)
v23 = game
v25 = "UserInputService"
v23:GetService(v25)
v23 = game
v25 = "RunService"
v23 = v23:GetService(v25)
v24 = v22.LocalPlayer
v25 = false
v26 = 50
v27 = nil
v28 = { [v29] = v30, [v29] = v30, [v29] = v30, [v29] = v30 }
v29 = "f"
v30 = 0
v29 = "b"
v30 = 0
v29 = "l"
v30 = 0
v29 = "r"
v30 = 0
v29 = nil
v30 = nil
v31 = function()
    local v0 = function()
        if not v24.Character then
            return
        end
        local v1 = v0:FindFirstChildOfClass("Humanoid")
        if not v1 then
            return
        end
        local v2 = v1.MoveDirection
        v28.f = 0
        v28.b = 0
        v28.l = 0
        v28.r = 0
        if v2.Z < -0.1 then
            v28.f = 1
        else
            if 0.1 < v2.Z then
                v28.b = 1
            end
        end
        if v2.X < -0.1 then
            v28.l = 1
        else
            if 0.1 < v2.X then
                v28.r = 1
            end
        end
    end
    local v1 = nil
    local v4 = function()
        if v25 then
            v0()
        else
            if v1 then
                v1:Disconnect()
            end
        end
    end
    local v2 = v23.Heartbeat:Connect(v4)
    v1 = v2
end
v32 = function(a0)
    v25 = a0
    if v25 then
        if not v24.Character then
            return
        end
        local v1 = v24.Character:FindFirstChildOfClass("Humanoid")
        if v24.Character:FindFirstChild("Torso") then
        else
        end
        if v1 then
            if v2 then goto L37 end
        else
            return
        end
        for v6, v7 in ipairs(v24.Character:GetDescendants()) do
            if v7:IsA("BasePart") then
                v7.CanCollide = false
                v7.Massless = true
            end
        end
        goto L44
        local v5 = function(a0)
            if v25 then
                if a0:IsA("BasePart") then
                    a0.CanCollide = false
                    a0.Massless = true
                end
            end
        end
        v24.Character.DescendantAdded:Connect(v5)
        v29 = Instance.new("BodyGyro", v2)
        v29.P = 90000
        v29.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
        v29.cframe = v2.CFrame
        v30 = Instance.new("BodyVelocity", v2)
        v30.velocity = Vector3.new(0, 0, 0)
        v30.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)
        v1.PlatformStand = true
        v31()
        v5 = function()
            if v25 then
                if v24.Character then goto L10 end
            else
                return
            end
            for v3, v4 in ipairs(v24.Character:GetDescendants()) do
                if v4:IsA("BasePart") then
                    if v4.CanCollide then
                        v4.CanCollide = false
                    end
                end
            end
            goto L17
            if v28.l + v28.r == 0 then
                if v28.f + v28.b ~= 0 then goto L52 end
                v30.velocity = Vector3.new(0, 0, 0)
            else
                local v0 = v30
                local v1 = workspace.CurrentCamera.CoordinateFrame.lookVector * (v28.f + v28.b)
                local v2 = workspace.CurrentCamera.CoordinateFrame
                local v3 = CFrame.new(v28.l + v28.r, (v28.f + v28.b) * 0.2, 0)
                v0.velocity = (v1 + v2 * v3.p - workspace.CurrentCamera.CoordinateFrame.p) * v26
            end
            v29.cframe = workspace.CurrentCamera.CoordinateFrame
        end
        v27 = v23.Heartbeat:Connect(v5)
    else
        if v27 then
            v27:Disconnect()
            v27 = nil
        end
        if v24.Character then
            local v1 = v24.Character:FindFirstChildOfClass("Humanoid")
            if v1 then
                v1.PlatformStand = false
            end
            for v5, v6 in ipairs(v24.Character:GetDescendants()) do
                if v6:IsA("BasePart") then
                    v6.CanCollide = true
                    v6.Massless = false
                end
            end
            goto L147
            if v29 then
                v29:Destroy()
            end
            if v30 then
                v30:Destroy()
            end
        end
        local v1 = { f = 0, b = 0, l = 0, r = 0 }
        v28 = v1
    end
end
v33 = function(a0)
    v26 = a0
end
v36 = "AddToggle"
v36 = "Enable_Fly"
local v37 = { [v38] = "Enable Fly", [v38] = false, [v38] = v39 }
v38 = "Text"
v38 = "Default"
v38 = "Callback"
local v39 = function(a0)
    v32(a0)
end
v34(GRP_Combat_LocalPlayer_Settings, v36, v37)
v36 = "AddSlider"
v36 = {
    ["Text"] = v38,
    ["Min"] = v38,
    ["Max"] = v38,
    ["Default"] = v38,
    ["Rounding"] = v38,
    ["Callback"] = v38
}
v38 = "Speed Fly Mode"
v38 = 10
v38 = 200
v38 = 50
v38 = 0
v38 = function(a0)
    v33(a0)
end
v34(GRP_Combat_LocalPlayer_Settings, v36)
v22 = GRP_Combat_LocalPlayer_Settings
v24 = "AddToggle"
v24 = "Dash_No_Cooldown"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        getgenv().DodgeNoCD = a0
    end
}
v26 = "Text"
v27 = "Dash No Cooldown"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = function()
    local v0 = game.Players.LocalPlayer.Character:WaitForChild("Dodge")
    v1, v2 = getgc()
    for v6, v7 in next, v1, v2 do
        local v8 = typeof(v7)
        if v8 == "function" then
            v8 = getfenv(v7)
            if v8.script == v0 then
                v8 = next
                v9, v10 = getupvalues(v7)
                for v14, v15 in v8, v9, v10 do
                    local v16 = tostring(v15)
                    if v16 == "0.4" then
                        setupvalue(v7, v14, 0)
                    end
                end
                goto L35
            end
        end
    end
    goto L14
end
v22 = GRP_Combat_LocalPlayer_Settings
v24 = "AddToggle"
v24 = "Instance_Mink_V3_[_INF_]"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        InfAblities = a0
    end
}
v26 = "Text"
v27 = "Instance Mink V3 [ INF ]"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = spawn
v23 = function()
    while wait(0.2) do
        local v1 = function()
            if InfAblities then
                if v21.Character.HumanoidRootPart:FindFirstChild("Agility") then goto L31 end
                local v0 = v19.FX.Agility:Clone()
                v0.Name = "Agility"
                v0.Parent = v21.Character.HumanoidRootPart
            else
                v21.Character.HumanoidRootPart.Agility:Destroy()
            end
        end
        pcall(v1)
    end
end
v22(v23)
v22 = GRP_Combat_LocalPlayer_Settings
v24 = "AddToggle"
v24 = "Instance_Energy_[_INF_]"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        infEnergy = a0
        if a0 then
            getInfinity_Ability("Energy", infEnergy)
        end
    end
}
v26 = "Text"
v27 = "Instance Energy [ INF ]"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = GRP_Combat_LocalPlayer_Settings
v24 = "AddToggle"
v24 = "Instance_Soru_[_INF_]"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        local v1 = _G
        _G.InfSoru = a0
        if a0 then
            getInfinity_Ability("Soru", _G.InfSoru)
        end
    end
}
v26 = "Text"
v27 = "Instance Soru [ INF ]"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = GRP_Combat_LocalPlayer_Settings
v24 = "AddToggle"
v24 = "Instance_Observation_Range_[_INF_]"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        local v1 = _G
        _G.InfiniteObRange = a0
        if a0 then
            getInfinity_Ability("Observation", _G.InfiniteObRange)
        end
    end
}
v26 = "Text"
v27 = "Instance Observation Range [ INF ]"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = GRP_Combat_LocalPlayer_Settings
v24 = "AddToggle"
v24 = "Ignore_Same_Teams"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.NoAimTeam = a0
    end
}
v26 = "Text"
v27 = "Ignore Same Teams"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = GRP_Combat_LocalPlayer_Settings
v24 = "AddToggle"
v24 = "Accept_Allies"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.AcceptAlly = a0
    end
}
v26 = "Text"
v27 = "Accept Allies"
v26 = "Default"
v27 = false
v26 = "Callback"
v22(v22, v24, v25)
v22 = spawn
v23 = function()
    while wait(Sec) do
        if not _G.AcceptAlly then continue end
        local v1 = function()
            for v3, v4 in pairs(ply:GetChildren()) do
                if v4.Name ~= v21.Name then
                    if v4:FindFirstChild("Humanoid") then
                        if v4:FindFirstChild("HumanoidRootPart") then
                            local v5 = v19:WaitForChild("Remotes")
                            v5 = v5:WaitForChild("CommF_")
                            v5:InvokeServer("AcceptAlly", v4.Name)
                        end
                    end
                end
            end
            goto L7
        end
        pcall(v1)
    end
end
v22(v23)
v22 = "Travel"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Travel - Worlds"
v22 = v22(v22, v24)
GRP_Travel_Travel_Worlds = v22
v22 = GRP_Travel_Travel_Worlds
v24 = "AddButton"
v24 = {
    [v25] = v26,
    [v25] = function()
    
    end
}
v25 = "Text"
v26 = "Travel East Blue (World 1)"
v25 = "Func"
v22(v22, v24)
v22 = GRP_Travel_Travel_Worlds
v24 = "AddButton"
v24 = {
    [v25] = v26,
    [v25] = function()
    
    end
}
v25 = "Text"
v26 = "Travel Dressrosa (World 2)"
v25 = "Func"
v22(v22, v24)
v22 = GRP_Travel_Travel_Worlds
v24 = "AddButton"
v24 = {
    [v25] = v26,
    [v25] = function()
    
    end
}
v25 = "Text"
v26 = "Travel Zou (World 3)"
v25 = "Func"
v22(v22, v24)
v22 = "Travel"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Travel - Island"
v22 = v22(v22, v24)
GRP_Travel_Travel_Island = v22
v22 = {}
Location = v22
v22 = pairs
v23 = workspace
v24 = "_WorldOrigin"
v23 = v23[v24]
v24 = "Locations"
v23 = v23[v24]
v25 = "GetChildren"
for v25, v26 in v22(v23(v23)) do
::L8070::
    v27 = table
    v28 = "insert"
    v27 = v27[v28]
    v28 = Location
    v29 = "Name"
    v29 = v26[v29]
    v27(v28, v29)
end
goto L8070
v22 = GRP_Travel_Travel_Island
v24 = "AddDropdown"
v24 = "Select_Travelling"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.Island = a0
    end
}
v26 = "Text"
v27 = "Select Travelling"
v26 = "Values"
v27 = Location
v26 = "Default"
v27 = 1
v26 = "Callback"
v22 = v22(v22, v24, v25)
Travelllll = v22
v22 = GRP_Travel_Travel_Island
v24 = "AddToggle"
v24 = "Auto_Travel"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        local v1 = _G
        _G.Teleport = a0
        if a0 then
            for v4, v5 in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
                if v5.Name == _G.Island then
                    while true do
                        wait()
                        local v6 = _tp
                        local v7 = v5.CFrame
                        local v8 = CFrame.new(0, 30, 0)
                        v6(v7 * v8)
                        if not _G.Teleport then break end
                        if not (Root.CFrame == v5.CFrame) then continue end
                        break
                        continue
                        break
                    end
                end
            end
            goto L13
        end
    end
}
v26 = "Text"
v27 = "Auto Travel"
v26 = "Default"
v27 = false
v26 = "Callback"
v22 = v22(v22, v24, v25)
GoIsland = v22
v22 = "Travel"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Travel - Portal"
v22 = v22(v22, v24)
GRP_Travel_Travel_Portal = v22
v22 = World1
if v22 then
    v22 = { v23, v24 }
    v23 = "Sky"
    v24 = "UnderWater"
    Location_Portal = v22
else
    v22 = World2
    if v22 then
        v22 = { v23, v24 }
        v23 = "SwanRoom"
        v24 = "Cursed Ship"
        Location_Portal = v22
    else
        v22 = World3
        if v22 then
            v22 = { v23, v24, v25, v26, v27 }
            v23 = "Castle On The Sea"
            v24 = "Mansion Cafe"
            v25 = "Hydra Teleport"
            v26 = "Canvendish Room"
            v27 = "Temple of Time"
            Location_Portal = v22
        end
    end
end
v22 = GRP_Travel_Travel_Portal
v24 = "AddDropdown"
v24 = "Select_Portal"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.Island_PT = a0
    end
}
v26 = "Text"
v27 = "Select Portal"
v26 = "Values"
v27 = Location_Portal
v26 = "Default"
v27 = 1
v26 = "Callback"
v22 = v22(v22, v24, v25)
PortalTP = v22
v22 = GRP_Travel_Travel_Portal
v24 = "AddButton"
v24 = {
    [v25] = v26,
    [v25] = function()
    
    end
}
v25 = "Text"
v26 = "requestEntrance"
v25 = "Func"
v22(v22, v24)
v22 = "Travel"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Travel - NPCs"
v22 = v22(v22, v24)
GRP_Travel_Travel_NPCs = v22
v22 = pairs
v23 = "NPCs"
v23 = v19[v23]
v25 = "GetChildren"
for v25, v26 in v22(v23(v23)) do
::L8195::
    v27 = table
    v28 = "insert"
    v27 = v27[v28]
    v28 = NPCList
    v29 = "Name"
    v29 = v26[v29]
    v27(v28, v29)
end
goto L8195
v22 = GRP_Travel_Travel_NPCs
v24 = "AddDropdown"
v24 = "Select_NPCs"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.TPNpc = a0
    end
}
v26 = "Text"
v27 = "Select NPCs"
v26 = "Values"
v27 = NPCList
v26 = "Default"
v27 = 1
v26 = "Callback"
v22 = v22(v22, v24, v25)
NPCsPos = v22
v22 = GRP_Travel_Travel_NPCs
v24 = "AddToggle"
v24 = "Auto_Tween_to_NPC"
v25 = {
    [v26] = v27,
    [v26] = v27,
    [v26] = function(a0)
        _G.TPNpc = a0
    end
}
v26 = "Text"
v27 = "Auto Tween to NPC"
v26 = "Default"
v27 = false
v26 = "Callback"
v22 = v22(v22, v24, v25)
GoNPCs = v22
v22 = spawn
v23 = function()
    while true do
        if not wait(Sec) then break end
        if not _G.TPNpc then continue end
        local v1 = function()
            for v3, v4 in pairs(v19.NPCs:GetChildren()) do
                if v4.Name == NPClist then
                    _tp(v4.HumanoidRootPart.CFrame)
                end
            end
            goto L8
        end
        pcall(v1)
    end
end
v22(v23)
v22 = "Shop"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Shop Options"
v22 = v22(v22, v24)
GRP_Shop_Shop_Options = v22
v22 = GRP_Shop_Shop_Options
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Buso"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
end
v22(v22, v24)
v22 = GRP_Shop_Shop_Options
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Geppo"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
end
v22(v22, v24)
v22 = GRP_Shop_Shop_Options
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Soru"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
end
v22(v22, v24)
v22 = GRP_Shop_Shop_Options
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Ken"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
end
v22(v22, v24)
v22 = "Shop"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Fighting - Style"
v22 = v22(v22, v24)
GRP_Shop_Fighting_Style = v22
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Black Leg"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyBlackLeg")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Electro"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyElectro")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Fishman Karate"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy DragonClaw"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Superhuman"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuySuperhuman")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Death Step"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyDeathStep")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Sharkman Karate"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy ElectricClaw"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyElectricClaw")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy DragonTalon"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyDragonTalon")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Godhuman"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyGodhuman")
end
v22(v22, v24)
v22 = GRP_Shop_Fighting_Style
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy SanguineArt"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuySanguineArt")
end
v22(v22, v24)
v22 = "Shop"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Accessory"
v22 = v22(v22, v24)
GRP_Shop_Accessory = v22
v22 = GRP_Shop_Accessory
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Tomoe Ring"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
end
v22(v22, v24)
v22 = GRP_Shop_Accessory
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Black Cape"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
end
v22(v22, v24)
v22 = GRP_Shop_Accessory
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Swordsman Hat"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
end
v22(v22, v24)
v22 = GRP_Shop_Accessory
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Bizarre Rifle"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
end
v22(v22, v24)
v22 = GRP_Shop_Accessory
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Ghoul Mask"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
end
v22(v22, v24)
v22 = "Shop"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Weapon World1"
v22 = v22(v22, v24)
GRP_Shop_Weapon_World1 = v22
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Cutlass"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Katana"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Iron Mace"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Duel Katana"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Triple Katana"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Pipe"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Dual-Headed Blade"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Bisento"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Soul Cane"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Slingshot"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Musket"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Dual Flintlock"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Flintlock"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Refined Flintlock"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Cannon"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
end
v22(v22, v24)
v22 = GRP_Shop_Weapon_World1
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Kabucha"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
end
v22(v22, v24)
v22 = "Shop"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Fragments shop"
v22 = v22(v22, v24)
GRP_Shop_Fragments_shop = v22
v22 = GRP_Shop_Fragments_shop
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Refund Stats"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
end
v22(v22, v24)
v22 = GRP_Shop_Fragments_shop
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Reroll Race"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
end
v22(v22, v24)
v22 = GRP_Shop_Fragments_shop
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Ghoul Race"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
end
v22(v22, v24)
v22 = GRP_Shop_Fragments_shop
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Cyborg Race (2.5k)"
v25 = "Func"
v26 = function()
    v19.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
end
v22(v22, v24)
v22 = GRP_Shop_Fragments_shop
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Buy Draco Race"
v25 = "Func"
v26 = function()
    local v1 = function()
        _tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.5785522460938))
        local v0 = Vector3.new(5814.42724609375, 1208.3267822265625, 884.5785522460938)
        while true do
            task.wait()
            if not v21.Character then continue end
            if not v21.Character.HumanoidRootPart then continue end
            if not ((v21.Character.HumanoidRootPart.Position - v0).Magnitude < 1) then continue end
            break
        end
        local v1 = v19.Modules.Net:FindFirstChild("RF/InteractDragonQuest")
        local v4 = { v5 }
        local v5 = { NPC = "Dragon Wizard", Command = "DragonRace" }
        v1:InvokeServer(unpack(v4))
    end
    task.spawn(v1)
end
v22(v22, v24)
v22 = "Misc"
v22 = v14[v22]
v24 = "AddLeftGroupbox"
v24 = "Server - Function"
v22 = v22(v22, v24)
GRP_Misc_Server_Function = v22
v22 = GRP_Misc_Server_Function
v24 = "AddButton"
v24 = {
    [v25] = v26,
    [v25] = function()
        local v0 = {
            v1,
            "1LOSTADMIN",
            "ADMINFIGHT",
            "GIFTING_HOURS",
            "NOMOREHACK",
            v6,
            "WildDares",
            "BossBuild",
            "GetPranked",
            "EARN_FRUITS",
            "SUB2GAMERROBOT_RESET1",
            "KITT_RESET",
            "Bignews",
            "CHANDLER",
            "Fudd10",
            "fudd10_v2",
            "Sub2UncleKizaru",
            "FIGHT4FRUIT",
            "kittgaming",
            "TRIPLEABUSE",
            "Sub2CaptainMaui",
            "Sub2Fer999",
            "Enyu_is_Pro",
            "Magicbus",
            "JCWK",
            "Starcodeheo",
            "Bluxxy",
            "SUB2GAMERROBOT_EXP1",
            "Sub2NoobMaster123",
            "Sub2Daigrock",
            "Axiore",
            "TantaiGaming",
            "StrawHatMaine",
            "Sub2OfficialNoobie",
            "TheGreatAce",
            "JULYUPDATE_RESET",
            "ADMINHACKED",
            "SEATROLLING",
            "24NOADMIN",
            "ADMIN_TROLL",
            "NEWTROLL",
            "SECRET_ADMIN",
            "staffbattle",
            "NOEXPLOIT",
            "NOOB2ADMIN",
            "CODESLIDE",
            "fruitconcepts",
            "krazydares"
        }
        local v1 = "LIGHTNINGABUSE"
        local v6 = "BANEXPLOIT"
        v1 = game
        v1 = v1:GetService("ReplicatedStorage")
        v1 = v1:WaitForChild("Remotes")
        v1 = v1:FindFirstChild("Redeem")
        if not v1 then
            return
        end
        for v5, v6 in ipairs(v0) do
            task.wait(0)
            local v8 = function()
                if v1.InvokeServer then
                    v1:InvokeServer(v6)
                else
                    v1:FireServer(v6)
                end
            end
            pcall(v8)
        end
        goto L68
    end
}
v25 = "Text"
v26 = "Redeem All Codes"
v25 = "Func"
v22(v22, v24)
v22 = GRP_Misc_Server_Function
v24 = "AddButton"
v24 = {
    [v25] = v26,
    [v25] = function()
        local v0 = game:GetService("TeleportService")
        v0:Teleport(game.PlaceId, game.Players.LocalPlayer)
    end
}
v25 = "Text"
v26 = "Rejoin Server"
v25 = "Func"
v22(v22, v24)
v22 = GRP_Misc_Server_Function
v24 = "AddButton"
v24 = {
    [v25] = v26,
    [v25] = function()
        task.spawn(function()
            local v0 = game
            local v2 = "HttpService"
            v0 = v0:GetService(v2)
            local v1 = game
            v1 = v1:GetService("TeleportService")
            v2 = game
            v2 = v2:GetService("Players")
            local v4 = function()
                local v0 = game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
                local v1 = v0:JSONDecode(v0)
                return v1.data
            end
            v3, v4 = pcall(v4)
            if v3 then
                if v4 then
                    local v5 = nil
                    for v9, v10 in pairs(v4) do
                        if v10.playing < v10.maxPlayers then
                            v5 = v10.id
                        end
                    end
                    goto L28
                    if v5 then
                        local v7 = function()
                            v1:TeleportToPlaceInstance(game.PlaceId, v5, v2.LocalPlayer)
                        end
                        pcall(v7)
                    end
                end
            end
        end)
    end
}
v25 = "Text"
v26 = "Hop Server"
v25 = "Func"
v22(v22, v24)
v22 = GRP_Misc_Server_Function
v24 = "AddButton"
v24 = { [v25] = v26, [v25] = v26 }
v25 = "Text"
v26 = "Hop to Lowest Players"
v25 = "Func"
v26 = function()
    local v0 = game
    local v2 = "HttpService"
    v0 = v0:GetService(v2)
    local v1 = game:GetService("TeleportService")
    v2 = "https://games.roblox.com/v1/games/"
    v2 = v2 .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
    local v3 = function(a0)
        local v1 = game.HttpGet
        local v2 = game
        local v3 = v2
        if a0 then
            if "&cursor=" .. a0 then goto L13 end
        else
        end
        v1 = game:HttpGet(v3 .. v4)
        return v0:JSONDecode(v1)
        return v2
    end
    local v6 = v3(nil)
    local v5 = v6.data[1]
    if not v6.data[1] then goto L18 end
    v1:TeleportToPlaceInstance(game.PlaceId, v5.id, v21)
end
v22(v22, v24)
v22 = game
v24 = "ReplicatedStorage"
v22 = v22:GetService(v24)
v23 = GRP_Misc_Server_Function
v25 = "AddButton"
v25 = {
    [v26] = v27,
    [v26] = function()
        local v0 = game
        v0 = v0:GetService("HttpService")
        local v1 = game:GetService("TeleportService")
        local v2 = game:GetService("Stats")
        local v3 = function(a0, a1)
            local v2 = string
            v2 = v2.format
            v2 = v2("https://games.roblox.com/v1/games/%d/servers/Public?limit=%d", a0, a1)
            local v4 = function()
                return v0:JSONDecode(game:HttpGet(v2))
                return v0
            end
            v3, v4 = pcall(v4)
            if v3 then
                if v4 then
                    if v4.data then
                        return v4.data
                    end
                end
            end
            return nil
        end
        local v4 = v3(game.PlaceId, 100)
        if not v4 then
            return
        end
        local v5 = v4[1]
        for v9, v10 in pairs(v4) do
            if v10.ping < v5.ping then
                if v10.playing < v10.maxPlayers then
                end
            end
        end
        goto L28
        local v6 = tonumber
        local v7 = v2.Network.ServerStatsItem["Data Ping"]:GetValueString()
        v6 = v6(v7:match("(%d+)"))
        if 100 <= v6 then
            v1:TeleportToPlaceInstance(game.PlaceId, v5.id)
        end
    end
}
v26 = "Text"
v27 = "Hop to Lowest Pings Server"
v26 = "Func"
v23(v23, v25)
v23 = GRP_Misc_Server_Function
v25 = "AddInput"
v25 = "Input_Job_Id"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.Rechat = a0
    end
}
v27 = "Text"
v28 = "Input Job Id"
v27 = "Default"
v28 = ""
v27 = "Placeholder"
v28 = "Job ID"
v27 = "Callback"
v23(v23, v25, v26)
v23 = GRP_Misc_Server_Function
v25 = "AddButton"
v25 = { [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "Teleport [Job ID]"
v26 = "Func"
v27 = function()
    if _G.Rechat then
        if _G.Rechat ~= "" then
            local v0 = game:GetService("TeleportService")
            v0:TeleportToPlaceInstance(game.PlaceId, _G.Rechat, v21)
        end
    end
end
v23(v23, v25)
v23 = GRP_Misc_Server_Function
v25 = "AddButton"
v25 = {
    [v26] = v27,
    [v26] = function()
        setclipboard(tostring(game.JobId))
    end
}
v26 = "Text"
v27 = "Copy JobID"
v26 = "Func"
v23(v23, v25)
v23 = "Misc"
v23 = v14[v23]
v25 = "AddLeftGroupbox"
v25 = "Player Gui / Others"
v23 = v23(v23, v25)
GRP_Misc_Player_Gui_Others = v23
v23 = GRP_Misc_Player_Gui_Others
v25 = "AddButton"
v25 = { [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "Open Awakenings Expert"
v26 = "Func"
v27 = function()
    v21.PlayerGui.Main.AwakeningToggler.Visible = true
end
v23(v23, v25)
v23 = GRP_Misc_Player_Gui_Others
v25 = "AddButton"
v25 = { [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "Open Title Selection"
v26 = "Func"
v27 = function()
    v22.Remotes.CommF_:InvokeServer("getTitles", true)
    v21.PlayerGui.Main.Titles.Visible = true
end
v23(v23, v25)
v23 = GRP_Misc_Player_Gui_Others
v25 = "AddToggle"
v25 = "Disable_Chat_GUI"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.Rechat = a0
        if _G.Rechat == true then
            local v1 = game:GetService("StarterGui")
            v1:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
        else
            if _G.Rechat == false then
                local v1 = game:GetService("StarterGui")
                v1:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
            end
        end
    end
}
v27 = "Text"
v28 = "Disable Chat GUI"
v27 = "Default"
v28 = false
v27 = "Callback"
v23 = v23(v23, v25, v26)
DisbleChat = v23
v23 = GRP_Misc_Player_Gui_Others
v25 = "AddToggle"
v25 = "Disable_Leader_Board_GUI"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        ReLeader = a0
        if ReLeader == true then
            local v1 = game:GetService("StarterGui")
            v1:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        else
            if ReLeader == false then
                local v1 = game:GetService("StarterGui")
                v1:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
            end
        end
    end
}
v27 = "Text"
v28 = "Disable Leader Board GUI"
v27 = "Default"
v28 = false
v27 = "Callback"
v23 = v23(v23, v25, v26)
DisbleLeaderB = v23
v23 = GRP_Misc_Player_Gui_Others
v25 = "AddButton"
v25 = { [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "Set Pirate Team"
v26 = "Func"
v27 = function()
    v22.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
end
v23(v23, v25)
v23 = GRP_Misc_Player_Gui_Others
v25 = "AddButton"
v25 = { [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "Set Marine Team"
v26 = "Func"
v27 = function()
    v22.Remotes.CommF_:InvokeServer("SetTeam", "Marines")
end
v23(v23, v25)
v23 = GRP_Misc_Player_Gui_Others
v25 = "AddToggle"
v25 = "Unlock_All_Portals"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.PortalUnLock = a0
    end
}
v27 = "Text"
v28 = "Unlock All Portals"
v27 = "Default"
v28 = false
v27 = "Callback"
v23 = v23(v23, v25, v26)
UnPortal = v23
v23 = spawn
v24 = function()
    while true do
        if not wait(Sec) then break end
        local v1 = function()
            if _G.PortalUnLock then
                if v9.Pos(CstlePos_Miti, 8) then
                    v22.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-12471.169921875, 374.94024658203, -7551.677734375))
                else
                    if v9.Pos(Man3Pos_Miti, 8) then
                        v22.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5072.08984375, 314.5412902832, -3151.1098632812))
                    else
                        if v9.Pos(HydraPos_Miti, 8) then
                            v22.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5748.7587890625, 610.44982910156, -267.81704711914))
                        else
                            if v9.Pos(HydratoCastle, 8) then
                                v22.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-5072.08984375, 314.5412902832, -3151.1098632812))
                            end
                        end
                    end
                end
            end
        end
        pcall(v1)
    end
end
v23(v24)
v23 = "Misc"
v23 = v14[v23]
v25 = "AddLeftGroupbox"
v25 = "Graphics / Haki Stats"
v23 = v23(v23, v25)
GRP_Misc_Graphics_Haki_Stats = v23
v23 = { v24, v25, v26, v27, v28, v29 }
v24 = "State 0"
v25 = "State 1"
v26 = "State 2"
v27 = "State 3"
v28 = "State 4"
v29 = "State 5"
HakiSt = v23
v23 = GRP_Misc_Graphics_Haki_Stats
v25 = "AddDropdown"
v25 = "Select_Haki_States"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.SelectStateHaki = a0
    end
}
v27 = "Text"
v28 = "Select Haki States"
v27 = "Values"
v28 = HakiSt
v27 = "Default"
v28 = 1
v27 = "Callback"
v23 = v23(v23, v25, v26)
HakiStat = v23
v23 = GRP_Misc_Graphics_Haki_Stats
v25 = "AddButton"
v25 = { [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "ChangeBusoStage"
v26 = "Func"
v27 = function()
    if _G.SelectStateHaki == "State 0" then
        v22.Remotes.CommF_:InvokeServer("ChangeBusoStage", 0)
    else
        if _G.SelectStateHaki == "State 1" then
            v22.Remotes.CommF_:InvokeServer("ChangeBusoStage", 1)
        else
            if _G.SelectStateHaki == "State 2" then
                v22.Remotes.CommF_:InvokeServer("ChangeBusoStage", 2)
            else
                if _G.SelectStateHaki == "State 3" then
                    v22.Remotes.CommF_:InvokeServer("ChangeBusoStage", 3)
                else
                    if _G.SelectStateHaki == "State 4" then
                        v22.Remotes.CommF_:InvokeServer("ChangeBusoStage", 4)
                    else
                        if _G.SelectStateHaki == "State 5" then
                            v22.Remotes.CommF_:InvokeServer("ChangeBusoStage", 5)
                        end
                    end
                end
            end
        end
    end
end
v23(v23, v25)
v23 = GRP_Misc_Graphics_Haki_Stats
v25 = "AddToggle"
v25 = "Turn_on_RTX_Mode"
v26 = { [v27] = v28, [v27] = v28, [v27] = v28 }
v27 = "Text"
v28 = "Turn on RTX Mode"
v27 = "Default"
v28 = false
v27 = "Callback"
v28 = function(a0)
    _G.RTXMode = a0
    for v4, v5 in pairs(game.Lighting:GetChildren()) do
        if v5.Name ~= "RTXColorCorrection" then
            if v5.Name == "RTXTint" then goto L17 end
        else
            v5:Destroy()
        end
    end
    goto L10
    if _G.RTXMode then
        local v1 = Instance.new("ColorCorrectionEffect", game.Lighting)
        v1.Name = "RTXColorCorrection"
        local v2 = Instance.new("ColorCorrectionEffect", game.Lighting)
        v2.Name = "RTXTint"
        OldAmbient = game.Lighting.Ambient
        OldBrightness = game.Lighting.Brightness
        OldColorShift_Top = game.Lighting.ColorShift_Top
        OldBrightnessc = v1.Brightness
        OldContrastc = v1.Contrast
        OldTintColorc = v1.TintColor
        OldTintColore = v2.TintColor
        v1.Brightness = 0.176
        v1.Contrast = 0.39
        v1.TintColor = Color3.fromRGB(217, 145, 57)
        v2.TintColor = Color3.fromRGB(217, 145, 57)
        game.Lighting.FogEnd = 999
        local v4 = function()
            while true do
                if not _G.RTXMode then break end
                wait()
                local v0 = game.Lighting
                local v1 = Color3.fromRGB(33, 33, 33)
                v0.Ambient = v1
                game.Lighting.Brightness = 0.3
                if not _G.RTXMode then
                    break
                end
                if not v21.Character then continue end
                if not v21.Character:FindFirstChild("HumanoidRootPart") then continue end
                if v21.Character.HumanoidRootPart:FindFirstChild("RTXPointLight") then continue end
                v0 = Instance.new("PointLight")
                v0.Name = "RTXPointLight"
                v0.Parent = v21.Character.HumanoidRootPart
                v0.Range = 15
                v0.Color = Color3.fromRGB(217, 145, 57)
            end
        end
        spawn(v4)
    else
        pcall(function()
            if OldAmbient then
                game.Lighting.Ambient = OldAmbient
            end
            if OldBrightness then
                game.Lighting.Brightness = OldBrightness
            end
            if OldColorShift_Top then
                game.Lighting.ColorShift_Top = OldColorShift_Top
            end
            game.Lighting.FogEnd = 2500
        end)
        for v4, v5 in pairs(game.Lighting:GetChildren()) do
            if v5.Name ~= "RTXColorCorrection" then
                if v5.Name == "RTXTint" then goto L101 end
            else
                v5:Destroy()
            end
        end
        goto L93
        if v21.Character then
            if v21.Character:FindFirstChild("HumanoidRootPart") then
                local v1 = v21.Character.HumanoidRootPart:FindFirstChild("RTXPointLight")
                if v21.Character.HumanoidRootPart:FindFirstChild("RTXPointLight") then
                    v1:Destroy()
                end
            end
        end
    end
end
v23 = v23(v23, v25, v26)
rtxM = v23
v23 = GRP_Misc_Graphics_Haki_Stats
v25 = "AddButton"
v25 = { [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "Turn on Fast Mode"
v26 = "Func"
v27 = function()
    v0, v1 = workspace:GetDescendants()
    for v5, v6 in next, v0, v1 do
        if table.find(v2, v6.ClassName) then
            v6.Material = "Plastic"
        end
    end
    goto L8
end
v23(v23, v25)
v23 = GRP_Misc_Graphics_Haki_Stats
v25 = "AddButton"
v25 = {
    [v26] = v27,
    [v26] = function()
        LowCpu()
    end
}
v26 = "Text"
v27 = "Turn on Low CPU"
v26 = "Func"
v23(v23, v25)
v23 = GRP_Misc_Graphics_Haki_Stats
v25 = "AddButton"
v25 = { [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "Turn on increase Boats"
v26 = "Func"
v27 = function()
    for v3, v4 in pairs(workspace.Boats:GetChildren()) do
        local v5 = tostring(v4.Owner.Value)
        local v6 = tostring(v21.Name)
        if v5 == v6 then
            for v8, v9 in pairs(v4:GetDescendants()) do
                if v9:IsA("VehicleSeat") then
                    v9.MaxSpeed = 350
                    v9.Torque = 0.2
                    v9.TurnSpeed = 5
                    v9.HeadsUpDisplay = true
                end
            end
            goto L24
        end
    end
    goto L8
end
v23(v23, v25)
v23 = GRP_Misc_Graphics_Haki_Stats
v25 = "AddButton"
v25 = {
    [v26] = v27,
    [v26] = function()
        for v3, v4 in pairs(game.Lighting:GetChildren()) do
            if v4.Name ~= "Sky" then
                if v4.Name == "LightingLayers" or v4.Name == "SeaTerrorCC" then goto L21 end
                if v4.Name ~= "FantasySky" then continue end
            else
                v4:Destroy()
            end
        end
        goto L8
    end
}
v26 = "Text"
v27 = "Remove Sky Fog"
v26 = "Func"
v23(v23, v25)
v23 = "Misc"
v23 = v14[v23]
v25 = "AddLeftGroupbox"
v25 = "Configure - God"
v23 = v23(v23, v25)
GRP_Misc_Configure_God = v23
v23 = GRP_Misc_Configure_God
v25 = "AddButton"
v25 = { [v26] = v27, [v26] = v27 }
v26 = "Text"
v27 = "Rain Fruits (Client)"
v26 = "Func"
v27 = function()
    if v22:FindFirstChild("Assets") then
        if v22.Assets:FindFirstChild("Models") then
            local v0 = v22.Assets.Models:GetChildren()
            for v4, v5 in pairs(v0) do
                if v5:IsA("Model") then
                    if v5.Name ~= "IceSpikes4" then
                        local v6 = v5:Clone()
                        v6.Parent = workspace
                        if v6:FindFirstChild("Float") then
                            v6.Float:Destroy()
                        end
                        local v8 = v6
                        local v7 = v6.SetPrimaryPartCFrame
                        local v9 = CFrame.new
                        local v10 = v21.Character.HumanoidRootPart.Position
                        local v11 = Vector3.new
                        local v12 = math.random(-50, 50)
                        v11 = v11(v12, 100, math.random(-50, 50))
                        v6:SetPrimaryPartCFrame(v9(v10 + v11))
                    end
                end
            end
            goto L24
        end
    end
end
v23(v23, v25)
v23 = GRP_Misc_Configure_God
v25 = "AddToggle"
v25 = "Turn_on_Full_Bright"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.SelectDN = a0
    end
}
v27 = "Text"
v28 = "Turn on Full Bright"
v27 = "Default"
v28 = false
v27 = "Callback"
v23 = v23(v23, v25, v26)
briggt1 = v23
v23 = GRP_Misc_Configure_God
v25 = "AddDropdown"
v25 = "Select_Time"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.SelectDN = a0
    end
}
v27 = "Text"
v28 = "Select Time"
v27 = "Values"
v28 = { v29, v30 }
v29 = "Day"
v30 = "Night"
v27 = "Default"
v28 = 1
v27 = "Callback"
v23 = v23(v23, v25, v26)
DayN = v23
v23 = GRP_Misc_Configure_God
v25 = "AddToggle"
v25 = "Turn_on_Time"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.daylightN = a0
    end
}
v27 = "Text"
v28 = "Turn on Time"
v27 = "Default"
v28 = false
v27 = "Callback"
v23 = v23(v23, v25, v26)
dayornight = v23
v23 = task
v24 = "spawn"
v23 = v23[v24]
v23(function()
    while task.wait() do
        if not _G.daylightN then continue end
        if _G.SelectDN == "Day" then
            Lighting.ClockTime = 12
            continue
        end
        if not (_G.SelectDN == "Night") then continue end
        Lighting.ClockTime = 0
    end
end)
v23 = GRP_Misc_Configure_God
v25 = "AddToggle"
v25 = "Turn_on_Walk_on_Water"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.WalkWater_Part = a0
        if _G.WalkWater_Part then
            local v1 = game:GetService("Workspace")
            v1.Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
        else
            local v1 = game:GetService("Workspace")
            v1.Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
        end
    end
}
v27 = "Text"
v28 = "Turn on Walk on Water"
v27 = "Default"
v28 = true
v27 = "Callback"
v23 = v23(v23, v25, v26)
walkWater = v23
v23 = GRP_Misc_Configure_God
v25 = "AddToggle"
v25 = "Turn_on_Ice_Walk"
v26 = {
    [v27] = v28,
    [v27] = v28,
    [v27] = function(a0)
        _G.WalkWater = a0
    end
}
v27 = "Text"
v28 = "Turn on Ice Walk"
v27 = "Default"
v28 = false
v27 = "Callback"
v23 = v23(v23, v25, v26)
iceWalk = v23
v23 = spawn
v24 = function()
    while true do
        if not task.wait() then break end
        if not _G.WalkWater then continue end
        local v1 = function()
            local v0 = v21
            v0 = v0.Character
            if v0 then
                v0 = v21
                v0 = v0.Character
                v0 = v0:FindFirstChild("LeftFoot")
                if v0 then
                    v0 = v22
                    v0 = v0.Assets
                    v0 = v0.Models
                    v0 = v0.IceSpikes4
                    v0 = v0:Clone()
                    v0.Parent = workspace
                    local v1 = Vector3.new
                    local v2 = math.random(10, 12)
                    v2 = 3 + v2
                    local v3 = 1.7
                    local v4 = math.random(10, 12)
                    v0.Size = v1(v2, v3, 3 + v4)
                    v0.Color = Color3.fromRGB(128, 187, 219)
                    v1 = CFrame.new(v21.Character.Head.Position.X, -3.8, v21.Character.Head.Position.Z)
                    v2 = CFrame.Angles
                    v3 = math.random()
                    v3 = (v3 - 0.5) * 0.06
                    v4 = math.random()
                    v4 = v4 * 7
                    local v5 = math.random()
                    v2 = v2(v3, v4, (v5 - 0.5) * 0.07)
                    v0.CFrame = v1 * v2
                    v1 = { Size = Vector3.new(0, 0.3, 0) }
                    v2 = TW.Create
                    v3 = TW
                    v4 = v0
                    v5 = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                    v2 = TW:Create(v4, v5, v1)
                    v5 = function()
                        v0:Destroy()
                    end
                    v2.Completed:Connect(v5)
                    v2:Play()
                end
            end
        end
        pcall(v1)
    end
end
v23(v24)
v23 = game
v23 = v23.Players
v23 = v23.LocalPlayer
v24 = function(a0)
    if not a0 then
        return false
    end
    local v1 = a0:FindFirstChild("Humanoid")
    if not v1 then v2 = v1; goto L16 end
    if 0 >= v1.Health then
        local v2 = false
    end
    ::L16::
    return true
end
v25 = function(a0, a1)
    local v2 = game:GetService("Workspace")
    v2 = v2.Enemies:GetChildren()
    local v3 = game:GetService("Players")
    v3 = v3:GetPlayers()
    local v4 = {}
    local v5 = a0:GetPivot().Position
    for v9, v10 in ipairs(v2) do
        local v11 = v10:FindFirstChild("HumanoidRootPart")
        if v11 then
            if v24(v10) then
                if (v11.Position - v5).Magnitude <= a1 then
                    table.insert(v4, v10)
                end
            end
        end
    end
    goto L22
    for v9, v10 in ipairs(v3) do
        if v10 ~= v23 then
            if v10.Character then
                local v11 = v10.Character:FindFirstChild("HumanoidRootPart")
                if v10.Character:FindFirstChild("HumanoidRootPart") then
                    if v24(v10.Character) then
                        if (v11.Position - v5).Magnitude <= a1 then
                            table.insert(v4, v10.Character)
                        end
                    end
                end
            end
        end
    end
    goto L49
    return v4
end
v26 = function()
    local v0 = game:GetService("Players")
    if not v0.LocalPlayer.Character then
        return
    end
    local v2 = nil
    v3, v4, v5 = ipairs(v1:GetChildren())
    local v9 = v5
    local v6 = v0(v3, v4, v9)
    while true do
        local v7 = table.pack(v6())
        if not v7[1] then break end
        local v8 = v7[3]
        v9 = v7[3]:IsA("Tool")
        if not v9 then continue end
        break
    end
    if not v2 then
        return
    end
    v9 = 60
    local v7 = v25(v1, v9)
    if #v7 == 0 then
        return
    end
    local v8 = game:GetService("ReplicatedStorage")
    v9 = v8:FindFirstChild("Modules")
    if not v9 then
        return
    end
    local v10 = v8:WaitForChild("Modules")
    v10 = v10:WaitForChild("Net")
    v10 = v10:WaitForChild("RE/RegisterAttack")
    local v11 = v8:WaitForChild("Modules")
    v11 = v11:WaitForChild("Net")
    v11 = v11:WaitForChild("RE/RegisterHit")
    if v10 then
        if not v11 then goto L85 end
    else
    ::L85::
        return
    end
    local v12 = {}
    v14, v15, v16 = ipairs(v7)
    for v20, v21 in v14, v15, v16 do
        if not v21:GetAttribute("IsBoat") then
            local v22 = { "RightLowerArm", "RightUpperArm", "LeftLowerArm", "LeftUpperArm", "RightHand", "LeftHand" }
            local v24 = v21
            local v23 = v21.FindFirstChild
            local v25 = math.random(#v22)
            v23 = v21:FindFirstChild(v22[v25])
            if not v23 then
            end
            if v23 then
                local v26 = { v21, v23 }
                table.insert(v12, v26)
            end
        end
    end
    goto L95
    if not v13 then
        return
    end
    v10:FireServer(0)
    local v17 = v0:FindFirstChild("PlayerScripts")
    if not v17 then
        return
    end
    local v18 = v17:FindFirstChildOfClass("LocalScript")
    while true do
        if v18 then break end
        v17.ChildAdded:Wait()
        local v19 = v17:FindFirstChildOfClass("LocalScript")
    end
    local v19 = nil
    if getsenv then
        v20, v21 = pcall(getsenv, v18)
        if v20 then
            if v21 then
            end
        end
    end
    local v21 = function()
        local v0 = require(v9.Flags)
        v0 = v0.COMBAT_REMOTE_THREAD
        if not v0.COMBAT_REMOTE_THREAD then
        end
        return v0
    end
    v20, v21 = pcall(v21)
    if v20 then
        if not v21 or not v19 then goto L190 end
        v19(v13, v12)
    else
    ::L190::
        if v20 then
            if not v21 then
                v11:FireServer(v13, v12)
            end
        end
    end
end
AttackNoCoolDown = v26
v23 = require
v24 = game
v24 = v24.ReplicatedStorage
v25 = "Util"
v24 = v24[v25]
v25 = "CameraShaker"
v24 = v24[v25]
v23 = v23(v24)
CameraShakerR = v23
v23 = CameraShakerR
v25 = "Stop"
v23(v23)
v23 = function()
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        local v5 = v4:FindFirstChild("UpperTorso")
        if not v4:FindFirstChild("UpperTorso") then
            v5 = v4:FindFirstChild("Head")
        end
        local v6 = v4:FindFirstChild("HumanoidRootPart", true)
        if v4:FindFirstChild("HumanoidRootPart", true) then
            if v5 then
                if (v4.Head.Position - v21.Character.HumanoidRootPart.Position).Magnitude <= 50 then
                    return true, v5.Position
                end
            end
        end
    end
    goto L8
    for v3, v4 in pairs(workspace.SeaBeasts:GetChildren()) do
        if v4:FindFirstChild("HumanoidRootPart") then
            if v4:FindFirstChild("Health") then
                if 0 < v4.Health.Value then
                    return true, v4.HumanoidRootPart.Position
                end
            end
        end
    end
    goto L48
    for v3, v4 in pairs(workspace.Enemies:GetChildren()) do
        if v4:FindFirstChild("Health") then
            if 0 < v4.Health.Value then
                if v4:FindFirstChild("VehicleSeat") then
                    return true, v4.Engine.Position
                end
            end
        end
    end
    goto L78
end
get_Monster = v23
v23 = function()
    local v0 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
    v1, v2 = getconnections(v0.Activated)
    for v6, v7 in next, v1, v2 do
        local v8 = typeof(v7.Function)
        if v8 == "function" then
            getupvalues(v7.Function)
        end
    end
    goto L15
end
Actived = function()
    local v0 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
    v1, v2 = getconnections(v0.Activated)
    for v6, v7 in next, v1, v2 do
        local v8 = typeof(v7.Function)
        if v8 == "function" then
            getupvalues(v7.Function)
        end
    end
    goto L15
end
v23 = task
v24 = "spawn"
v23 = v23[v24]
v23(function()
    RunSer.Heartbeat:Connect(function()
        pcall(function()
            if not _G.Seriality then
                return
            end
            AttackNoCoolDown()
            local v0 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
            local v1 = v0.ToolTip
            local v2 = get_Monster()
            if v1 == "Blox Fruit" then
                if v2 then
                    local v3 = v0:FindFirstChild("LeftClickRemote")
                    if v3 then
                        Actived()
                        local v5 = v3
                        local v4 = v3.FireServer
                        local v6 = Vector3.new(0.01, -500, 0.01)
                        v3:FireServer(v6, 1, true)
                        v3:FireServer(false)
                    end
                end
            end
        end)
    end)
end)
v23 = game
v25 = "Players"
v23 = v23:GetService(v25)
v24 = game
v26 = "RunService"
v24 = v24:GetService(v26)
v25 = game
v27 = "ReplicatedStorage"
v25 = v25:GetService(v27)
v26 = game
v28 = "Workspace"
v26 = v26:GetService(v28)
v27 = v23.LocalPlayer
v28 = v27.Character
if not v28 then
    v28 = "CharacterAdded"
    v28 = v27[v28]
    v30 = "Wait"
    v28(v28)
end
v28 = function(a0, a1)
    local v3 = function()
        return a0:WaitForChild(a1)
        return v0
    end
    v2, v3 = pcall(v3)
    return v3
end
v29 = v28
v30 = v26
v31 = "Enemies"
v29 = v29(v30, v31)
v30 = v28
v31 = v26
v32 = "Characters"
v30 = v30(v31, v32)
v31 = v28
v32 = v25
v33 = "Modules"
v31 = v31(v32, v33)
v32 = v28
v33 = v31
v32 = v32(v33, "Net")
v33 = {
    ["Rate"] = v35,
    ["Enabled"] = v35,
    ["IsAlive"] = function(a0)
        local v1 = a0:FindFirstChild("Humanoid")
        if a0:FindFirstChild("Humanoid") then
            if 0 < v1.Health then
                return true
            end
        end
        return false
    end,
    ["GetNearbyTargets"] = function(a0, a1)
        local v2 = a0:GetPivot()
        local v3 = {}
        v2 = v2.Position
        local v4 = a1:GetChildren()
        for v8 = 1, #v4 do
            local v9 = v4[v8]
            local v10 = v4[v8]:FindFirstChild("Humanoid")
            local v11 = v9:FindFirstChild("HumanoidRootPart")
            if v10 then
                if v11 then
                    if 0 < v10.Health then
                        if (v11.Position - v2).Magnitude <= 60 then
                            table.insert(v3, v9)
                        end
                    end
                end
            end
        end
        return v3
    end,
    [v35] = v34,
    [v35] = v36,
    [v35] = v36
}
v35 = 2e-09
v35 = true
local v34 = function(a0)
    local v1 = {}
    for v5 = 1, #a0 do
        local v6 = a0[v5]
        local v7 = a0[v5]:FindFirstChild("Head")
        if not a0[v5]:FindFirstChild("Head") then
        end
        if v7 then
            local v10 = { v6, v7 }
            table.insert(v1, v10)
        end
    end
    return v1
end
v35 = "GetTargetParts"
v35 = "GetAllTargets"
v36 = function(a0)
    local v1 = v33.GetNearbyTargets(a0, v29)
    local v2 = v33.GetNearbyTargets(a0, v30)
    local v3 = {}
    for v7 = 1, #v1 do
        table.insert(v3, v1[v7])
    end
    for v7 = 1, #v2 do
        table.insert(v3, v2[v7])
    end
    return v3
end
v35 = "ExecuteFastAttack"
v36 = function()
    if not v27.Character then
        return
    end
    if not v0:FindFirstChildOfClass("Tool") then
        return
    end
    local v1 = v33.GetAllTargets(v0)
    if #v1 < 1 then
        return
    end
    local v2 = v33.GetTargetParts(v1)
    if #v2 < 1 then
        return
    end
    local v3 = v32["RE/RegisterHit"]
    v32["RE/RegisterAttack"]:FireServer(v33.Rate)
    v3:FireServer(v2[1][2], v2)
end
v35 = nil
v36 = nil
v37 = function()
    local v1 = { v25.Util, v25.Common, v25.Remotes, v25.Assets, v25.FX }
    for v3, v4 in ipairs(v1) do
        local v5 = v4:GetChildren()
        for v9, v10 in ipairs(v5) do
            if v10:IsA("RemoteEvent") then
                if v10:GetAttribute("Id") then
                    v35 = v10
                    v36 = v10:GetAttribute("Id")
                end
            end
        end
        goto L22
        local v8 = function(a0)
            if a0:IsA("RemoteEvent") then
                if a0:GetAttribute("Id") then
                    v35 = a0
                    v36 = a0:GetAttribute("Id")
                end
            end
        end
        v4.ChildAdded:Connect(v8)
    end
    goto L16
end
v38 = v37
v38()
v38 = { ["Execute"] = v40 }
local v40 = function()
    local v0 = v27
    v0 = v0.Character
    if not v0 then
        return
    end
    local v1 = v0:FindFirstChild("HumanoidRootPart")
    if not v1 then
        return
    end
    local v2 = {}
    local v3 = function(a0)
        local v1 = a0:GetChildren()
        for v5 = 1, #v1 do
            local v6 = v1[v5]
            local v7 = v1[v5]:FindFirstChild("Humanoid")
            local v8 = v6:FindFirstChild("HumanoidRootPart")
            if v7 then
                if v8 then
                    if 0 < v7.Health then
                        if v6 ~= v0 then
                            if (v8.Position - v1.Position).Magnitude <= 60 then
                                local v9 = v6:GetChildren()
                                for v13, v14 in ipairs(v9) do
                                    if v14:IsA("BasePart") then
                                        local v17 = { v6, v14 }
                                        table.insert(v2, v17)
                                    end
                                end
                                goto L37
                            end
                        end
                    end
                end
            end
        end
    end
    v3(v29)
    v3(v30)
    local v4 = v0:FindFirstChildOfClass("Tool")
    if 0 < #v2 then
        if v4 then
            local v5 = v4:GetAttribute("WeaponType")
            if v5 ~= "Melee" then
                v5 = v4:GetAttribute("WeaponType")
                if v5 ~= "Sword" then goto L101 end
            else
                v5 = v31.Net.seed:InvokeServer()
                local v6 = v32["RE/RegisterHit"]
                v32["RE/RegisterAttack"]:FireServer()
                local v7 = v2[1][1]:FindFirstChild("Head")
                if not v7 then
                    return
                end
                local v12 = {}
                v6:FireServer(v7, v2, v12)
                local v8 = v35
                if v8 then
                    v8 = math
                    v8 = v8.floor
                    local v9 = v26:GetServerTimeNow()
                    v8 = v8(v9 / 10 % 10)
                    v8 = v8 + 1
                    v12 = function(a0)
                        local v1 = string.char
                        local v2 = bit32.bxor
                        local v3 = string.byte(a0)
                        return v1(v2(v3, v8))
                        return v1
                    end
                    v9 = string.gsub("RE/RegisterHit", ".", v12)
                    local v10 = bit32.bxor(v36 + 909090, v5 * 2)
                    local v11 = cloneref(v35)
                    v11:FireServer(v9, v10, v7, v2)
                end
            end
        end
    end
end
v39 = function()
    local v0 = require(v25.Util.CameraShaker)
    v0:Stop()
end
v40 = function()
    local v1 = function()
        while task.wait(v33.Rate) do
            v33.ExecuteFastAttack()
        end
    end
    task.spawn(v1)
    local v2 = function()
        pcall(v38.Execute)
    end
    v24.Heartbeat:Connect(v2)
end
v40()
local v41 = function()
    local v2 = {
        Title = "Banana Cat Hub",
        Description = "Ui Load Done",
        Icon = "rbxassetid://5009915795",
        Duration = 5
    }
    v12:Notify(v2)
end
pcall(v41)
