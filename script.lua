local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

for _, gui in pairs(playerGui:GetChildren()) do
    if gui.Name:find("DandyWorldGUI") then gui:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DandyWorldGUI_v9"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = playerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 540, 0, 560)
MainFrame.Position = UDim2.new(0.5, -270, 0.5, -280)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 14)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(100, 150, 255)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 48)
TopBar.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 14)
TopCorner.Parent = TopBar

local MaskFrame = Instance.new("Frame")
MaskFrame.Size = UDim2.new(1, 0, 1, 14)
MaskFrame.Position = UDim2.new(0, 0, 1, -14)
MaskFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
MaskFrame.BorderSizePixel = 0
MaskFrame.Parent = TopBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 200, 1, 0)
Title.Position = UDim2.new(0, 16, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "DANDY'S WORLD"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local CollapseBtn = Instance.new("TextButton")
CollapseBtn.Size = UDim2.new(0, 34, 0, 34)
CollapseBtn.Position = UDim2.new(1, -80, 0, 7)
CollapseBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
CollapseBtn.Text = "−"
CollapseBtn.TextColor3 = Color3.new(1,1,1)
CollapseBtn.TextSize = 24
CollapseBtn.Font = Enum.Font.GothamBold
CollapseBtn.Parent = TopBar
local CollapseCorner = Instance.new("UICorner")
CollapseCorner.CornerRadius = UDim.new(0, 8)
CollapseCorner.Parent = CollapseBtn

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 34, 0, 34)
CloseBtn.Position = UDim2.new(1, -42, 0, 7)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "x"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.TextSize = 20
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TopBar
local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseBtn

local isCollapsed = false
CollapseBtn.MouseButton1Click:Connect(function()
    isCollapsed = not isCollapsed
    local targetHeight = isCollapsed and 48 or 560
    local tween = TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 540, 0, targetHeight)})
    tween:Play()
    CollapseBtn.Text = isCollapsed and "+" or "−"
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local dragging = false
local dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)

local ESP_Enabled = false
local ESP_Gens = false
local ESP_Mons = false
local ESP_Items = false
local ESP_Players = false
local SafeAttack_Enabled = false
local SafeRadius = 15
local AutoCollect_Enabled = false
local isCollecting = false

local Highlights = {}
local NameTags = {}

local function ClearESP()
    for _, v in pairs(Highlights) do v:Destroy() end
    for _, v in pairs(NameTags) do v:Destroy() end
    Highlights = {}
    NameTags = {}
end

local function CreateHighlight(obj, color)
    if Highlights[obj] then return end
    local hl = Instance.new("Highlight")
    hl.Adornee = obj
    hl.FillColor = color
    hl.OutlineColor = color
    hl.FillTransparency = 0.5
    hl.OutlineTransparency = 0
    hl.Parent = obj
    Highlights[obj] = hl
end

local function CreateNameTag(parent, text, color)
    if NameTags[parent] then return end
    local adornee = parent:FindFirstChildWhichIsA("BasePart") or parent
    if not adornee then return end
    local bg = Instance.new("BillboardGui")
    bg.Adornee = adornee
    bg.Size = UDim2.new(0, 180, 0, 40)
    bg.StudsOffset = Vector3.new(0, 3.5, 0)
    bg.AlwaysOnTop = true
    bg.Parent = parent
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,0,1,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextScaled = true
    lbl.Font = Enum.Font.GothamBold
    lbl.Parent = bg
    NameTags[parent] = bg
end

