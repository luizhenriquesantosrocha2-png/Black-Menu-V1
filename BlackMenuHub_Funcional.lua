--// Serviços e variáveis básicas
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local CoreGui = game:GetService("CoreGui")

--// Função de Notificação
local function notificar(titulo, mensagem, duracao)
    local gui = Instance.new("ScreenGui", CoreGui)
    gui.Name = "NotifyGui"
    local frame = Instance.new("Frame", gui)
    frame.Size = UDim2.new(0, 200, 0, 80)
    frame.Position = UDim2.new(0.5, -100, 0.1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
    frame.BorderSizePixel = 0
    local uicorner = Instance.new("UICorner", frame)
    uicorner.CornerRadius = UDim.new(0, 6)
    local titleLabel = Instance.new("TextLabel", frame)
    titleLabel.Size = UDim2.new(1, 0, 0, 20)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = titulo
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 14
    local messageLabel = Instance.new("TextLabel", frame)
    messageLabel.Size = UDim2.new(1, 0, 0, 60)
    messageLabel.Position = UDim2.new(0, 0, 0, 20)
    messageLabel.BackgroundTransparency = 1
    messageLabel.Text = mensagem
    messageLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    messageLabel.Font = Enum.Font.Gotham
    messageLabel.TextSize = 12
    messageLabel.TextWrapped = true
    task.delay(duracao, function() gui:Destroy() end)
end

--// Black Menu UI
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "BlackMenuUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Enabled = true

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 600, 0, 350)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
local corner = Instance.new("UICorner", MainFrame)
corner.CornerRadius = UDim.new(0, 6)

local MinimizeButton = Instance.new("TextButton", MainFrame)
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -40, 0, 10)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.TextSize = 16
local minCorner = Instance.new("UICorner", MinimizeButton)
minCorner.CornerRadius = UDim.new(0, 4)

local RestoreButton = Instance.new("TextButton", ScreenGui)
RestoreButton.Size = UDim2.new(0, 40, 0, 40)
RestoreButton.Position = UDim2.new(1, -50, 0, 10)
RestoreButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
RestoreButton.Text = "🖥️"
RestoreButton.TextColor3 = Color3.fromRGB(255,255,255)
RestoreButton.Font = Enum.Font.GothamBold
RestoreButton.TextSize = 16
RestoreButton.Visible = false
local restoreCorner = Instance.new("UICorner", RestoreButton)
restoreCorner.CornerRadius = UDim.new(0, 8)

local SideBar = Instance.new("Frame", MainFrame)
SideBar.Size = UDim2.new(0, 160, 1, -40)
SideBar.Position = UDim2.new(0, 0, 0, 40)
SideBar.BackgroundColor3 = Color3.fromRGB(0,0,0)
Instance.new("UICorner", SideBar).CornerRadius = UDim.new(0, 4)

local Title = Instance.new("TextLabel", MainFrame)
Title.Text = "Black Menu"
Title.Size = UDim2.new(1, -50, 0, 30)
Title.Position = UDim2.new(0, 10, 0, 10)
Title.BackgroundTransparency = 1
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left

local tabs = {
    "Combate", "Esp", "Fly"
}
local currentTab = nil
local contentFrames = {}

for i, tabName in ipairs(tabs) do
    local button = Instance.new("TextButton", SideBar)
    button.Size = UDim2.new(1, -10, 0, 30)
    button.Position = UDim2.new(0, 5, 0, ((i - 1) * 35))
    button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    button.Text = tabName
    button.TextColor3 = Color3.fromRGB(200, 200, 200)
    button.Font = Enum.Font.Gotham
    button.TextSize = 14
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 4)

    local ContentFrame = Instance.new("Frame", MainFrame)
    ContentFrame.Size = UDim2.new(1, -170, 1, -50)
    ContentFrame.Position = UDim2.new(0, 170, 0, 40)
    ContentFrame.BackgroundTransparency = 1
    ContentFrame.Visible = false
    local ScrollingFrame = Instance.new("ScrollingFrame", ContentFrame)
    ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
    ScrollingFrame.BackgroundTransparency = 1
    ScrollingFrame.ScrollBarThickness = 5
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    contentFrames[tabName] = ScrollingFrame

    button.MouseButton1Click:Connect(function()
        if currentTab and contentFrames[currentTab] and contentFrames[currentTab].Parent then
            contentFrames[currentTab].Parent.Visible = false
        end
        ContentFrame.Visible = true
        currentTab = tabName
    end)
