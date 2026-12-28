--=========================================================--
--  LoScriptMM2 — Xeno                                      --
--  Открытие/закрытие: LeftControl (левый Ctrl)             --
--=========================================================--

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ═══════════════ КОНФИГ ═══════════════
local TOGGLE_KEY = Enum.KeyCode.LeftControl
local ACCENT     = Color3.fromRGB(138, 43, 226)
local BG_DARK    = Color3.fromRGB(18, 18, 22)
local BG_MID     = Color3.fromRGB(28, 28, 35)
local BG_SIDE    = Color3.fromRGB(22, 22, 28)
local TEXT_COLOR = Color3.fromRGB(240, 240, 240)

pcall(function()
    if CoreGui:FindFirstChild("MM2GUI") then
        CoreGui.MM2GUI:Destroy()
    end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MM2GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 0, 0, 0)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.BackgroundColor3 = BG_DARK
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke")
Stroke.Color = ACCENT
Stroke.Thickness = 1.5
Stroke.Transparency = 0.35
Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Stroke.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = BG_MID
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 12)

local TitleFlatBottom = Instance.new("Frame")
TitleFlatBottom.Size = UDim2.new(1, 0, 0, 12)
TitleFlatBottom.Position = UDim2.new(0, 0, 1, -12)
TitleFlatBottom.BackgroundColor3 = BG_MID
TitleFlatBottom.BorderSizePixel = 0
TitleFlatBottom.ZIndex = 2
TitleFlatBottom.Parent = TitleBar

local AccentLine = Instance.new("Frame")
AccentLine.Size = UDim2.new(1, -20, 0, 2)
AccentLine.Position = UDim2.new(0, 10, 1, -1)
AccentLine.BackgroundColor3 = ACCENT
AccentLine.BorderSizePixel = 0
AccentLine.ZIndex = 3
AccentLine.Parent = TitleBar

local Dot = Instance.new("Frame")
Dot.Size = UDim2.new(0, 8, 0, 8)
Dot.Position = UDim2.new(0, 16, 0.5, -4)
Dot.BackgroundColor3 = ACCENT
Dot.BorderSizePixel = 0
Dot.ZIndex = 3
Dot.Parent = TitleBar
Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -80, 1, 0)
Title.Position = UDim2.new(0, 32, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "LoScriptMM2"
Title.TextColor3 = TEXT_COLOR
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 3
Title.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0.5, -15)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 22
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.AutoButtonColor = false
CloseBtn.BorderSizePixel = 0
CloseBtn.ZIndex = 4
CloseBtn.Parent = TitleBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 130, 1, -45)
Sidebar.Position = UDim2.new(0, 0, 0, 45)
Sidebar.BackgroundColor3 = BG_SIDE
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 4)
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 10)
SidePadding.PaddingLeft = UDim.new(0, 6)
SidePadding.PaddingRight = UDim.new(0, 6)
SidePadding.Parent = Sidebar

local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -130, 1, -45)
Content.Position = UDim2.new(0, 130, 0, 45)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingTop = UDim.new(0, 10)
ContentPadding.PaddingLeft = UDim.new(0, 12)
ContentPadding.PaddingRight = UDim.new(0, 12)
ContentPadding.PaddingBottom = UDim.new(0, 10)
ContentPadding.Parent = Content

local Pages = Instance.new("Folder")
Pages.Name = "Pages"
Pages.Parent = Content

-- ПЕРЕТАСКИВАНИЕ
do
    local dragging, dragInput, dragStart, startPos
    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    TitleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- АНИМАЦИЯ
local isOpen = false
local OPEN_INFO  = TweenInfo.new(0.30, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local CLOSE_INFO = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In)

local function toggleGUI()
    isOpen = not isOpen
    if isOpen then
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        MainFrame.Visible = true
        TweenService:Create(MainFrame, OPEN_INFO, { Size = UDim2.new(0, 640, 0, 480) }):Play()
    else
        local tween = TweenService:Create(MainFrame, CLOSE_INFO, { Size = UDim2.new(0, 0, 0, 0) })
        tween:Play()
        tween.Completed:Connect(function()
            if not isOpen then MainFrame.Visible = false end
        end)
    end
end

CloseBtn.MouseButton1Click:Connect(toggleGUI)
CloseBtn.MouseEnter:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(0.12),
        { BackgroundColor3 = Color3.fromRGB(255, 80, 80) }):Play()
end)
CloseBtn.MouseLeave:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(0.12),
        { BackgroundColor3 = Color3.fromRGB(220, 60, 60) }):Play()
