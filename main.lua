--// DepChaiHub | The Strongest Battlegrounds
--// LocalPlayer | Mobile + PC

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- Character / Humanoid
local function getHumanoid()
    local char = player.Character or player.CharacterAdded:Wait()
    return char:WaitForChild("Humanoid")
end

local humanoid = getHumanoid()

-- States
local speedOn = false
local jumpOn = false

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "DepChaiHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Intro Text
local intro = Instance.new("TextLabel")
intro.Size = UDim2.fromScale(1,1)
intro.BackgroundColor3 = Color3.fromRGB(0,0,0)
intro.Text = "DepChaiHub"
intro.TextColor3 = Color3.fromRGB(255,255,255)
intro.Font = Enum.Font.GothamBold
intro.TextSize = 42
intro.TextTransparency = 1
intro.Parent = gui

TweenService:Create(
    intro,
    TweenInfo.new(2),
    {TextTransparency = 0}
):Play()

task.wait(2)
intro:Destroy()

-- Main Window
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(260,180)
main.Position = UDim2.fromScale(0.5,0.5)
main.AnchorPoint = Vector2.new(0.5,0.5)
main.BackgroundColor3 = Color3.fromRGB(0,0,0)
main.BorderColor3 = Color3.fromRGB(255,255,255)
main.BorderSizePixel = 2
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0,8)

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,32)
title.BackgroundTransparency = 1
title.Text = "DepChaiHub"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = main

-- Speed Button
local speedBtn = Instance.new("TextButton")
speedBtn.Size = UDim2.fromOffset(220,40)
speedBtn.Position = UDim2.fromOffset(20,50)
speedBtn.BackgroundColor3 = Color3.fromRGB(20,20,20)
speedBtn.Text = "Chạy Nhanh : Off"
speedBtn.TextColor3 = Color3.fromRGB(255,255,255)
speedBtn.Font = Enum.Font.Gotham
speedBtn.TextSize = 14
speedBtn.Parent = main
Instance.new("UICorner", speedBtn).CornerRadius = UDim.new(0,6)

-- Jump Button
local jumpBtn = Instance.new("TextButton")
jumpBtn.Size = UDim2.fromOffset(220,40)
jumpBtn.Position = UDim2.fromOffset(20,100)
jumpBtn.BackgroundColor3 = Color3.fromRGB(20,20,20)
jumpBtn.Text = "Nhảy Cao : Off"
jumpBtn.TextColor3 = Color3.fromRGB(255,255,255)
jumpBtn.Font = Enum.Font.Gotham
jumpBtn.TextSize = 14
jumpBtn.Parent = main
Instance.new("UICorner", jumpBtn).CornerRadius = UDim.new(0,6)

-- Toggle GUI Button
local toggleBtn = Instance.new("ImageButton")
toggleBtn.Size = UDim2.fromOffset(50,50)
toggleBtn.Position = UDim2.fromScale(0,0.5)
toggleBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
toggleBtn.Image = "rbxassetid://114421275964996"
toggleBtn.Parent = gui

Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1,0)

-- Rainbow Stroke
local stroke = Instance.new("UIStroke")
stroke.Thickness = 2
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Parent = toggleBtn

-- Rainbow Effect (7 colors)
task.spawn(function()
    local hue = 0
    while true do
        hue = (hue + 1) % 360
        stroke.Color = Color3.fromHSV(hue / 360, 1, 1)
        task.wait(0.03)
    end
end)

-- Button Logic
speedBtn.MouseButton1Click:Connect(function()
    speedOn = not speedOn
    if speedOn then
        humanoid.WalkSpeed = 150
        speedBtn.Text = "Chạy Nhanh : On"
    else
        humanoid.WalkSpeed = 16
        speedBtn.Text = "Chạy Nhanh : Off"
    end
end)

jumpBtn.MouseButton1Click:Connect(function()
    jumpOn = not jumpOn
    if jumpOn then
        humanoid.JumpPower = 100
        jumpBtn.Text = "Nhảy Cao : On"
    else
        humanoid.JumpPower = 50
        jumpBtn.Text = "Nhảy Cao : Off"
    end
end)

toggleBtn.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

-- Reapply on Respawn
player.CharacterAdded:Connect(function(char)
    humanoid = char:WaitForChild("Humanoid")
    if speedOn then humanoid.WalkSpeed = 150 end
    if jumpOn then humanoid.JumpPower = 100 end
end)