local function UpdateESP()
    ClearESP()
    if not ESP_Enabled then return end

    local function scanModel(model)
        if not model then return end
        if ESP_Gens then
            local gens = model:FindFirstChild("Generators")
            if gens then
                for _, o in pairs(gens:GetDescendants()) do
                    if o:IsA("Model") or o:IsA("BasePart") then
                        CreateHighlight(o, Color3.fromRGB(0,255,120))
                    end
                end
            end
        end
        if ESP_Mons then
            local mons = model:FindFirstChild("Monsters")
            if mons then
                for _, m in pairs(mons:GetChildren()) do
                    if m:IsA("Model") then
                        CreateHighlight(m, Color3.fromRGB(255,60,60))
                        CreateNameTag(m, m.Name, Color3.fromRGB(255,100,100))
                    end
                end
            end
        end
        if ESP_Items then
            local items = model:FindFirstChild("Items")
            if items then
                for _, i in pairs(items:GetChildren()) do
                    if i:IsA("Model") then
                        CreateHighlight(i, Color3.fromRGB(255,215,0))
                        CreateNameTag(i, i.Name, Color3.fromRGB(255,240,100))
                    end
                end
            end
        end
    end

    local currentRoom = Workspace:FindFirstChild("CurrentRoom")
    if currentRoom then
        for _, room in pairs(currentRoom:GetChildren()) do
            if room:IsA("Model") then scanModel(room) end
        end
    else
        for _, obj in pairs(Workspace:GetChildren()) do
            if obj:IsA("Model") then scanModel(obj) end
        end
    end

    if ESP_Players then
        local inGame = Workspace:FindFirstChild("InGamePlayers")
        if inGame then
            for _, plrModel in pairs(inGame:GetChildren()) do
                if plrModel:IsA("Model") and plrModel ~= player.Character then
                    CreateHighlight(plrModel, Color3.fromRGB(0, 255, 100))
                    CreateNameTag(plrModel, plrModel.Name, Color3.fromRGB(100, 255, 120))
                end
            end
        end
    end
end

local safeConnection
local function ToggleSafeAttack(state)
    SafeAttack_Enabled = state
    if safeConnection then safeConnection:Disconnect() end
    if not state then return end
    safeConnection = RunService.Heartbeat:Connect(function()
        if not SafeAttack_Enabled then return end
        local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local function findMonsters(model)
            local mons = model:FindFirstChild("Monsters")
            if mons then
                for _, mon in pairs(mons:GetChildren()) do
                    if mon:IsA("Model") then
                        local monRoot = mon:FindFirstChild("HumanoidRootPart") or mon:FindFirstChildWhichIsA("BasePart")
                        if monRoot and (root.Position - monRoot.Position).Magnitude < SafeRadius then
                            local pushDir = (root.Position - monRoot.Position).Unit * (SafeRadius + 2)
                            root.CFrame = CFrame.new(monRoot.Position + pushDir)
                        end
                    end
                end
            end
        end
        local currentRoom = Workspace:FindFirstChild("CurrentRoom")
        if currentRoom then
            for _, room in pairs(currentRoom:GetChildren()) do
                if room:IsA("Model") then findMonsters(room) end
            end
        else
            for _, obj in pairs(Workspace:GetChildren()) do
                if obj:IsA("Model") then findMonsters(obj) end
            end
        end
    end)
end

local function GetAllItems()
    local items = {}
    local function findItems(model)
        local itemsFolder = model:FindFirstChild("Items")
        if itemsFolder then
            for _, item in pairs(itemsFolder:GetChildren()) do
                if item:IsA("Model") then
                    local part = item:FindFirstChildWhichIsA("BasePart")
                    if part then
                        table.insert(items, part)
                    end
                end
            end
        end
    end
    local currentRoom = Workspace:FindFirstChild("CurrentRoom")
    if currentRoom then
        for _, room in pairs(currentRoom:GetChildren()) do
            if room:IsA("Model") then findItems(room) end
        end
    else
        for _, obj in pairs(Workspace:GetChildren()) do
            if obj:IsA("Model") then findItems(obj) end
        end
    end
    return items
end

local function CollectAllItems()
    if isCollecting then return end
    isCollecting = true
    local items = GetAllItems()
    if #items == 0 then
        print("❌ Предметы не найдены")
        isCollecting = false
        return
    end
    local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not root then
        isCollecting = false
        return
    end
    -- Сохраняем начальную позицию
    local startPos = root.CFrame
    for i, itemPart in pairs(items) do
        if not AutoCollect_Enabled and not isCollecting then break end
        if itemPart and itemPart.Parent and itemPart.Parent.Parent then
            -- Телепортируемся к предмету
            root.CFrame = itemPart.CFrame * CFrame.new(0, 2, 0)
            task.wait(0.1) -- Даём время игре зарегистрировать подбор
        end
    end
    print("✅ Сбор предметов завершён")
    isCollecting = false
end

local autoCollectConnection
local function ToggleAutoCollect(state)
    AutoCollect_Enabled = state
    if autoCollectConnection then autoCollectConnection:Disconnect() end
    if not state then return end
    autoCollectConnection = RunService.Heartbeat:Connect(function()
        if AutoCollect_Enabled and not isCollecting then
            CollectAllItems()
            task.wait(2)
        end
    end)