end)

UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == TOGGLE_KEY then toggleGUI() end
end)

-- ВКЛАДКИ
local tabButtons = {}
local tabPages = {}

local function NewSideTab(text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 34)
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = Color3.fromRGB(190, 190, 200)
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = false
    b.Parent = Sidebar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    return b
end

local function NewPage()
    local p = Instance.new("ScrollingFrame")
    p.Size = UDim2.fromScale(1, 1)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 2
    p.ScrollBarImageColor3 = ACCENT
    p.Visible = false
    p.CanvasSize = UDim2.new()
    p.Parent = Pages
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = p
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        p.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 10)
    end)
    return p
end

local function AddTab(name)
    local button = NewSideTab(name)
    local page = NewPage()
    tabButtons[name] = button
    tabPages[name] = page
end

local function SwitchTab(name)
    for tname, page in pairs(tabPages) do page.Visible = (tname == name) end
    for tname, btn in pairs(tabButtons) do
        if tname == name then
            btn.BackgroundColor3 = ACCENT
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
            btn.TextColor3 = Color3.fromRGB(190, 190, 200)
        end
    end
end

AddTab("ESP")
AddTab("Aim")
AddTab("Move")
AddTab("Misc")

for name, btn in pairs(tabButtons) do
    btn.MouseButton1Click:Connect(function() SwitchTab(name) end)
    btn.MouseEnter:Connect(function()
        if not tabPages[name].Visible then
            TweenService:Create(btn, TweenInfo.new(0.1),
                { BackgroundColor3 = Color3.fromRGB(50, 50, 65) }):Play()
        end
    end)
    btn.MouseLeave:Connect(function()
        if not tabPages[name].Visible then
            TweenService:Create(btn, TweenInfo.new(0.1),
                { BackgroundColor3 = Color3.fromRGB(30, 30, 40) }):Play()
        end
    end)
end

SwitchTab("ESP")

-- НАСТРОЙКИ
local Settings = {
    ESP = false, Box = false, Name = false, Distance = false, Health = false,
    Chams = false,
    ChamsMurdererColor = Color3.fromRGB(255, 60, 60),
    ChamsInnocentColor = Color3.fromRGB(80, 255, 120),
    ChamsSheriffColor  = Color3.fromRGB(60, 120, 255),
    BoxColor = Color3.fromRGB(255, 255, 255),

    GunESP = false,
    GunESPColor = Color3.fromRGB(255, 200, 50),
    AutoPickup = false,

    Aimbot = false,
    AimbotShowFOV = true,
    AimbotFOV = 120,
    AimbotSmooth = 30,
    AimbotPart = "Head",
    AimbotTargetMode = "Nearest",
    AimbotWallCheck = true,
    AimbotIgnoreInnocent = false,
    AimbotKeyName = "RMB",

    Noclip = false,

    Fling = false,
    FlingTarget = "Nearest",
    FlingRange = 20,
    FlingForce = 50000,
}

local AIM_KEYS = {
    {name = "RMB",   isMouse = true,  value = Enum.UserInputType.MouseButton2},
    {name = "LMB",   isMouse = true,  value = Enum.UserInputType.MouseButton1},
    {name = "Shift", isMouse = false, value = Enum.KeyCode.LeftShift},
    {name = "Ctrl",  isMouse = false, value = Enum.KeyCode.LeftControl},
    {name = "Alt",   isMouse = false, value = Enum.KeyCode.LeftAlt},
    {name = "E",     isMouse = false, value = Enum.KeyCode.E},
    {name = "Q",     isMouse = false, value = Enum.KeyCode.Q},
}

-- UI-ХЕЛПЕРЫ
local function AddSection(parent, text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 22)
    label.BackgroundTransparency = 1
    label.Text = "▸ " .. text
    label.TextColor3 = ACCENT
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent
    return label
end

local function AddToggle(parent, text, setting, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 32)
    button.BackgroundColor3 = Color3.fromRGB(27, 27, 36)
    button.BorderSizePixel = 0
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.Parent = parent
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)

    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 4, 0, 20)
    indicator.Position = UDim2.new(0, 6, 0.5, -10)
    indicator.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    indicator.BorderSizePixel = 0
    indicator.Parent = button
    Instance.new("UICorner", indicator).CornerRadius = UDim.new(1, 0)

    local function Update()
        button.Text = "   " .. text .. ": " .. (Settings[setting] and "ON" or "OFF")
        if Settings[setting] then
            button.TextColor3 = Color3.fromRGB(100, 255, 140)
            indicator.BackgroundColor3 = Color3.fromRGB(100, 255, 140)
        else
            button.TextColor3 = Color3.fromRGB(180, 180, 190)
            indicator.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
        end
    end

    button.MouseButton1Click:Connect(function()
        Settings[setting] = not Settings[setting]
        Update()
        if callback then callback() end
    end)
    Update()
    return button