end

-- Minimize/Restore função
local isMinimized = false
local function toggleMinimize()
    isMinimized = not isMinimized
    MainFrame.Visible = not isMinimized
    RestoreButton.Visible = isMinimized
    notificar("UI", isMinimized and "Minimizado!" or "Restaurado!", 2)
end
MinimizeButton.MouseButton1Click:Connect(toggleMinimize)
RestoreButton.MouseButton1Click:Connect(toggleMinimize)

--------------------------------------------------------------------------------------
-- ABA COMBATE / AIMBOT (funcional!)

local aimbotPC = false
local aimbotMobile = false
local aimFOV = 100
local autoKickHealth = 10
local revistar = false
local roubarInv = false
local teleportKill = false
local autoKick = false
local aimbotTarget = nil

local function getClosestPlayer()
    local closest, shortest = nil, aimFOV
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("Head") then return end
    local mousePos = UserInputService:GetMouseLocation()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
            local pos, visible = Camera:WorldToViewportPoint(p.Character.Head.Position)
            if visible then
                local dist = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                if dist < shortest then
                    shortest = dist
                    closest = p
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    -- Aimbot PC funcional (Right Mouse/Button2)
    if aimbotPC and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = getClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
            aimbotTarget = target
        end
    end
    -- Aimbot Mobile funcional (Left Mouse/Button1)
    if aimbotMobile and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        local target = getClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Character.Head.Position)
            aimbotTarget = target
        end
    end
    -- Auto-Kick funcional
    if autoKick and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        if LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Health <= autoKickHealth then
            LocalPlayer:Kick("Auto-kick: vida abaixo de "..autoKickHealth)
        end
    end
end)

-- Função ESP funcional
local espEnabled = false
local espTags = {}

local function setupESP()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
            if not espTags[p.UserId] then
                local head = p.Character.Head
                local billboard = Instance.new("BillboardGui", head)
                billboard.Name = "ESP_Tag"
                billboard.Size = UDim2.new(0, 120, 0, 20)
                billboard.StudsOffset = Vector3.new(0, 2, 0)
                billboard.AlwaysOnTop = true
                local label = Instance.new("TextLabel", billboard)
                label.Size = UDim2.new(1,0,1,0)
                label.BackgroundTransparency = 1
                label.TextColor3 = Color3.fromRGB(255,0,0)
                label.Font = Enum.Font.GothamBold
                label.TextStrokeTransparency = 0
                label.TextSize = 14
                espTags[p.UserId] = {gui = billboard, label = label, player = p}
                RunService.RenderStepped:Connect(function()
                    if p.Character and p.Character:FindFirstChild("Head") and p.Character:FindFirstChildOfClass("Humanoid") then
                        label.Text = p.Name .. " | HP: " .. math.floor(p.Character:FindFirstChildOfClass("Humanoid").Health)
                    end
                end)
            end
        end
    end
end

local function removeESP()
    for _, t in pairs(espTags) do
        if t.gui then t.gui:Destroy() end
    end
    espTags = {}
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        if espEnabled then setupESP() end
    end)
end)

--------------------------------------------------------------------------------------
-- ABA ESP/VISUAL (funcional!)

local hitboxEnabled = false
local hitboxScaleValue = 5
local originalHitboxes = {}

local function setHitbox(p, scale)
    if not p.Character then return end
    local head = p.Character:FindFirstChild("Head")
    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
    if head and hrp then
        if not originalHitboxes[p] then
            originalHitboxes[p] = {head = head.Size, hrp = hrp.Size}
        end
        head.Size = Vector3.new(scale, scale, scale)
        hrp.Size = Vector3.new(scale*2, scale*2, scale*2)
        head.CanCollide = false
        hrp.CanCollide = false
    end
