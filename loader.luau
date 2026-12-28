--=========================================================--
--  MM2 GUI + ESP — Xeno                                    --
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
local TEXT_COLOR = Color3.fromRGB(240, 240, 240)
local MUTED      = Color3.fromRGB(120, 120, 130)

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

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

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

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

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
Title.Text = "MM2 Script"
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

-- ═══════════════ ОБЛАСТЬ КОНТЕНТА ═══════════════
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -20, 1, -105) -- уменьшили высоту, чтобы влезли вкладки
Content.Position = UDim2.new(0, 10, 0, 55)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

-- ═══════════════ НИЖНЯЯ ПАНЕЛЬ ВКЛАДОК ═══════════════
local TabsFrame = Instance.new("Frame")
TabsFrame.Name = "TabsFrame"
TabsFrame.Size = UDim2.new(1, -20, 0, 40)
TabsFrame.Position = UDim2.new(0, 10, 1, -50)
TabsFrame.BackgroundTransparency = 1
TabsFrame.Parent = MainFrame

-- ═══════════════ ПЕРЕТАСКИВАНИЕ ОКНА ═══════════════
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

-- ═══════════════ АНИМАЦИЯ ОТКРЫТИЯ / ЗАКРЫТИЯ ═══════════════
local isOpen = false
local OPEN_INFO  = TweenInfo.new(0.30, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local CLOSE_INFO = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In)

local function toggleGUI()
    isOpen = not isOpen
    if isOpen then
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        MainFrame.Visible = true
        TweenService:Create(MainFrame, OPEN_INFO, {
            Size = UDim2.new(0, 550, 0, 380)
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

-- ═══════════════ КЛАВИША ОТКРЫТИЯ ═══════════════
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == TOGGLE_KEY then
        toggleGUI()
    end
end)

-- ═══════════════════════════════════════════════════════════
--  СИСТЕМА ВКЛАДОК
-- ═══════════════════════════════════════════════════════════
local Pages = Instance.new("Folder")
Pages.Name = "Pages"
Pages.Parent = Content

local function NewTab(text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.25, -3, 1, 0)
    b.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = Color3.fromRGB(190, 190, 200)
    b.TextSize = 11
    b.Font = Enum.Font.GothamBold
    b.Parent = TabsFrame
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = b
    return b
end

local function NewPage()
    local p = Instance.new("ScrollingFrame")
    p.Size = UDim2.fromScale(1, 1)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 2
    p.Visible = false
    p.CanvasSize = UDim2.new()
    p.Parent = Pages
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 5)
    layout.Parent = p
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        p.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 8)
    end)
    return p
end

local ESPTab = NewTab("ESP")
local AimTab = NewTab("Aim")
local MoveTab = NewTab("Move")
local MiscTab = NewTab("Misc")

local ESPPage = NewPage()
local AimPage = NewPage()
local MovePage = NewPage()
local MiscPage = NewPage()

ESPPage.Visible = true

local function Switch(page)
    ESPPage.Visible = false
    AimPage.Visible = false
    MovePage.Visible = false
    MiscPage.Visible = false
    page.Visible = true
end

ESPTab.MouseButton1Click:Connect(function() Switch(ESPPage) end)
AimTab.MouseButton1Click:Connect(function() Switch(AimPage) end)
MoveTab.MouseButton1Click:Connect(function() Switch(MovePage) end)
MiscTab.MouseButton1Click:Connect(function() Switch(MiscPage) end)

-- ═══════════════════════════════════════════════════════════
--  НАСТРОЙКИ (Глобальная таблица)
-- ═══════════════════════════════════════════════════════════
local Settings = {
    ESP = false,
    Box = false,
    Name = false,
    Distance = false,
    Health = false,
}

-- ═══════════════ ПЕРЕКЛЮЧАТЕЛИ (TOGGLES) ═══════════════
local function AddToggle(parent, text, setting)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 32)
    button.BackgroundColor3 = Color3.fromRGB(27, 27, 36)
    button.BorderSizePixel = 0
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = button

    local function Update()
        button.Text = text .. ": " .. (Settings[setting] and "ON" or "OFF")
        if Settings[setting] then
            button.TextColor3 = Color3.fromRGB(100, 255, 140)
        else
            button.TextColor3 = Color3.fromRGB(180, 180, 190)
        end
    end

    button.MouseButton1Click:Connect(function()
        Settings[setting] = not Settings[setting]
        Update()
        if setting == "ESP" then
            -- При выключении главного ESP скрываем все элементы
            if not Settings.ESP then
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer and playerDrawings[player] then
                        for _, drawing in pairs(playerDrawings[player]) do
                            drawing.Visible = false
                        end
                    end
                end
            end
        end
    end)
    Update()
    return button
end

AddToggle(ESPPage, "ESP", "ESP")
AddToggle(ESPPage, "ESP BOX", "Box")
AddToggle(ESPPage, "ESP NAME", "Name")
AddToggle(ESPPage, "ESP DISTANCE", "Distance")
AddToggle(ESPPage, "ESP HEALTH", "Health")

