--[[
    Menu Lua - LocalScript 🇧🇷 Único, leve e otimizado V2
    Azul neon / Dark Theme | PC & Mobile
    Minimizar e Fechar NUNCA removem o menu da tela (vira um ícone flutuante)
]]

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

----------------------------------------------------------------
-- CONFIG -- troque o nome do menu aqui
----------------------------------------------------------------
local MENU_NAME = "NINO"

----------------------------------------------------------------
-- TEMA
----------------------------------------------------------------
local BG       = Color3.fromRGB(20, 22, 28)
local PANEL    = Color3.fromRGB(28, 30, 38)
local ACCENT   = Color3.fromRGB(0, 160, 255)
local TEXT     = Color3.fromRGB(235, 240, 250)
local SUBTEXT  = Color3.fromRGB(140, 150, 165)
local GREEN    = Color3.fromRGB(0, 255, 140)
local RED      = Color3.fromRGB(255, 75, 75)

----------------------------------------------------------------
-- HELPERS
----------------------------------------------------------------
local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in props do o[k] = v end
    if parent then o.Parent = parent end
    return o
end

local function tw(obj, props, time)
    TweenService:Create(obj, TweenInfo.new(time or 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local function corner(p, r)
    new("UICorner", { CornerRadius = UDim.new(0, r or 10) }, p)
end

local function stroke(p, c, t)
    new("UIStroke", { Color = c or ACCENT, Thickness = t or 1, Transparency = 0.4 }, p)
end

----------------------------------------------------------------
-- ÍCONES VETORIAIS
----------------------------------------------------------------
local function iconHolder(parent, size, posX, posY)
    return new("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, size, 0, size),
        Position = UDim2.new(0, posX, 0, posY),
    }, parent)
end

local function buildIcon(parent, kind, size, posX, posY, color)
    color = color or ACCENT
    local holder = iconHolder(parent, size, posX, posY)

    if kind == "search" then
        local ring = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(0, size * 0.7, 0, size * 0.7) }, holder)
        corner(ring, size * 0.35) stroke(ring, color, 2)
        local handle = new("Frame", { BackgroundColor3 = color, Size = UDim2.new(0, 2, 0, size * 0.35), Position = UDim2.new(0, size * 0.62, 0, size * 0.62), Rotation = 45 }, holder)
        corner(handle, 1)
    elseif kind == "info" then
        local circle = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0) }, holder)
        corner(circle, size / 2) stroke(circle, color, 2)
        new("Frame", { BackgroundColor3 = color, Size = UDim2.new(0, 2, 0, 2), Position = UDim2.new(0.5, -1, 0.22, 0) }, holder)
        new("Frame", { BackgroundColor3 = color, Size = UDim2.new(0, 2, 0, size * 0.32), Position = UDim2.new(0.5, -1, 0.45, 0) }, holder)
    elseif kind == "user" then
        local head = new("Frame", { BackgroundColor3 = color, Size = UDim2.new(0, size * 0.42, 0, size * 0.42), Position = UDim2.new(0.5, -size * 0.21, 0, 0) }, holder)
        corner(head, size * 0.21)
        local body = new("Frame", { BackgroundColor3 = color, Size = UDim2.new(1, 0, 0, size * 0.42), Position = UDim2.new(0, 0, 1, -size * 0.4) }, holder)
        corner(body, size * 0.18)
    elseif kind == "users" then
        local function person(offsetX, c)
            local head = new("Frame", { BackgroundColor3 = c, Size = UDim2.new(0, size * 0.34, 0, size * 0.34), Position = UDim2.new(0, offsetX, 0, 2) }, holder)
            corner(head, size * 0.17)
            local body = new("Frame", { BackgroundColor3 = c, Size = UDim2.new(0, size * 0.5, 0, size * 0.36), Position = UDim2.new(0, offsetX - size * 0.08, 1, -size * 0.36) }, holder)
            corner(body, size * 0.14)
        end
        person(0, Color3.fromRGB(40, 130, 200))
        person(size * 0.32, color)
    elseif kind == "eye" then
        local outer = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, size * 0.55), Position = UDim2.new(0, 0, 0.5, -size * 0.275) }, holder)
        corner(outer, size * 0.275) stroke(outer, color, 2)
        local pupil = new("Frame", { BackgroundColor3 = color, Size = UDim2.new(0, size * 0.26, 0, size * 0.26), Position = UDim2.new(0.5, -size * 0.13, 0.5, -size * 0.13) }, outer)
        corner(pupil, size * 0.13)
    end
    return holder
end