end

local function ElevatorTeleport()
    local elevators = Workspace:FindFirstChild("Elevators")
    if not elevators then
        print("❌ Папка Elevators не найдена")
        return
    end
    for _, elev in pairs(elevators:GetChildren()) do
        if elev:IsA("Model") then
            local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                local targetPart = elev:FindFirstChildWhichIsA("BasePart") or elev
                root.CFrame = targetPart.CFrame * CFrame.new(0, 5, 0)
                print("✅ Телепорт в лифт: " .. elev.Name)
                return
            end
        end
    end
    print("❌ Лифт не найден")
end

local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(0, 130, 1, -60)
TabContainer.Position = UDim2.new(0, 10, 0, 58)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = MainFrame

local TabList = Instance.new("ScrollingFrame")
TabList.Size = UDim2.new(1, 0, 1, 0)
TabList.BackgroundTransparency = 1
TabList.CanvasSize = UDim2.new(0, 0, 0, 0)
TabList.ScrollBarThickness = 4
TabList.BorderSizePixel = 0
TabList.Parent = TabContainer

local TabLayout = Instance.new("UIListLayout")
TabLayout.Padding = UDim.new(0, 8)
TabLayout.Parent = TabList

local ContentContainer = Instance.new("Frame")
ContentContainer.Size = UDim2.new(1, -155, 1, -70)
ContentContainer.Position = UDim2.new(0, 145, 0, 60)
ContentContainer.BackgroundTransparency = 1
ContentContainer.Parent = MainFrame

local function CreateToggle(parent, labelText, defaultState, colorOn, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 50)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    frame.BackgroundTransparency = 0.7
    frame.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = Color3.new(1,1,1)
    label.TextSize = 16
    label.Font = Enum.Font.GothamSemibold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 50, 0, 28)
    toggleBtn.Position = UDim2.new(1, -60, 0.5, -14)
    toggleBtn.BackgroundColor3 = defaultState and colorOn or Color3.fromRGB(80, 80, 100)
    toggleBtn.Text = defaultState and "ON" or "OFF"
    toggleBtn.TextColor3 = Color3.new(1,1,1)
    toggleBtn.TextSize = 14
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.Parent = frame
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(1, 0)
    toggleCorner.Parent = toggleBtn

    local state = defaultState
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        toggleBtn.BackgroundColor3 = state and colorOn or Color3.fromRGB(80, 80, 100)
        toggleBtn.Text = state and "ON" or "OFF"
        callback(state)
    end)
    return frame
end

local function CreateSlider(parent, labelText, minValue, maxValue, defaultValue, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 70)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    frame.BackgroundTransparency = 0.7
    frame.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 30)
    label.Position = UDim2.new(0, 12, 0, 5)
    label.BackgroundTransparency = 1
    label.Text = labelText .. ": " .. tostring(defaultValue)
    label.TextColor3 = Color3.new(1,1,1)
    label.TextSize = 15
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local sliderBg = Instance.new("Frame")
    sliderBg.Size = UDim2.new(1, -24, 0, 6)
    sliderBg.Position = UDim2.new(0, 12, 0, 45)
    sliderBg.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    sliderBg.BorderSizePixel = 0
    sliderBg.Parent = frame
    local sliderBgCorner = Instance.new("UICorner")
    sliderBgCorner.CornerRadius = UDim.new(1, 0)
    sliderBgCorner.Parent = sliderBg

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((defaultValue - minValue) / (maxValue - minValue), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
    fill.BorderSizePixel = 0
    fill.Parent = sliderBg
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fill

    local knob = Instance.new("TextButton")
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.Position = UDim2.new((defaultValue - minValue) / (maxValue - minValue), -9, 0.5, -9)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.Text = ""
    knob.Parent = sliderBg
    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = knob

    local value = defaultValue
    local draggingSlider = false
    knob.MouseButton1Down:Connect(function()
        draggingSlider = true
    end)
    local function updateSlider(mousePos)
        local sliderAbsPos = sliderBg.AbsolutePosition.X
        local sliderWidth = sliderBg.AbsoluteSize.X
        if sliderWidth <= 0 then return end
        local percent = math.clamp((mousePos - sliderAbsPos) / sliderWidth, 0, 1)
        value = minValue + (maxValue - minValue) * percent
        value = math.floor(value / 5 + 0.5) * 5
        percent = (value - minValue) / (maxValue - minValue)
        fill.Size = UDim2.new(percent, 0, 1, 0)
        knob.Position = UDim2.new(percent, -9, 0.5, -9)
        label.Text = labelText .. ": " .. tostring(value)
        callback(value)
    end
    UserInputService.InputChanged:Connect(function(input)
        if draggingSlider and input.UserInputType == Enum.UserInputType.MouseMovement then
            updateSlider(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            draggingSlider = false
        end
    end)
    return frame
end

local function CreateButton(parent, text, color, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 50)
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 18
    btn.Font = Enum.Font.GothamBold
    btn.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = btn
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local tabs = {}
local function AddTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 44)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    btn.Text = "  " .. name
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 16
    btn.Font = Enum.Font.GothamSemibold
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = TabList
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = btn

    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, 0, 1, 0)
    content.BackgroundTransparency = 1
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.ScrollBarThickness = 4
    content.Visible = false
    content.Parent = ContentContainer

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 12)
    layout.Parent = content
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        content.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20)
    end)

    table.insert(tabs, {btn = btn, content = content})
    return content