end

local function AddSlider(parent, text, setting, min, max, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 42)
    frame.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 0, 16)
    lbl.Position = UDim2.new(0, 10, 0, 4)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(190, 190, 200)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0, 60, 0, 16)
    valLbl.Position = UDim2.new(1, -65, 0, 4)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(Settings[setting])
    valLbl.TextColor3 = ACCENT
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 11
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.Parent = frame

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -20, 0, 6)
    track.Position = UDim2.new(0, 10, 0, 28)
    track.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    track.BorderSizePixel = 0
    track.Parent = frame
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    local pct0 = math.clamp((Settings[setting] - min) / (max - min), 0, 1)
    fill.Size = UDim2.new(pct0, 0, 1, 0)
    fill.BackgroundColor3 = ACCENT
    fill.BorderSizePixel = 0
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function update(input)
        local pos = track.AbsolutePosition.X
        local size = track.AbsoluteSize.X
        local pct = math.clamp((input.Position.X - pos) / size, 0, 1)
        local value = math.floor(min + (max - min) * pct + 0.5)
        Settings[setting] = value
        fill.Size = UDim2.new(pct, 0, 1, 0)
        valLbl.Text = tostring(value)
        if callback then callback() end
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            update(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then update(input) end
    end)

    return frame
end

local function AddCycle(parent, text, setting, options, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 32)
    button.BackgroundColor3 = Color3.fromRGB(27, 27, 36)
    button.BorderSizePixel = 0
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.TextColor3 = Color3.fromRGB(190, 190, 220)
    button.AutoButtonColor = false
    button.Parent = parent
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)

    local idx = 1
    for i, opt in ipairs(options) do
        if opt == Settings[setting] then idx = i break end
    end

    local function update()
        button.Text = text .. ": " .. tostring(Settings[setting])
    end
    update()

    button.MouseButton1Click:Connect(function()
        idx = idx % #options + 1
        Settings[setting] = options[idx]
        update()
        if callback then callback() end
    end)
    return button
end

local COLOR_PALETTE = {
    { name = "Red",    color = Color3.fromRGB(255, 60, 60) },
    { name = "Blue",   color = Color3.fromRGB(60, 120, 255) },
    { name = "White",  color = Color3.fromRGB(255, 255, 255) },
    { name = "Green",  color = Color3.fromRGB(80, 255, 120) },
    { name = "Yellow", color = Color3.fromRGB(255, 230, 60) },
    { name = "Orange", color = Color3.fromRGB(255, 200, 50) },
    { name = "Purple", color = Color3.fromRGB(180, 80, 255) },
    { name = "Pink",   color = Color3.fromRGB(255, 120, 200) },
}

local function AddColorRow(parent, labelText, setting)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 50)
    frame.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -10, 0, 18)
    lbl.Position = UDim2.new(0, 10, 0, 3)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = Color3.fromRGB(190, 190, 200)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -20, 0, 22)
    container.Position = UDim2.new(0, 10, 0, 24)
    container.BackgroundTransparency = 1
    container.Parent = frame

    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.Padding = UDim.new(0, 4)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = container

    local buttons = {}
    local function RefreshSelection()
        for _, c in ipairs(COLOR_PALETTE) do
            local btn = buttons[c.name]
            if btn then
                btn.BorderSizePixel = (Settings[setting] == c.color) and 2 or 0
            end
        end
    end

    for i, c in ipairs(COLOR_PALETTE) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 22, 1, 0)
        btn.BackgroundColor3 = c.color
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.BorderColor3 = Color3.fromRGB(255, 255, 255)
        btn.BorderSizePixel = 0
        btn.LayoutOrder = i
        btn.Parent = container
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

        btn.MouseButton1Click:Connect(function()
            Settings[setting] = c.color
            RefreshSelection()
        end)
        buttons[c.name] = btn
    end
    RefreshSelection()
    return frame
end

-- DRAWING
local playerRoles = {}
local playerDrawings = {}
local lastColorState = {}