end

local function restoreHitbox(p)
    if not p.Character then return end
    local head = p.Character:FindFirstChild("Head")
    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
    if head and hrp and originalHitboxes[p] then
        head.Size = originalHitboxes[p].head
        hrp.Size = originalHitboxes[p].hrp
        head.CanCollide = false
        hrp.CanCollide = false
        originalHitboxes[p] = nil
    end
end

RunService.RenderStepped:Connect(function()
    -- Hitbox funcional
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") and p.Character:FindFirstChild("HumanoidRootPart") then
            if hitboxEnabled then
                setHitbox(p, hitboxScaleValue)
            else
                restoreHitbox(p)
            end
        end
    end
    if espEnabled then
        setupESP()
    else
        removeESP()
    end
end)

--------------------------------------------------------------------------------------
-- ABA FLY/VOAR (funcional!)

local flyEnabled = false
local flySpeed = 40
local infiniteJumpEnabled = false
local speedEnabled = false
local walkSpeed = 16
local flyBodyVelocity = nil

function enableFly()
    flyEnabled = true
    notificar("Fly", "Ativado!", 2)
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.Name = "FlyVelocity"
    flyBodyVelocity.MaxForce = Vector3.new(9e9,9e9,9e9)
    flyBodyVelocity.Parent = char.HumanoidRootPart
    RunService.RenderStepped:Connect(function()
        if flyEnabled and flyBodyVelocity and char and char:FindFirstChild("HumanoidRootPart") then
            local direction = Vector3.new()
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then direction = direction + Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then direction = direction - Camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then direction = direction - Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then direction = direction + Camera.CFrame.RightVector end
            flyBodyVelocity.Velocity = direction.Magnitude > 0 and direction.Unit * flySpeed or Vector3.new()
        elseif flyBodyVelocity then
            flyBodyVelocity.Velocity = Vector3.new()
        end
    end)
end
function disableFly()
    flyEnabled = false
    notificar("Fly", "Desativado!", 2)
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local bv = char.HumanoidRootPart:FindFirstChild("FlyVelocity")
        if bv then bv:Destroy() end
    end
end

UserInputService.JumpRequest:Connect(function()
    if infiniteJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

RunService.RenderStepped:Connect(function()
    if speedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = walkSpeed
    elseif LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = 16
    end
end)

--------------------------------------------------------------------------------------
-- BOTÕES E SLIDER DAS ABAS

-- Combate
local combatButtons = {
    {Text = "Aimbot PC", Type = "Toggle"},
    {Text = "Aimbot Mobile", Type = "Toggle"},
    {Text = "Auto Roubar Inventário", Type = "Toggle"},
    {Text = "Revistar Automático", Type = "Toggle"},
    {Text = "Teleporte p/ Kill", Type = "Toggle"},
    {Text = "Auto-Kick Vida", Type = "Toggle"},
    {Text = "Ajustar FOV", Type = "Slider", Value = aimFOV, Min = 20, Max = 300},
}
for i, item in ipairs(combatButtons) do
    if item.Type == "Toggle" then
        local toggle = Instance.new("TextButton", contentFrames["Combate"])
        toggle.Size = UDim2.new(0.85, -10, 0, 30)
        toggle.Position = UDim2.new(0, 5, 0, (i - 1) * 40)
        toggle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        toggle.Text = item.Text
        toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        toggle.Font = Enum.Font.Gotham
        toggle.TextSize = 14
        Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 4)
        local switch = Instance.new("TextButton", contentFrames["Combate"])
        switch.Size = UDim2.new(0.15, -5, 0, 30)
        switch.Position = UDim2.new(0.85, 0, 0, (i - 1) * 40)
        switch.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        switch.Text = ""
        Instance.new("UICorner", switch).CornerRadius = UDim.new(0, 4)
        local enabled = false
        switch.MouseButton1Click:Connect(function()
            enabled = not enabled
            switch.BackgroundColor3 = enabled and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(40, 40, 40)
            if item.Text == "Aimbot PC" then
                aimbotPC = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            elseif item.Text == "Aimbot Mobile" then
                aimbotMobile = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            elseif item.Text == "Auto Roubar Inventário" then
                roubarInv = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            elseif item.Text == "Revistar Automático" then
                revistar = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            elseif item.Text == "Teleporte p/ Kill" then
                teleportKill = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            elseif item.Text == "Auto-Kick Vida" then
                autoKick = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            end
        end)
    elseif item.Type == "Slider" then
        local label = Instance.new("TextLabel", contentFrames["Combate"])
        label.Size = UDim2.new(1, -10, 0, 20)
        label.Position = UDim2.new(0, 5, 0, (i - 1) * 40)
        label.BackgroundTransparency = 1
        label.Text = item.Text .. "  " .. tostring(item.Value)
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.Gotham
        label.TextSize = 14
        label.TextXAlignment = Enum.TextXAlignment.Left
        local slider = Instance.new("TextBox", contentFrames["Combate"])
        slider.Size = UDim2.new(1, -10, 0, 20)
        slider.Position = UDim2.new(0, 5, 0, ((i - 1) * 40) + 20)
        slider.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        slider.Text = tostring(item.Value)
        slider.TextColor3 = Color3.fromRGB(255, 255, 255)
        slider.Font = Enum.Font.Gotham
        slider.TextSize = 14
        Instance.new("UICorner", slider).CornerRadius = UDim.new(0, 4)
        slider.FocusLost:Connect(function(enterPressed)
            if enterPressed then
                local val = tonumber(slider.Text)
                if val and val >= item.Min and val <= item.Max then
                    aimFOV = val
                    label.Text = item.Text .. "  " .. tostring(val)
                    notificar("FOV", "Novo valor: " .. tostring(val), 2)
                else
                    slider.Text = tostring(aimFOV)
                end
            end
        end)
    end