end

local function SelectTab(index)
    for i, tab in pairs(tabs) do
        tab.content.Visible = (i == index)
        tab.btn.BackgroundColor3 = (i == index) and Color3.fromRGB(70, 120, 230) or Color3.fromRGB(40, 40, 55)
    end
end

local mainTab = AddTab("Основное")
local monstersTab = AddTab("Монстры")
local elevatorTab = AddTab("Лифт")

CreateToggle(mainTab, "ESP Master", false, Color3.fromRGB(70, 140, 255), function(v) ESP_Enabled = v UpdateESP() end)
CreateToggle(mainTab, "ESP Generators", false, Color3.fromRGB(0, 200, 100), function(v) ESP_Gens = v if ESP_Enabled then UpdateESP() end end)
CreateToggle(mainTab, "ESP Monsters", false, Color3.fromRGB(255, 80, 80), function(v) ESP_Mons = v if ESP_Enabled then UpdateESP() end end)
CreateToggle(mainTab, "ESP Items", false, Color3.fromRGB(255, 200, 0), function(v) ESP_Items = v if ESP_Enabled then UpdateESP() end end)
CreateToggle(mainTab, "ESP Players", false, Color3.fromRGB(0, 255, 100), function(v) ESP_Players = v if ESP_Enabled then UpdateESP() end end)
CreateToggle(mainTab, "Auto Collect Items", false, Color3.fromRGB(0, 180, 150), function(v) ToggleAutoCollect(v) end)
CreateButton(mainTab, "Collect All Items (once)", Color3.fromRGB(0, 150, 100), CollectAllItems)
CreateButton(mainTab, "Elevator Teleport", Color3.fromRGB(0, 120, 200), ElevatorTeleport)

CreateToggle(monstersTab, "Safe Attack", false, Color3.fromRGB(255, 80, 80), function(v) ToggleSafeAttack(v) end)
CreateSlider(monstersTab, "Safe Radius", 5, 50, 15, function(v) SafeRadius = v end)

CreateButton(elevatorTab, "Teleport to Elevator", Color3.fromRGB(0, 120, 255), ElevatorTeleport)

for idx, tab in pairs(tabs) do
    tab.btn.MouseButton1Click:Connect(function()
        SelectTab(idx)
    end)
end
SelectTab(1)

local function updateTabCanvas()
    local totalHeight = 0
    for _, child in pairs(TabList:GetChildren()) do
        if child:IsA("TextButton") then
            totalHeight = totalHeight + child.Size.Y.Offset + 8
        end
    end
    TabList.CanvasSize = UDim2.new(0, 0, 0, totalHeight)
end
task.wait(0.1)
updateTabCanvas()
TabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateTabCanvas)

Workspace.ChildAdded:Connect(function(c)
    if c.Name == "CurrentRoom" or c:IsA("Model") then
        task.wait(0.5)
        if ESP_Enabled then UpdateESP() end
    end
end)

task.spawn(function()
    while task.wait(2) do
        if ESP_Enabled then UpdateESP() end
    end
end)