local gunDrawings = {
    Box = Drawing.new("Square"),
    Label = Drawing.new("Text"),
    Distance = Drawing.new("Text"),
    Line = Drawing.new("Line"),
}
gunDrawings.Box.Filled = false
gunDrawings.Box.Thickness = 2
gunDrawings.Box.Visible = false
gunDrawings.Label.Size = 14
gunDrawings.Label.Center = true
gunDrawings.Label.Outline = true
gunDrawings.Label.Visible = false
gunDrawings.Distance.Size = 12
gunDrawings.Distance.Center = true
gunDrawings.Distance.Outline = true
gunDrawings.Distance.Visible = false
gunDrawings.Line.Thickness = 1.5
gunDrawings.Line.Visible = false

local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 2
fovCircle.NumSides = 60
fovCircle.Filled = false
fovCircle.Color = ACCENT
fovCircle.Visible = false

-- РОЛИ
local function getRole(player)
    if not player or player == LocalPlayer then return nil end
    local function checkContainer(container)
        if not container then return nil end
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") then
                local n = item.Name:lower()
                if not n:find("fake") then
                    if n:find("knife") then return "Murderer"
                    elseif n:find("gun") or n:find("revolver") or n:find("pistol") then return "Sheriff" end
                end
            end
        end
        return nil
    end
    local char = player.Character
    local backpack = player:FindFirstChild("Backpack")
    return checkContainer(char) or checkContainer(backpack) or "Innocent"
end

local function getChamsColorForRole(role)
    if role == "Murderer" then return Settings.ChamsMurdererColor
    elseif role == "Sheriff" then return Settings.ChamsSheriffColor
    else return Settings.ChamsInnocentColor end
end

-- CHAMS
local function updateChams(player)
    if player == LocalPlayer then return end
    local char = player.Character
    if not char then return end
    if not Settings.Chams then
        local old = char:FindFirstChild("LoScriptHighlight")
        if old then old:Destroy() end
        return
    end
    local role = getRole(player)
    playerRoles[player] = role
    local color = getChamsColorForRole(role)
    local existing = char:FindFirstChild("LoScriptHighlight")
    if existing then
        existing.FillColor = color
        existing.OutlineColor = color
        existing.OutlineTransparency = 0.3
    else
        local highlight = Instance.new("Highlight")
        highlight.Name = "LoScriptHighlight"
        highlight.FillColor = color
        highlight.FillTransparency = 0.55
        highlight.OutlineColor = color
        highlight.OutlineTransparency = 0.3
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Parent = char
    end
end

function refreshAllChams()
    if not Settings.Chams then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then updateChams(player) end
    end
end

-- ВКЛАДКА ESP
local ESPPage = tabPages["ESP"]
AddSection(ESPPage, "Основное")
AddToggle(ESPPage, "ESP ВКЛ", "ESP")
AddToggle(ESPPage, "Бокс (рамка)", "Box")
AddToggle(ESPPage, "Имя игрока", "Name")
AddToggle(ESPPage, "Дистанция", "Distance")
AddToggle(ESPPage, "Здоровье", "Health")

AddSection(ESPPage, "Подсветка по ролям (Chams)")
AddToggle(ESPPage, "Chams ВКЛ", "Chams", function()
    if not Settings.Chams then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local old = player.Character:FindFirstChild("LoScriptHighlight")
                if old then old:Destroy() end
            end
        end
    else
        refreshAllChams()
    end
end)
AddColorRow(ESPPage, "🔪 Маньяк:", "ChamsMurdererColor")
AddColorRow(ESPPage, "😇 Мирный:", "ChamsInnocentColor")
AddColorRow(ESPPage, "👮 Шериф:", "ChamsSheriffColor")

AddSection(ESPPage, "Выпавший пистолет")
AddToggle(ESPPage, "Gun ESP ВКЛ", "GunESP")
AddToggle(ESPPage, "⚡ Автоподбор пистолета", "AutoPickup")
AddColorRow(ESPPage, "Цвет маркера:", "GunESPColor")

AddSection(ESPPage, "Цвет рамки игрока")
AddColorRow(ESPPage, "Цвет бокса:", "BoxColor")

-- ВКЛАДКА AIM
local AimPage = tabPages["Aim"]
AddSection(AimPage, "Основное")
AddToggle(AimPage, "Aimbot ВКЛ", "Aimbot")
AddToggle(AimPage, "Показать FOV", "AimbotShowFOV")
AddSlider(AimPage, "FOV радиус (px)", "AimbotFOV", 20, 500)
AddSlider(AimPage, "Плавность (1=резко)", "AimbotSmooth", 1, 100)

