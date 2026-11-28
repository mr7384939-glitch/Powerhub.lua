-- ==========================================
-- Infinite Hub | v1.0
-- Portal Oficial: PowerHub.lua
-- ==========================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

-- Notificação de inicialização
pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "⚡ Infinite Hub",
        Text = "Script carregado com sucesso! Bem-vindo, " .. LocalPlayer.Name,
        Duration = 5
    })
end)

print("[PowerHub.lua] Infinite Hub v1.0 iniciado com sucesso!")

-- Criação da Interface Básica (ScreenGui)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "InfiniteHubUI"
ScreenGui.ResetOnSpawn = false

-- Proteção para executores
if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = CoreGui
elseif gethui then
    ScreenGui.Parent = gethui()
else
    ScreenGui.Parent = CoreGui
end

-- Janela Principal
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 360, 0, 220)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -110)
MainFrame.BackgroundColor3 = Color3.fromRGB(17, 24, 39)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 15, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "♾️ Infinite Hub | PowerHub.lua"
Title.TextColor3 = Color3.fromRGB(56, 189, 248)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

-- Botão Fechar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -38, 0, 8)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 38, 38)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = MainFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Botão de Exemplo: Aumentar Velocidade (WalkSpeed)
local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Size = UDim2.new(1, -30, 0, 42)
SpeedBtn.Position = UDim2.new(0, 15, 0, 60)
SpeedBtn.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
SpeedBtn.Text = "⚡ Ativar Velocidade Extra (Speed 50)"
SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBtn.Font = Enum.Font.GothamSemibold
SpeedBtn.TextSize = 15
SpeedBtn.Parent = MainFrame

local SpeedCorner = Instance.new("UICorner")
SpeedCorner.CornerRadius = UDim.new(0, 8)
SpeedCorner.Parent = SpeedBtn

SpeedBtn.MouseButton1Click:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 50
        SpeedBtn.Text = "✔ Velocidade Ativada (50)"
        SpeedBtn.BackgroundColor3 = Color3.fromRGB(22, 163, 74)
    end
end)

-- Botão de Exemplo: Super Pulo (JumpPower)
local JumpBtn = Instance.new("TextButton")
JumpBtn.Size = UDim2.new(1, -30, 0, 42)
JumpBtn.Position = UDim2.new(0, 15, 0, 115)
JumpBtn.BackgroundColor3 = Color3.fromRGB(37, 99, 235)
JumpBtn.Text = "🚀 Ativar Super Pulo (Jump 100)"
JumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpBtn.Font = Enum.Font.GothamSemibold
JumpBtn.TextSize = 15
JumpBtn.Parent = MainFrame

local JumpCorner = Instance.new("UICorner")
JumpCorner.CornerRadius = UDim.new(0, 8)
JumpCorner.Parent = JumpBtn

JumpBtn.MouseButton1Click:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.UseJumpPower = true
        LocalPlayer.Character.Humanoid.JumpPower = 100
        JumpBtn.Text = "✔ Super Pulo Ativado (100)"
        JumpBtn.BackgroundColor3 = Color3.fromRGB(22, 163, 74)
    end
end)
