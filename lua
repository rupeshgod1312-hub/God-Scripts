-- Destroy existing UI if running again to prevent duplicates
if game:GetService("CoreGui"):FindFirstChild("GodScriptUI") then
    game:GetService("CoreGui").GodScriptUI:Destroy()
end

-- Create Main ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GodScriptUI"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Main Window Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 210)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -105)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 8)
FrameCorner.Parent = MainFrame

-- Top Title Bar
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 30)
TitleLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TitleLabel.Text = "  God Script"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleLabel

local SubtitleLabel = Instance.new("TextLabel")
SubtitleLabel.Size = UDim2.new(0, 100, 0, 30)
SubtitleLabel.Position = UDim2.new(1, -110, 0, 0)
SubtitleLabel.BackgroundTransparency = 1
SubtitleLabel.Text = "by God"
SubtitleLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
SubtitleLabel.TextSize = 12
SubtitleLabel.TextXAlignment = Enum.TextXAlignment.Right
SubtitleLabel.Font = Enum.Font.SourceSansItalic
SubtitleLabel.Parent = MainFrame

-- Mobile-Optimized Button Creator
local function createButton(name, position, size, text, callback)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    button.TextColor3 = Color3.fromRGB(240, 240, 240)
    button.TextSize = 14
    button.Font = Enum.Font.SourceSansBold
    button.Text = text
    button.BorderSizePixel = 0
    button.AutoButtonColor = true
    button.ZIndex = 5
    button.Parent = MainFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 5)
    btnCorner.Parent = button
    
    -- Dual-trigger setup ensures mobile taps execute instantly
    local activated = false
    local function trigger()
        if not activated then
            activated = true
            callback()
            task.wait(0.3)
            activated = false
        end
    end
    
    button.MouseButton1Click:Connect(trigger)
    button.TouchTap:Connect(trigger)
    
    return button
end

-- ==================== BUTTON FUNCTIONS ====================

-- 1. Dragon Spawner Button
createButton("DragonSpawner", UDim2.new(0, 15, 0, 45), UDim2.new(0, 135, 0, 45), "Dragon Spawner", function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/MoziIOnTop/pro/refs/heads/main/DragonEastSpawner.lua"))()
    end)
end)

-- 2. 100x Luck Button
createButton("LuckButton", UDim2.new(0, 170, 0, 45), UDim2.new(0, 135, 0, 45), "100x Luck", function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/MoziIOnTop/pro/refs/heads/main/x100Luck.lua"))()
    end)
end)

-- 3. Freeze Trade Button
local freezeActive = false
local freezeBtn
freezeBtn = createButton("FreezeTrade", UDim2.new(0, 15, 0, 105), UDim2.new(0, 290, 0, 35), "Freeze Trade [🔴 OFF]", function()
    freezeActive = not freezeActive
    if freezeActive then
        freezeBtn.Text = "Freeze Trade [🟢 ON]"
        freezeBtn.BackgroundColor3 = Color3.fromRGB(35, 60, 35)
    else
        freezeBtn.Text = "Freeze Trade [🔴 OFF]"
        freezeBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    end
end)

-- 4. Force Accept Button
local acceptActive = false
local acceptBtn
acceptBtn = createButton("ForceAccept", UDim2.new(0, 15, 0, 150), UDim2.new(0, 290, 0, 35), "Force Accept [🔴 OFF]", function()
    acceptActive = not acceptActive
    if acceptActive then
        acceptBtn.Text = "Force Accept [🟢 ON]"
        acceptBtn.BackgroundColor3 = Color3.fromRGB(35, 60, 35)
    else
        acceptBtn.Text = "Force Accept [🔴 OFF]"
        acceptBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    end
end)

