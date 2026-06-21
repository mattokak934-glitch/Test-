-- Infinite Jump Script for Delta Executor
-- Зеленая кнопка для включения бесконечных прыжков

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local uis = game:GetService("UserInputService")
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 150, 0, 50)
frame.Position = UDim2.new(0, 10, 0.5, -25)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = gui

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -10, 1, -10)
button.Position = UDim2.new(0, 5, 0, 5)
button.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- Зелёная кнопка
button.Text = "Infinite Jump: OFF"
button.TextColor3 = Color3.fromRGB(0, 0, 0)
button.Font = Enum.Font.SourceSansBold
button.TextSize = 16
button.Parent = frame

-- Делаем кнопку красивой
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = button

local enabled = false
local connection = nil

local function toggleInfiniteJump()
    enabled = not enabled
    if enabled then
        button.Text = "Infinite Jump: ON"
        button.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        
        -- Основная логика бесконечных прыжков
        connection = uis.JumpRequest:Connect(function()
            local character = player.Character
            if not character then return end
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.Health > 0 then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    else
        button.Text = "Infinite Jump: OFF"
        button.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        if connection then
            connection:Disconnect()
            connection = nil
        end
    end
end

button.MouseButton1Click:Connect(toggleInfiniteJump)

-- Авто-включение при спавне персонажа
player.CharacterAdded:Connect(function()
    if enabled and connection == nil then
        toggleInfiniteJump() -- перезапускаем
        toggleInfiniteJump() -- включаем заново
    end
end)

print("✅ Скрипт бесконечных прыжков загружен! Нажми на зелёную кнопку.")