----------------------------------------------------------------
-- GUI ROOT
----------------------------------------------------------------
local old = CoreGui:FindFirstChild("SimpleBlueMenu")
if old then old:Destroy() end

local Gui = new("ScreenGui", { Name = "SimpleBlueMenu", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true }, CoreGui)

----------------------------------------------------------------
-- JANELA PRINCIPAL
----------------------------------------------------------------
local Main = new("Frame", { Name = "Main", BackgroundColor3 = BG, Position = UDim2.new(0.5, -230, 0.5, -150), Size = UDim2.new(0, 460, 0, 300), ClipsDescendants = true }, Gui)
corner(Main, 12) stroke(Main, ACCENT, 1)

local TopBar = new("Frame", { BackgroundColor3 = PANEL, Size = UDim2.new(1, 0, 0, 40) }, Main)
corner(TopBar, 12)
new("Frame", { BackgroundColor3 = PANEL, Position = UDim2.new(0, 0, 1, -12), Size = UDim2.new(1, 0, 0, 12), BorderSizePixel = 0 }, TopBar)

local Title = new("TextLabel", { BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = MENU_NAME, TextColor3 = TEXT, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(0, 100, 1, 0) }, TopBar)

----------------------------------------------------------------
-- BARRA DE PESQUISA
----------------------------------------------------------------
local SearchBar = new("Frame", { BackgroundColor3 = BG, Position = UDim2.new(1, -240, 0.5, -13), Size = UDim2.new(0, 130, 0, 26) }, TopBar)
corner(SearchBar, 8) stroke(SearchBar, ACCENT, 1)
buildIcon(SearchBar, "search", 14, 7, 6)

local SearchBox = new("TextBox", { BackgroundTransparency = 1, PlaceholderText = "Pesquisar...", PlaceholderColor3 = SUBTEXT, Text = "", TextColor3 = TEXT, Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false, Position = UDim2.new(0, 24, 0, 0), Size = UDim2.new(1, -28, 1, 0), TextXAlignment = Enum.TextXAlignment.Left }, SearchBar)

----------------------------------------------------------------
-- BOTÕES DA TOPBAR
----------------------------------------------------------------
local function makeBtn(text, posX, hoverColor)
    local b = new("TextButton", { BackgroundColor3 = Color3.fromRGB(40, 42, 50), Position = UDim2.new(1, posX, 0.5, -13), Size = UDim2.new(0, 26, 0, 26), Text = text, Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = TEXT, AutoButtonColor = false }, TopBar)
    corner(b, 7)
    b.MouseEnter:Connect(function() tw(b, { BackgroundColor3 = hoverColor }, 0.15) end)
    b.MouseLeave:Connect(function() tw(b, { BackgroundColor3 = Color3.fromRGB(40, 42, 50) }, 0.15) end)
    return b
end
local CloseBtn = makeBtn("X", -34, Color3.fromRGB(220, 60, 60))
local MinBtn = makeBtn("-", -64, ACCENT)

----------------------------------------------------------------
-- ÍCONE FLUTUANTE (Correção contra cliques acidentais)
----------------------------------------------------------------
local FloatIcon = new("TextButton", { Name = "FloatIcon", BackgroundColor3 = BG, Position = UDim2.new(0, 20, 0.5, -25), Size = UDim2.new(0, 50, 0, 50), Text = "☰", Font = Enum.Font.GothamBold, TextSize = 22, TextColor3 = ACCENT, Visible = false, AutoButtonColor = false }, Gui)
corner(FloatIcon, 25) stroke(FloatIcon, ACCENT, 1.5)

do
    local dragging, dragStart, startPos, totalDelta
    FloatIcon.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = FloatIcon.Position
            totalDelta = 0
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            totalDelta = totalDelta + delta.Magnitude
            FloatIcon.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    -- Só abre o menu se o utilizador não tiver arrastado o botão para longe (limite de 5 pixels)
    FloatIcon.MouseButton1Click:Connect(function()
        if totalDelta and totalDelta < 5 then
            isOpen = true
            FloatIcon.Visible = false
            Main.Visible = true
            Main.Size = UDim2.new(0, 460, 0, 0)
            tw(Main, { Size = UDim2.new(0, 460, 0, 300) }, 0.2)
        end
    end)
end

----------------------------------------------------------------
-- ARRASTAR A JANELA PRINCIPAL
----------------------------------------------------------------
do
    local dragging, dragStart, startPos
    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

