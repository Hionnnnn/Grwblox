--==================================================================
--  SPROUT UI — HYPER FARMING (Stable & Custom Delay)
--==================================================================
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local connections = {}
local function bind(c) table.insert(connections, c); return c end

do
    local old = playerGui:FindFirstChild("SproutUI")
    if old then old:Destroy() end
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SproutUI"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999999
screenGui.Parent = playerGui

local Keybinds = {
    ToggleAuto = Enum.KeyCode.F,
    MinimizeUI = Enum.KeyCode.RightShift
}

local isCycleOn = false

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 340, 0, 520) 
main.Position = UDim2.new(0.5, -170, 0.5, -260)
main.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = screenGui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
local mainStroke = Instance.new("UIStroke", main)
mainStroke.Color = Color3.fromRGB(255, 50, 50); mainStroke.Thickness = 2

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 40)
header.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)
local hfix = Instance.new("Frame")
hfix.Size = UDim2.new(1, 0, 0, 10)
hfix.Position = UDim2.new(0, 0, 1, -10)
hfix.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
hfix.BorderSizePixel = 0
hfix.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.Text = "🌱 Sprout Farmer"
title.TextSize = 14
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 24, 0, 24)
minBtn.Position = UDim2.new(1, -60, 0, 8)
minBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
minBtn.BorderSizePixel = 0
minBtn.Font = Enum.Font.GothamBold
minBtn.Text = "_"
minBtn.TextSize = 16
minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minBtn.AutoButtonColor = false
minBtn.Parent = header
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 24, 0, 24)
closeBtn.Position = UDim2.new(1, -32, 0, 8)
closeBtn.BackgroundColor3 = Color3.fromRGB(230, 70, 70)
closeBtn.BorderSizePixel = 0
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Text = "✕"
closeBtn.TextSize = 14
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.AutoButtonColor = false
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- Tabs
local tabContainer = Instance.new("Frame")
tabContainer.Size = UDim2.new(1, -30, 0, 30)
tabContainer.Position = UDim2.new(0, 15, 0, 48)
tabContainer.BackgroundTransparency = 1
tabContainer.Parent = main

local function mkTabBtn(name, xPos, text, width)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, width or 100, 1, 0)
    btn.Position = UDim2.new(0, xPos, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamBold
    btn.Text = text
    btn.TextSize = 11
    btn.TextColor3 = Color3.fromRGB(150, 150, 160)
    btn.AutoButtonColor = false
    btn.Parent = tabContainer
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

local tabBlock = mkTabBtn("Block", 0, "Auto Grid", 100)
local tabSetting = mkTabBtn("Setting", 110, "Settings & Keybind", 150)

local tab1Content = Instance.new("Frame")
tab1Content.Size = UDim2.new(1, -30, 0, 420)
tab1Content.Position = UDim2.new(0, 15, 0, 88)
tab1Content.BackgroundTransparency = 1
tab1Content.Parent = main

local tab2Content = Instance.new("Frame")
tab2Content.Size = UDim2.new(1, -30, 0, 420)
tab2Content.Position = UDim2.new(0, 15, 0, 88)
tab2Content.BackgroundTransparency = 1
tab2Content.Visible = false
tab2Content.Parent = main

local function switchTab(tabName)
    if tabName == "Block" then
        tab1Content.Visible = true
        tab2Content.Visible = false
        tabBlock.BackgroundColor3 = Color3.fromRGB(80, 200, 120)
        tabBlock.TextColor3 = Color3.fromRGB(255, 255, 255)
        tabSetting.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        tabSetting.TextColor3 = Color3.fromRGB(150, 150, 160)
    else
        tab1Content.Visible = false
        tab2Content.Visible = true
        tabSetting.BackgroundColor3 = Color3.fromRGB(80, 200, 120)
        tabSetting.TextColor3 = Color3.fromRGB(255, 255, 255)
        tabBlock.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        tabBlock.TextColor3 = Color3.fromRGB(150, 150, 160)
    end
end

bind(tabBlock.MouseButton1Click:Connect(function() switchTab("Block") end))
bind(tabSetting.MouseButton1Click:Connect(function() switchTab("Setting") end))
switchTab("Block")

-- Input Row Function
local function mkRow(parent, labelTxt, defVal, yPos)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 110, 0, 28)
    lbl.Position = UDim2.new(0, 15, 0, yPos)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamMedium
    lbl.Text = labelTxt
    lbl.TextSize = 12
    lbl.TextColor3 = Color3.fromRGB(200, 200, 210)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, 120, 0, 28)
    box.Position = UDim2.new(1, -135, 0, yPos)
    box.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    box.BorderSizePixel = 0
    box.Font = Enum.Font.GothamBold
    box.Text = tostring(defVal)
    box.TextSize = 13
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.ClearTextOnFocus = false
    box.Parent = parent
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)
    local s = Instance.new("UIStroke", box)
    s.Color = Color3.fromRGB(60, 60, 70); s.Thickness = 1
    return box
end

