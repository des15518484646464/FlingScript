-- ============================================================
-- 一键天空盒生成器 (输入图片ID直接变天)
-- ============================================================

local Lighting = game:GetService("Lighting")
local Player = game.Players.LocalPlayer

-- 防重复
if Player:WaitForChild("PlayerGui"):FindFirstChild("SkyboxMakerGui") then
    Player.PlayerGui.SkyboxMakerGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "SkyboxMakerGui"
gui.ResetOnSpawn = false
gui.Parent = Player:WaitForChild("PlayerGui")

-- 主窗口
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 260, 0, 140)
frame.Position = UDim2.new(0.5, -130, 0.5, -70)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true -- 可以拖动
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(100, 200, 255)
stroke.Thickness = 1.5
stroke.Parent = frame

-- 标题
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundTransparency = 1
title.Text = "天空盒生成器"
title.TextColor3 = Color3.fromRGB(100, 200, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

-- 输入框
local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(0.9, 0, 0, 35)
textBox.Position = UDim2.new(0.05, 0, 0, 35)
textBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
textBox.TextColor3 = Color3.new(1, 1, 1)
textBox.PlaceholderText = "输入图片纯数字 ID"
textBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
textBox.Font = Enum.Font.Gotham
textBox.TextSize = 12
textBox.Text = ""
textBox.Parent = frame
Instance.new("UICorner", textBox).CornerRadius = UDim.new(0, 6)

-- 应用按钮
local applyBtn = Instance.new("TextButton")
applyBtn.Size = UDim2.new(0.6, 0, 0, 35)
applyBtn.Position = UDim2.new(0.05, 0, 0, 85)
applyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
applyBtn.Text = "应用天空"
applyBtn.TextColor3 = Color3.new(1, 1, 1)
applyBtn.Font = Enum.Font.GothamBold
applyBtn.TextSize = 13
applyBtn.Parent = frame
Instance.new("UICorner", applyBtn).CornerRadius = UDim.new(0, 6)

-- 恢复按钮
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(0.28, 0, 0, 35)
resetBtn.Position = UDim2.new(0.67, 0, 0, 85)
resetBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
resetBtn.Text = "恢复"
resetBtn.TextColor3 = Color3.new(1, 1, 1)
resetBtn.Font = Enum.Font.GothamBold
resetBtn.TextSize = 13
resetBtn.Parent = frame
Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 6)

-- 核心应用逻辑
applyBtn.MouseButton1Click:Connect(function()
    local rawId = textBox.Text
    -- 过滤出纯数字
    local cleanId = rawId:gsub("%D", "")
    
    if cleanId == "" then
        applyBtn.Text = "请输入有效数字！"
        task.wait(1.5)
        applyBtn.Text = "应用天空"
        return
    end
    
    local asset = "rbxassetid://" .. cleanId
    
    -- 删除旧天空
    local oldSky = Lighting:FindFirstChildOfClass("Sky")
    if oldSky then oldSky:Destroy() end
    
    -- 创建新天空
    local sky = Instance.new("Sky")
    sky.SkyboxBk = asset
    sky.SkyboxDn = asset
    sky.SkyboxFt = asset
    sky.SkyboxLf = asset
    sky.SkyboxRt = asset
    sky.SkyboxUp = asset
    sky.Parent = Lighting
    
    applyBtn.Text = "应用成功！"
    applyBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 50)
    task.wait(1.5)
    applyBtn.Text = "应用天空"
    applyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
end)

-- 恢复默认逻辑
resetBtn.MouseButton1Click:Connect(function()
    local oldSky = Lighting:FindFirstChildOfClass("Sky")
    if oldSky then
        oldSky:Destroy()
        resetBtn.Text = "已恢复"
        task.wait(1)
        resetBtn.Text = "恢复"
    end
end)
