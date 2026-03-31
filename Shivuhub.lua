-- SHIVU HUB | Auto Block + Interface (Clean Version for Delta)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local autoBlockEnabled = true
local blockDistance = 21

-- === COOL INTRO ===
local introGui = Instance.new("ScreenGui")
introGui.ResetOnSpawn = false
introGui.Parent = player:WaitForChild("PlayerGui")

local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bg.BackgroundTransparency = 1
bg.Parent = introGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0.85, 0, 0.35, 0)
title.Position = UDim2.new(0.075, 0, 0.32, 0)
title.BackgroundTransparency = 1
title.Text = "SHIVU HUB"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 125
title.TextStrokeTransparency = 0.5
title.TextStrokeColor3 = Color3.fromRGB(120, 80, 255)
title.TextTransparency = 1
title.Parent = bg

-- Intro Animation
TweenService:Create(bg, TweenInfo.new(1.2), {BackgroundTransparency = 0.12}):Play()
TweenService:Create(title, TweenInfo.new(1.8, Enum.EasingStyle.Back), {TextTransparency = 0}):Play()

wait(3.3)
introGui:Destroy()

-- === MOVABLE BUTTON ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 230, 0, 95)
Frame.Position = UDim2.new(0.04, 0, 0.7, 0)
Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 35)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 16)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0.35, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "SHIVU HUB"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 20
TitleLabel.Parent = Frame

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0.9, 0, 0.55, 0)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.4, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
ToggleBtn.Text = "AUTO BLOCK: ON"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 21
ToggleBtn.Parent = Frame

Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 12)

local function updateToggle()
    ToggleBtn.Text = autoBlockEnabled and "AUTO BLOCK: ON" or "AUTO BLOCK: OFF"
    ToggleBtn.BackgroundColor3 = autoBlockEnabled and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(170, 0, 0)
end

ToggleBtn.MouseButton1Click:Connect(function()
    autoBlockEnabled = not autoBlockEnabled
    updateToggle()
end)

updateToggle()

-- === AUTO BLOCK LOGIC ===
local character = player.Character or player.CharacterAdded:Wait()
player.CharacterAdded:Connect(function(new) character = new end)

local function doBlock()
    if not autoBlockEnabled or not character or not character:FindFirstChild("HumanoidRootPart") then return end
    
    local root = character.HumanoidRootPart
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr \~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (plr.Character.HumanoidRootPart.Position - root.Position).Magnitude
            if dist < blockDistance then
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                task.wait(0.07)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                break
            end
        end
    end
end

RunService.Heartbeat:Connect(doBlock)

print("✅ SHIVU HUB Loaded Successfully | Drag the button | Tap to toggle")
