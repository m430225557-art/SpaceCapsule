-- Capsule.lua
local capsule = script.Parent  -- نفترض إن الكبسولة جزء من Model

-- إعداد السرعة
local speed = 50  -- سرعة الحركة

-- وظيفة لتحريك الكبسولة للأمام
local function moveForward()
    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = capsule.CFrame.LookVector * speed
    bodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    bodyVelocity.Parent = capsule

    -- حذف BodyVelocity بعد 1 ثانية عشان ما تتراكمش
    game:GetService("Debris"):AddItem(bodyVelocity, 1)
end

-- مثال: تشغيل الحركة عند الضغط على زر
local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
    player.Chatted:Connect(function(msg)
        if msg:lower() == "fly" then
            moveForward()
        end
    end)
end)