-- Tab 1: Grid
local xBox  = mkRow(tab1Content, "Posisi X", 0, 0)
local yBox  = mkRow(tab1Content, "Posisi Y", 0, 35)
local idBox = mkRow(tab1Content, "Place ID", 3, 70)

local toggleFrame = Instance.new("Frame")
toggleFrame.Size = UDim2.new(1, -30, 0, 30)
toggleFrame.Position = UDim2.new(0, 15, 0, 110)
toggleFrame.BackgroundTransparency = 1
toggleFrame.Parent = tab1Content

local toggleLabel = Instance.new("TextLabel")
toggleLabel.Size = UDim2.new(0, 150, 1, 0)
toggleLabel.BackgroundTransparency = 1
toggleLabel.Font = Enum.Font.GothamBold
toggleLabel.Text = "AUTO FARM"
toggleLabel.TextSize = 11
toggleLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
toggleLabel.Parent = toggleFrame

local switchBg = Instance.new("TextButton")
switchBg.Size = UDim2.new(0, 46, 0, 24)
switchBg.Position = UDim2.new(1, -46, 0, 3)
switchBg.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
switchBg.BorderSizePixel = 0
switchBg.Text = ""
switchBg.AutoButtonColor = false
switchBg.Parent = toggleFrame
Instance.new("UICorner", switchBg).CornerRadius = UDim.new(1, 0)

local switchKnob = Instance.new("Frame")
switchKnob.Size = UDim2.new(0, 18, 0, 18)
switchKnob.Position = UDim2.new(0, 3, 0, 3)
switchKnob.BackgroundColor3 = Color3.fromRGB(150, 150, 160)
switchKnob.BorderSizePixel = 0
switchKnob.Parent = switchBg
Instance.new("UICorner", switchKnob).CornerRadius = UDim.new(1, 0)

local function updateSwitch()
    if isCycleOn then
        switchBg.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        switchKnob.Position = UDim2.new(1, -21, 0, 3)
        toggleLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    else
        switchBg.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        switchKnob.Position = UDim2.new(0, 3, 0, 3)
        toggleLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
    end
end

bind(switchBg.MouseButton1Click:Connect(function()
    isCycleOn = not isCycleOn
    updateSwitch()
end))

local grid = Instance.new("Frame")
grid.Size = UDim2.new(0, 234, 0, 234)
grid.Position = UDim2.new(0.5, -117, 0, 150)
grid.BackgroundTransparency = 1
grid.Parent = tab1Content

local selectedCells = {}
local cells = {}

local function refreshGridVisual()
    for i = 1, 5 do
        for j = 1, 5 do
            if selectedCells[i] and selectedCells[i][j] then
                cells[i][j].BackgroundColor3 = Color3.fromRGB(255, 50, 50)
                cells[i][j].TextColor3 = Color3.fromRGB(255, 255, 255)
            else
                cells[i][j].BackgroundColor3 = Color3.fromRGB(35, 35, 45)
                cells[i][j].TextColor3 = Color3.fromRGB(180, 180, 195)
            end
        end
    end
end

for r = 1, 5 do
    cells[r] = {}
    for c = 1, 5 do
        local xOff = c - 3
        local yOff = r - 3  
        
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 42, 0, 42)
        btn.Position = UDim2.new(0, (c-1)*48, 0, (r-1)*48)
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        btn.BorderSizePixel = 0
        btn.Text = string.format("%+d,%+d", xOff, yOff)
        btn.TextSize = 10
        btn.Font = Enum.Font.GothamMedium
        btn.TextColor3 = Color3.fromRGB(180, 180, 195)
        btn.AutoButtonColor = false
        btn.Selectable = false
        btn.Parent = grid
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
        local cStroke = Instance.new("UIStroke", btn)
        cStroke.Color = Color3.fromRGB(60, 60, 75); cStroke.Thickness = 1

        cells[r][c] = btn

        bind(btn.MouseButton1Click:Connect(function()
            selectedCells[r] = selectedCells[r] or {}
            if selectedCells[r][c] then
                selectedCells[r][c] = nil
            else
                selectedCells[r][c] = true
            end
            refreshGridVisual()
        end))
    end
end

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -30, 0, 30)
statusLbl.Position = UDim2.new(0, 15, 0, 380)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.GothamBold
statusLbl.Text = "Ready."
statusLbl.TextSize = 11
statusLbl.TextColor3 = Color3.fromRGB(150, 150, 170)
statusLbl.TextXAlignment = Enum.TextXAlignment.Center
statusLbl.Parent = tab1Content

-- Tab 2: Settings
local delayBox = mkRow(tab2Content, "Delay Break (ms)", 10, 20)
local delayInfo = Instance.new("TextLabel")
delayInfo.Size = UDim2.new(1, -30, 0, 20)
delayInfo.Position = UDim2.new(0, 15, 0, 55)
delayInfo.BackgroundTransparency = 1
delayInfo.Font = Enum.Font.Gotham
delayInfo.Text = "0 = Secepat kilat, 50 = Aman dari lag."
delayInfo.TextSize = 10
delayInfo.TextColor3 = Color3.fromRGB(150, 150, 170)
delayInfo.TextXAlignment = Enum.TextXAlignment.Left
delayInfo.Parent = tab2Content

