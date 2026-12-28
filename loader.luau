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

-- ═══════════════ УДАЛЕНИЕ СТАРОГО ═══════════════
pcall(function()
    if CoreGui:FindFirstChild("MM2GUI") then
        CoreGui.MM2GUI:Destroy()
    end
end)

-- ═══════════════ КОРНЕВОЙ ЭЛЕМЕНТ ═══════════════
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MM2GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = CoreGui

-- ═══════════════ ГЛАВНОЕ ОКНО ═══════════════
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

-- ═══════════════ ТАЙТЛ-БАР ═══════════════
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

-- ═══════════════ БОКОВАЯ ПАНЕЛЬ ═══════════════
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

-- ═══════════════ ОБЛАСТЬ КОНТЕНТА ═══════════════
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

-- ═══════════════ ПЕРЕТАСКИВАНИЕ ═══════════════
do
    local dragging, dragInput, dragStart, startPos

    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    TitleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            MainFrame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- ═══════════════ АНИМАЦИЯ ═══════════════
local isOpen = false
local OPEN_INFO  = TweenInfo.new(0.30, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local CLOSE_INFO = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In)

local function toggleGUI()
    isOpen = not isOpen
    if isOpen then
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        MainFrame.Visible = true
        TweenService:Create(MainFrame, OPEN_INFO, {
            Size = UDim2.new(0, 620, 0, 460)
        }):Play()
    else
        local tween = TweenService:Create(MainFrame, CLOSE_INFO, {
            Size = UDim2.new(0, 0, 0, 0)
        })
        tween:Play()
        tween.Completed:Connect(function()
            if not isOpen then
                MainFrame.Visible = false
            end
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
    if input.KeyCode == TOGGLE_KEY then
        toggleGUI()
    end
end)

-- ═══════════════════════════════════════════════════════════
--  СИСТЕМА БОКОВЫХ ВКЛАДОК
-- ═══════════════════════════════════════════════════════════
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
    return button, page
end

local function SwitchTab(name)
    for tname, page in pairs(tabPages) do
        page.Visible = (tname == name)
    end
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

-- ═══════════════════════════════════════════════════════════
--  НАСТРОЙКИ
-- ═══════════════════════════════════════════════════════════
local Settings = {
    ESP = false,
    Box = false,
    Name = false,
    Distance = false,
    Health = false,
    Chams = false,
    -- Цвета по ролям
    ChamsMurdererColor = Color3.fromRGB(255, 60, 60),   -- красный
    ChamsInnocentColor = Color3.fromRGB(80, 255, 120),  -- зелёный
    ChamsSheriffColor  = Color3.fromRGB(60, 120, 255),  -- синий
    -- Цвет бокса
    BoxColor = Color3.fromRGB(255, 255, 255),
}

-- ═══════════════════════════════════════════════════════════
--  UI-ХЕЛПЕРЫ
-- ═══════════════════════════════════════════════════════════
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

local COLOR_PALETTE = {
    { name = "Red",    color = Color3.fromRGB(255, 60, 60) },
    { name = "Blue",   color = Color3.fromRGB(60, 120, 255) },
    { name = "White",  color = Color3.fromRGB(255, 255, 255) },
    { name = "Green",  color = Color3.fromRGB(80, 255, 120) },
    { name = "Yellow", color = Color3.fromRGB(255, 230, 60) },
    { name = "Purple", color = Color3.fromRGB(180, 80, 255) },
    { name = "Orange", color = Color3.fromRGB(255, 150, 40) },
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
                if Settings[setting] == c.color then
                    btn.BorderSizePixel = 2
                else
                    btn.BorderSizePixel = 0
                end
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

-- ═══════════════════════════════════════════════════════════
--  ВКЛАДКА ESP
-- ═══════════════════════════════════════════════════════════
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
        -- Выключаем — убираем все Highlight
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

AddColorRow(ESPPage, "🔪 Маньяк (Murderer):", "ChamsMurdererColor")
AddColorRow(ESPPage, "😇 Мирный (Innocent):", "ChamsInnocentColor")
AddColorRow(ESPPage, "👮 Шериф (Sheriff):", "ChamsSheriffColor")

AddSection(ESPPage, "Цвет рамки")
AddColorRow(ESPPage, "Цвет бокса:", "BoxColor")

-- ═══════════════════════════════════════════════════════════
--  ПЛЕЙСХОЛДЕРЫ
-- ═══════════════════════════════════════════════════════════
for _, name in ipairs({"Aim", "Move", "Misc"}) do
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 40)
    lbl.BackgroundTransparency = 1
    lbl.Text = "⚙  Функционал будет добавлен позже"
    lbl.TextColor3 = Color3.fromRGB(120, 120, 130)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.Parent = tabPages[name]
end

