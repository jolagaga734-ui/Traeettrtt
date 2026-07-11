-- Script Solo Robux Falsos + Fake Compras (sin dar objetos)
-- Ejecuta silencioso

local player = game.Players.LocalPlayer
local fakeRobux = 127765

-- Actualiza el dinero visible
local function setFakeRobux()
    if player:FindFirstChild("leaderstats") then
        local stats = player.leaderstats
        local currency = stats:FindFirstChild("Robux") or stats:FindFirstChild("Money") or stats:FindFirstChild("Coins") or stats:FindFirstChild("Cash")
        if currency then
            currency.Value = fakeRobux
        end
    end
end

-- Hook para que las compras parezcan exitosas (aunque no te den el objeto)
local function fakePurchaseSuccess()
    local replicated = game:GetService("ReplicatedStorage")
    
    replicated.DescendantAdded:Connect(function(desc)
        if desc:IsA("RemoteEvent") and (desc.Name:lower():find("buy") or desc.Name:lower():find("purchase") or desc.Name:lower():find("shop") or desc.Name:lower():find("buyitem")) then
            
            -- Intercepta la compra
            desc.OnClientEvent:Connect(function(...)
                -- Muestra como si ya lo compraste
                game:GetService("StarterGui"):SetCore("SendNotification", {
                    Title = "Compra Exitosa";
                    Text = "¡Objeto adquirido!";
                    Duration = 5;
                })
            end)
        end
    end)
end

-- Ejecutar en segundo plano
spawn(function()
    setFakeRobux()
    fakePurchaseSuccess()
    
    while true do
        setFakeRobux()
        wait(2)
    end
end)

-- Evita mensajes de "recarga Robux"
game:GetService("CoreGui").DescendantAdded:Connect(function(g)
    if g:IsA("TextLabel") or g:IsA("TextButton") then
        if g.Text:lower():find("recarga") or g.Text:lower():find("buy robux") or g.Text:lower():find("necesitas") then
            g.Text = "Compra realizada"
            g.Visible = false  -- Oculta mensajes molestos
        end
    end
end)

print("Robux falsos cargados - 127765")