AddSection(AimPage, "Наведение")
AddCycle(AimPage, "Часть тела", "AimbotPart", {"Head", "Torso", "Root"})
AddCycle(AimPage, "Клавиша активации", "AimbotKeyName",
    {"RMB", "LMB", "Shift", "Ctrl", "Alt", "E", "Q"})

AddSection(AimPage, "Цели")
AddCycle(AimPage, "Режим цели", "AimbotTargetMode",
    {"Nearest", "Lowest HP", "Murderer"})
AddToggle(AimPage, "Проверка стен", "AimbotWallCheck")
AddToggle(AimPage, "Игнорировать мирных", "AimbotIgnoreInnocent")

-- ВКЛАДКА MOVE (Noclip)
local MovePage = tabPages["Move"]
AddSection(MovePage, "Noclip (проход сквозь стены)")
AddToggle(MovePage, "Noclip ВКЛ", "Noclip", function()
    if LocalPlayer.Character then
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = not Settings.Noclip
            end
        end
    end
end)

-- ВКЛАДКА MISC (Fling)
local MiscPage = tabPages["Misc"]
AddSection(MiscPage, "Fling (выброс игроков за карту)")
AddToggle(MiscPage, "Fling ВКЛ", "Fling")
AddCycle(MiscPage, "Цель", "FlingTarget", {"Nearest", "All", "Murderer", "Sheriff"})
AddSlider(MiscPage, "Радиус (studs)", "FlingRange", 5, 100)
AddSlider(MiscPage, "Сила вращения", "FlingForce", 10000, 200000)

-- СОЗДАНИЕ ESP
local function createESP(player)
    if player == LocalPlayer or playerDrawings[player] then return end
    local Box = Drawing.new("Square")
    Box.Visible = false
    Box.Filled = false
    Box.Thickness = 1.5
    Box.Color = Settings.BoxColor
    local NameTag = Drawing.new("Text")
    NameTag.Visible = false
    NameTag.Size = 14
    NameTag.Center = true
    NameTag.Outline = true
    NameTag.Color = Color3.fromRGB(255, 255, 255)
    local DistanceTag = Drawing.new("Text")
    DistanceTag.Visible = false
    DistanceTag.Size = 12
    DistanceTag.Center = true
    DistanceTag.Outline = true
    DistanceTag.Color = Color3.fromRGB(200, 200, 200)
    local HealthBar = Drawing.new("Line")
    HealthBar.Visible = false
    HealthBar.Thickness = 2.5
    HealthBar.Color = Color3.fromRGB(0, 255, 0)
    playerDrawings[player] = { Box = Box, Name = NameTag, Distance = DistanceTag, Health = HealthBar }
end

local function refreshBoxColor()
    for _, drawings in pairs(playerDrawings) do drawings.Box.Color = Settings.BoxColor end
end

-- ПОИСК ПИСТОЛЕТА
local function findDroppedGun()
    local function isGun(obj)
        if not obj:IsA("Tool") then return false end
        local n = obj.Name:lower()
        if n:find("fake") then return false end
        return n:find("gun") or n:find("revolver") or n:find("pistol")
    end
    for _, obj in ipairs(workspace:GetChildren()) do
        if isGun(obj) then return obj end
    end
    for _, child in ipairs(workspace:GetChildren()) do
        if (child:IsA("Folder") or child:IsA("Model")) and not child:FindFirstChildOfClass("Humanoid") then
            for _, obj in ipairs(child:GetChildren()) do
                if isGun(obj) then return obj end
            end
        end
    end
    return nil
end

-- АВТОПОДБОР ПИСТОЛЕТА
local autoPickupBusy = false
local lastPickupAttempt = 0

local function hasWeapon()
    local char = LocalPlayer.Character
    if not char then return false end
    for _, item in ipairs(char:GetChildren()) do
        if item:IsA("Tool") then
            local n = item.Name:lower()
            if n:find("gun") or n:find("revolver") or n:find("pistol") or n:find("knife") then
                return true
            end
        end
    end
    return false
end

local function tryAutoPickup()
    if autoPickupBusy then return end
    if not Settings.AutoPickup then return end
    if os.clock() - lastPickupAttempt < 0.5 then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local hum = char:FindFirstChild("Humanoid")
    if not hum or hum.Health <= 0 then return end
    if hasWeapon() then return end
    local gun = findDroppedGun()
    if not gun then return end
    local handle = gun:FindFirstChild("Handle")
    if not handle then return end

    autoPickupBusy = true
    lastPickupAttempt = os.clock()
    local savedCFrame = hrp.CFrame
    local savedVelocity = hrp.AssemblyLinearVelocity

    hrp.CFrame = CFrame.new(handle.Position + Vector3.new(0, 2, 0))
    task.wait(0.12)

    if hrp and hrp.Parent then
        hrp.CFrame = savedCFrame
        pcall(function() hrp.AssemblyLinearVelocity = savedVelocity end)
    end
    autoPickupBusy = false
