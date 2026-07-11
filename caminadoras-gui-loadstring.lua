-- GUI EXACTA de Regalar Caminadoras - Versión Mejorada con Imágenes del Juego
-- Para usar con loadstring:
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/jolagaga734-ui/Traeettrtt/main/caminadoras-gui-loadstring.lua"))()

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CaminadorasRegaloGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- ==================== MAIN LIST FRAME ====================
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 620, 0, 520)
mainFrame.Position = UDim2.new(0.5, -310, 0.5, -260)
mainFrame.BackgroundColor3 = Color3.fromRGB(90, 20, 140)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner", mainFrame)
mainCorner.CornerRadius = UDim.new(0, 16)

local titleMain = Instance.new("TextLabel")
titleMain.Size = UDim2.new(1, 0, 0, 70)
titleMain.BackgroundTransparency = 1
titleMain.Text = "🏃 CAMINADORAS"
titleMain.TextColor3 = Color3.fromRGB(255, 255, 100)
titleMain.TextScaled = true
titleMain.Font = Enum.Font.GothamBlack
titleMain.Parent = mainFrame

-- Contenedor de items
local itemsFolder = Instance.new("Frame")
itemsFolder.Size = UDim2.new(1, -20, 1, -90)
itemsFolder.Position = UDim2.new(0, 10, 0, 80)
itemsFolder.BackgroundTransparency = 1
itemsFolder.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 10)
listLayout.Parent = itemsFolder

print("✅ GUI de Caminadoras cargado correctamente")
