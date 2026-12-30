--=========================================================--
--  LoScriptMM2 by Lolgame52 — Xeno                         --
--  Открытие/закрытие: LeftControl (левый Ctrl)             --
--=========================================================--

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

local TOGGLE_KEY = Enum.KeyCode.LeftControl
local ACCENT     = Color3.fromRGB(138, 43, 226)
local BG_DARK    = Color3.fromRGB(18, 18, 22)
local BG_MID     = Color3.fromRGB(28, 28, 35)
local BG_SIDE    = Color3.fromRGB(22, 22, 28)
local TEXT_COLOR = Color3.fromRGB(240, 240, 240)
local GREEN_OK   = Color3.fromRGB(100, 255, 140)
local RED_ERR    = Color3.fromRGB(255, 80, 80)

pcall(function()
    if CoreGui:FindFirstChild("MM2GUI") then CoreGui.MM2GUI:Destroy() end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MM2GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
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
Title.Text = "LoScriptMM2 by Lolgame52"
Title.TextColor3 = TEXT_COLOR
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 3
Title.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0.5, -15)
CloseBtn.BackgroundColor3 = RED_ERR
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
Sidebar.Size = UDim2.new(0, 130, 1, -45)
Sidebar.Position = UDim2.new(0, 0, 0, 45)
Sidebar.BackgroundColor3 = BG_SIDE
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 3)
SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0, 8)
SidePadding.PaddingLeft = UDim.new(0, 6)
SidePadding.PaddingRight = UDim.new(0, 6)
SidePadding.Parent = Sidebar

local Content = Instance.new("Frame")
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
        { BackgroundColor3 = RED_ERR }):Play()
end)

UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == TOGGLE_KEY then toggleGUI() end
end)

-- WATERMARK
local WatermarkFrame = Instance.new("Frame")
WatermarkFrame.Size = UDim2.new(0, 220, 0, 28)
WatermarkFrame.Position = UDim2.new(0, 10, 0, 10)
WatermarkFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
WatermarkFrame.BackgroundTransparency = 0.25
WatermarkFrame.BorderSizePixel = 0
WatermarkFrame.Parent = ScreenGui
Instance.new("UICorner", WatermarkFrame).CornerRadius = UDim.new(0, 8)

local WatermarkStroke = Instance.new("UIStroke")
WatermarkStroke.Color = ACCENT
WatermarkStroke.Thickness = 1
WatermarkStroke.Transparency = 0.35
WatermarkStroke.Parent = WatermarkFrame

local WatermarkDot = Instance.new("Frame")
WatermarkDot.Size = UDim2.new(0, 6, 0, 6)
WatermarkDot.Position = UDim2.new(0, 8, 0.5, -3)
WatermarkDot.BackgroundColor3 = ACCENT
WatermarkDot.BorderSizePixel = 0
WatermarkDot.Parent = WatermarkFrame
Instance.new("UICorner", WatermarkDot).CornerRadius = UDim.new(1, 0)

local WatermarkLabel = Instance.new("TextLabel")
WatermarkLabel.Size = UDim2.new(1, -20, 1, 0)
WatermarkLabel.Position = UDim2.new(0, 18, 0, 0)
WatermarkLabel.BackgroundTransparency = 1
WatermarkLabel.Text = "LoScriptMM2 by Lolgame52"
WatermarkLabel.TextColor3 = TEXT_COLOR
WatermarkLabel.Font = Enum.Font.GothamBold
WatermarkLabel.TextSize = 12
WatermarkLabel.TextXAlignment = Enum.TextXAlignment.Left
WatermarkLabel.Parent = WatermarkFrame

-- NOTIFICATION
local NotifContainer = Instance.new("Frame")
NotifContainer.Size = UDim2.new(0, 300, 0, 400)
NotifContainer.Position = UDim2.new(0.5, -150, 0, 50)
NotifContainer.BackgroundTransparency = 1
NotifContainer.Parent = ScreenGui

local NotifLayout = Instance.new("UIListLayout")
NotifLayout.Padding = UDim.new(0, 6)
NotifLayout.VerticalAlignment = Enum.VerticalAlignment.Top
NotifLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
NotifLayout.Parent = NotifContainer