end

-- ОСНОВНОЙ ЦИКЛ ESP
RunService.RenderStepped:Connect(function()
    for k, v in pairs({
        ChamsMurdererColor = Settings.ChamsMurdererColor,
        ChamsInnocentColor = Settings.ChamsInnocentColor,
        ChamsSheriffColor  = Settings.ChamsSheriffColor,
        BoxColor = Settings.BoxColor,
    }) do
        if lastColorState[k] ~= v then
            lastColorState[k] = v
            if k == "BoxColor" then refreshBoxColor()
            else refreshAllChams() end
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and not playerDrawings[player] then
            createESP(player)
        end
    end

    if not Settings.ESP then
        for _, drawings in pairs(playerDrawings) do
            for _, drawing in pairs(drawings) do drawing.Visible = false end
        end
    else
        for player, drawings in pairs(playerDrawings) do
            if player ~= LocalPlayer and player.Character then
                local character = player.Character
                local rootPart = character:FindFirstChild("HumanoidRootPart")
                local head = character:FindFirstChild("Head")
                local humanoid = character:FindFirstChild("Humanoid")
                if rootPart and head and humanoid and humanoid.Health > 0 then
                    local rootPos, onScreen = Camera:WorldToViewportPoint(rootPart.Position)
                    local headPos = Camera:WorldToViewportPoint(head.Position)
                    if onScreen and rootPos.Z > 0 then
                        local height = math.abs(headPos.Y - rootPos.Y) * 1.5
                        local width = height * 0.6
                        local boxPos = Vector2.new(rootPos.X - width / 2, rootPos.Y - height / 2)

                        if Settings.Box then
                            drawings.Box.Visible = true
                            drawings.Box.Position = boxPos
                            drawings.Box.Size = Vector2.new(width, height)
                            drawings.Box.Color = Settings.BoxColor
                        else drawings.Box.Visible = false end

                        if Settings.Name then
                            local role = playerRoles[player] or getRole(player)
                            drawings.Name.Visible = true
                            drawings.Name.Text = player.DisplayName
                            drawings.Name.Position = Vector2.new(rootPos.X, boxPos.Y - 18)
                            drawings.Name.Color = getChamsColorForRole(role)
                        else drawings.Name.Visible = false end

                        if Settings.Distance then
                            drawings.Distance.Visible = true
                            local dist = (Camera.CFrame.Position - rootPart.Position).Magnitude
                            drawings.Distance.Text = math.floor(dist) .. " studs"
                            drawings.Distance.Position = Vector2.new(rootPos.X, boxPos.Y + height + 4)
                        else drawings.Distance.Visible = false end

                        if Settings.Health then
                            drawings.Health.Visible = true
                            local hp = humanoid.Health / humanoid.MaxHealth
                            drawings.Health.From = Vector2.new(boxPos.X + width + 4, boxPos.Y + height * (1 - hp))
                            drawings.Health.To = Vector2.new(boxPos.X + width + 4, boxPos.Y + height)
                            drawings.Health.Color = Color3.fromRGB(
                                math.floor(255 * (1 - hp)), math.floor(255 * hp), 0)
                        else drawings.Health.Visible = false end
                    else
                        for _, d in pairs(drawings) do d.Visible = false end
                    end
                else
                    for _, d in pairs(drawings) do d.Visible = false end
                end
            end
        end
    end

    if Settings.GunESP then
        local gun = findDroppedGun()
        if gun then
            local pos
            local handle = gun:FindFirstChild("Handle")
            if handle then pos = handle.Position
            else
                local ok, pivot = pcall(function() return gun:GetPivot().Position end)
                if ok then pos = pivot end
            end
            if pos then
                local screenPos, onScreen = Camera:WorldToViewportPoint(pos)
                if onScreen and screenPos.Z > 0 then
                    local boxSize = 40
                    local color = Settings.GunESPColor
                    gunDrawings.Box.Visible = true
                    gunDrawings.Box.Position = Vector2.new(screenPos.X - boxSize / 2, screenPos.Y - boxSize / 2)
                    gunDrawings.Box.Size = Vector2.new(boxSize, boxSize)
                    gunDrawings.Box.Color = color
                    gunDrawings.Label.Visible = true
                    gunDrawings.Label.Text = "🔫 GUN"
                    gunDrawings.Label.Position = Vector2.new(screenPos.X, screenPos.Y - boxSize / 2 - 20)
                    gunDrawings.Label.Color = color
                    local dist = (Camera.CFrame.Position - pos).Magnitude
                    gunDrawings.Distance.Visible = true
                    gunDrawings.Distance.Text = math.floor(dist) .. " studs"
                    gunDrawings.Distance.Position = Vector2.new(screenPos.X, screenPos.Y + boxSize / 2 + 4)
                    gunDrawings.Distance.Color = color
                    gunDrawings.Line.Visible = true
                    gunDrawings.Line.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                    gunDrawings.Line.To = Vector2.new(screenPos.X, screenPos.Y)
                    gunDrawings.Line.Color = color
                else
                    gunDrawings.Box.Visible = false
                    gunDrawings.Label.Visible = false
                    gunDrawings.Distance.Visible = false
                    gunDrawings.Line.Visible = false
                end
            else
                gunDrawings.Box.Visible = false
                gunDrawings.Label.Visible = false
                gunDrawings.Distance.Visible = false
                gunDrawings.Line.Visible = false
            end
        else
            gunDrawings.Box.Visible = false
            gunDrawings.Label.Visible = false
            gunDrawings.Distance.Visible = false
            gunDrawings.Line.Visible = false
        end
    else
        gunDrawings.Box.Visible = false
        gunDrawings.Label.Visible = false
        gunDrawings.Distance.Visible = false
        gunDrawings.Line.Visible = false
    end
end)

