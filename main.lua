--// DepChaiHub | The Strongest Battlegrounds
--// LocalPlayer | Mobile + PC

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local humanoid

local function hookChar(char)
    humanoid = char:WaitForChild("Humanoid")
end

if player.Character then hookChar(player.Character) end
player.CharacterAdded:Connect(hookChar)

-- States
local speedOn = false
local jumpOn = false

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "DepChaiHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Intro
local intro = Instance.new("TextLabel", gui)
intro.Size = UDim2.fromScale(1,1)
intro.BackgroundColor3 = Color3.new(0,0,0)
intro.Text = "DepChaiHub"
intro.TextColor3 = Color3.new(1,1,1)
intro.Font = Enum.Font.GothamBold
intro.TextSize = 42
intro.TextTransparency = 1

TweenService:Create(intro, TweenInfo.new(2), {TextTransparency = 0}):Play()
task.wait(2)
intro:Destroy()

-- Main Window
local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(360,260)
main.Position = UDim2.fromScale(0.5,0.5)
main.AnchorPoint = Vector2.new(0.5,0.5)
main.BackgroundColor3 = Color3.fromRGB(0,0,0)
main.BorderColor3 = Color3.new(1,1,1)
main.BorderSizePixel = 2

Instance.new("UICorner", main).CornerRadius = UDim.new(0,8)

-- Title
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,-120,0,32)
title.Position = UDim2.fromOffset(10,0)
title.BackgroundTransparency = 1
title.TextXAlignment = Left
title.Text = "DepChaiHub"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

-- Top Buttons
local function topBtn(txt, x)
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.fromOffset(30,22)
    b.Position = UDim2.fromOffset(x,5)
    b.BackgroundColor3 = Color3.fromRGB(20,20,20)
    b.Text = txt
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,5)
    return b
end

local btnMin = topBtn("—", 250)
local btnBox = topBtn("▭", 285)
local btnClose = topBtn("X", 320)

-- Buttons
local function actionBtn(text, y)
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.fromOffset(300,44)
    b.Position = UDim2.fromOffset(30,y)
    b.BackgroundColor3 = Color3.fromRGB(20,20,20)
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.Gotham
    b.TextSize = 14
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,6)
    return b
end

local speedBtn = actionBtn("Chạy Nhanh : Off", 70)
local jumpBtn  = actionBtn("Nhảy Cao : Off", 130)

-- Toggle GUI Button (drag)
local toggle = Instance.new("ImageButton", gui)
toggle.Size = UDim2.fromOffset(52,52)
toggle.Position = UDim2.fromOffset(20,200)
toggle.BackgroundColor3 = Color3.new(0,0,0)
toggle.Image = "rbxassetid://114421275964996"
Instance.new("UICorner", toggle).CornerRadius = UDim.new(0,10)

local stroke = Instance.new("UIStroke", toggle)
stroke.Thickness = 2

task.spawn(function()
    local h = 0
    while toggle.Parent do
        h = (h + 1) % 360
        stroke.Color = Color3.fromHSV(h/360,1,1)
        task.wait(0.03)
    end
end)

-- Drag toggle
local dragging, dragStart, startPos
toggle.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = i.Position
        startPos = toggle.Position
    end
end)

UIS.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local delta = i.Position - dragStart
        toggle.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Confirmation Window
local function confirmDelete()
    local box = Instance.new("Frame", gui)
    box.Size = UDim2.fromOffset(300,160)
    box.Position = UDim2.fromScale(0.5,0.5)
    box.AnchorPoint = Vector2.new(0.5,0.5)
    box.BackgroundColor3 = Color3.new(0,0,0)
    box.BorderColor3 = Color3.new(1,1,1)
    box.BorderSizePixel = 2
    Instance.new("UICorner", box).CornerRadius = UDim.new(0,8)

    local txt = Instance.new("TextLabel", box)
    txt.Size = UDim2.new(1,0,0,60)
    txt.BackgroundTransparency = 1
    txt.Text = "Bạn có muốn xoá GUI?"
    txt.TextColor3 = Color3.new(1,1,1)
    txt.Font = Enum.Font.GothamBold
    txt.TextSize = 16

    local no = Instance.new("TextButton", box)
    no.Size = UDim2.fromOffset(120,40)
    no.Position = UDim2.fromOffset(20,90)
    no.Text = "Không"
    no.BackgroundTransparency = 1
    no.TextColor3 = Color3.fromRGB(255,60,60)
    Instance.new("UIStroke", no).Color = Color3.fromRGB(255,60,60)

    local yes = Instance.new("TextButton", box)
    yes.Size = UDim2.fromOffset(120,40)
    yes.Position = UDim2.fromOffset(160,90)
    yes.Text = "Có"
    yes.BackgroundTransparency = 1
    yes.TextColor3 = Color3.fromRGB(60,255,60)
    Instance.new("UIStroke", yes).Color = Color3.fromRGB(60,255,60)

    no.MouseButton1Click:Connect(function()
        box:Destroy()
    end)

    yes.MouseButton1Click:Connect(function()
        box:Destroy()
        toggle:Destroy()
        gui:Destroy()
    end)
end

-- Logic
speedBtn.MouseButton1Click:Connect(function()
    speedOn = not speedOn
    speedBtn.Text = speedOn and "Chạy Nhanh : On" or "Chạy Nhanh : Off"
end)

jumpBtn.MouseButton1Click:Connect(function()
    jumpOn = not jumpOn
    jumpBtn.Text = jumpOn and "Nhảy Cao : On" or "Nhảy Cao : Off"
end)

btnMin.MouseButton1Click:Connect(function()
    main.Visible = false
end)

btnClose.MouseButton1Click:Connect(confirmDelete)

toggle.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

-- Force stats
RunService.Heartbeat:Connect(function()
    if humanoid then
        if speedOn then humanoid.WalkSpeed = 150 end
        if jumpOn then humanoid.JumpPower = 100 end
    end
end)