local function Notify(text, color)
    color = color or ACCENT
    local n = Instance.new("Frame")
    n.Size = UDim2.new(1, 0, 0, 36)
    n.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    n.BorderSizePixel = 0
    n.Parent = NotifContainer
    Instance.new("UICorner", n).CornerRadius = UDim.new(0, 8)

    local stroke = Instance.new("UIStroke")
    stroke.Color = color
    stroke.Thickness = 1.5
    stroke.Parent = n

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 6, 0, 6)
    dot.Position = UDim2.new(0, 8, 0.5, -3)
    dot.BackgroundColor3 = color
    dot.BorderSizePixel = 0
    dot.Parent = n
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -22, 1, 0)
    lbl.Position = UDim2.new(0, 18, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = TEXT_COLOR
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = n

    task.delay(3, function()
        if n and n.Parent then
            TweenService:Create(n, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            TweenService:Create(lbl, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
            TweenService:Create(dot, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            TweenService:Create(stroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
            task.wait(0.4)
            n:Destroy()
        end
    end)
end

-- INFO HUD
local HUDFrame = Instance.new("Frame")
HUDFrame.Size = UDim2.new(0, 200, 0, 110)
HUDFrame.Position = UDim2.new(1, -210, 0, 10)
HUDFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
HUDFrame.BackgroundTransparency = 0.25
HUDFrame.BorderSizePixel = 0
HUDFrame.Parent = ScreenGui
Instance.new("UICorner", HUDFrame).CornerRadius = UDim.new(0, 8)

local HUDStroke = Instance.new("UIStroke")
HUDStroke.Color = ACCENT
HUDStroke.Thickness = 1
HUDStroke.Transparency = 0.35
HUDStroke.Parent = HUDFrame

local HUDPadding = Instance.new("UIPadding")
HUDPadding.PaddingTop = UDim.new(0, 8)
HUDPadding.PaddingLeft = UDim.new(0, 10)
HUDPadding.PaddingRight = UDim.new(0, 10)
HUDPadding.PaddingBottom = UDim.new(0, 8)
HUDPadding.Parent = HUDFrame

local HUDLabel = Instance.new("TextLabel")
HUDLabel.Size = UDim2.fromScale(1, 1)
HUDLabel.BackgroundTransparency = 1
HUDLabel.TextColor3 = TEXT_COLOR
HUDLabel.Font = Enum.Font.GothamBold
HUDLabel.TextSize = 12
HUDLabel.TextXAlignment = Enum.TextXAlignment.Left
HUDLabel.TextYAlignment = Enum.TextYAlignment.Top
HUDLabel.Text = "LoScriptMM2"
HUDLabel.Parent = HUDFrame

-- PLAYER LIST
local PlayerListFrame = Instance.new("Frame")
PlayerListFrame.Size = UDim2.new(0, 240, 0, 380)
PlayerListFrame.Position = UDim2.new(1, -250, 0, 130)
PlayerListFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
PlayerListFrame.BackgroundTransparency = 0.15
PlayerListFrame.BorderSizePixel = 0
PlayerListFrame.Visible = false
PlayerListFrame.Parent = ScreenGui
Instance.new("UICorner", PlayerListFrame).CornerRadius = UDim.new(0, 10)

local PLStroke = Instance.new("UIStroke")
PLStroke.Color = ACCENT
PLStroke.Thickness = 1.5
PLStroke.Transparency = 0.3
PLStroke.Parent = PlayerListFrame

local PLTitle = Instance.new("TextLabel")
PLTitle.Size = UDim2.new(1, 0, 0, 32)
PLTitle.BackgroundTransparency = 1
PLTitle.Text = "📋 Игроки"
PLTitle.TextColor3 = TEXT_COLOR
PLTitle.Font = Enum.Font.GothamBold
PLTitle.TextSize = 14
PLTitle.Parent = PlayerListFrame

local PLContainer = Instance.new("ScrollingFrame")
PLContainer.Size = UDim2.new(1, -10, 1, -40)
PLContainer.Position = UDim2.new(0, 5, 0, 35)
PLContainer.BackgroundTransparency = 1
PLContainer.BorderSizePixel = 0
PLContainer.ScrollBarThickness = 2
PLContainer.ScrollBarImageColor3 = ACCENT
PLContainer.CanvasSize = UDim2.new()
PLContainer.Parent = PlayerListFrame

local PLLayout = Instance.new("UIListLayout")
PLLayout.Padding = UDim.new(0, 4)
PLLayout.SortOrder = Enum.SortOrder.LayoutOrder
PLLayout.Parent = PLContainer

-- ВКЛАДКИ
local tabButtons = {}
local tabPages = {}

local function NewSideTab(text)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 30)
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = Color3.fromRGB(190, 190, 200)
    b.TextSize = 12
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
    layout.Padding = UDim.new(0, 5)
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
AddTab("Combat")
AddTab("Misc")
AddTab("Info")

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

-- SETTINGS
local Settings = {
    ESP = false, Box = false, Name = false, Distance = false, Health = false,
    Chams = false,
    ChamsMurdererColor = Color3.fromRGB(255, 60, 60),
    ChamsInnocentColor = Color3.fromRGB(80, 255, 120),
    ChamsSheriffColor  = Color3.fromRGB(60, 120, 255),
    BoxColor = Color3.fromRGB(255, 255, 255),
    GunESP = false, GunESPColor = Color3.fromRGB(255, 200, 50),
    AutoPickup = false, AutoPickupAll = false,

    Aimbot = false, AimbotShowFOV = true, AimbotFOV = 120, AimbotSmooth = 70,
    AimbotPart = "Head", AimbotTargetMode = "Nearest",
    AimbotWallCheck = true, AimbotIgnoreInnocent = false, AimbotKeyName = "RMB",
    AimbotPrediction = false, AimbotPredictionFactor = 0.12,
    AimbotAutoShoot = false, AimbotTargetLine = true,
    AimbotFOVColor = Color3.fromRGB(138, 43, 226),

    SilentAim = false,
    SilentAimKeyName = "Always",
    SilentAimFOV = 120,
    SilentAimPart = "Head",
    SilentAimTargetMode = "Nearest",
    SilentAimWallCheck = true,
    SilentAimIgnoreInnocent = false,
    SilentAimPrediction = false,
    SilentAimPredictionFactor = 0.12,
    SilentAimShowFOV = false,
    SilentAimFOVColor = Color3.fromRGB(255, 80, 255),

    Noclip = false,
    SelectedPlayer = "",
    TeleportSpawnIndex = 1,

    SpeedBoost = false, SpeedValue = 50,
    JumpBoost = false, JumpValue = 100,
    InfiniteJump = false,
    Fly = false, FlySpeed = 50,
    AntiRagdoll = false,

    AntiFling = false,
    Godmode = false,
    AntiKill = false,
    AntiKillRespawn = false,
    TriggerBot = false, TriggerBotFOV = 10,

    Fling = false, FlingType = "Spin", FlingTargetMode = "Selected",
    FlingSelectedPlayer = "",
    FlingRange = 20, FlingForce = 50000,

    Fullbright = false,
    NoFog = false,
    AntiAFK = false,
    AntiKick = false,
    Watermark = true,
    HUD = true,
    ShowPlayerList = false,
}

-- ═══════════════ РАННИЕ ДЕКЛАРАЦИИ (для ленивых хуков) ═══════════════
local silentTarget = nil
local silentAimHookOK = false
local antiKillHookInstalled = false
local silentAimHookInstalled = false

-- Общие RaycastParams (создаётся 1 раз, используется везде)
local sharedRaycastParams = RaycastParams.new()
sharedRaycastParams.FilterType = Enum.RaycastFilterType.Exclude

-- Таблица отслеживания цветов (создаётся 1 раз, не в цикле)
local colorWatchList = {
    "ChamsMurdererColor",
    "ChamsInnocentColor",
    "ChamsSheriffColor",
    "BoxColor",
}
local lastColorState = {}

-- Кэш спавнов
local cachedSpawns = nil
local lastSpawnScan = 0

local function getMapSpawns()
    local now = os.clock()
    if cachedSpawns and (now - lastSpawnScan) < 10 then return cachedSpawns end
    lastSpawnScan = now
    local spawns = {}
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("SpawnLocation") then table.insert(spawns, obj) end
    end
    cachedSpawns = spawns
    return spawns
end

-- ═══════════════ ЛЕНИВАЯ УСТАНОВКА ХУКОВ ═══════════════
local function installAntiKillHook()
    if antiKillHookInstalled then return end
    if not hookmetamethod or not getnamecallmethod then
        Notify("Anti-Kill: hook недоступен", RED_ERR)
        return
    end
    antiKillHookInstalled = true

    pcall(function()
        local oldNewIndex
        oldNewIndex = hookmetamethod(game, "__newindex", function(self, key, value)
            if Settings.AntiKill and not checkcaller() then
                if key == "Health" and typeof(self) == "Instance" and self:IsA("Humanoid") then
                    if type(value) == "number" and value < self.Health then
                        return
                    end
                end
            end
            return oldNewIndex(self, key, value)
        end)
    end)

    pcall(function()
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
            if Settings.AntiKill and not checkcaller() then
                if getnamecallmethod() == "TakeDamage" and typeof(self) == "Instance" and self:IsA("Humanoid") then
                    return
                end
            end
            return oldNamecall(self, ...)
        end)
    end)

    print("[LoScriptMM2] Anti-Kill hooks installed")
end

local function installSilentAimHook()
    if silentAimHookInstalled then return end
    if not hookmetamethod then
        Notify("Silent Aim: hook недоступен", RED_ERR)
        return
    end
    silentAimHookInstalled = true

    local ok, err = pcall(function()
        local oldIndex
        oldIndex = hookmetamethod(game, "__index", function(self, key)
            if Settings.SilentAim and not checkcaller() then
                if silentTarget and self == Mouse then
                    if key == "Hit" then return CFrame.new(silentTarget.pos)
                    elseif key == "Target" then return silentTarget.part end
                end
            end
            return oldIndex(self, key)
        end)
    end)

    if ok then
        silentAimHookOK = true
        print("[LoScriptMM2] Silent Aim hook installed")
    else
        Notify("Silent Aim: hook failed", RED_ERR)
        warn("[LoScriptMM2] Silent Aim hook error:", err)
    end
end

-- ═══════════════ AIM/SILENT KEYS ═══════════════
local AIM_KEYS = {
    {name = "RMB",   isMouse = true,  value = Enum.UserInputType.MouseButton2},
    {name = "LMB",   isMouse = true,  value = Enum.UserInputType.MouseButton1},
    {name = "Shift", isMouse = false, value = Enum.KeyCode.LeftShift},
    {name = "Ctrl",  isMouse = false, value = Enum.KeyCode.LeftControl},
    {name = "Alt",   isMouse = false, value = Enum.KeyCode.LeftAlt},
    {name = "E",     isMouse = false, value = Enum.KeyCode.E},
    {name = "Q",     isMouse = false, value = Enum.KeyCode.Q},
}

local SILENT_KEYS = {
    {name = "Always", isAlways = true},
    {name = "RMB",    isMouse = true,  value = Enum.UserInputType.MouseButton2},
    {name = "LMB",    isMouse = true,  value = Enum.UserInputType.MouseButton1},
    {name = "Shift",  isMouse = false, value = Enum.KeyCode.LeftShift},
    {name = "Ctrl",   isMouse = false, value = Enum.KeyCode.LeftControl},
    {name = "E",      isMouse = false, value = Enum.KeyCode.E},
    {name = "Q",      isMouse = false, value = Enum.KeyCode.Q},
}

-- UI ХЕЛПЕРЫ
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
            button.TextColor3 = GREEN_OK
            indicator.BackgroundColor3 = GREEN_OK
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

local function AddButton(parent, text, callback, color)
    color = color or ACCENT
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 34)
    button.BackgroundColor3 = color
    button.BorderSizePixel = 0
    button.Text = text
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.Parent = parent
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)

    button.MouseButton1Click:Connect(callback)
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.1),
            { BackgroundColor3 = color:Lerp(Color3.new(1, 1, 1), 0.15) }):Play()
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.1),
            { BackgroundColor3 = color }):Play()
    end)
    return button