-- ═══════════════════════════════════════════════════════════
--  ОПРЕДЕЛЕНИЕ РОЛИ (по оружию в инвентаре)
-- ═══════════════════════════════════════════════════════════
local function getRole(player)
    if not player or player == LocalPlayer then return nil end

    local function checkContainer(container)
        if not container then return nil end
        for _, item in ipairs(container:GetChildren()) do
            if item:IsA("Tool") then
                local n = item.Name:lower()
                -- Исключаем фейковые предметы
                if not n:find("fake") then
                    if n:find("knife") then
                        return "Murderer"
                    elseif n:find("gun") or n:find("revolver") or n:find("pistol") then
                        return "Sheriff"
                    end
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
    if role == "Murderer" then
        return Settings.ChamsMurdererColor
    elseif role == "Sheriff" then
        return Settings.ChamsSheriffColor
    else
        return Settings.ChamsInnocentColor
    end
end

-- ═══════════════════════════════════════════════════════════
--  CHAMS (Highlight по роли)
-- ═══════════════════════════════════════════════════════════
local playerRoles = {}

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
        -- Обновляем цвет, если роль или настройки изменились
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
        if player ~= LocalPlayer then
            updateChams(player)
        end
    end
end

-- ═══════════════════════════════════════════════════════════
--  ЛОГИКА ESP (Drawing)
-- ═══════════════════════════════════════════════════════════
local playerDrawings = {}

local function createESP(player)
    if player == LocalPlayer then return end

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

    playerDrawings[player] = {
        Box = Box,
        Name = NameTag,
        Distance = DistanceTag,
        Health = HealthBar,
    }
end

local function refreshBoxColor()
    for _, drawings in pairs(playerDrawings) do
        drawings.Box.Color = Settings.BoxColor
    end
end

-- Трекинг изменений цветов (чтобы обновлять Chams при смене цвета в UI)
local lastColorState = {
    ChamsMurdererColor = Settings.ChamsMurdererColor,
    ChamsInnocentColor = Settings.ChamsInnocentColor,
    ChamsSheriffColor  = Settings.ChamsSheriffColor,
    BoxColor = Settings.BoxColor,
}

RunService.RenderStepped:Connect(function()
    -- Трекинг смены цветов
    for k, v in pairs(lastColorState) do
        if Settings[k] ~= v then
            lastColorState[k] = Settings[k]
            if k == "BoxColor" then
                refreshBoxColor()
            else
                refreshAllChams()
            end
        end
    end

    -- Создаём ESP для новых игроков
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and not playerDrawings[player] then
            createESP(player)
        end
    end

    -- Если ESP выключен — скрываем всё
    if not Settings.ESP then
        for _, drawings in pairs(playerDrawings) do
            for _, drawing in pairs(drawings) do
                drawing.Visible = false
            end
        end
        return
    end

    -- Основной цикл отрисовки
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

                    -- Box
                    if Settings.Box then
                        drawings.Box.Visible = true
                        drawings.Box.Position = boxPos
                        drawings.Box.Size = Vector2.new(width, height)
                        drawings.Box.Color = Settings.BoxColor
                    else
                        drawings.Box.Visible = false
                    end

                    -- Name (цвет по роли)
                    if Settings.Name then
                        local role = playerRoles[player] or getRole(player)
                        drawings.Name.Visible = true
                        drawings.Name.Text = player.DisplayName
                        drawings.Name.Position = Vector2.new(rootPos.X, boxPos.Y - 18)
                        drawings.Name.Color = getChamsColorForRole(role)
                    else
                        drawings.Name.Visible = false
                    end

                    -- Distance
                    if Settings.Distance then
                        drawings.Distance.Visible = true
                        local dist = (Camera.CFrame.Position - rootPart.Position).Magnitude
                        drawings.Distance.Text = math.floor(dist) .. " studs"
                        drawings.Distance.Position = Vector2.new(rootPos.X, boxPos.Y + height + 4)
                    else
                        drawings.Distance.Visible = false
                    end

                    -- Health
                    if Settings.Health then
                        drawings.Health.Visible = true
                        local healthPercent = humanoid.Health / humanoid.MaxHealth
                        drawings.Health.From = Vector2.new(boxPos.X + width + 4, boxPos.Y + height * (1 - healthPercent))
                        drawings.Health.To = Vector2.new(boxPos.X + width + 4, boxPos.Y + height)
                        drawings.Health.Color = Color3.fromRGB(
                            math.floor(255 * (1 - healthPercent)),
                            math.floor(255 * healthPercent),
                            0
                        )
                    else
                        drawings.Health.Visible = false
                    end
                else
                    for _, d in pairs(drawings) do d.Visible = false end
                end
            else
                for _, d in pairs(drawings) do d.Visible = false end
            end
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
--  ПЕРИОДИЧЕСКОЕ ОБНОВЛЕНИЕ CHAMS (роль может меняться)
-- ═══════════════════════════════════════════════════════════
task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.Chams then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    updateChams(player)
                end
            end
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
--  СОБЫТИЯ ИГРОКОВ
-- ═══════════════════════════════════════════════════════════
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
        for _, drawing in pairs(playerDrawings[player]) do
            drawing:Remove()
        end
        playerDrawings[player] = nil
    end
    playerRoles[player] = nil
end)

print("[LoScriptMM2] Загружено. Нажми " .. TOGGLE_KEY.Name .. " для открытия.")