-- ═══════════════════════════════════════════════════════════
--  ЛОГИКА ESP (Отрисовка)
-- ═══════════════════════════════════════════════════════════
local playerDrawings = {}

local function createESP(player)
    if player == LocalPlayer then return end

    local Box = Drawing.new("Square")
    Box.Visible = false
    Box.Filled = false
    Box.Thickness = 1
    Box.Color = Color3.fromRGB(255, 255, 255)

    local NameTag = Drawing.new("Text")
    NameTag.Visible = false
    NameTag.Size = 13
    NameTag.Center = true
    NameTag.Color = Color3.fromRGB(255, 255, 255)

    local DistanceTag = Drawing.new("Text")
    DistanceTag.Visible = false
    DistanceTag.Size = 12
    DistanceTag.Center = true
    DistanceTag.Color = Color3.fromRGB(200, 200, 200)

    local HealthBar = Drawing.new("Line")
    HealthBar.Visible = false
    HealthBar.Thickness = 2
    HealthBar.Color = Color3.fromRGB(0, 255, 0)

    playerDrawings[player] = {
        Box = Box,
        Name = NameTag,
        Distance = DistanceTag,
        Health = HealthBar,
    }
end

-- Создаём ESP для всех текущих игроков
for _, player in pairs(Players:GetPlayers()) do
    createESP(player)
end

-- Подключаемся к новым игрокам
Players.PlayerAdded:Connect(function(player)
    createESP(player)
end)

Players.PlayerRemoving:Connect(function(player)
    if playerDrawings[player] then
        for _, drawing in pairs(playerDrawings[player]) do
            drawing:Remove()
        end
        playerDrawings[player] = nil
    end
end)

-- Основной цикл отрисовки
RunService.RenderStepped:Connect(function()
    if not Settings.ESP then
        -- Если ESP выключен, скрываем все элементы
        for _, drawings in pairs(playerDrawings) do
            for _, drawing in pairs(drawings) do
                drawing.Visible = false
            end
        end
        return
    end

    for player, drawings in pairs(playerDrawings) do
        if player ~= LocalPlayer and player.Character then
            local character = player.Character
            local rootPart = character:FindFirstChild("HumanoidRootPart")
            local head = character:FindFirstChild("Head")
            local humanoid = character:FindFirstChild("Humanoid")

            if rootPart and head and humanoid and humanoid.Health > 0 then
                local rootPos, onScreen = Camera:WorldToViewportPoint(rootPart.Position)
                local headPos = Camera:WorldToViewportPoint(head.Position)

                if onScreen then
                    -- Вычисляем размеры и позицию рамки
                    local height = math.abs(headPos.Y - rootPos.Y) * 1.5
                    local width = height * 0.6
                    local boxPos = Vector2.new(rootPos.X - width / 2, rootPos.Y - height / 2)

                    -- Рамка (Box)
                    if Settings.Box then
                        drawings.Box.Visible = true
                        drawings.Box.Position = boxPos
                        drawings.Box.Size = Vector2.new(width, height)
                    else
                        drawings.Box.Visible = false
                    end

                    -- Имя (Name)
                    if Settings.Name then
                        drawings.Name.Visible = true
                        drawings.Name.Text = player.DisplayName
                        drawings.Name.Position = Vector2.new(rootPos.X, boxPos.Y - 18)
                    else
                        drawings.Name.Visible = false
                    end

                    -- Дистанция (Distance)
                    if Settings.Distance then
                        drawings.Distance.Visible = true
                        local dist = (Camera.CFrame.Position - rootPart.Position).Magnitude
                        drawings.Distance.Text = math.floor(dist) .. " studs"
                        drawings.Distance.Position = Vector2.new(rootPos.X, boxPos.Y + height + 4)
                    else
                        drawings.Distance.Visible = false
                    end

                    -- Здоровье (Health)
                    if Settings.Health then
                        drawings.Health.Visible = true
                        local healthPercent = humanoid.Health / humanoid.MaxHealth
                        drawings.Health.From = Vector2.new(boxPos.X + width + 4, boxPos.Y + height * (1 - healthPercent))
                        drawings.Health.To = Vector2.new(boxPos.X + width + 4, boxPos.Y + height)
                        drawings.Health.Color = Color3.fromRGB(255 * (1 - healthPercent), 255 * healthPercent, 0)
                    else
                        drawings.Health.Visible = false
                    end
                else
                    -- Если игрок не на экране, скрываем все элементы
                    for _, drawing in pairs(drawings) do
                        drawing.Visible = false
                    end
                end
            else
                -- Если персонаж мёртв или отсутствует, скрываем элементы
                for _, drawing in pairs(drawings) do
                    drawing.Visible = false
                end
            end
        end
    end
end)

print("[MM2 GUI] Загружено. Нажми " .. TOGGLE_KEY.Name .. " для открытия.")