-- ЦИКЛ АВТОПОДБОРА
task.spawn(function()
    while true do
        task.wait(0.05)
        tryAutoPickup()
    end
end)

-- ═══════════════════════════════════════════════════════════
--  NOCLIP
-- ═══════════════════════════════════════════════════════════
RunService.Stepped:Connect(function()
    if not LocalPlayer.Character then return end
    if Settings.Noclip then
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
--  FLING (выброс игроков)
-- ═══════════════════════════════════════════════════════════
local flingBusy = false

local function getFlingTargets()
    local targets = {}
    local myChar = LocalPlayer.Character
    if not myChar then return targets end
    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return targets end

    if Settings.FlingTarget == "Nearest" then
        local nearest, nearestDist = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local d = (hrp.Position - myHRP.Position).Magnitude
                    if d < nearestDist then
                        nearestDist = d
                        nearest = p
                    end
                end
            end
        end
        if nearest then table.insert(targets, nearest) end
    else
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local d = (hrp.Position - myHRP.Position).Magnitude
                    if d <= Settings.FlingRange then
                        local role = playerRoles[p] or getRole(p)
                        local include = false
                        if Settings.FlingTarget == "All" then include = true
                        elseif Settings.FlingTarget == "Murderer" and role == "Murderer" then include = true
                        elseif Settings.FlingTarget == "Sheriff" and role == "Sheriff" then include = true end
                        if include then table.insert(targets, p) end
                    end
                end
            end
        end
    end

    return targets
end

local function flingPlayer(targetPlayer)
    if flingBusy then return end
    flingBusy = true

    local myChar = LocalPlayer.Character
    if not myChar then flingBusy = false return end
    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then flingBusy = false return end
    local myHum = myChar:FindFirstChild("Humanoid")
    if not myHum then flingBusy = false return end

    local targetChar = targetPlayer.Character
    if not targetChar then flingBusy = false return end
    local targetHRP = targetChar:FindFirstChild("HumanoidRootPart")
    if not targetHRP then flingBusy = false return end

    local savedCF = myHRP.CFrame
    local savedVel = myHRP.AssemblyLinearVelocity
    local savedPS = myHum.PlatformStand

    -- Телепорт к цели
    myHRP.CFrame = targetHRP.CFrame + Vector3.new(0, 3, 0)
    myHum.PlatformStand = true

    -- Раскрутка через BodyAngularVelocity
    local spin = Instance.new("BodyAngularVelocity")
    spin.AngularVelocity = Vector3.new(0, Settings.FlingForce, 0)
    spin.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    spin.P = 99999
    spin.Parent = myHRP

    task.wait(0.5)

    -- Очистка
    if spin then spin:Destroy() end
    if myHRP and myHRP.Parent and myHum and myHum.Health > 0 then
        myHRP.AssemblyAngularVelocity = Vector3.zero
        myHRP.CFrame = savedCF
        pcall(function() myHRP.AssemblyLinearVelocity = savedVel end)
    end
    if myHum and myHum.Parent then
        myHum.PlatformStand = savedPS
    end

    flingBusy = false
end

-- Цикл флинга
task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.Fling and not flingBusy then
            local targets = getFlingTargets()
            if #targets > 0 then
                for _, target in ipairs(targets) do
                    if Settings.Fling and not flingBusy then
                        pcall(function() flingPlayer(target) end)
                    end
                end
            end
        end
    end
end)