local function mkKeyRow(parent, labelTxt, defaultKey, yPos, callback)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 150, 0, 28)
    lbl.Position = UDim2.new(0, 15, 0, yPos)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamMedium
    lbl.Text = labelTxt
    lbl.TextSize = 12
    lbl.TextColor3 = Color3.fromRGB(200, 200, 210)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = parent

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 100, 0, 28)
    btn.Position = UDim2.new(1, -115, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamBold
    btn.Text = tostring(defaultKey.Name)
    btn.TextSize = 12
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local s = Instance.new("UIStroke", btn)
    s.Color = Color3.fromRGB(60, 60, 70); s.Thickness = 1

    local isListening = false
    bind(btn.MouseButton1Click:Connect(function()
        if isListening then return end
        isListening = true
        btn.Text = "Tekan tombol..."
        btn.TextColor3 = Color3.fromRGB(255, 200, 100)

        local inputConn
        inputConn = UserInputService.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local keyName = input.KeyCode.Name
                btn.Text = keyName
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                isListening = false
                inputConn:Disconnect()
                callback(input.KeyCode)
            end
        end)
    end))
end

mkKeyRow(tab2Content, "Toggle Auto Place/Break", Keybinds.ToggleAuto, 90, function(newKey)
    Keybinds.ToggleAuto = newKey
end)

mkKeyRow(tab2Content, "Minimize UI", Keybinds.MinimizeUI, 130, function(newKey)
    Keybinds.MinimizeUI = newKey
end)

-- Interceptor
local liveX, liveY = 0, 0

task.spawn(function()
    local posRemote = ReplicatedStorage:WaitForChild("Sprout"):WaitForChild("Net"):WaitForChild("Pos")
    local oldNamecall
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        if self == posRemote and method == "FireServer" then
            local args = {...}
            if type(args[1]) == "number" and type(args[2]) == "number" then
                liveX = math.clamp(math.floor(args[1]), 0, 99)
                liveY = math.clamp(math.floor(args[2]), 0, 53)
                
                xBox.Text = tostring(liveX)
                yBox.Text = tostring(liveY)
            end
        end
        return oldNamecall(self, ...)
    end)
end)

--==================================================================
-- LOGIKA HYPER FARM (Custom Delay)
--==================================================================
local placeRemote = ReplicatedStorage:WaitForChild("Sprout"):WaitForChild("Net"):WaitForChild("Net")

task.spawn(function()
    while true do
        task.wait(0.01) 
        
        if isCycleOn and (liveX > 0 or liveY > 0) then
            local targetList = {}
            for r = 1, 5 do
                if selectedCells[r] then
                    for c = 1, 5 do
                        if selectedCells[r][c] then
                            local xOff = c - 3
                            local yOff = r - 3
                            local finalX = math.clamp(liveX + xOff, 0, 99)
                            local finalY = math.clamp(liveY + yOff, 0, 53)
                            table.insert(targetList, {x = finalX, y = finalY})
                        end
                    end
                end
            end

            if #targetList > 0 then
                local id = tonumber(idBox.Text) or 3
                local delayMs = tonumber(delayBox.Text) or 10
                local delaySec = delayMs / 1000
                
                -- 1. PLACE SEMUA TARGET
                for _, pos in ipairs(targetList) do
                    pcall(function() 
                        placeRemote:FireServer("place", pos.x, pos.y, math.floor(id))
                    end)
                end
                
                -- 2. JEDA SEBELUM BREAK
                task.wait(delaySec) 
                
                -- 3. BREAK SEMUA TARGET (20x)
                for _, pos in ipairs(targetList) do
                    for i = 1, 20 do
                        pcall(function() 
                            placeRemote:FireServer("use", pos.x, pos.y, 1)
                        end)
                    end
                end

                statusLbl.Text = "💥 FARMING ACTIVE..."
                statusLbl.TextColor3 = Color3.fromRGB(255, 50, 50)
            end
        end
    end
end)

-- Minimize & Keybind
local isMinimized = false
local originalSize = main.Size
local originalPos = main.Position

local function toggleMinimize()
    if isMinimized then
        main:TweenSizeAndPosition(originalSize, originalPos, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    else
        main:TweenSizeAndPosition(UDim2.new(0, 200, 0, 40), UDim2.new(0, 20, 0, 20), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    end
    isMinimized = not isMinimized
end

bind(minBtn.MouseButton1Click:Connect(toggleMinimize))

bind(UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if input.KeyCode == Keybinds.MinimizeUI then
            toggleMinimize()
        end
        if input.KeyCode == Keybinds.ToggleAuto then
            isCycleOn = not isCycleOn
            updateSwitch()
        end
    end
end))

local function forceStop()
    isCycleOn = false
    updateSwitch()
    statusLbl.Text = "🛑 STOPPED."
    statusLbl.TextColor3 = Color3.fromRGB(255, 100, 100)
end

bind(closeBtn.MouseButton1Click:Connect(function()
    forceStop()
    for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
    pcall(function() screenGui:Destroy() end)
end))