end

local function AddSlider(parent, text, setting, min, max, callback, isFloat)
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
    valLbl.Text = isFloat and string.format("%.2f", Settings[setting]) or tostring(Settings[setting])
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
        local value = min + (max - min) * pct
        if not isFloat then value = math.floor(value + 0.5) end
        Settings[setting] = value
        fill.Size = UDim2.new(pct, 0, 1, 0)
        valLbl.Text = isFloat and string.format("%.2f", value) or tostring(value)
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

local gunDrawings = {
    Box = Drawing.new("Square"), Label = Drawing.new("Text"),
    Distance = Drawing.new("Text"), Line = Drawing.new("Line"),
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
fovCircle.Color = Settings.AimbotFOVColor
fovCircle.Visible = false

local silentFovCircle = Drawing.new("Circle")
silentFovCircle.Thickness = 2
silentFovCircle.NumSides = 60
silentFovCircle.Filled = false
silentFovCircle.Color = Settings.SilentAimFOVColor
silentFovCircle.Visible = false

local aimTargetLine = Drawing.new("Line")
aimTargetLine.Thickness = 1.5
aimTargetLine.Color = Color3.fromRGB(255, 80, 80)
aimTargetLine.Visible = false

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

local roleCacheTime = {}
local function getRoleCached(player)
    if not player or player == LocalPlayer then return nil end
    local now = os.clock()
    if roleCacheTime[player] and (now - roleCacheTime[player]) < 0.3 then
        return playerRoles[player]
    end
    roleCacheTime[player] = now
    local role = getRole(player)
    playerRoles[player] = role
    return role
end

local function getChamsColorForRole(role)
    if role == "Murderer" then return Settings.ChamsMurdererColor
    elseif role == "Sheriff" then return Settings.ChamsSheriffColor
    else return Settings.ChamsInnocentColor end
end

local function updateChams(player)
    if player == LocalPlayer then return end
    local char = player.Character
    if not char then return end
    if not Settings.Chams then
        local old = char:FindFirstChild("LoScriptHighlight")
        if old then old:Destroy() end
        return
    end
    local role = getRoleCached(player)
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

local function refreshAllChams()
    if not Settings.Chams then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then updateChams(player) end
    end
end

local function getSelectedPlayer()
    if Settings.SelectedPlayer == "" then return nil end
    local p = Players:FindFirstChild(Settings.SelectedPlayer)
    if p and p ~= LocalPlayer then return p end
    return nil
end

local function getFlingSelectedPlayer()
    if Settings.FlingSelectedPlayer == "" then return nil end
    local p = Players:FindFirstChild(Settings.FlingSelectedPlayer)
    if p and p ~= LocalPlayer then return p end
    return nil
end

local function refreshPlayerList()
    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(names, p.Name) end
    end

    local function validate(selectedName)
        if #names == 0 then return "" end
        for _, n in ipairs(names) do
            if n == selectedName then return selectedName end
        end
        return names[1]
    end

    Settings.SelectedPlayer = validate(Settings.SelectedPlayer)
    Settings.FlingSelectedPlayer = validate(Settings.FlingSelectedPlayer)
end

-- ESP TAB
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
AddToggle(ESPPage, "⚡ Автоподбор ВСЕХ предметов", "AutoPickupAll")
AddColorRow(ESPPage, "Цвет маркера:", "GunESPColor")

AddSection(ESPPage, "Цвет рамки игрока")
AddColorRow(ESPPage, "Цвет бокса:", "BoxColor")

-- AIM TAB
local AimPage = tabPages["Aim"]
AddSection(AimPage, "Aimbot (обычный)")
AddToggle(AimPage, "Aimbot ВКЛ", "Aimbot")
AddToggle(AimPage, "Показать FOV", "AimbotShowFOV")
AddSlider(AimPage, "FOV радиус (px)", "AimbotFOV", 20, 500)
AddSlider(AimPage, "Плавность (1=резко)", "AimbotSmooth", 1, 100)
AddCycle(AimPage, "Часть тела", "AimbotPart", {"Head", "Torso", "Root"})
AddCycle(AimPage, "Клавиша активации", "AimbotKeyName",
    {"RMB", "LMB", "Shift", "Ctrl", "Alt", "E", "Q"})
AddCycle(AimPage, "Режим цели", "AimbotTargetMode",
    {"Nearest", "Lowest HP", "Murderer", "Selected"})
AddToggle(AimPage, "Проверка стен", "AimbotWallCheck")
AddToggle(AimPage, "Игнорировать мирных", "AimbotIgnoreInnocent")
AddToggle(AimPage, "Предсказание позиции", "AimbotPrediction")
AddSlider(AimPage, "Фактор предсказания", "AimbotPredictionFactor", 0.0, 0.5, nil, true)
AddToggle(AimPage, "Авто-выстрел при захвате", "AimbotAutoShoot")
AddToggle(AimPage, "Линия к цели", "AimbotTargetLine")
AddColorRow(AimPage, "Цвет FOV круга:", "AimbotFOVColor")

AddSection(AimPage, "Silent Aim (невидимое наведение)")
AddToggle(AimPage, "Silent Aim ВКЛ", "SilentAim", function()
    if Settings.SilentAim then installSilentAimHook() end
end)
AddToggle(AimPage, "Показать FOV", "SilentAimShowFOV")
AddSlider(AimPage, "Silent FOV радиус (px)", "SilentAimFOV", 20, 500)
AddCycle(AimPage, "Клавиша активации", "SilentAimKeyName",
    {"Always", "RMB", "LMB", "Shift", "Ctrl", "E", "Q"})
AddCycle(AimPage, "Часть тела", "SilentAimPart", {"Head", "Torso", "Root"})
AddCycle(AimPage, "Режим цели", "SilentAimTargetMode",
    {"Nearest", "Lowest HP", "Murderer", "Selected"})
AddToggle(AimPage, "Проверка стен", "SilentAimWallCheck")
AddToggle(AimPage, "Игнорировать мирных", "SilentAimIgnoreInnocent")
AddToggle(AimPage, "Предсказание позиции", "SilentAimPrediction")
AddSlider(AimPage, "Фактор предсказания", "SilentAimPredictionFactor", 0.0, 0.5, nil, true)
AddColorRow(AimPage, "Цвет Silent FOV:", "SilentAimFOVColor")

AddSection(AimPage, "Trigger Bot")
AddToggle(AimPage, "Trigger Bot ВКЛ", "TriggerBot")
AddSlider(AimPage, "FOV для триггера (px)", "TriggerBotFOV", 2, 50)

-- MOVE TAB
local MovePage = tabPages["Move"]
AddSection(MovePage, "Noclip")
AddToggle(MovePage, "Noclip ВКЛ", "Noclip", function()
    if LocalPlayer.Character then
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = not Settings.Noclip
            end
        end
    end
end)

AddSection(MovePage, "Скорость и прыжок")
AddToggle(MovePage, "Speed Boost ВКЛ", "SpeedBoost")
AddSlider(MovePage, "Скорость", "SpeedValue", 16, 300)
AddToggle(MovePage, "Jump Boost ВКЛ", "JumpBoost")
AddSlider(MovePage, "Прыжок", "JumpValue", 50, 500)
AddToggle(MovePage, "Бесконечный прыжок", "InfiniteJump")

AddSection(MovePage, "Полёт")
AddToggle(MovePage, "Fly ВКЛ (WASD + Space/Shift)", "Fly", function()
    if Settings.Fly then
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp and not hrp:FindFirstChild("LoScriptFly") then
            local bv = Instance.new("BodyVelocity")
            bv.Name = "LoScriptFly"
            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bv.Velocity = Vector3.zero
            bv.Parent = hrp
        end
    else
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local bv = hrp:FindFirstChild("LoScriptFly")
            if bv then bv:Destroy() end
        end
    end
end)
AddSlider(MovePage, "Скорость полёта", "FlySpeed", 10, 200)

AddSection(MovePage, "Anti-Ragdoll")
AddToggle(MovePage, "Anti-Ragdoll ВКЛ", "AntiRagdoll")

AddSection(MovePage, "Телепорт к игроку")
local selectedPlayerLabel = Instance.new("TextLabel")
selectedPlayerLabel.Size = UDim2.new(1, 0, 0, 28)
selectedPlayerLabel.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
selectedPlayerLabel.BorderSizePixel = 0
selectedPlayerLabel.Text = "Цель: —"
selectedPlayerLabel.TextColor3 = Color3.fromRGB(190, 190, 220)
selectedPlayerLabel.Font = Enum.Font.GothamBold
selectedPlayerLabel.TextSize = 12
selectedPlayerLabel.Parent = MovePage
Instance.new("UICorner", selectedPlayerLabel).CornerRadius = UDim.new(0, 6)

local function updateSelectedPlayerLabel()
    local p = getSelectedPlayer()
    if not p then
        selectedPlayerLabel.Text = "Цель: — (нет игроков)"
    else
        local role = getRoleCached(p)
        local tag = "?"
        if role == "Murderer" then tag = "🔪 M"
        elseif role == "Innocent" then tag = "😇 I"
        elseif role == "Sheriff" then tag = "👮 S" end
        selectedPlayerLabel.Text = "Цель: " .. p.Name .. " [" .. tag .. "]"
    end
end

local cyclePlayerBtn = Instance.new("TextButton")
cyclePlayerBtn.Size = UDim2.new(1, 0, 0, 32)
cyclePlayerBtn.BackgroundColor3 = Color3.fromRGB(27, 27, 36)
cyclePlayerBtn.BorderSizePixel = 0
cyclePlayerBtn.Text = "🔄 Выбрать игрока"
cyclePlayerBtn.TextColor3 = Color3.fromRGB(190, 190, 220)
cyclePlayerBtn.Font = Enum.Font.GothamBold
cyclePlayerBtn.TextSize = 12
cyclePlayerBtn.AutoButtonColor = false
cyclePlayerBtn.Parent = MovePage
Instance.new("UICorner", cyclePlayerBtn).CornerRadius = UDim.new(0, 6)

cyclePlayerBtn.MouseButton1Click:Connect(function()
    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(names, p.Name) end
    end
    if #names == 0 then return end
    local idx = 1
    for i, n in ipairs(names) do
        if n == Settings.SelectedPlayer then idx = i break end
    end
    idx = idx % #names + 1
    Settings.SelectedPlayer = names[idx]
    updateSelectedPlayerLabel()
end)

AddButton(MovePage, "🚀 Телепорт к игроку", function()
    local target = getSelectedPlayer()
    if not target then return end
    local tchar = target.Character
    if not tchar then return end
    local thrp = tchar:FindFirstChild("HumanoidRootPart")
    if not thrp then return end
    local myChar = LocalPlayer.Character
    if not myChar then return end
    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return end
    myHRP.CFrame = thrp.CFrame + Vector3.new(0, 3, 0)
end)

AddSection(MovePage, "Телепорт по карте")
local spawnLabel = Instance.new("TextLabel")
spawnLabel.Size = UDim2.new(1, 0, 0, 28)
spawnLabel.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
spawnLabel.BorderSizePixel = 0
spawnLabel.Text = "Спавн: —"
spawnLabel.TextColor3 = Color3.fromRGB(190, 190, 220)
spawnLabel.Font = Enum.Font.GothamBold
spawnLabel.TextSize = 12
spawnLabel.Parent = MovePage
Instance.new("UICorner", spawnLabel).CornerRadius = UDim.new(0, 6)

local function updateSpawnLabel()
    local spawns = getMapSpawns()
    if #spawns == 0 then
        spawnLabel.Text = "Спавн: — (не найдено)"
    else
        if Settings.TeleportSpawnIndex > #spawns then Settings.TeleportSpawnIndex = 1 end
        spawnLabel.Text = "Спавн: " .. Settings.TeleportSpawnIndex .. "/" .. #spawns
    end
end

AddButton(MovePage, "📍 Следующий спавн", function()
    local spawns = getMapSpawns()
    if #spawns == 0 then return end
    Settings.TeleportSpawnIndex = Settings.TeleportSpawnIndex % #spawns + 1
    local sp = spawns[Settings.TeleportSpawnIndex]
    if sp then
        local myChar = LocalPlayer.Character
        if not myChar then return end
        local myHRP = myChar:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end
        myHRP.CFrame = CFrame.new(sp.Position + Vector3.new(0, 5, 0))
        updateSpawnLabel()
    end
end)

AddButton(MovePage, "🎲 Случайный спавн", function()
    local spawns = getMapSpawns()
    if #spawns == 0 then return end
    local idx = math.random(1, #spawns)
    Settings.TeleportSpawnIndex = idx
    local sp = spawns[idx]
    if sp then
        local myChar = LocalPlayer.Character
        if not myChar then return end
        local myHRP = myChar:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end
        myHRP.CFrame = CFrame.new(sp.Position + Vector3.new(0, 5, 0))
        updateSpawnLabel()
    end
end)

-- COMBAT TAB
local CombatPage = tabPages["Combat"]
AddSection(CombatPage, "Anti-Fling")
AddToggle(CombatPage, "Anti-Fling ВКЛ", "AntiFling")

AddSection(CombatPage, "Anti-Kill (блокировка урона)")
AddToggle(CombatPage, "Anti-Kill ВКЛ", "AntiKill", function()
    if Settings.AntiKill then installAntiKillHook() end
end)
AddToggle(CombatPage, "Восстановление после смерти", "AntiKillRespawn")

AddSection(CombatPage, "Godmode (пассивный)")
AddToggle(CombatPage, "Godmode ВКЛ (локально)", "Godmode")

-- MISC TAB
local MiscPage = tabPages["Misc"]
AddSection(MiscPage, "Fling (выброс игроков)")
AddToggle(MiscPage, "Fling ВКЛ", "Fling")
AddCycle(MiscPage, "Цель", "FlingTargetMode",
    {"Selected", "Nearest", "All", "Murderer", "Sheriff"})
AddCycle(MiscPage, "Тип флинга", "FlingType",
    {"Spin", "CFrame", "Velocity", "Rapid"})
AddSlider(MiscPage, "Радиус (studs)", "FlingRange", 5, 100)
AddSlider(MiscPage, "Сила", "FlingForce", 10000, 200000)

local flingSelectedLabel = Instance.new("TextLabel")
flingSelectedLabel.Size = UDim2.new(1, 0, 0, 28)
flingSelectedLabel.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
flingSelectedLabel.BorderSizePixel = 0
flingSelectedLabel.Text = "Fling цель: —"
flingSelectedLabel.TextColor3 = Color3.fromRGB(190, 190, 220)
flingSelectedLabel.Font = Enum.Font.GothamBold
flingSelectedLabel.TextSize = 12
flingSelectedLabel.Parent = MiscPage
Instance.new("UICorner", flingSelectedLabel).CornerRadius = UDim.new(0, 6)

function updateFlingSelectedLabel()
    if Settings.FlingSelectedPlayer == "" then
        flingSelectedLabel.Text = "Fling цель: — (нет игроков)"
        return
    end
    local p = Players:FindFirstChild(Settings.FlingSelectedPlayer)
    if not p then
        flingSelectedLabel.Text = "Fling цель: —"
        return
    end
    local role = getRoleCached(p)
    local tag = "?"
    if role == "Murderer" then tag = "🔪 M"
    elseif role == "Innocent" then tag = "😇 I"
    elseif role == "Sheriff" then tag = "👮 S" end
    flingSelectedLabel.Text = "Fling цель: " .. p.Name .. " [" .. tag .. "]"
end

local cycleFlingTargetBtn = Instance.new("TextButton")
cycleFlingTargetBtn.Size = UDim2.new(1, 0, 0, 32)
cycleFlingTargetBtn.BackgroundColor3 = Color3.fromRGB(27, 27, 36)
cycleFlingTargetBtn.BorderSizePixel = 0
cycleFlingTargetBtn.Text = "🔄 Выбрать игрока для флинга"
cycleFlingTargetBtn.TextColor3 = Color3.fromRGB(190, 190, 220)
cycleFlingTargetBtn.Font = Enum.Font.GothamBold
cycleFlingTargetBtn.TextSize = 12
cycleFlingTargetBtn.AutoButtonColor = false
cycleFlingTargetBtn.Parent = MiscPage
Instance.new("UICorner", cycleFlingTargetBtn).CornerRadius = UDim.new(0, 6)

cycleFlingTargetBtn.MouseButton1Click:Connect(function()
    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(names, p.Name) end
    end
    if #names == 0 then return end
    local idx = 1
    for i, n in ipairs(names) do
        if n == Settings.FlingSelectedPlayer then idx = i break end
    end
    idx = idx % #names + 1
    Settings.FlingSelectedPlayer = names[idx]
    updateFlingSelectedLabel()
end)

AddSection(MiscPage, "Освещение")
AddToggle(MiscPage, "Fullbright", "Fullbright")
AddToggle(MiscPage, "No Fog", "NoFog")

AddSection(MiscPage, "Защита")
AddToggle(MiscPage, "Anti-AFK", "AntiAFK")
AddToggle(MiscPage, "Anti-Kick", "AntiKick")

AddSection(MiscPage, "Конфиг")
AddButton(MiscPage, "💾 Сохранить конфиг", function()
    if not writefile then
        Notify("writefile недоступен", RED_ERR)
        return
    end
    local function serialize(v)
        if typeof(v) == "Color3" then
            return {__type = "Color3", R = v.R, G = v.G, B = v.B}
        elseif type(v) == "boolean" or type(v) == "number" or type(v) == "string" then
            return v
        end
        return nil
    end
    local data = {}
    for k, v in pairs(Settings) do
        local sv = serialize(v)
        if sv ~= nil then data[k] = sv end
    end
    local ok, encoded = pcall(function() return HttpService:JSONEncode(data) end)
    if ok then
        pcall(function() writefile("LoScriptMM2_config.json", encoded) end)
        Notify("Конфиг сохранён ✓", GREEN_OK)
    else
        Notify("Ошибка сохранения", RED_ERR)
    end
end, GREEN_OK)

AddButton(MiscPage, "📂 Загрузить конфиг", function()
    if not readfile then
        Notify("readfile недоступен", RED_ERR)
        return
    end
    local ok, content = pcall(function() return readfile("LoScriptMM2_config.json") end)
    if not ok or not content or content == "" then
        Notify("Конфиг не найден", RED_ERR)
        return
    end
    local ok2, data = pcall(function() return HttpService:JSONDecode(content) end)
    if ok2 and type(data) == "table" then
        for k, v in pairs(data) do
            if Settings[k] ~= nil then
                if type(v) == "table" and v.__type == "Color3" then
                    Settings[k] = Color3.new(v.R, v.G, v.B)
                else
                    Settings[k] = v
                end
            end
        end
        Notify("Конфиг загружен ✓", GREEN_OK)
    else
        Notify("Ошибка загрузки", RED_ERR)
    end
end, Color3.fromRGB(60, 120, 255))

-- INFO TAB
local InfoPage = tabPages["Info"]
AddSection(InfoPage, "Оверлеи")
AddToggle(InfoPage, "Watermark", "Watermark", function()
    WatermarkFrame.Visible = Settings.Watermark
end)
AddToggle(InfoPage, "Info HUD", "HUD", function()
    HUDFrame.Visible = Settings.HUD
end)
AddToggle(InfoPage, "Player List", "ShowPlayerList", function()
    PlayerListFrame.Visible = Settings.ShowPlayerList
end)

AddSection(InfoPage, "О скрипте")
local aboutLabel = Instance.new("TextLabel")
aboutLabel.Size = UDim2.new(1, 0, 0, 80)
aboutLabel.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
aboutLabel.BorderSizePixel = 0
aboutLabel.Text = "LoScriptMM2\nby Lolgame52\n\nXeno v1.4.0+"
aboutLabel.TextColor3 = Color3.fromRGB(190, 190, 220)
aboutLabel.Font = Enum.Font.GothamBold
aboutLabel.TextSize = 12
aboutLabel.TextWrapped = true
aboutLabel.Parent = InfoPage
Instance.new("UICorner", aboutLabel).CornerRadius = UDim.new(0, 6)

-- ESP ФУНКЦИИ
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

-- ═══════════════ АВТОПОДБОР (GunDrop + firetouchinterest + Backpack) ═══════════════
local function isGunTool(obj)
    if not obj:IsA("Tool") then return false end
    local n = obj.Name:lower()
    if n:find("fake") then return false end
    return n:find("gun") or n:find("revolver") or n:find("pistol") or n:find("weapon") or n:find("shoot")
end

local function findDroppedGun()
    -- 1. Классический MM2: ищем GunDrop в workspace (BasePart или Model)
    for _, obj in ipairs(workspace:GetChildren()) do
        if obj.Name == "GunDrop" then
            if obj:IsA("BasePart") then return obj end
            if obj:IsA("Model") then
                local p = obj:FindFirstChildWhichIsA("BasePart")
                if p then return p end
            end
        end
    end
    -- 2. Ищем GunDrop на 1 уровень глубже (в папках/моделях карты)
    for _, child in ipairs(workspace:GetChildren()) do
        if child:IsA("Folder") or child:IsA("Model") then
            local hum = child:FindFirstChildOfClass("Humanoid")
            if not hum or hum.Health <= 0 then
                for _, obj in ipairs(child:GetChildren()) do
                    if obj.Name == "GunDrop" then
                        if obj:IsA("BasePart") then return obj end
                        if obj:IsA("Model") then
                            local p = obj:FindFirstChildWhichIsA("BasePart")
                            if p then return p end
                        end
                    end
                end
            end
        end
    end
    -- 3. Фолбэк: обычный Tool (копии MM2)
    for _, obj in ipairs(workspace:GetChildren()) do
        if isGunTool(obj) then return obj end
    end
    for _, child in ipairs(workspace:GetChildren()) do
        if child:IsA("Folder") or child:IsA("Model") then
            local hum = child:FindFirstChildOfClass("Humanoid")
            if not hum or hum.Health <= 0 then
                for _, obj in ipairs(child:GetChildren()) do
                    if isGunTool(obj) then return obj end
                end
            end
        end
    end
    return nil
end

local lastGunScan = 0
local cachedGun = nil
local function findDroppedGunCached()
    local now = os.clock()
    if now - lastGunScan < 0.3 then return cachedGun end
    lastGunScan = now
    cachedGun = findDroppedGun()
    return cachedGun
end

local function findAnyDroppedTool()
    for _, obj in ipairs(workspace:GetChildren()) do
        if obj:IsA("Tool") then
            local n = obj.Name:lower()
            if not n:find("fake") then return obj end
        end
    end
    return nil
end

local autoPickupBusy = false
local lastPickupAttempt = 0

local function hasWeapon()
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if char then
        for _, item in ipairs(char:GetChildren()) do
            if isGunTool(item) then return true end
        end
    end
    if backpack then
        for _, item in ipairs(backpack:GetChildren()) do
            if isGunTool(item) then return true end
        end
    end
    return false
end

local function tryAutoPickup()
    if autoPickupBusy then return end
    if not Settings.AutoPickup and not Settings.AutoPickupAll then return end
    if os.clock() - lastPickupAttempt < 0.5 then return end

    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local hum = char:FindFirstChild("Humanoid")
    if not hum or hum.Health <= 0 then return end

    local target
    if Settings.AutoPickup and not hasWeapon() then
        target = findDroppedGunCached()
    end
    if not target and Settings.AutoPickupAll then
        target = findAnyDroppedTool()
    end
    if not target then return end

    local touchPart
    if target:IsA("BasePart") then
        touchPart = target
    else
        touchPart = target:FindFirstChild("Handle") or target:FindFirstChildWhichIsA("BasePart")
    end
    if not touchPart then return end

    autoPickupBusy = true
    lastPickupAttempt = os.clock()

    local savedCF = hrp.CFrame
    local savedVel = hrp.AssemblyLinearVelocity

    -- Способ 1: firetouchinterest (мгновенный подбор)
    if firetouchinterest then
        pcall(function()
            firetouchinterest(hrp, touchPart, 0)
            task.wait(0.05)
            firetouchinterest(hrp, touchPart, 1)
        end)
        task.wait(0.1)
    end

    -- Способ 2: телепорт-фолбэк
    if target.Parent and not hasWeapon() then
        hrp.CFrame = touchPart.CFrame
        hrp.AssemblyLinearVelocity = Vector3.zero
        task.wait(0.25)
    end

    if hrp and hrp.Parent then
        hrp.CFrame = savedCF
        pcall(function() hrp.AssemblyLinearVelocity = savedVel end)
    end

    autoPickupBusy = false
end

-- ОСНОВНОЙ ЦИКЛ ESP
RunService.RenderStepped:Connect(function()
    -- Проверка смены цветов (без создания таблицы каждый кадр)
    for _, key in ipairs(colorWatchList) do
        local v = Settings[key]
        if lastColorState[key] ~= v then
            lastColorState[key] = v
            if key == "BoxColor" then refreshBoxColor()
            else refreshAllChams() end
        end
    end

    if fovCircle.Color ~= Settings.AimbotFOVColor then fovCircle.Color = Settings.AimbotFOVColor end
    if silentFovCircle.Color ~= Settings.SilentAimFOVColor then silentFovCircle.Color = Settings.SilentAimFOVColor end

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
                            local role = getRoleCached(player)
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
        local gun = findDroppedGunCached()
        if gun then
            local pos
            if gun:IsA("BasePart") then
                pos = gun.Position
            else
                local handle = gun:FindFirstChild("Handle")
                if handle then pos = handle.Position
                else
                    local ok, pivot = pcall(function() return gun:GetPivot().Position end)
                    if ok then pos = pivot end
                end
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

task.spawn(function()
    while true do task.wait(0.15) tryAutoPickup() end
end)

task.spawn(function()
    while true do
        task.wait(1)
        refreshPlayerList()
        updateSelectedPlayerLabel()
        updateSpawnLabel()
        if updateFlingSelectedLabel then updateFlingSelectedLabel() end
    end
end)

RunService.Stepped:Connect(function()
    if not LocalPlayer.Character then return end
    if Settings.Noclip then
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChild("Humanoid")
            if hum then
                if Settings.SpeedBoost then hum.WalkSpeed = Settings.SpeedValue end
                if Settings.JumpBoost then
                    hum.UseJumpPower = true
                    hum.JumpPower = Settings.JumpValue
                end
                if Settings.AntiRagdoll then
                    hum.PlatformStand = false
                    pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if not Settings.Fly then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local bv = hrp:FindFirstChild("LoScriptFly")
    if not bv then return end
    local cam = workspace.CurrentCamera
    local dir = Vector3.zero
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end
    bv.Velocity = dir * Settings.FlySpeed
end)

UserInputService.JumpRequest:Connect(function()
    if not Settings.InfiniteJump then return end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

task.spawn(function()
    while true do
        task.wait(0.3)
        if Settings.AntiFling then
            local char = LocalPlayer.Character
            if char then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    if hrp.AssemblyLinearVelocity.Magnitude > 300 then
                        hrp.AssemblyLinearVelocity = Vector3.zero
                    end
                    if hrp.AssemblyAngularVelocity.Magnitude > 30 then
                        hrp.AssemblyAngularVelocity = Vector3.zero
                    end
                end
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(1)
        if Settings.Godmode then
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChild("Humanoid")
                if hum then
                    hum.MaxHealth = 1000000
                    hum.Health = 1000000
                end
            end
        end
    end
end)

-- Anti-Kill: восстановление после смерти
task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.AntiKill or Settings.AntiKillRespawn then
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then
                    if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then
                        pcall(function()
                            hum.Health = hum.MaxHealth
                            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                        end)
                    end
                end
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.Fullbright then
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.GlobalShadows = false
            Lighting.EnvironmentDiffuseScale = 1
            Lighting.EnvironmentSpecularScale = 1
            Lighting.Ambient = Color3.fromRGB(255, 255, 255)
            Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.NoFog then
            Lighting.FogEnd = 100000
            Lighting.FogStart = 100000
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(15)
        if Settings.AntiAFK then
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton1(Vector2.new(0, 0))
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(1)
        if Settings.AntiKick then
            pcall(function() LocalPlayer.Kick = function() end end)
        end
    end
end)

-- FLING
local flingBusy = false

local function getFlingTargets()
    local targets = {}
    local myChar = LocalPlayer.Character
    if not myChar then return targets end
    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return targets end

    if Settings.FlingTargetMode == "Selected" then
        local p = getFlingSelectedPlayer()
        if p then table.insert(targets, p) end
    elseif Settings.FlingTargetMode == "Nearest" then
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
                        local role = getRoleCached(p)
                        local include = false
                        if Settings.FlingTargetMode == "All" then include = true
                        elseif Settings.FlingTargetMode == "Murderer" and role == "Murderer" then include = true
                        elseif Settings.FlingTargetMode == "Sheriff" and role == "Sheriff" then include = true end
                        if include then table.insert(targets, p) end
                    end
                end
            end
        end
    end
    return targets
end

local function flingSpin(targetPlayer)
    local myChar = LocalPlayer.Character
    if not myChar then return end
    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return end
    local myHum = myChar:FindFirstChild("Humanoid")
    if not myHum then return end
    local targetHRP = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not targetHRP then return end
    local savedCF = myHRP.CFrame
    local savedVel = myHRP.AssemblyLinearVelocity
    local savedPS = myHum.PlatformStand
    myHRP.CFrame = targetHRP.CFrame + Vector3.new(0, 3, 0)
    myHum.PlatformStand = true
    local spin = Instance.new("BodyAngularVelocity")
    spin.AngularVelocity = Vector3.new(0, Settings.FlingForce, 0)
    spin.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    spin.P = 99999
    spin.Parent = myHRP
    task.wait(0.5)
    if spin then spin:Destroy() end
    if myHRP and myHRP.Parent and myHum and myHum.Health > 0 then
        myHRP.AssemblyAngularVelocity = Vector3.zero
        myHRP.CFrame = savedCF
        pcall(function() myHRP.AssemblyLinearVelocity = savedVel end)
    end
    if myHum and myHum.Parent then myHum.PlatformStand = savedPS end
end

local function flingCFrame(targetPlayer)
    local myChar = LocalPlayer.Character
    if not myChar then return end
    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return end
    local targetHRP = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not targetHRP then return end
    local savedCF = myHRP.CFrame
    local savedVel = myHRP.AssemblyLinearVelocity
    for i = 1, 15 do
        if not myHRP or not myHRP.Parent then break end
        if not targetHRP or not targetHRP.Parent then break end
        myHRP.CFrame = targetHRP.CFrame * CFrame.Angles(0, math.rad(i * 45), 0)
        task.wait(0.02)
    end
    if myHRP and myHRP.Parent then
        myHRP.CFrame = savedCF
        pcall(function() myHRP.AssemblyLinearVelocity = savedVel end)
    end
end

local function flingVelocity(targetPlayer)
    local targetHRP = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not targetHRP then return end
    pcall(function() targetHRP:SetNetworkOwner(LocalPlayer) end)
    local dir = (targetHRP.Position - LocalPlayer.Character.HumanoidRootPart.Position)
    if dir.Magnitude < 0.1 then dir = Vector3.new(0, 1, 0) else dir = dir.Unit end
    dir = dir + Vector3.new(0, 1, 0)
    pcall(function() targetHRP.AssemblyLinearVelocity = dir * Settings.FlingForce end)
    task.wait(0.3)
end

local function flingRapid(targetPlayer)
    local myChar = LocalPlayer.Character
    if not myChar then return end
    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return end
    local targetHRP = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not targetHRP then return end
    local savedCF = myHRP.CFrame
    for i = 1, 20 do
        if not myHRP or not myHRP.Parent then break end
        if not targetHRP or not targetHRP.Parent then break end
        myHRP.CFrame = targetHRP.CFrame * CFrame.new(0, 1, 0)
        task.wait(0.01)
    end
    if myHRP and myHRP.Parent then myHRP.CFrame = savedCF end
end

local function flingPlayer(target)
    if flingBusy then return end
    flingBusy = true
    pcall(function()
        if Settings.FlingType == "Spin" then flingSpin(target)
        elseif Settings.FlingType == "CFrame" then flingCFrame(target)
        elseif Settings.FlingType == "Velocity" then flingVelocity(target)
        elseif Settings.FlingType == "Rapid" then flingRapid(target) end
    end)
    flingBusy = false
end

task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.Fling and not flingBusy then
            local targets = getFlingTargets()
            for _, target in ipairs(targets) do
                if not Settings.Fling or flingBusy then break end
                pcall(function() flingPlayer(target) end)
            end
        end
    end
end)

-- ═══════════════ AIMBOT (улучшенный) ═══════════════
local currentAimTarget = nil
local currentAimScore = math.huge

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

local function getPartForSilent(char)
    if Settings.SilentAimPart == "Head" then return char:FindFirstChild("Head")
    elseif Settings.SilentAimPart == "Torso" then
        return char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
    else return char:FindFirstChild("HumanoidRootPart") end
end

local function getEquippedGun()
    local char = LocalPlayer.Character
    if not char then return nil end
    for _, item in ipairs(char:GetChildren()) do
        if isGunTool(item) then return item end
    end
    return nil
end

local lastShotTime = 0
local function tryAutoShoot()
    if os.clock() - lastShotTime < 0.1 then return end
    local gun = getEquippedGun()
    if not gun then return end
    pcall(function() if gun.Activate then gun:Activate() end end)
    lastShotTime = os.clock()
end

local function isValidAimTarget(player)
    if not player or not player.Character then return false end
    local hum = player.Character:FindFirstChild("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local part = getPartForAim(player.Character)
    if not part then return false end
    return true
end

local function getTargetScore(player, hum, role, dist)
    if Settings.AimbotTargetMode == "Nearest" or Settings.AimbotTargetMode == "Selected" then
        return dist
    elseif Settings.AimbotTargetMode == "Lowest HP" then
        return hum.Health * 10
    else
        if role == "Murderer" then return dist
        elseif role == "Sheriff" then return 10000 + dist
        else return 20000 + dist end
    end
end

local function aimbotTick()
    fovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    fovCircle.Radius = Settings.AimbotFOV
    fovCircle.Visible = Settings.Aimbot and Settings.AimbotShowFOV

    if not Settings.Aimbot then
        aimTargetLine.Visible = false
        currentAimTarget = nil
        return
    end
    if not getAimKeyPressed() then
        aimTargetLine.Visible = false
        currentAimTarget = nil
        return
    end

    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local bestTarget, bestPos, bestScreenPos, bestScore = nil, nil, nil, math.huge

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local role = getRoleCached(player)
            local skip = false
            if Settings.AimbotIgnoreInnocent and role == "Innocent" then skip = true end
            if Settings.AimbotTargetMode == "Selected" and player.Name ~= Settings.SelectedPlayer then skip = true end

            if not skip then
                local char = player.Character
                if char then
                    local hum = char:FindFirstChild("Humanoid")
                    local part = getPartForAim(char)
                    if hum and hum.Health > 0 and part then
                        local aimPos = part.Position
                        if Settings.AimbotPrediction then
                            aimPos = aimPos + part.AssemblyLinearVelocity * Settings.AimbotPredictionFactor
                        end
                        local screenPos, onScreen = Camera:WorldToViewportPoint(aimPos)
                        if onScreen and screenPos.Z > 0 then
                            local delta = Vector2.new(screenPos.X - center.X, screenPos.Y - center.Y)
                            local dist = delta.Magnitude
                            if dist <= Settings.AimbotFOV then
                                local visible = true
                                if Settings.AimbotWallCheck then
                                    sharedRaycastParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
                                    local dir = aimPos - Camera.CFrame.Position
                                    local ray = workspace:Raycast(Camera.CFrame.Position, dir, sharedRaycastParams)
                                    if ray and not ray.Instance:IsDescendantOf(char) then visible = false end
                                end
                                if visible then
                                    local score = getTargetScore(player, hum, role, dist)
                                    if score < bestScore then
                                        bestScore = score
                                        bestTarget = player
                                        bestPos = aimPos
                                        bestScreenPos = screenPos
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- Target stickiness (защита от прыжков между целями)
    if currentAimTarget and currentAimTarget ~= bestTarget then
        if isValidAimTarget(currentAimTarget) then
            local char = currentAimTarget.Character
            local hum = char:FindFirstChild("Humanoid")
            local part = getPartForAim(char)
            if hum and part then
                local partPos = part.Position
                if Settings.AimbotPrediction then
                    partPos = partPos + part.AssemblyLinearVelocity * Settings.AimbotPredictionFactor
                end
                local sp, onScreen = Camera:WorldToViewportPoint(partPos)
                if onScreen and sp.Z > 0 then
                    local d = Vector2.new(sp.X - center.X, sp.Y - center.Y).Magnitude
                    if d <= Settings.AimbotFOV then
                        local curScore = getTargetScore(currentAimTarget, hum, getRoleCached(currentAimTarget), d)
                        -- Не переключаемся, если новая цель не на 30% лучше
                        if not bestTarget or bestScore >= curScore * 0.7 then
                            bestTarget = currentAimTarget
                            bestScore = curScore
                            bestPos = partPos
                            bestScreenPos = sp
                        end
                    end
                end
            end
        end
    end

    currentAimTarget = bestTarget
    currentAimScore = bestScore

    if bestTarget and bestPos and bestScreenPos then
        -- Плавность: 1 = резко, 100 = очень медленно
        local smoothMul = math.clamp((101 - Settings.AimbotSmooth) / 300, 0.02, 0.35)
        local targetCF = CFrame.new(Camera.CFrame.Position, bestPos)
        Camera.CFrame = Camera.CFrame:Lerp(targetCF, smoothMul)

        if Settings.AimbotTargetLine then
            aimTargetLine.Visible = true
            aimTargetLine.From = center
            aimTargetLine.To = Vector2.new(bestScreenPos.X, bestScreenPos.Y)
            local role = getRoleCached(bestTarget)
            aimTargetLine.Color = getChamsColorForRole(role)
        else
            aimTargetLine.Visible = false
        end

        if Settings.AimbotAutoShoot then tryAutoShoot() end
    else
        aimTargetLine.Visible = false
    end
end

-- Используем BindToRenderStep с приоритетом Camera+1 чтобы работало после обновления камеры
do
    local bound = false
    if RunService.BindToRenderStep then
        pcall(function()
            RunService:UnbindFromRenderStep("LoScriptAimbot")
            RunService:BindToRenderStep("LoScriptAimbot", Enum.RenderPriority.Camera.Value + 1, aimbotTick)
            bound = true
        end)
    end
    if not bound then
        RunService.RenderStepped:Connect(aimbotTick)
    end
end

-- ═══════════════ SILENT AIM ═══════════════
local function getSilentAimKeyPressed()
    for _, k in ipairs(SILENT_KEYS) do
        if k.name == Settings.SilentAimKeyName then
            if k.isAlways then return true end
            if k.isMouse then return UserInputService:IsMouseButtonPressed(k.value)
            else return UserInputService:IsKeyDown(k.value) end
        end
    end
    return false
end

RunService.RenderStepped:Connect(function()
    silentFovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    silentFovCircle.Radius = Settings.SilentAimFOV
    silentFovCircle.Visible = Settings.SilentAim and Settings.SilentAimShowFOV

    if not Settings.SilentAim then
        silentTarget = nil
        return
    end
    if not getSilentAimKeyPressed() then
        silentTarget = nil
        return
    end

    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local bestTarget, bestPart, bestPos, bestScreenPos, bestScore = nil, nil, nil, nil, math.huge

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local role = getRoleCached(player)
            local skip = false
            if Settings.SilentAimIgnoreInnocent and role == "Innocent" then skip = true end
            if Settings.SilentAimTargetMode == "Selected" and player.Name ~= Settings.SelectedPlayer then skip = true end

            if not skip then
                local char = player.Character
                if char then
                    local hum = char:FindFirstChild("Humanoid")
                    local part = getPartForSilent(char)
                    if hum and hum.Health > 0 and part then
                        local aimPos = part.Position
                        if Settings.SilentAimPrediction then
                            aimPos = aimPos + part.AssemblyLinearVelocity * Settings.SilentAimPredictionFactor
                        end
                        local screenPos, onScreen = Camera:WorldToViewportPoint(aimPos)
                        if onScreen and screenPos.Z > 0 then
                            local delta = Vector2.new(screenPos.X - center.X, screenPos.Y - center.Y)
                            local dist = delta.Magnitude
                            if dist <= Settings.SilentAimFOV then
                                local visible = true
                                if Settings.SilentAimWallCheck then
                                    sharedRaycastParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
                                    local dir = aimPos - Camera.CFrame.Position
                                    local ray = workspace:Raycast(Camera.CFrame.Position, dir, sharedRaycastParams)
                                    if ray and not ray.Instance:IsDescendantOf(char) then visible = false end
                                end
                                if visible then
                                    local score
                                    if Settings.SilentAimTargetMode == "Nearest" or Settings.SilentAimTargetMode == "Selected" then score = dist
                                    elseif Settings.SilentAimTargetMode == "Lowest HP" then score = hum.Health * 10
                                    else
                                        if role == "Murderer" then score = dist
                                        elseif role == "Sheriff" then score = 10000 + dist
                                        else score = 20000 + dist end
                                    end
                                    if score < bestScore then
                                        bestScore = score
                                        bestTarget = player
                                        bestPart = part
                                        bestPos = aimPos
                                        bestScreenPos = screenPos
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    if bestTarget and bestPart then
        silentTarget = { pos = bestPos, part = bestPart, screenPos = bestScreenPos }
    else
        silentTarget = nil
    end
end)

-- TRIGGER BOT
RunService.RenderStepped:Connect(function()
    if not Settings.TriggerBot then return end
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local hasTarget = false
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local role = getRoleCached(player)
            if not (Settings.AimbotIgnoreInnocent and role == "Innocent") then
                local char = player.Character
                if char then
                    local hum = char:FindFirstChild("Humanoid")
                    local head = char:FindFirstChild("Head")
                    if hum and hum.Health > 0 and head then
                        local sp, onScreen = Camera:WorldToViewportPoint(head.Position)
                        if onScreen and sp.Z > 0 then
                            local delta = Vector2.new(sp.X - center.X, sp.Y - center.Y)
                            if delta.Magnitude <= Settings.TriggerBotFOV then
                                hasTarget = true
                                break
                            end
                        end
                    end
                end
            end
        end
    end
    if hasTarget then tryAutoShoot() end
end)

-- CHAMS LOOP
task.spawn(function()
    while true do
        task.wait(1)
        if Settings.Chams then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then updateChams(player) end
            end
        end
    end
end)

-- HUD UPDATE
task.spawn(function()
    while true do
        task.wait(1)
        if Settings.HUD then
            local roleStr = "😇 Мирный"
            if LocalPlayer.Character then
                for _, item in ipairs(LocalPlayer.Character:GetChildren()) do
                    if item:IsA("Tool") then
                        local n = item.Name:lower()
                        if n:find("knife") then roleStr = "🔪 Маньяк" break
                        elseif n:find("gun") or n:find("revolver") or n:find("pistol") then roleStr = "👮 Шериф" break end
                    end
                end
            end
            local pCount, alive = 0, 0
            for _, p in ipairs(Players:GetPlayers()) do
                pCount = pCount + 1
                if p.Character then
                    local h = p.Character:FindFirstChild("Humanoid")
                    if h and h.Health > 0 then alive = alive + 1 end
                end
            end
            HUDLabel.Text = string.format("Игроков: %d\nЖивых: %d\nРоль: %s", pCount, alive, roleStr)
        end
    end
end)

-- PLAYER LIST UPDATE
local plRows = {}

local function updatePlayerList()
    local currentNames = {}
    for _, p in ipairs(Players:GetPlayers()) do currentNames[p.Name] = true end

    for name, data in pairs(plRows) do
        if not currentNames[name] then
            data.frame:Destroy()
            plRows[name] = nil
        end
    end

    local idx = 0
    local sorted = {}
    for _, p in ipairs(Players:GetPlayers()) do table.insert(sorted, p) end
    table.sort(sorted, function(a, b) return a.Name < b.Name end)

    for _, p in ipairs(sorted) do
        idx = idx + 1
        local data = plRows[p.Name]
        if not data then
            local frame = Instance.new("Frame")
            frame.Size = UDim2.new(1, -5, 0, 26)
            frame.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
            frame.BorderSizePixel = 0
            frame.Parent = PLContainer
            Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 5)

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, -10, 1, 0)
            lbl.Position = UDim2.new(0, 5, 0, 0)
            lbl.BackgroundTransparency = 1
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 11
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = frame

            data = { frame = frame, label = lbl }
            plRows[p.Name] = data
        end
        data.frame.LayoutOrder = idx

        local role = getRoleCached(p)
        local roleTag = "😇"
        if role == "Murderer" then roleTag = "🔪"
        elseif role == "Sheriff" then roleTag = "👮" end
        local hp = "?"
        if p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            if h then hp = math.floor(h.Health) end
        end
        data.label.Text = roleTag .. " " .. p.Name .. "  |  HP: " .. hp
        data.label.TextColor3 = getChamsColorForRole(role)
    end
    PLContainer.CanvasSize = UDim2.fromOffset(0, PLLayout.AbsoluteContentSize.Y + 10)
end

task.spawn(function()
    while true do
        task.wait(1)
        if Settings.ShowPlayerList then
            PlayerListFrame.Visible = true
            updatePlayerList()
        else
            PlayerListFrame.Visible = false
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
    Notify("Игрок зашёл: " .. player.Name, Color3.fromRGB(60, 120, 255))
end)

Players.PlayerRemoving:Connect(function(player)
    if playerDrawings[player] then
        for _, drawing in pairs(playerDrawings[player]) do drawing:Remove() end
        playerDrawings[player] = nil
    end
    playerRoles[player] = nil
    roleCacheTime[player] = nil
    if Settings.SelectedPlayer == player.Name then Settings.SelectedPlayer = "" end
    if Settings.FlingSelectedPlayer == player.Name then Settings.FlingSelectedPlayer = "" end
    if plRows[player.Name] then
        plRows[player.Name].frame:Destroy()
        plRows[player.Name] = nil
    end
end)

Notify("LoScriptMM2 загружен", ACCENT)
Notify("Нажми " .. TOGGLE_KEY.Name .. " чтобы открыть меню", ACCENT)

print("[LoScriptMM2 by Lolgame52] Загружено. Нажми " .. TOGGLE_KEY.Name .. " для открытия.")
print("[LoScriptMM2] Хуки: AntiKill=" .. (antiKillHookInstalled and "installed" or "lazy") ..
      ", SilentAim=" .. (silentAimHookInstalled and "installed" or "lazy"))