----------------------------------------------------------------
-- DESIGN DOS CHECKS/SWITCHES BONITOS
----------------------------------------------------------------
local function createPrettyToggle(parent, text, default, callback)
    local frame = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 32) }, parent)
    
    local lbl = new("TextLabel", { BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = text, TextSize = 13, TextColor3 = TEXT, Size = UDim2.new(1, -60, 1, 0), TextXAlignment = Enum.TextXAlignment.Left }, frame)
    
    local switch = new("TextButton", { BackgroundColor3 = default and GREEN or Color3.fromRGB(45, 48, 58), Size = UDim2.new(0, 46, 0, 22), Position = UDim2.new(1, -46, 0.5, -11), Text = "", AutoButtonColor = false }, frame)
    corner(switch, 11)
    stroke(switch, default and GREEN or SUBTEXT, 1)
    
    local circle = new("Frame", { BackgroundColor3 = TEXT, Size = UDim2.new(0, 16, 0, 16), Position = default and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8) }, switch)
    corner(circle, 8)
    
    local state = default
    switch.MouseButton1Click:Connect(function()
        state = not state
        tw(switch, { BackgroundColor3 = state and GREEN or Color3.fromRGB(45, 48, 58) }, 0.15)
        tw(switch.UIStroke, { Color = state and GREEN or SUBTEXT }, 0.15)
        tw(circle, { Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8) }, 0.15)
        callback(state)
    end)
end

----------------------------------------------------------------
-- CONTEÚDO
----------------------------------------------------------------
local Content = new("Frame", { BackgroundTransparency = 1, Position = UDim2.new(0, 14, 0, 50), Size = UDim2.new(1, -28, 1, -64) }, Main)
new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Content)

local function addTab(name, iconKind)
    local btn = new("TextButton", { BackgroundColor3 = PANEL, Size = UDim2.new(1, 0, 0, 36), Text = "", AutoButtonColor = false }, Content)
    corner(btn, 8) stroke(btn, ACCENT, 1)
    buildIcon(btn, iconKind, 18, 10, 9)

    new("TextLabel", { BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, Text = name, TextSize = 13, TextColor3 = TEXT, Position = UDim2.new(0, 36, 0, 0), Size = UDim2.new(1, -42, 1, 0), TextXAlignment = Enum.TextXAlignment.Left }, btn)

    local page = new("ScrollingFrame", { BackgroundColor3 = PANEL, Size = UDim2.new(1, 0, 0, 0), ClipsDescendants = true, Visible = false, CanvasSize = UDim2.new(0,0,0,0), AutomaticCanvasSize = Enum.AutomaticCanvasSize.Y, ScrollBarThickness = 4, ScrollBarImageColor3 = ACCENT }, Content)
    corner(page, 8)
    new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingTop = UDim.new(0, 8), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 8) }, page)
    new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, page)

    btn.MouseEnter:Connect(function() if not page.Visible then tw(btn, { BackgroundColor3 = Color3.fromRGB(38, 40, 50) }, 0.12) end end)
    btn.MouseLeave:Connect(function() if not page.Visible then tw(btn, { BackgroundColor3 = PANEL }, 0.12) end end)
    return btn, page
end

local tabs = {}
local function selectTab(target)
    for _, t in ipairs(tabs) do
        local active = t.page == target
        t.page.Visible = active
        tw(t.page, { Size = active and UDim2.new(1, 0, 0, 130) or UDim2.new(1, 0, 0, 0) }, 0.18)
        tw(t.btn, { BackgroundColor3 = active and Color3.fromRGB(34, 44, 58) or PANEL }, 0.15)
    end
end

local function registerTab(name, iconKind)
    local btn, page = addTab(name, iconKind)
    local entry = { btn = btn, page = page }
    table.insert(tabs, entry)
    btn.MouseButton1Click:Connect(function()
        if page.Visible then selectTab(nil) else selectTab(page) end
    end)
    return entry
end

local creditsTab = registerTab("Créditos", "info")
local jogadorTab = registerTab("Jogador", "user")
local jogadoresTab = registerTab("Jogadores", "users")
local visualizarTab = registerTab("Visualizar", "eye")

----------------------------------------------------------------
-- CONTEÚDO DA ABA JOGADORES (LISTA ONLINE E CONFIGS)
----------------------------------------------------------------
local highlightOn = false
local espOn = false
local highlights = {}
local espStorage = {}

-- Criação dos Toggles Bonitos
createPrettyToggle(jogadoresTab.page, "Chassis Highlight (Verde)", false, function(v)
    highlightOn = v
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Players.LocalPlayer then
            if highlightOn then addHighlight(p) else removeHighlight(p) end
        end
    end
end)

createPrettyToggle(jogadoresTab.page, "Ativar Name/Health ESP", false, function(v)
    espOn = v
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Players.LocalPlayer then
            if espOn then addESP(p) else removeESP(p) end
        end
    end
end)

