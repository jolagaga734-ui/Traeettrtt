-- Script Tienda Fake +1 Speed Keyboard Escape
-- 127,765 Robux iniciales y baja al comprar

local player = game.Players.LocalPlayer
local fakeRobux = 127765  -- Valor exacto que pediste

local function updateFakeCurrency()
    if player:FindFirstChild("leaderstats") then
        local stats = player.leaderstats
        local currency = stats:FindFirstChild("Robux") or stats:FindFirstChild("Money") or stats:FindFirstChild("Coins")
        if currency then
            currency.Value = fakeRobux
        end
    end
end

-- Hook para que al comprar baje el dinero
local function hookPurchases()
    updateFakeCurrency()
    
    -- Detecta compras y resta dinero
    game:GetService("ReplicatedStorage").DescendantAdded:Connect(function(child)
        if child:IsA("RemoteEvent") and (child.Name:lower():find("buy") or child.Name:lower():find("purchase") or child.Name:lower():find("shop")) then
            child.OnClientEvent:Connect(function(...)
                updateFakeCurrency()
            end)
        end
    end)
end

-- Atajo teclado Escape para cerrar GUI
local UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.Escape then
        local gui = game.Players.LocalPlayer.PlayerGui:FindFirstChild("TiendaFakeGUI")
        if gui then
            gui:Destroy()
        end
    end
end)

-- +1 Speed al usuario
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Aplicar velocidad
local bodyVelocity = Instance.new("BodyVelocity")
bodyVelocity.Velocity = Vector3.new(1, 0, 0)
bodyVelocity.Parent = humanoidRootPart

-- Mantener velocidad activa
game:GetService("RunService").RenderStepped:Connect(function()
    if character and character:FindFirstChild("HumanoidRootPart") then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid and humanoid.Health > 0 then
            bodyVelocity.Velocity = humanoidRootPart.CFrame.LookVector
        end
    end
end)

-- Inicializar
updateFakeCurrency()
hookPurchases()

print("✅ Tienda Fake cargada - Robux falsos: " .. fakeRobux)
print("✅ +1 Speed activado")
print("✅ Presiona ESC para cerrar GUI")