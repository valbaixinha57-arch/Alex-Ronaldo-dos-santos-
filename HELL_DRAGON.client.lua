-- HELL_DRAGON - interface visual para Roblox Studio.
-- Use como LocalScript em uma experiencia sua. Os botoes apenas marcam opcoes na interface;
-- este arquivo nao controla o personagem nem interage com sistemas de jogo.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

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
    local item = Instance.new("UICorner")
    item.CornerRadius = UDim.new(0, radius or 10)
    item.Parent = object
end

local function addStroke(object, color, thickness)
    local item = Instance.new("UIStroke")
    item.Color = color
    item.Thickness = thickness or 1
    item.Transparency = 0.15
    item.Parent = object
end

local function makeLabel(parent, text, size, position, color, font)
    local item = Instance.new("TextLabel")
    item.BackgroundTransparency = 1
    item.Text = text
    item.TextColor3 = color or COLORS.white
    item.TextSize = size or 14
    item.Font = font or Enum.Font.Gotham
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.Position = position or UDim2.new()
    item.Size = UDim2.new(1, 0, 0, 24)
    item.Parent = parent
    return item
end

local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Size = UDim2.fromOffset(590, 440)
main.Position = UDim2.fromScale(0.5, 0.5)
main.BackgroundColor3 = COLORS.background
main.Parent = gui
corner(main, 16)
addStroke(main, COLORS.blue, 1.5)

local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(1, 0, 0, 4)
topLine.BackgroundColor3 = COLORS.red
topLine.BorderSizePixel = 0
topLine.Parent = main
corner(topLine, 4)

local cover = Instance.new("Frame")
cover.Name = "Cover"
cover.BackgroundColor3 = COLORS.panel2
cover.Position = UDim2.fromOffset(12, 14)
cover.Size = UDim2.new(1, -24, 0, 112)
cover.Parent = main
corner(cover, 12)

local shade = Instance.new("Frame")
shade.BackgroundColor3 = COLORS.background
shade.BackgroundTransparency = 0.35
shade.Size = UDim2.fromScale(1, 1)
shade.Parent = cover
corner(shade, 12)

local title = makeLabel(cover, "HELL_DRAGON", 28, UDim2.fromOffset(18, 25), COLORS.white, Enum.Font.GothamBlack)
title.Size = UDim2.new(1, -36, 0, 36)
local subtitle = makeLabel(cover, "PAINEL VISUAL  •  ROBLOX STUDIO", 11, UDim2.fromOffset(20, 63), COLORS.blue, Enum.Font.GothamBold)
subtitle.Size = UDim2.new(1, -40, 0, 20)

local status = makeLabel(main, "Interface carregada • controles apenas visuais", 11, UDim2.fromOffset(18, 134), COLORS.muted)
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

local pageTitle = makeLabel(content, "PAINEL PRINCIPAL", 16, UDim2.fromOffset(14, 12), COLORS.white, Enum.Font.GothamBold)
pageTitle.Size = UDim2.new(1, -28, 0, 24)
local pageHint = makeLabel(content, "Selecione uma categoria.", 11, UDim2.fromOffset(14, 40), COLORS.muted)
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
    FARM = {"Auto Farm NPC (visual)", "Auto Clicker (visual)"},
    MAR = {"Eventos do mar", "Leviathan", "Mirage Island", "Kitsune Island"},
    UTILIDADES = {"Fruit Finder", "Walk on Water", "Protecao contra lava"},
    RACAS = {"Draco (acompanhamento)", "Race V4 / Trials (acompanhamento)"},
    SEGURANCA = {"Verificacoes de seguranca", "Avisos e configuracoes"},
}

local selectedCategory = "FARM"
local selectedOptions = {}

local function clearModules()
    for _, child in ipairs(moduleList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
end

local function showCategory(category)
    selectedCategory = category
    pageTitle.Text = category
    pageHint.Text = "Os botoes abaixo nao executam acoes no jogo."
    clearModules()

    for _, name in ipairs(pages[category]) do
        local button = Instance.new("TextButton")
        button.Name = name
        button.Size = UDim2.new(1, -4, 0, 34)
        button.BackgroundColor3 = selectedOptions[name] and Color3.fromRGB(22, 55, 55) or COLORS.panel2
        button.Text = (selectedOptions[name] and "●  " or "○  ") .. name
        button.TextColor3 = COLORS.white
        button.TextSize = 12
        button.Font = Enum.Font.GothamMedium
        button.TextXAlignment = Enum.TextXAlignment.Left
        button.Parent = moduleList
        corner(button, 8)
        addStroke(button, selectedOptions[name] and COLORS.green or COLORS.blue, 1)

        local padding = Instance.new("UIPadding")
        padding.PaddingLeft = UDim.new(0, 11)
        padding.Parent = button

        button.Activated:Connect(function()
            selectedOptions[name] = not selectedOptions[name]
            status.Text = name .. (selectedOptions[name] and " marcado" or " desmarcado") .. " • visual"
            showCategory(selectedCategory)
        end)
    end

    task.defer(function()
        moduleList.CanvasSize = UDim2.fromOffset(0, listLayout.AbsoluteContentSize.Y + 4)
    end)
end

local categories = {"FARM", "MAR", "UTILIDADES", "RACAS", "SEGURANCA"}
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

    button.Activated:Connect(function()
        for _, item in ipairs(sidebar:GetChildren()) do
            if item:IsA("TextButton") then
                item.BackgroundColor3 = COLORS.panel2
            end
        end
        button.BackgroundColor3 = COLORS.blue
        showCategory(category)
    end)
end

local footer = makeLabel(main, "HELL_DRAGON  •  PRETO / AZUL / VERMELHO", 10, UDim2.new(0, 18, 1, -22), COLORS.muted)
footer.Size = UDim2.new(1, -36, 0, 14)
footer.TextXAlignment = Enum.TextXAlignment.Center

local dragging = false
local dragInput
local dragStart
local startPosition

cover.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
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
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

showCategory(selectedCategory)
