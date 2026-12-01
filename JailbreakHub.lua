
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "JailbreakHub"
gui.ResetOnSpawn = false

local success = pcall(function()
    gui.Parent = CoreGui
end)

if not success then
    gui.Parent = player:WaitForChild("PlayerGui")
end

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(330, 390)
main.Position = UDim2.new(0.5, -165, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(18, 20, 29)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 55)
title.Position = UDim2.fromOffset(15, 0)
title.BackgroundTransparency = 1
title.Text = "JAILBREAK HUB"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35,35)
close.Position = UDim2.new(1,-45,0,10)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(170,45,55)
close.Font = Enum.Font.GothamBold
close.TextSize = 16
close.Parent = main

Instance.new("UICorner", close).CornerRadius = UDim.new(0,8)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local line = Instance.new("Frame")
line.Size = UDim2.new(1,-30,0,2)
line.Position = UDim2.fromOffset(15,55)
line.BackgroundColor3 = Color3.fromRGB(55,110,220)
line.BorderSizePixel = 0
line.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1,-30,0,35)
status.Position = UDim2.fromOffset(15,65)
status.BackgroundTransparency = 1
status.Text = "Status: Hub loaded"
status.TextColor3 = Color3.fromRGB(100,220,140)
status.TextSize = 14
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = main

local function createButton(name, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-30,0,45)
    button.Position = UDim2.fromOffset(15,y)
    button.BackgroundColor3 = Color3.fromRGB(37,65,115)
    button.Text = name
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 15
    button.Font = Enum.Font.GothamBold
    button.Parent = main

    Instance.new("UICorner",button).CornerRadius =
        UDim.new(0,8)

    button.MouseButton1Click:Connect(callback)
    return button
end

local function notify(message)
    status.Text = "Status: " .. message
end

local autoRob = false

createButton("AUTO ROB - UI DEMO: OFF",110,function()
    autoRob = not autoRob
    notify("Auto Rob demo: " .. tostring(autoRob))
end)

createButton("TELEPORT - UI DEMO",165,function()
    notify("Teleport demo")
end)

createButton("SETTINGS",220,function()
    notify("Settings selected")
end)

createButton("PLAYER INFO",275,function()
    notify("Player: " .. player.Name)
end)

createButton("RESET HUB",330,function()
    autoRob = false
    notify("Hub reset")
end)

print("Jailbreak Hub loaded successfully")