end
contentFrames["Combate"].CanvasSize = UDim2.new(0, 0, 0, #combatButtons * 40)

-- ESP/Visual
local espButtons = {
    {Text = "ESP Ativar", Type = "Toggle"},
    {Text = "Hitbox", Type = "Toggle"},
    {Text = "Tamanho Da Hitbox", Type = "Slider", Value = hitboxScaleValue, Min = 1, Max = 20},
}
for i, item in ipairs(espButtons) do
    if item.Type == "Toggle" then
        local toggle = Instance.new("TextButton", contentFrames["Esp"])
        toggle.Size = UDim2.new(0.85, -10, 0, 30)
        toggle.Position = UDim2.new(0, 5, 0, (i - 1) * 40)
        toggle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        toggle.Text = item.Text
        toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        toggle.Font = Enum.Font.Gotham
        toggle.TextSize = 14
        Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 4)
        local switch = Instance.new("TextButton", contentFrames["Esp"])
        switch.Size = UDim2.new(0.15, -5, 0, 30)
        switch.Position = UDim2.new(0.85, 0, 0, (i - 1) * 40)
        switch.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        switch.Text = ""
        Instance.new("UICorner", switch).CornerRadius = UDim.new(0, 4)
        local enabled = false
        switch.MouseButton1Click:Connect(function()
            enabled = not enabled
            switch.BackgroundColor3 = enabled and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(40, 40, 40)
            if item.Text == "ESP Ativar" then
                espEnabled = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            elseif item.Text == "Hitbox" then
                hitboxEnabled = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            end
        end)
    elseif item.Type == "Slider" then
        local label = Instance.new("TextLabel", contentFrames["Esp"])
        label.Size = UDim2.new(1, -10, 0, 20)
        label.Position = UDim2.new(0, 5, 0, (i - 1) * 40)
        label.BackgroundTransparency = 1
        label.Text = item.Text .. "  " .. tostring(item.Value)
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.Gotham
        label.TextSize = 14
        label.TextXAlignment = Enum.TextXAlignment.Left
        local slider = Instance.new("TextBox", contentFrames["Esp"])
        slider.Size = UDim2.new(1, -10, 0, 20)
        slider.Position = UDim2.new(0, 5, 0, ((i - 1) * 40) + 20)
        slider.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        slider.Text = tostring(item.Value)
        slider.TextColor3 = Color3.fromRGB(255, 255, 255)
        slider.Font = Enum.Font.Gotham
        slider.TextSize = 14
        Instance.new("UICorner", slider).CornerRadius = UDim.new(0, 4)
        slider.FocusLost:Connect(function(enterPressed)
            if enterPressed then
                local val = tonumber(slider.Text)
                if val and val >= item.Min and val <= item.Max then
                    hitboxScaleValue = val
                    label.Text = item.Text .. "  " .. tostring(val)
                    notificar("Hitbox", "Novo valor: " .. tostring(val), 2)
                else
                    slider.Text = tostring(hitboxScaleValue)
                end
            end
        end)
    end
