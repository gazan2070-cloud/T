-- // Сервисы Roblox
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

-- // Локальный игрок
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- // GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui
screenGui.Name = "TeleportGUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- // ГЛАВНАЯ КНОПКА ОТКРЫТИЯ МЕНЮ (МАЛЕНЬКАЯ ИКОНКА)
local menuToggle = Instance.new("ImageButton")
menuToggle.Parent = screenGui
menuToggle.Size = UDim2.new(0, 55, 0, 55)
menuToggle.Position = UDim2.new(0.85, 0, 0.85, 0)
menuToggle.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
menuToggle.BackgroundTransparency = 0.2
menuToggle.BorderSizePixel = 0
menuToggle.Image = "rbxassetid://5326978680"
menuToggle.ZIndex = 20
menuToggle.ImageColor3 = Color3.fromRGB(255, 255, 255)

local menuIcon = Instance.new("TextLabel")
menuIcon.Parent = menuToggle
menuIcon.Size = UDim2.new(1, 0, 1, 0)
menuIcon.Text = "⚡"
menuIcon.TextColor3 = Color3.new(1, 1, 1)
menuIcon.TextScaled = true
menuIcon.Font = Enum.Font.GothamBold
menuIcon.BackgroundTransparency = 1
menuIcon.ZIndex = 21

-- // ОСНОВНАЯ ПАНЕЛЬ МЕНЮ
local menuPanel = Instance.new("Frame")
menuPanel.Parent = screenGui
menuPanel.Size = UDim2.new(0, 280, 0, 200)
menuPanel.Position = UDim2.new(0.85, -225, 0.85, -210)
menuPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
menuPanel.BackgroundTransparency = 0.1
menuPanel.BorderSizePixel = 0
menuPanel.Visible = false
menuPanel.ZIndex = 19

-- СКРУГЛЕНИЕ УГЛОВ ПАНЕЛИ
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = menuPanel

-- // ЗАГОЛОВОК
local title = Instance.new("TextLabel")
title.Parent = menuPanel
title.Size = UDim2.new(1, -20, 0, 30)
title.Position = UDim2.new(0, 10, 0, 10)
title.Text = "⚡ ТЕЛЕПОРТ МЕНЮ"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.BackgroundTransparency = 1
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 20

-- ЛИНИЯ РАЗДЕЛИТЕЛЬ
local divider = Instance.new("Frame")
divider.Parent = menuPanel
divider.Size = UDim2.new(1, -20, 0, 2)
divider.Position = UDim2.new(0, 10, 0, 45)
divider.BackgroundColor3 = Color3.fromRGB(0, 180, 255)
divider.BorderSizePixel = 0
divider.ZIndex = 20

-- // СТАТУС ТЕКСТ
local statusText = Instance.new("TextLabel")
statusText.Parent = menuPanel
statusText.Size = UDim2.new(1, -20, 0, 25)
statusText.Position = UDim2.new(0, 10, 0, 60)
statusText.Text = "СТАТУС: ВЫКЛЮЧЕН 🔴"
statusText.TextColor3 = Color3.fromRGB(255, 100, 100)
statusText.TextSize = 14
statusText.Font = Enum.Font.GothamSemibold
statusText.BackgroundTransparency = 1
statusText.TextXAlignment = Enum.TextXAlignment.Left
statusText.ZIndex = 20

-- // КНОПКА ВКЛ/ВЫКЛ
local toggleButton = Instance.new("TextButton")
toggleButton.Parent = menuPanel
toggleButton.Size = UDim2.new(0, 200, 0, 40)
toggleButton.Position = UDim2.new(0.5, -100, 0, 95)
toggleButton.Text = "ВКЛЮЧИТЬ ТЕЛЕПОРТ"
toggleButton.TextColor3 = Color3.new(1, 1, 1)
toggleButton.TextSize = 16
toggleButton.Font = Enum.Font.GothamBold
toggleButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
toggleButton.BorderSizePixel = 0
toggleButton.ZIndex = 20

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 8)
buttonCorner.Parent = toggleButton

-- // ИНФО ТЕКСТ
local infoText = Instance.new("TextLabel")
infoText.Parent = menuPanel
infoText.Size = UDim2.new(1, -20, 0, 20)
infoText.Position = UDim2.new(0, 10, 0, 150)
infoText.Text = "👆 Тапни на мир для телепорта"
infoText.TextColor3 = Color3.fromRGB(150, 150, 150)
infoText.TextSize = 12
infoText.Font = Enum.Font.Gotham
infoText.BackgroundTransparency = 1
infoText.TextXAlignment = Enum.TextXAlignment.Left
infoText.ZIndex = 20

-- // ПЕРЕМЕННЫЕ
local isTeleportEnabled = false
local lastTeleport = 0
local cooldown = 0.3

-- // ПОЛУЧИТЬ КОРНЕВУЮ ЧАСТЬ
local function getRoot(char)
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
end

-- // ПОЛУЧИТЬ HUMANOD
local function getHumanoid(char)
    if not char then return nil end
    return char:FindFirstChildOfClass("Humanoid")
