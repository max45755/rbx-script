-- MAX TROLL MENU V2 - BY CHADOW22
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local localPlayer = Players.LocalPlayer

-- Éviter les doublons de menus
if CoreGui:FindFirstChild("ChadowTrollMenu") then
    CoreGui.ChadowTrollMenu:Destroy()
end

-- Création du ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ChadowTrollMenu"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- ==========================================
--  1. LOADING SCRIPT (ÉCRAN DE CHARGEMENT)
-- ==========================================
local LoadingFrame = Instance.new("Frame")
LoadingFrame.Name = "LoadingFrame"
LoadingFrame.Size = UDim2.new(0, 200, 0, 80)
LoadingFrame.Position = UDim2.new(0.4, 0, 0.4, 0)
LoadingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
LoadingFrame.BorderSizePixel = 0
LoadingFrame.Parent = ScreenGui

local LoadingCorner = Instance.new("UICorner")
LoadingCorner.CornerRadius = UDim.new(0, 8)
LoadingCorner.Parent = LoadingFrame

local LoadingText = Instance.new("TextLabel")
LoadingText.Size = UDim2.new(1, 0, 0, 40)
LoadingText.BackgroundTransparency = 1
LoadingText.Text = "Loading Script..."
LoadingText.TextColor3 = Color3.fromRGB(0, 255, 150)
LoadingText.TextSize = 14
LoadingText.Font = Enum.Font.SourceSansBold
LoadingText.Parent = LoadingFrame

-- Barre de progression
local BarBackground = Instance.new("Frame")
BarBackground.Size = UDim2.new(0, 160, 0, 8)
BarBackground.Position = UDim2.new(0, 20, 0, 45)
BarBackground.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
BarBackground.BorderSizePixel = 0
BarBackground.Parent = LoadingFrame

local BarCorner = Instance.new("UICorner")
BarCorner.CornerRadius = UDim.new(0, 4)
BarCorner.Parent = BarBackground

local BarProgress = Instance.new("Frame")
BarProgress.Size = UDim2.new(0, 0, 1, 0) -- Commence à 0%
BarProgress.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
BarProgress.BorderSizePixel = 0
BarProgress.Parent = BarBackground

local ProgressCorner = Instance.new("UICorner")
ProgressCorner.CornerRadius = UDim.new(0, 4)
ProgressCorner.Parent = BarProgress

-- Animation du chargement (3 secondes)
for i = 1, 100 do
    BarProgress.Size = UDim2.new(i / 100, 0, 1, 0)
    task.wait(0.03)
end

-- On détruit l'écran de chargement une fois fini
LoadingFrame:Destroy()

-- ==========================================
--  2. FENÊTRE PRINCIPALE (MENU PLUS PETIT)
-- ==========================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 180, 0, 290) -- Taille réduite (plus compacte)
MainFrame.Position = UDim2.new(0.1, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

-- Titre du Menu
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.BorderSizePixel = 0
Title.Text = "CHADOW TROLL MENU"
Title.TextColor3 = Color3.fromRGB(0, 255, 150)
Title.TextSize = 12
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = Title

-- Fonction pour créer des boutons plus petits
local function createTrollButton(text, yPosition)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 150, 0, 28) -- Boutons plus fins
    button.Position = UDim2.new(0, 15, 0, yPosition)
    button.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
    button.Text = text .. " : OFF"
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextSize = 11
    button.Font = Enum.Font.SourceSansBold
    button.BorderSizePixel = 0
    button.Parent = MainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 5)
    corner.Parent = button
    
    return button
end

--- CREATION DES BOUTONS (RÉALIGNÉS) ---
local JumpBtn     = createTrollButton("Infinite Jump", 45)
local NoclipBtn   = createTrollButton("Noclip", 80)
local SpeedBtn    = createTrollButton("Super Speed", 115)
local HighJumpBtn = createTrollButton("Super Jump", 150)
local GravBtn     = createTrollButton("Low Gravity", 185)
local DiscoBtn    = createTrollButton("Disco Mode", 220)

