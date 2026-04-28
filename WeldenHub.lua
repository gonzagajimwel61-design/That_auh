-- [[ WELDEN HUB: ONI EDITION ]] --
-- UI: Quantum Onyx | Status: Keyless

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua"))()

local Window = Library:CreateWindow({
    Name = "WELDEN HUB | ONI",
    Theme = "Dark Red",
    Size = UDim2.new(0, 360, 0, 240)
})

-- [ TABS ]
local MainTab = Window:CreateTab("Auto Farm")
local RaidTab = Window:CreateTab("Raids")
local SeaTab = Window:CreateTab("Sea Events")
local MiscTab = Window:CreateTab("Misc/Chest")

-- [ VARIABLES ]
_G.AutoFarm = false
_G.AutoChest = false
_G.SelectWeapon = "Melee"

-- [ MAIN TAB ]
MainTab:CreateDropdown({
    Name = "Select Weapon",
    Options = {"Melee", "Sword", "Blox Fruit", "Gun"},
    Default = "Melee",
    Callback = function(v) _G.SelectWeapon = v end
})

MainTab:CreateToggle({
    Name = "Auto Farm Level",
    Default = false,
    Callback = function(v) _G.AutoFarm = v end
})

-- [ RAID TAB ]
RaidTab:CreateToggle({
    Name = "Auto Start Raid",
    Default = false,
    Callback = function(v) _G.AutoStart = v end
})

-- [ SEA EVENTS ]
SeaTab:CreateToggle({
    Name = "Auto Sea Events",
    Default = false,
    Callback = function(v) _G.AutoSea = v end
})

-- [ CHEST TAB ]
MiscTab:CreateToggle({
    Name = "Auto Farm Chests",
    Default = false,
    Callback = function(v) _G.AutoChest = v end
})

-- [[ LOGIC HANDLERS ]]

-- Auto Chest Logic
task.spawn(function()
    while task.wait() do
        if _G.AutoChest then
            pcall(function()
                for _, v in pairs(game:GetService("Workspace"):GetChildren()) do
                    if v:IsA("Part") and v.Name:find("Chest") then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame
                        task.wait(0.1)
                    end
                end
            end)
        end
    end
end)

-- Notification
Library:SendNotification({
    Title = "WELDEN HUB",
    Content = "Keyless Access Granted. Oni Aura Active.",
    Duration = 5
})