end

-- // МГНОВЕННЫЙ ТЕЛЕПОРТ
local function InstantTeleport(worldPosition)
    if not isTeleportEnabled then return end
    if tick() - lastTeleport < cooldown then return end
    
    local char = player.Character
    if not char then return end
    
    local root = getRoot(char)
    local humanoid = getHumanoid(char)
    
    if not root or not humanoid then return end
    if humanoid.Health <= 0 then return end
    
    lastTeleport = tick()
    
    local targetPos = Vector3.new(worldPosition.X, worldPosition.Y + 3, worldPosition.Z)
    
    -- МГНОВЕННОЕ ПЕРЕМЕЩЕНИЕ
    root.CFrame = CFrame.new(targetPos)
    
    -- ЭФФЕКТ ПОЯВЛЕНИЯ
    local particles = Instance.new("ParticleEmitter")
    particles.Parent = root
    particles.Rate = 500
    particles.Lifetime = NumberRange.new(0.2, 0.4)
    particles.SpreadAngle = Vector2.new(360, 360)
    particles.VelocityInheritance = 0
    particles.Texture = "rbxassetid://2784474993"
    particles.Color = ColorSequence.new(Color3.fromRGB(0, 255, 255))
    particles.Transparency = NumberSequence.new(0, 1)
    particles.Size = NumberSequence.new(4, 0)
    particles:Emit(30)
    
    task.delay(0.5, function()
        particles:Destroy()
    end)
    
    -- ЗВУК ТЕЛЕПОРТА
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://9120386436"
    sound.Volume = 0.3
    sound.Parent = root
    sound:Play()
    task.delay(0.5, function()
        sound:Destroy()
    end)
end

-- // ОБНОВЛЕНИЕ UI
local function UpdateUI()
    if isTeleportEnabled then
        statusText.Text = "СТАТУС: ВКЛЮЧЕН 🟢"
        statusText.TextColor3 = Color3.fromRGB(100, 255, 100)
        toggleButton.Text = "ВЫКЛЮЧИТЬ ТЕЛЕПОРТ"
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        infoText.Text = "👆 Тапни на мир для телепорта"
    else
        statusText.Text = "СТАТУС: ВЫКЛЮЧЕН 🔴"
        statusText.TextColor3 = Color3.fromRGB(255, 100, 100)
        toggleButton.Text = "ВКЛЮЧИТЬ ТЕЛЕПОРТ"
        toggleButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        infoText.Text = "⚡ Телепорт отключён"
    end
end

-- // ПЕРЕКЛЮЧЕНИЕ ТЕЛЕПОРТА
local function ToggleTeleport()
    isTeleportEnabled = not isTeleportEnabled
    UpdateUI()
    print(isTeleportEnabled and "🟢 ТЕЛЕПОРТ ВКЛЮЧЕН" or "🔴 ТЕЛЕПОРТ ВЫКЛЮЧЕН")
end

-- // ОТКРЫТИЕ/ЗАКРЫТИЕ МЕНЮ
local function ToggleMenu()
    menuPanel.Visible = not menuPanel.Visible
end

-- // ОБРАБОТЧИКИ КНОПОК
menuToggle.MouseButton1Click:Connect(ToggleMenu)
toggleButton.MouseButton1Click:Connect(ToggleTeleport)

-- // ОБРАБОТЧИК КЛИКОВ ПО ЭКРАНУ
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    
    -- ЗАКРЫТИЕ МЕНЮ ПО ESC
    if input.KeyCode == Enum.KeyCode.Escape then
        menuPanel.Visible = false
        return
    end
    
    -- ТЕЛЕПОРТ ПО КЛИКУ
    if input.UserInputType == Enum.UserInputType.MouseButton1 and isTeleportEnabled then
        local mouse = player:GetMouse()
        if mouse and mouse.Hit then
            -- ИГНОРИРУЕМ КЛИКИ ПО GUI
            if mouse.Target and mouse.Target:IsDescendantOf(screenGui) then
                return
            end
            InstantTeleport(mouse.Hit.Position)
        end
    end
end)

-- // МОБИЛЬНЫЙ ТАЧ
UserInputService.TouchStarted:Connect(function(input, processed)
    if processed then return end
    if not isTeleportEnabled then return end
    
    local touchPos = input.Position
    local camera = Workspace.CurrentCamera
    local ray = camera:ViewportPointToRay(touchPos.X, touchPos.Y, 0)
    
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
    raycastParams.FilterDescendantsInstances = {player.Character}
    
    local rayResult = Workspace:Raycast(ray.Origin, ray.Direction * 1000, raycastParams)
    
    if rayResult then
        InstantTeleport(rayResult.Position)
    end
end)

-- // ПРИ ПОЯВЛЕНИИ ПЕРСОНАЖА
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    task.wait(0.5)
end)

-- // НАЧАЛЬНОЕ СОСТОЯНИЕ
UpdateUI()

print("⚡ ТЕЛЕПОРТ МЕНЮ ЗАГРУЖЕНО!")
print("📱 Нажми иконку ⚡ в правом нижнем углу")