--- SIGNATURE CRÉATEUR EN BAS ---
local Credits = Instance.new("TextLabel")
Credits.Name = "Credits"
Credits.Size = UDim2.new(1, 0, 0, 25)
Credits.Position = UDim2.new(0, 0, 1, -25)
Credits.BackgroundTransparency = 1
Credits.Text = "Created by Chadow22"
Credits.TextColor3 = Color3.fromRGB(120, 120, 120)
Credits.TextSize = 11
Credits.Font = Enum.Font.SourceSansItalic
Credits.Parent = MainFrame


--- LOGIQUE DES FONCTIONNALITÉS ---

-- 1. Infinite Jump
local infJumpActive = false
UserInputService.JumpRequest:Connect(function()
    if infJumpActive then
        local char = localPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)
JumpBtn.MouseButton1Click:Connect(function()
    infJumpActive = not infJumpActive
    JumpBtn.BackgroundColor3 = infJumpActive and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    JumpBtn.Text = "Infinite Jump : " .. (infJumpActive and "ON" or "OFF")
end)

-- 2. Noclip
local noclipActive = false
RunService.Stepped:Connect(function()
    if noclipActive and localPlayer.Character then
        for _, part in ipairs(localPlayer.Character:GetChildren()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)
NoclipBtn.MouseButton1Click:Connect(function()
    noclipActive = not noclipActive
    NoclipBtn.BackgroundColor3 = noclipActive and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    NoclipBtn.Text = "Noclip : " .. (noclipActive and "ON" or "OFF")
    if not noclipActive and localPlayer.Character then
        for _, part in ipairs(localPlayer.Character:GetChildren()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.CanCollide = true end
        end
    end
end)

-- 3. Super Speed
local speedActive = false
SpeedBtn.MouseButton1Click:Connect(function()
    speedActive = not speedActive
    SpeedBtn.BackgroundColor3 = speedActive and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    SpeedBtn.Text = "Super Speed : " .. (speedActive and "ON" or "OFF")
    local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = speedActive and 45 or 16 end
end)

-- 4. Super Jump
local superJumpActive = false
HighJumpBtn.MouseButton1Click:Connect(function()
    superJumpActive = not superJumpActive
    HighJumpBtn.BackgroundColor3 = superJumpActive and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    HighJumpBtn.Text = "Super Jump : " .. (superJumpActive and "ON" or "OFF")
    local hum = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.JumpPower = superJumpActive and 100 or 50 end
end)

-- 5. Low Gravity
local gravityActive = false
GravBtn.MouseButton1Click:Connect(function()
    gravityActive = not gravityActive
    GravBtn.BackgroundColor3 = gravityActive and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    GravBtn.Text = "Low Gravity : " .. (gravityActive and "ON" or "OFF")
    Workspace.Gravity = gravityActive and 35 or 196.2
end)

-- 6. Disco Mode
local discoActive = false
task.spawn(function()
    while true do
        if discoActive and localPlayer.Character then
            for _, part in ipairs(localPlayer.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.BrickColor = BrickColor.random()
                    part.Material = Enum.Material.Neon
                end
            end
        end
        task.wait(0.1)
    end
end)
DiscoBtn.MouseButton1Click:Connect(function()
    discoActive = not discoActive
    DiscoBtn.BackgroundColor3 = discoActive and Color3.fromRGB(40, 180, 40) or Color3.fromRGB(180, 40, 40)
    DiscoBtn.Text = "Disco Mode : " .. (discoActive and "ON" or "OFF")
    if not discoActive and localPlayer.Character then
        for _, part in ipairs(localPlayer.Character:GetChildren()) do
            if part:IsA("BasePart") then part.Material = Enum.Material.Plastic end
        end
    end
end)

-- Reset Handler
localPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    local hum = char:WaitForChild("Humanoid")
    if speedActive then hum.WalkSpeed = 45 end
    if superJumpActive then hum.JumpPower = 100 end
end)
