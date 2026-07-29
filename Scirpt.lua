-- // Papi Midnight MMV Hub | Delta Xeno iOS
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Camera = Workspace.CurrentCamera
local isMobile = UserInputService.TouchEnabled
local screenSize = Camera.ViewportSize
local scaleFactor = math.min(screenSize.X / 1080, screenSize.Y / 1920)
local btnH = 50 * scaleFactor
local fontSize = 14 * scaleFactor
local autoFarm = false
local espEnabled = false
local killAll = false
local autoGun = false
local godMode = false
local speedHack = false
local antiStun = false
local aimbotEnabled = false
local bombJump = false
local autoFlick = false
local wallHop = false
local aimbotTarget = nil
local speedValue = 16
local flickAngle = 180
local function createESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local head = player.Character.Head
            local billboard = Instance.new("BillboardGui")
            billboard.Name = "PapiESP"
            billboard.Size = UDim2.new(0, 100, 0, 40)
            billboard.StudsOffset = Vector3.new(0, 2.5, 0)
            billboard.AlwaysOnTop = true
            billboard.Parent = head
            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(1, 0, 1, 0)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.new(1, 1, 1)
            label.TextStrokeTransparency = 0
            label.Font = Enum.Font.GothamBold
            label.TextSize = 12
            label.Text = player.Name
            label.Parent = billboard
        end
    end
end
local function clearESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character and player.Character:FindFirstChild("Head") then
            local esp = player.Character.Head:FindFirstChild("PapiESP")
            if esp then esp:Destroy() end
        end
    end
end
local function farmCoins()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Name == "Coin" and (obj.Position - root.Position).Magnitude < 100 then
            firetouchinterest(root, obj, 0)
            firetouchinterest(root, obj, 1)
        end
    end
end
local function autoCollectGunFunc()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Tool") and obj.Name == "Gun" and (obj.Handle.Position - root.Position).Magnitude < 50 then
            firetouchinterest(root, obj.Handle, 0)
            firetouchinterest(root, obj.Handle, 1)
        end
    end
end
local function killAllFunc()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local knife = LocalPlayer.Backpack:FindFirstChild("Knife") or char:FindFirstChild("Knife")
    if not knife then return end
    knife.Parent = char
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local targetRoot = player.Character.HumanoidRootPart
            local tween = TweenService:Create(char.HumanoidRootPart, TweenInfo.new(0.1), {CFrame = targetRoot.CFrame * CFrame.new(0, 0, 2)})
            tween:Play()
            tween.Completed:Wait()
            wait(0.05)
            knife:Activate()
            wait(0.1)
        end
    end
end
local function enableGodMode()
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then part.CanCollide = false end
    end
end
local function disableGodMode()
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then part.CanCollide = true end
    end
end
local function setSpeed(val)
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then char.Humanoid.WalkSpeed = val end
end
local function antiStunFunc()
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        char.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    end
end
local function getClosestPlayerToCursor()
    local closest = nil
    local shortestDist = 250
    local mousePos = Camera.ViewportSize / 2
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local headPos, onScreen = Camera:WorldToViewportPoint(player.Character.Head.Position)
            if onScreen then
                local dist = (Vector2.new(headPos.X, headPos.Y) - mousePos).Magnitude
                if dist < shortestDist then
                    shortestDist = dist
                    closest = player
                end
            end
        end
    end
    return closest
end
local function aimbotStep()
    if not aimbotEnabled then return end
    aimbotTarget = getClosestPlayerToCursor()
    if aimbotTarget and aimbotTarget.Character and aimbotTarget.Character:FindFirstChild("Head") then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, aimbotTarget.Character.Head.Position)
    end
end
local function bombJumpFunc()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return end
    local bomb = LocalPlayer.Backpack:FindFirstChild("Bomb") or char:FindFirstChild("Bomb")
    if not bomb then return end
    bomb.Parent = char
    bomb:Activate()
    wait(0.1)
    humanoid.Jump = true
    local bv = Instance.new("BodyVelocity")
    bv.Velocity = Vector3.new(0, 150, 0)
    bv.MaxForce = Vector3.new(0, 4000, 0)
    bv.Parent = root
    wait(0.2)
    bv:Destroy()
end
local function autoFlickFunc()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    local newCFrame = root.CFrame * CFrame.Angles(0, math.rad(flickAngle), 0)
    root.CFrame = newCFrame
end
local function wallHopFunc()
    local char = LocalPlayer.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") or not char:FindFirstChild("Humanoid") then return end
    local root = char.HumanoidRootPart
    local humanoid = char.Humanoid
    local rayOrigin = root.Position
    local rayDirection = root.CFrame.LookVector * 5
    local raycastParams = RaycastParams.new()
    raycastParams.FilterDescendantsInstances = {char}
    raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
    local rayResult = Workspace:Raycast(rayOrigin, rayDirection, raycastParams)
    if rayResult then
        humanoid.Jump = true
        local bv = Instance.new("BodyVelocity")
        bv.Velocity = Vector3.new(0, 80, 0)
        bv.MaxForce = Vector3.new(0, 4000, 0)
        bv.Parent = root
        wait(0.15)
        bv:Destroy()
        local bf = Instance.new("BodyForce")
        bf.Force = root.CFrame.LookVector * 2000
        bf.Parent = root
        wait(0.1)
        bf:Destroy()
    end
