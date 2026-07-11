-- ███████╗ ██████╗ ██████╗ ██████╗ ███████╗██████╗     ██████╗  ██████╗ ██████╗  ██████╗ ██╗   ██╗███████╗
-- ██╔════╝██╔═══██╗██╔══██╗██╔══██╗██╔════╝██╔══██╗    ██╔══██╗██╔═══██╗██╔══██╗██╔═══██╗██║   ██║██╔════╝
-- █████╗  ██║   ██║██████╔╝██████╔╝█████╗  ██████╔╝    ██████╔╝██║   ██║██████╔╝██║   ██║██║   ██║███████╗
-- ██╔══╝  ██║   ██║██╔══██╗██╔══██╗██╔══╝  ██╔══██╗    ██╔══██╗██║   ██║██╔══██╗██║▄▄ ██║██║   ██║╚════██║
-- ██║     ╚██████╔╝██║  ██║██████╔╝███████╗██║  ██║    ██║  ██║╚██████╔╝██║  ██║╚██████╔╝╚██████╔╝███████║
-- ╚═╝      ╚═════╝ ╚═╝  ╚═╝╚═════╝ ╚══════╝╚═╝  ╚═╝    ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝ ╚═════╝  ╚═════╝ ╚══════╝
-- GUI de Regalar Caminadoras - Roblox (Estilo del juego famoso)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Crear ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RegalarCaminadorasGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Frame principal (fondo oscuro con borde neón, típico de Roblox gift interfaces)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 420, 0, 520)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -260)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 12)
uiCorner.Parent = mainFrame

local uiStroke = Instance.new("UIStroke")
uiStroke.Color = Color3.fromRGB(0, 255, 150)
uiStroke.Thickness = 2
uiStroke.Parent = mainFrame

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 60)
title.BackgroundTransparency = 1
title.Text = "🎁 REGALAR CAMINADORA"
title.TextColor3 = Color3.fromRGB(0, 255, 150)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- Descripción
local desc = Instance.new("TextLabel")
desc.Size = UDim2.new(1, -40, 0, 40)
desc.Position = UDim2.new(0, 20, 0, 70)
desc.BackgroundTransparency = 1
desc.Text = "Busca un usuario y regala una Caminadora\n¡Como en el juego original!"
desc.TextColor3 = Color3.fromRGB(180, 180, 180)
desc.TextScaled = true
desc.Font = Enum.Font.Gotham
desc.TextWrapped = true
desc.Parent = mainFrame

-- Barra de búsqueda
local searchBox = Instance.new("TextBox")
searchBox.Size = UDim2.new(1, -40, 0, 50)
searchBox.Position = UDim2.new(0, 20, 0, 130)
searchBox.PlaceholderText = "Nombre de usuario..."
searchBox.Text = ""
searchBox.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
searchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
searchBox.Font = Enum.Font.Gotham
searchBox.TextScaled = true
searchBox.ClearTextOnFocus = true
searchBox.Parent = mainFrame

local searchCorner = Instance.new("UICorner")
searchCorner.CornerRadius = UDim.new(0, 8)
searchCorner.Parent = searchBox

local searchStroke = Instance.new("UIStroke")
searchStroke.Color = Color3.fromRGB(60, 60, 70)
searchStroke.Thickness = 1
searchStroke.Parent = searchBox

-- Botón Buscar / Regalar
local giftButton = Instance.new("TextButton")
giftButton.Size = UDim2.new(1, -40, 0, 55)
giftButton.Position = UDim2.new(0, 20, 0, 200)
giftButton.BackgroundColor3 = Color3.fromRGB(0, 170, 100)
giftButton.Text = "🔍 BUSCAR Y REGALAR"
giftButton.TextColor3 = Color3.fromRGB(255, 255, 255)
giftButton.TextScaled = true
giftButton.Font = Enum.Font.GothamBold
giftButton.Parent = mainFrame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 10)
btnCorner.Parent = giftButton

-- Resultado / Mensaje
local resultLabel = Instance.new("TextLabel")
resultLabel.Size = UDim2.new(1, -40, 0, 120)
resultLabel.Position = UDim2.new(0, 20, 0, 280)
resultLabel.BackgroundTransparency = 1
resultLabel.Text = ""
resultLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
resultLabel.TextScaled = true
resultLabel.Font = Enum.Font.GothamSemibold
resultLabel.TextWrapped = true
resultLabel.Visible = false
resultLabel.Parent = mainFrame

-- Botón Cerrar
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 10)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(200, 50, 50)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = mainFrame

-- Animaciones
local function tweenIn()
    mainFrame.Position = UDim2.new(0.5, -210, 0, -600)
    TweenService:Create(mainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back), {Position = UDim2.new(0.5, -210, 0.5, -260)}):Play()
end

local function showMessage(username)
    resultLabel.Visible = true
    resultLabel.Text = "✅ ¡Caminadora regalada a " .. username .. "!\n\nYa has regalado todo.\n¡Gracias por usar el sistema de regalos!"
    
    -- Efecto de confeti simple (partículas)
    for i = 1, 15 do
        local particle = Instance.new("Frame")
        particle.Size = UDim2.new(0, 8, 0, 8)
        particle.BackgroundColor3 = Color3.fromRGB(math.random(100,255), 255, math.random(100,255))
        particle.Position = UDim2.new(math.random(), 0, -0.1, 0)
        particle.Parent = mainFrame
        local particleCorner = Instance.new("UICorner", particle)
        particleCorner.CornerRadius = UDim.new(0.5, 0)
        
        TweenService:Create(particle, TweenInfo.new(2 + math.random(), Enum.EasingStyle.Linear), {
            Position = UDim2.new(math.random(), 0, 1.2, 0),
            Rotation = math.random(360, 720)
        }):Play()
        
        game:GetService("Debris"):AddItem(particle, 3)
    end
end

-- Conexiones
giftButton.MouseButton1Click:Connect(function()
    local username = searchBox.Text:match("^%s*(.-)%s*$")
    if username == "" then
        resultLabel.Visible = true
        resultLabel.Text = "❌ Ingresa un nombre de usuario válido"
        return
    end
    
    giftButton.Text = "REGALANDO..."
    giftButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    
    -- Simulación de delay (como en el juego real)
    task.wait(1.2)
    
    showMessage(username)
    
    task.wait(0.8)
    giftButton.Text = "🔍 BUSCAR Y REGALAR"
    giftButton.BackgroundColor3 = Color3.fromRGB(0, 170, 100)
end)

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Atajo de teclado (Espacio, como en el juego)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.Space then
        if not mainFrame.Visible then
            mainFrame.Visible = true
            tweenIn()
        end
    end
end)

-- Mostrar al inicio
mainFrame.Visible = true
tweenIn()

print("✅ GUI de Regalar Caminadoras cargada - ¡Igualita al original!")