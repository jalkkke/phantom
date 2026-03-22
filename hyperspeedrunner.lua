-- Load Fluent (idontgiveaf version)
local Fluent = loadstring(game:HttpGet("https://github.com/1dontgiveaf/Fluent/releases/latest/download/main.lua"))()

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- Window
local Window = Fluent:CreateWindow({
    Title = "Phantom Hub - [⚡] Hyper Speed Runner",
    SubTitle = "Made by steliarecho",
    TabWidth = 160,
    Size = UDim2.fromOffset(500, 350),
    Acrylic = false,
    Theme = "Dark"
})

-- Tabs
local Tabs = {
    Main = Window:AddTab({ Title = "Main", Icon = "home" }),
    Misc = Window:AddTab({ Title = "Misc", Icon = "settings" })
}

-- States
local rebirthActive = false
local speedActive = false

-- 🔁 AUTO REBIRTH
Tabs.Main:AddToggle("rebirth", {
    Title = "🔁 Auto Rebirth",
    Default = false,
    Callback = function(v)
        rebirthActive = v

        if v then
            task.spawn(function()
                local remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("RequestRebirth")
                while rebirthActive do
                    remote:FireServer("free")
                    task.wait(0.1)
                end
            end)
        end
    end
})

-- 🚅 AUTO SPEED
Tabs.Main:AddToggle("speed", {
    Title = "🚅 Auto Speed",
    Default = false,
    Callback = function(v)
        speedActive = v

        if v then
            task.spawn(function()
                local remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("StepTaken")
                while speedActive do
                    remote:FireServer(9999999, false)
                    task.wait()
                end
            end)
        end
    end
})

-- 💰 TELEPORT
Tabs.Main:AddButton({
    Title = "💰 Get Cash",
    Callback = function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(-2, 7, -9076)
        end
    end
})

-- ❌ DESTROY UI (MOVED TO MISC TAB)
Tabs.Misc:AddButton({
    Title = "❌ Destroy UI",
    Callback = function()
        rebirthActive = false
        speedActive = false
        Fluent:Destroy()
    end
})

print("Phantom on top")