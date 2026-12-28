--=========================================================--
--  MM2 GUI SHELL — Xeno                                          --
--  Открытие/закрытие: RightShift (ПК)                          --
--  Функционал будет добавлен позже                              --
--=========================================================--

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

-- ═══════════════ КОНФИГ ═══════════════
local TOGGLE_KEY = Enum.KeyCode.RightShift
local ACCENT     = Color3.fromRGB(138, 43, 226)   -- фиолетовый акцент
local BG_DARK    = Color3.fromRGB(18, 18, 22)     -- основной фон
local BG_MID     = Color3.fromRGB(28, 28, 35)     -- фон тайтл-бара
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

-- Закрываем нижние скругления тайтл-бара (делаем низ плоским)
local TitleFlatBottom = Instance.new("Frame")
TitleFlatBottom.Size = UDim2.new(1, 0, 0, 12)
TitleFlatBottom.Position = UDim2.new(0, 0, 1, -12)
TitleFlatBottom.BackgroundColor3 = BG_MID
TitleFlatBottom.BorderSizePixel = 0
TitleFlatBottom.ZIndex = 2
TitleFlatBottom.Parent = TitleBar

-- Акцентная полоска снизу тайтл-бара
local AccentLine = Instance.new("Frame")
AccentLine.Size = UDim2.new(1, -20, 0, 2)
AccentLine.Position = UDim2.new(0, 10, 1, -1)
AccentLine.BackgroundColor3 = ACCENT
AccentLine.BorderSizePixel = 0
AccentLine.ZIndex = 3
AccentLine.Parent = TitleBar

-- Точка-индикатор слева
local Dot = Instance.new("Frame")
Dot.Size = UDim2.new(0, 8, 0, 8)
Dot.Position = UDim2.new(0, 16, 0.5, -4)
Dot.BackgroundColor3 = ACCENT
Dot.BorderSizePixel = 0
Dot.ZIndex = 3
Dot.Parent = TitleBar
Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

-- Заголовок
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

-- Кнопка закрытия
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
Content.Size = UDim2.new(1, -20, 1, -65)
Content.Position = UDim2.new(0, 10, 0, 55)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

local Placeholder = Instance.new("TextLabel")
Placeholder.Size = UDim2.new(1, 0, 1, 0)
Placeholder.BackgroundTransparency = 1
Placeholder.Text = "⚙  Здесь будет функционал скрипта"
Placeholder.TextColor3 = MUTED
Placeholder.Font = Enum.Font.Gotham
Placeholder.TextSize = 14
Placeholder.Parent = Content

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

-- Ховер эффект кнопки закрытия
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
    if gameProcessed then return end
    if input.KeyCode == TOGGLE_KEY then
        toggleGUI()
    end
end)

print("[MM2 GUI] Загружено. Нажми " .. TOGGLE_KEY.Name .. " для открытия.")
