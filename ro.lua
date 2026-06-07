--// LOAD LIBRARY (CORRECTED GITHUB GIST LINK)
local MadnessLib = loadstring(game:HttpGet("https://gist.githubusercontent.com/johnsonsetiawan17-svg/9f87f2e03a23789778405725f8d48981/raw/85f2c57f189b58ca6f559506fe77a57e05c8e9c3/Backup%20Madness%20Library"))()

--// SERVICES
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

--// VARIABLES
local LocalPlayer = Players.LocalPlayer
local CoreGui = (gethui and gethui()) or game:GetService("CoreGui")

-- Destroy existing UI configurations to prevent screen stacking
if CoreGui:FindFirstChild("MadnessV4") then CoreGui.MadnessV4:Destroy() end

-- List of all Ninja Legends Shop Tiers to iterate through
local ShopTiers = {"Ground", "Astral", "Mystical", "Space", "Tundra", "Eternal", "Sandstorm", "Thunderstorm", "Ancient", "Midnight", "Shadow", "Dark", "Chaos", "Element"}

--// WINDOW SETUP
local Main = MadnessLib:CreateWindow({
    Name = "Raze Hub",
    Key = "RAZE11" -- Change this to whatever key you want
})

--// TABS
local FarmTab = Main:CreateTab("Auto Farm")
local ShopTab = Main:CreateTab("Auto Shop")
local TeleportTab = Main:CreateTab("Islands")
local PlayerTab = Main:CreateTab("Player Mods")

--// CHEAT STATES & GLOBAL FLAGS
_G.AutoSwing = false
_G.AutoSell = false
_G.BuySwords = false
_G.BuyBelts = false
_G.InfJump = false
local WalkSpeedValue = 16

--=========================================
-- AUTO FARM TAB
--=========================================

FarmTab:CreateToggle("Auto Swing", false, function(state)
    _G.AutoSwing = state
    if state then
        task.spawn(function()
            local remote = LocalPlayer:FindFirstChild("ninjaEvent")
            while _G.AutoSwing do
                if remote then
                    remote:FireServer("swingKatana")
                end
                task.wait(0.1)
            end
        end)
    end
end)

FarmTab:CreateToggle("Auto Sell", false, function(state)
    _G.AutoSell = state
    if state then
        task.spawn(function()
            while _G.AutoSell do
                local char = LocalPlayer.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local sellCircles = game:GetService("Workspace"):FindFirstChild("sellAreaCircles")
                local mainCircle = sellCircles and sellCircles:FindFirstChild("sellAreaCircle16")
                local sellPad = mainCircle and mainCircle:FindFirstChild("circleInner")
                
                if root and sellPad then
                    sellPad.CFrame = root.CFrame
                end
                task.wait(0.3)
            end
        end)
    end
end)

--=========================================
-- AUTO SHOP TAB
--=========================================

ShopTab:CreateToggle("Auto Buy All Swords", false, function(state)
    _G.BuySwords = state
    if state then
        task.spawn(function()
            local remote = LocalPlayer:FindFirstChild("ninjaEvent")
            while _G.BuySwords do
                if remote then
                    for _, tier in ipairs(ShopTiers) do
                        if not _G.BuySwords then break end
                        remote:FireServer("buyAllSwords", tier)
                    end
                end
                task.wait(0.8)
            end
        end)
    end
end)

ShopTab:CreateToggle("Auto Buy All Belts", false, function(state)
    _G.BuyBelts = state
    if state then
        task.spawn(function()
            local remote = LocalPlayer:FindFirstChild("ninjaEvent")
            while _G.BuyBelts do
                if remote then
                    for _, tier in ipairs(ShopTiers) do
                        if not _G.BuyBelts then break end
                        remote:FireServer("buyAllBelts", tier)
                    end
                end
                task.wait(0.8)
            end
        end)
    end
end)

--=========================================
-- ISLANDS TELEPORT TAB
--=========================================

local function teleportToCoords(x, y, z)
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = CFrame.new(x, y, z)
    end
end

TeleportTab:CreateButton("Enchanted Island", function() teleportToCoords(52, 775, -11) end)
TeleportTab:CreateButton("Astral Island", function() teleportToCoords(211, 1990, -211) end)
TeleportTab:CreateButton("Mystical Island", function() teleportToCoords(172, 5675, -15) end)
TeleportTab:CreateButton("Space Island", function() teleportToCoords(191, 9345, 59) end)
TeleportTab:CreateButton("Tundra Island", function() teleportToCoords(201, 17065, 100) end)
TeleportTab:CreateButton("TP to Safe Zone / Spawn", function() teleportToCoords(25, 3, 4) end)

--=========================================
-- PLAYER MODS TAB
--=========================================

PlayerTab:CreateSlider("Speed Multiplier", 16, 300, 16, function(value)
    WalkSpeedValue = value
end)

PlayerTab:CreateToggle("Infinite Jump", false, function(state)
    _G.InfJump = state
end)

--=========================================
-- BACKGROUND ENGINE CONNECTIONS
--=========================================

RunService.Heartbeat:Connect(function()
    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = WalkSpeedValue
        end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if _G.InfJump and LocalPlayer.Character then
        local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then 
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping) 
        end
    end
end)