end
coroutine.wrap(function()
    while wait(0.5) do
        if autoFarm then farmCoins() end
        if autoGun then autoCollectGunFunc() end
        if godMode then enableGodMode() else disableGodMode() end
        if antiStun then antiStunFunc() end
        if speedHack then setSpeed(speedValue) else setSpeed(16) end
        if espEnabled then createESP() else clearESP() end
        if bombJump then bombJumpFunc() wait(1.5) end
        if autoFlick then autoFlickFunc() wait(0.3) end
        if wallHop then wallHopFunc() end
    end
end)()
coroutine.wrap(function()
    while wait() do
        if aimbotEnabled then aimbotStep() end
    end
end)()
coroutine.wrap(function()
    while wait(5) do
        if killAll then killAllFunc() killAll = false end
    end
end)()
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PapiMidnightMMV"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Size = UDim2.new(0, 280 * scaleFactor, 0, 520 * scaleFactor)
MainFrame.Position = UDim2.new(0.5, -140 * scaleFactor, 0.5, -260 * scaleFactor)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Active = true
MainFrame.Draggable = false
local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame
local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(130, 0, 255)
Stroke.Thickness = 2
Stroke.Parent = MainFrame
local DragHandle = Instance.new("Frame")
DragHandle.Parent = MainFrame
DragHandle.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
DragHandle.Size = UDim2.new(1, 0, 0, 55 * scaleFactor)
DragHandle.Active = true
local DragCorner = Instance.new("UICorner")
DragCorner.CornerRadius = UDim.new(0, 12)
DragCorner.Parent = DragHandle
local dragActive = false
local dragStart = nil
local startPos = nil
DragHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragActive = true dragStart = input.Position startPos = MainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragActive then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragActive = false
    end
end)
local Title = Instance.new("TextLabel")
Title.Parent = DragHandle
Title.BackgroundTransparency = 1
Title.Size = UDim2.new(1, 0, 0.55, 0)
Title.Font = Enum.Font.GothamBlack
Title.Text = "PAPI MIDNIGHT"
Title.TextColor3 = Color3.fromRGB(200, 130, 255)
Title.TextSize = 20 * scaleFactor
local SubTitle = Instance.new("TextLabel")
SubTitle.Parent = DragHandle
SubTitle.BackgroundTransparency = 1
SubTitle.Position = UDim2.new(0, 0, 0.55, 0)
SubTitle.Size = UDim2.new(1, 0, 0.35, 0)
SubTitle.Font = Enum.Font.Gotham
SubTitle.Text = "MMV | Delta Xeno iOS"
SubTitle.TextColor3 = Color3.fromRGB(140, 140, 170)
SubTitle.TextSize = 11 * scaleFactor
local ContentFrame = Instance.new("Frame")
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 0, 0.10, 0)
ContentFrame.Size = UDim2.new(1, 0, 0.90, 0)
local function createButton(name, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = ContentFrame
    btn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
    btn.Size = UDim2.new(0.88, 0, 0, btnH)
    btn.Position = UDim2.new(0.06, 0, yPos, 0)
    btn.Font = Enum.Font.GothamBold
    btn.Text = name .. ": OFF"
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextSize = fontSize
    btn.AutoButtonColor = false
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn
    local enabled = false
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.Text = name .. ": " .. (enabled and "ON" or "OFF")
        btn.BackgroundColor3 = enabled and Color3.fromRGB(50, 180, 50) or Color3.fromRGB(180, 50, 50)
        callback(enabled)
    end)
    return btn
end
createButton("AUTO FARM", 0.005, function(s) autoFarm = s end)
createButton("ESP", 0.08, function(s) espEnabled = s end)
createButton("AUTO GUN", 0.155, function(s) autoGun = s end)
createButton("GOD MODE", 0.23, function(s) godMode = s end)
createButton("SPEED HACK", 0.305, function(s) speedHack = s end)
createButton("ANTI STUN", 0.38, function(s) antiStun = s end)
createButton("AIMBOT/ZEN", 0.455, function(s) aimbotEnabled = s end)
createButton("BOMB JUMP", 0.53, function(s) bombJump = s end)
createButton("AUTO FLICK", 0.605, function(s) autoFlick = s end)
createButton("WALL HOP", 0.68, function(s) wallHop = s end)
local KillBtn = Instance.new("TextButton")
KillBtn.Parent = ContentFrame
KillBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
KillBtn.Size = UDim2.new(0.88, 0, 0, btnH)
KillBtn.Position = UDim2.new(0.06, 0, 0.77, 0)
KillBtn.Font = Enum.Font.GothamBold
KillBtn.Text = "KILL ALL"
KillBtn.TextColor3 = Color3.new(1, 1, 1)
KillBtn.TextSize = fontSize
local killCorner = Instance.new("UICorner")
killCorner.CornerRadius = UDim.new(0, 8)
killCorner.Parent = KillBtn
KillBtn.MouseButton1Click:Connect(function()
    killAll = true
    KillBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
    wait(2)
    KillBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
end)
local Footer = Instance.new("TextLabel")
Footer.Parent = ContentFrame
Footer.BackgroundTransparency = 1
Footer.Size = UDim2.new(0.88, 0, 0, 20)
Footer.Position = UDim2.new(0.06, 0, 0.88, 0)
Footer.Font = Enum.Font.Gotham
Footer.Text = "made by papi midnight"
Footer.TextColor3 = Color3.fromRGB(120, 100, 140)
Footer.TextSize = 10 * scaleFactor
pcall(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "Papi Midnight Hub",
        Text = "MMV Script Loaded | Delta Xeno iOS",
        Duration = 5,
    })
end)
print("Papi Midnight MMV Hub - Loaded")