end
contentFrames["Esp"].CanvasSize = UDim2.new(0, 0, 0, #espButtons * 40)

-- Fly/Voar
local voarButtons = {
    {Text = "Fly", Type = "Toggle"},
    {Text = "Infinite Jump", Type = "Toggle"},
    {Text = "Speed", Type = "Toggle"},
    {Text = "Ajustar Velocidade", Type = "Slider", Value = walkSpeed, Min = 16, Max = 100},
}
for i, item in ipairs(voarButtons) do
    if item.Type == "Toggle" then
        local toggle = Instance.new("TextButton", contentFrames["Fly"])
        toggle.Size = UDim2.new(0.85, -10, 0, 30)
        toggle.Position = UDim2.new(0, 5, 0, (i - 1) * 40)
        toggle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        toggle.Text = item.Text
        toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        toggle.Font = Enum.Font.Gotham
        toggle.TextSize = 14
        Instance.new("UICorner", toggle).CornerRadius = UDim.new(0, 4)
        local switch = Instance.new("TextButton", contentFrames["Fly"])
        switch.Size = UDim2.new(0.15, -5, 0, 30)
        switch.Position = UDim2.new(0.85, 0, 0, (i - 1) * 40)
        switch.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        switch.Text = ""
        Instance.new("UICorner", switch).CornerRadius = UDim.new(0, 4)
        local enabled = false
        switch.MouseButton1Click:Connect(function()
            enabled = not enabled
            switch.BackgroundColor3 = enabled and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(40, 40, 40)
            if item.Text == "Fly" then
                if enabled then enableFly() else disableFly() end
            elseif item.Text == "Infinite Jump" then
                infiniteJumpEnabled = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            elseif item.Text == "Speed" then
                speedEnabled = enabled
                notificar(item.Text, enabled and "Ativado!" or "Desativado!", 2)
            end
        end)
    elseif item.Type == "Slider" then
        local label = Instance.new("TextLabel", contentFrames["Fly"])
        label.Size = UDim2.new(1, -10, 0, 20)
        label.Position = UDim2.new(0, 5, 0, (i - 1) * 40)
        label.BackgroundTransparency = 1
        label.Text = item.Text .. "  " .. tostring(item.Value)
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.Gotham
        label.TextSize = 14
        label.TextXAlignment = Enum.TextXAlignment.Left
        local slider = Instance.new("TextBox", contentFrames["Fly"])
        slider.Size = UDim2.new(1, -10, 0, 20)
        slider.Position = UDim2.new(0, 5, 0, ((i - 1) * 40) + 20)
        slider.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        slider.Text = tostring(item.Value)
        slider.TextColor3 = Color3.fromRGB(255, 255, 255)
        slider.Font = Enum.Font.Gotham
        slider.TextSize = 14
        Instance.new("UICorner", slider).CornerRadius = UDim.new(0, 4)
        slider.FocusLost:Connect(function(enterPressed)
            if enterPressed then
                local val = tonumber(slider.Text)
                if val and val >= item.Min and val <= item.Max then
                    walkSpeed = val
                    label.Text = item.Text .. "  " .. tostring(val)
                    notificar(item.Text, "Novo valor: " .. tostring(val), 2)
                else
                    slider.Text = tostring(walkSpeed)
                end
            end
        end)
    end
end
contentFrames["Fly"].CanvasSize = UDim2.new(0, 0, 0, #voarButtons * 40)
