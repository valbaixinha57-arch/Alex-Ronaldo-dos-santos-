# Alex-Ronaldo-dos-santos-
Scprit para Roblox sobre o jogo Blox Frutis 
--[[
  HELL_DRAGON — interface base (Roblox Studio / LocalScript)
  Tema: preto, azul e vermelho.

  Este arquivo cria somente a interface e os controles de configuração.
  Não contém exploits, teleporte, dano automático, bypass de anticheat,
  imunidade, nem automação de eventos do Blox Fruits.

  Para usar a capa: substitua COVER_IMAGE pelo ID de uma imagem que você
  enviou ao Roblox (rbxassetid://SEU_ID). A imagem enviada no chat não vira
  automaticamente um asset do Roblox.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

local COVER_IMAGE = "rbxassetid://0" -- coloque aqui o ID da sua imagem no Roblox

local COLORS = {
    background = Color3.fromRGB(9, 10, 15),
    panel = Color3.fromRGB(17, 20, 30),
    panel2 = Color3.fromRGB(24, 29, 42),
    blue = Color3.fromRGB(35, 120, 255),
    red = Color3.fromRGB(220, 35, 55),
    white = Color3.fromRGB(245, 247, 255),
    muted = Color3.fromRGB(155, 165, 185),
    green = Color3.fromRGB(60, 190, 125),
}

local gui = Instance.new("ScreenGui")
gui.Name = "HELL_DRAGON"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = player:WaitForChild("PlayerGui")

local function corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = object
end

local function stroke(object, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Transparency = 0.15
    s.Parent = object
end

local function label(parent, text, size, position, color, font)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or COLORS.white
    l.TextSize = size or 14
    l.Font = font or Enum.Font.Gotham
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Position = position or UDim2.new()
    l.Size = UDim2.new(1, 0, 0, 24)
    l.Parent = parent
    return l
end

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(590, 440)
main.Position = UDim2.new(0.5, -295, 0.5, -220)
main.BackgroundColor3 = COLORS.background
main.Parent = gui
corner(main, 16)
stroke(main, COLORS.blue, 1.5)

local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(1, 0, 0, 4)
topLine.BackgroundColor3 = COLORS.red
topLine.BorderSizePixel = 0
topLine.Parent = main
corner(topLine, 4)

local cover = Instance.new("ImageLabel")
cover.Name = "Cover"
cover.BackgroundColor3 = COLORS.panel2
cover.Image = COVER_IMAGE
cover.ScaleType = Enum.ScaleType.Crop
cover.Size = UDim2.new(1, -24, 0, 112)
cover.Position = UDim2.fromOffset(12, 14)
cover.Parent = main
corner(cover, 12)

local shade = Instance.new("Frame")
shade.BackgroundColor3 = COLORS.background
shade.BackgroundTransparency = 0.28
shade.Size = UDim2.fromScale(1, 1)
shade.Parent = cover
corner(shade, 12)

local title = label(cover, "HELL_DRAGON", 28, UDim2.fromOffset(18, 25), COLORS.white, Enum.Font.GothamBlack)
title.Size = UDim2.new(1, -36, 0, 36)
local subtitle = label(cover, "BLOX FRUITS  •  CONTROL HUB", 11, UDim2.fromOffset(20, 63), COLORS.blue, Enum.Font.GothamBold)
subtitle.Size = UDim2.new(1, -40, 0, 20)

local status = label(main, "Interface carregada • módulos em configuração", 11, UDim2.fromOffset(18, 134), COLORS.muted)
status.Size = UDim2.new(1, -36, 0, 20)

local sidebar = Instance.new("Frame")
sidebar.BackgroundColor3 = COLORS.panel
sidebar.Position = UDim2.fromOffset(12, 162)
sidebar.Size = UDim2.fromOffset(158, 252)
sidebar.Parent = main
corner(sidebar, 12)

local content = Instance.new("Frame")
content.BackgroundColor3 = COLORS.panel
content.Position = UDim2.fromOffset(182, 162)
content.Size = UDim2.new(1, -194, 0, 252)
content.Parent = main
corner(content, 12)

local pageTitle = label(content, "PAINEL PRINCIPAL", 16, UDim2.fromOffset(14, 12), COLORS.white, Enum.Font.GothamBold)
pageTitle.Size = UDim2.new(1, -28, 0, 24)
local pageHint = label(content, "Selecione uma categoria para ver os módulos.", 11, UDim2.fromOffset(14, 40), COLORS.muted)
pageHint.Size = UDim2.new(1, -28, 0, 20)

local moduleList = Instance.new("ScrollingFrame")
moduleList.BackgroundTransparency = 1
moduleList.BorderSizePixel = 0
moduleList.Position = UDim2.fromOffset(12, 70)
moduleList.Size = UDim2.new(1, -24, 1, -82)
moduleList.ScrollBarThickness = 3
moduleList.ScrollBarImageColor3 = COLORS.blue
moduleList.CanvasSize = UDim2.new()
moduleList.Parent = content
local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 7)
listLayout.Parent = moduleList

local pages = {
    ["FARM"] = {"Auto Farm NPC", "Farm de doces de Natal", "Auto Clicker rápido"},
    ["MAR"] = {"Eventos do mar", "Leviathan", "Mirage Island", "Kitsune Island", "Prehistoric Island", "Sea Dungeon"},
    ["UTILIDADES"] = {"Fruit Finder", "Walk on Water", "Proteção contra lava", "Proteção contra NPCs do mar"},
    ["RAÇAS"] = {"Auto Draco (acompanhamento)", "Race V4 / Trials (acompanhamento)"},
    ["SEGURANÇA"] = {"Verificações de segurança", "Aviso: anti-ban não é garantido"},
}

local selectedCategory = "FARM"
local enabled = {}

local function clearModules()
    for _, child in ipairs(moduleList:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
end

local function showCategory(category)
    selectedCategory = category
    pageTitle.Text = category
    pageHint.Text = "Controles visuais; automações de jogo não estão implementadas."
    clearModules()
    for _, moduleName in ipairs(pages[category]) do
        local button = Instance.new("TextButton")
        button.Name = moduleName
        button.Size = UDim2.new(1, -4, 0, 34)
        button.BackgroundColor3 = enabled[moduleName] and Color3.fromRGB(22, 55, 55) or COLORS.panel2
        button.Text = (enabled[moduleName] and "●  " or "○  ") .. moduleName
        button.TextColor3 = COLORS.white
        button.TextSize = 12
        button.Font = Enum.Font.GothamMedium
        button.TextXAlignment = Enum.TextXAlignment.Left
        button.AutoButtonColor = true
        button.Parent = moduleList
        corner(button, 8)
        local pad = Instance.new("UIPadding")
        pad.PaddingLeft = UDim.new(0, 11)
        pad.Parent = button
        stroke(button, enabled[moduleName] and COLORS.green or COLORS.blue, 1)
        button.MouseButton1Click:Connect(function()
            enabled[moduleName] = not enabled[moduleName]
            showCategory(category)
            status.Text = moduleName .. (enabled[moduleName] and " selecionado" or " desmarcado") .. " • apenas configuração visual"
        end)
    end
    task.wait()
    moduleList.CanvasSize = UDim2.fromOffset(0, listLayout.AbsoluteContentSize.Y + 4)
end

local categories = {"FARM", "MAR", "UTILIDADES", "RAÇAS", "SEGURANÇA"}
for index, category in ipairs(categories) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -16, 0, 36)
    button.Position = UDim2.fromOffset(8, 10 + (index - 1) * 44)
    button.BackgroundColor3 = category == selectedCategory and COLORS.blue or COLORS.panel2
    button.Text = category
    button.TextColor3 = COLORS.white
    button.TextSize = 11
    button.Font = Enum.Font.GothamBold
    button.Parent = sidebar
    corner(button, 8)
    button.MouseButton1Click:Connect(function()
        for _, item in ipairs(sidebar:GetChildren()) do
            if item:IsA("TextButton") then item.BackgroundColor3 = COLORS.panel2 end
        end
        button.BackgroundColor3 = COLORS.blue
        showCategory(category)
    end)
end

local footer = label(main, "HELL_DRAGON  •  BLACK / BLUE / RED", 10, UDim2.new(0, 18, 1, -22), COLORS.muted)
footer.Size = UDim2.new(1, -36, 0, 14)
footer.TextXAlignment = Enum.TextXAlignment.Center

-- Arrastar a janela pela capa
local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
cover.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
cover.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

showCategory("FARM")
