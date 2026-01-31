-- Название: Sausage Roll Sentinel (Chams Edition)
-- Описание: Делает врагов похожими на сосиску в тесте

local SausageChams = {
    enabled = true,
    sausageColor = {1, 0.4, 0.4}, -- Розовый (сосиска)
    doughColor = {1, 0.8, 0.4},    -- Золотистый (тесто)
    transparency = 0.5
}

function ApplySausageVisuals(player)
    -- Проверяем, существует ли персонаж
    if player and player.Character then
        for _, part in pairs(player.Character:GetChildren()) do
            if part:IsA("BasePart") then
                -- Создаем эффект "Чамса" (Highlight или Adornment)
                local chams = part:FindFirstChild("SausageEffect") or Instance.new("BoxHandleAdornment")
                chams.Name = "SausageEffect"
                chams.Adornee = part
                chams.AlwaysOnTop = true -- Видимость сквозь стены
                chams.ZLayer = 10
                
                -- Логика раскраски: тело - сосиска, броня - тесто
                if part.Name == "Torso" or part.Name == "Head" then
                    chams.Color3 = Color3.new(unpack(SausageChams.sausageColor))
                else
                    chams.Color3 = Color3.new(unpack(SausageChams.doughColor))
                end
                
                chams.Transparency = SausageChams.transparency
                chams.Size = part.Size + Vector3.new(0.1, 0.1, 0.1) -- Чуть больше оригинала
                chams.Parent = part
            end
        end
    end
end

-- Цикл обновления (муляж)
print("--- [Sausage Roll Chams Activated] ---")
print("Статус: Тесто поднимается, сосиска греется...")

-- В реальном чите здесь был бы хук на отрисовку (RenderStepped)