-- AIMBOT
local function getAimKeyPressed()
    for _, k in ipairs(AIM_KEYS) do
        if k.name == Settings.AimbotKeyName then
            if k.isMouse then return UserInputService:IsMouseButtonPressed(k.value)
            else return UserInputService:IsKeyDown(k.value) end
        end
    end
    return false
end

local function getPartForAim(char)
    if Settings.AimbotPart == "Head" then return char:FindFirstChild("Head")
    elseif Settings.AimbotPart == "Torso" then
        return char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
    else return char:FindFirstChild("HumanoidRootPart") end
end

RunService.RenderStepped:Connect(function()
    fovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    fovCircle.Radius = Settings.AimbotFOV
    fovCircle.Visible = Settings.Aimbot and Settings.AimbotShowFOV
    if not Settings.Aimbot then return end
    if not getAimKeyPressed() then return end

    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local bestTarget, bestPos, bestScore = nil, nil, math.huge

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local role = playerRoles[player] or getRole(player)
            local skip = false
            if Settings.AimbotIgnoreInnocent and role == "Innocent" then skip = true end
            if not skip then
                local char = player.Character
                if char then
                    local hum = char:FindFirstChild("Humanoid")
                    local part = getPartForAim(char)
                    if hum and hum.Health > 0 and part then
                        local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                        if onScreen and screenPos.Z > 0 then
                            local delta = Vector2.new(screenPos.X - center.X, screenPos.Y - center.Y)
                            local dist = delta.Magnitude
                            if dist <= Settings.AimbotFOV then
                                local visible = true
                                if Settings.AimbotWallCheck then
                                    local params = RaycastParams.new()
                                    params.FilterType = Enum.RaycastFilterType.Exclude
                                    params.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
                                    local dir = part.Position - Camera.CFrame.Position
                                    local ray = workspace:Raycast(Camera.CFrame.Position, dir, params)
                                    if ray and not ray.Instance:IsDescendantOf(char) then visible = false end
                                end
                                if visible then
                                    local score
                                    if Settings.AimbotTargetMode == "Nearest" then score = dist
                                    elseif Settings.AimbotTargetMode == "Lowest HP" then score = hum.Health * 10
                                    else
                                        if role == "Murderer" then score = dist
                                        elseif role == "Sheriff" then score = 10000 + dist
                                        else score = 20000 + dist end
                                    end
                                    if score < bestScore then
                                        bestScore = score
                                        bestTarget = player
                                        bestPos = part.Position
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    if bestTarget and bestPos then
        local screenPos = Camera:WorldToViewportPoint(bestPos)
        local delta = Vector2.new(screenPos.X - center.X, screenPos.Y - center.Y)
        local smoothMul = (101 - Settings.AimbotSmooth) / 100
        mousemoverel(delta.X * smoothMul, delta.Y * smoothMul)
    end
end)

-- ПЕРИОДИЧЕСКОЕ ОБНОВЛЕНИЕ CHAMS
task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.Chams then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then updateChams(player) end
            end
        end
    end
end)

-- СОБЫТИЯ ИГРОКОВ
for _, player in pairs(Players:GetPlayers()) do
    createESP(player)
    if player ~= LocalPlayer then
        player.CharacterAdded:Connect(function()
            task.wait(0.3)
            updateChams(player)
        end)
    end
end

Players.PlayerAdded:Connect(function(player)
    createESP(player)
    if player ~= LocalPlayer then
        player.CharacterAdded:Connect(function()
            task.wait(0.3)
            updateChams(player)
        end)
    end
end)

Players.PlayerRemoving:Connect(function(player)
    if playerDrawings[player] then
        for _, drawing in pairs(playerDrawings[player]) do drawing:Remove() end
        playerDrawings[player] = nil
    end
    playerRoles[player] = nil
end)

print("[LoScriptMM2] Загружено. Нажми " .. TOGGLE_KEY.Name .. " для открытия.")