-- Container da Lista de Jogadores Online
new("TextLabel", { BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "Jogadores Online:", TextSize = 12, TextColor3 = SUBTEXT, Size = UDim2.new(1, 0, 0, 18) }, jogadoresTab.page)

local PlayerListFrame = new("Frame", { BackgroundColor3 = BG, Size = UDim2.new(1, 0, 0, 80) }, jogadoresTab.page)
corner(PlayerListFrame, 6) stroke(PlayerListFrame, Color3.fromRGB(45, 48, 58), 1)

local ListScroll = new("ScrollingFrame", { BackgroundTransparency = 1, Size = UDim2.new(1, -8, 1, -8), Position = UDim2.new(0, 4, 0, 4), CanvasSize = UDim2.new(0,0,0,0), AutomaticCanvasSize = Enum.AutomaticCanvasSize.Y, ScrollBarThickness = 3, ScrollBarImageColor3 = SUBTEXT }, PlayerListFrame)
new("UIListLayout", { Padding = UDim.new(0, 4) }, ListScroll)

local function updatePlayerList()
    for _, child in ipairs(ListScroll:GetChildren()) do
        if child:IsA("TextLabel") then child:Destroy() end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        local nameText = p.DisplayName .. " (@" .. p.Name .. ")"
        if p == Players.LocalPlayer then nameText = nameText .. " (Tu)" end
        
        new("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 16),
            Font = Enum.Font.Gotham,
            Text = "• " .. nameText,
            TextSize = 11,
            TextColor3 = p == Players.LocalPlayer and ACCENT or TEXT,
            TextXAlignment = Enum.TextXAlignment.Left
        }, ListScroll)
    end
end

----------------------------------------------------------------
-- LOGICA DE HIGHLIGHTS
----------------------------------------------------------------
function addHighlight(player)
    if highlights[player] or not player.Character then return end
    local hl = new("Highlight", { FillTransparency = 1, OutlineTransparency = 0, OutlineColor = Color3.fromRGB(0, 255, 90), DepthMode = Enum.HighlightDepthMode.AlwaysOnTop }, player.Character)
    highlights[player] = hl
end

function removeHighlight(player)
    if highlights[player] then highlights[player]:Destroy() highlights[player] = nil end
end

----------------------------------------------------------------
-- LOGICA DO ESP DE VIDA E NOME DINÂMICO (FININHO)
----------------------------------------------------------------
function addESP(player)
    if espStorage[player] or not player.Character then return end
    local head = player.Character:FindFirstChild("Head")
    local hum = player.Character:FindFirstChildOfClass("Humanoid")
    if not head or not hum then return end

    -- BillboardGui fina e configurada para não crescer desordenadamente à distância
    local bbg = new("BillboardGui", {
        Name = "FininhoESP",
        Size = UDim2.new(0, 120, 0, 35),
        Adornee = head,
        AlwaysOnTop = true,
        ExtentsOffset = Vector3.new(0, 2.5, 0),
        ResetOnSpawn = false
    })

    local nameLabel = new("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 14),
        Font = Enum.Font.GothamBold,
        Text = player.DisplayName,
        TextSize = 12,
        TextColor3 = TEXT,
        TextStrokeTransparency = 0.3
    }, bbg)

    -- Barra de vida extremamente fina
    local healthBg = new("Frame", {
        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        Size = UDim2.new(0, 50, 0, 3),
        Position = UDim2.new(0.5, -25, 0, 16),
        BorderSizePixel = 0
    }, bbg)
    
    local healthBar = new("Frame", {
        BackgroundColor3 = GREEN,
        Size = UDim2.new(hum.Health / hum.MaxHealth, 0, 1, 0),
        BorderSizePixel = 0
    }, healthBg)

    -- Atualização dinâmica via RunService para suavidade máxima
    local conn = RunService.RenderStepped:Connect(function()
        if player.Character and hum and hum.Parent then
            local p = hum.Health / hum.MaxHealth
            healthBar.Size = UDim2.new(math.clamp(p, 0, 1), 0, 1, 0)
            healthBar.BackgroundColor3 = hum.Health < (hum.MaxHealth * 0.3) and RED or GREEN
        else
            removeESP(player)
        end
    end)

    bbg.Parent = Gui
    espStorage[player] = { bbg = bbg, conn = conn }
end

function removeESP(player)
    if espStorage[player] then
        espStorage[player].conn:Disconnect()
        espStorage[player].bbg:Destroy()
        espStorage[player] = nil
    end
end

----------------------
