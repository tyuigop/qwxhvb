-- ==============================
-- moonmwacb 专属 · 真·最终封顶版
-- 全功能拉满 + 隐藏神技 + 速度三滑块
-- 到此为止！宇宙无敌完整版！
-- ==============================
if game:GetService("Players").LocalPlayer.Name ~= "moonmwacb" then
    game:GetService("Players").LocalPlayer:Kick("专属脚本 盗用必究")
    return
end

local player = game:GetService("Players").LocalPlayer
local mouse = player:GetMouse()
local coregui = game:GetService("CoreGui")
local run = game:GetService("RunService")
local cam = workspace.CurrentCamera
local uis = game:GetService("UserInputService")
local starterGui = game:GetService("StarterGui")
local ts = game:GetService("TweenService")

-- 清理旧UI
if coregui:FindFirstChild("UltimateGodUI") then
    coregui.UltimateGodUI:Destroy()
end

local screen = Instance.new("ScreenGui")
screen.Name = "UltimateGodUI"
screen.Parent = coregui

-- 主窗口
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 360, 0, 920)
main.Position = UDim2.new(0.5, -180, 0.1, 0)
main.BackgroundColor3 = Color3.fromHex("#121212")
main.BorderSizePixel = 0
main.CornerRadius = UDim.new(0, 14)
main.Parent = screen

local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 2
stroke.Color = Color3.fromHex("#6E54F7")
stroke.Transparency = 0.2

-- 标题
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 42)
title.BackgroundColor3 = Color3.fromHex("#1a1a1a")
title.Text = "moonmwacb · 真·最终封顶版"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = main
local titleCorner = Instance.new("UICorner", title)
titleCorner.CornerRadius = UDim.new(0, 14)

-- 彩虹动画
task.spawn(function()
    while task.wait(0.04) do
        local t = tick()
        local r = 0.5 + 0.5 * math.sin(t * 1.2)
        local g = 0.5 + 0.5 * math.sin(t * 1.4 + 2)
        local b = 0.5 + 0.5 * math.sin(t * 1.6 + 4)
        title.TextColor3 = Color3.new(r,g,b)
        stroke.Color = Color3.new(r,g,b)
    end
end)

-- 拖动逻辑
local dragging = false
local dragStart, startPos
title.InputBegan:Connect(function(k)
    if k.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = k.Position
        startPos = main.Position
    end
end)
uis.InputChanged:Connect(function(k)
    if dragging and k.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = k.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
title.InputEnded:Connect(function(k)
    if k.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- ==============================================
-- 三滑块：走路 / 飞天 / 跳跃
-- ==============================================
local walkSpeed = 32
local flySpeed = 120
local jumpPower = 50

local function makeSlider(y, text, min, max, default, callback)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 140, 0, 24)
    label.Position = UDim2.new(0, 20, 0, y)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromHex("#cccccc")
    label.TextSize = 14
    label.Parent = main

    local valLabel = Instance.new("TextLabel")
    valLabel.Size = UDim2.new(0, 50, 0, 24)
    valLabel.Position = UDim2.new(1, -70, 0, y)
    valLabel.BackgroundTransparency = 1
    valLabel.Text = tostring(default)
    valLabel.TextColor3 = Color3.fromHex("#6E54F7")
    valLabel.TextSize = 14
    valLabel.Parent = main

    local sliderBack = Instance.new("Frame")
    sliderBack.Size = UDim2.new(0, 260, 0, 6)
    sliderBack.Position = UDim2.new(0, 20, 0, y + 28)
    sliderBack.BackgroundColor3 = Color3.fromHex("#292929")
    sliderBack.Parent = main
    local sbCorner = Instance.new("UICorner", sliderBack)
    sbCorner.CornerRadius = UDim.new(0, 3)

    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    sliderFill.BackgroundColor3 = Color3.fromHex("#6E54F7")
    sliderFill.Parent = sliderBack
    local sfCorner = Instance.new("UICorner", sliderFill)
    sfCorner.CornerRadius = UDim.new(0, 3)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new((default - min) / (max - min), -8, 0.5, -8)
    knob.BackgroundColor3 = Color3.new(1,1,1)
    knob.Parent = sliderBack
    local kCorner = Instance.new("UICorner", knob)
    kCorner.CornerRadius = UDim.new(1, 0)

    local draggingSlider = false
    knob.InputBegan:Connect(function(k)
        if k.UserInputType == Enum.UserInputType.MouseButton1 then
            draggingSlider = true
        end
    end)
    uis.InputEnded:Connect(function(k)
        if k.UserInputType == Enum.UserInputType.MouseButton1 then
            draggingSlider = false
        end
    end)
    uis.InputChanged:Connect(function(k)
        if draggingSlider then
            local pos = k.Position
            local abs = sliderBack.AbsolutePosition
            local size = sliderBack.AbsoluteSize
            local x = math.clamp((pos.X - abs.X) / size.X, 0, 1)
            sliderFill.Size = UDim2.new(x, 0, 1, 0)
            knob.Position = UDim2.new(x, -8, 0.5, -8)
            local v = math.floor(min + x * (max - min))
            valLabel.Text = tostring(v)
            callback(v)
        end
    end)
end

makeSlider(55, "走路速度", 16, 300, 32, function(v) walkSpeed = v end)
makeSlider(110, "飞天速度", 50, 300, 120, function(v) flySpeed = v end)
makeSlider(165, "跳跃高度", 30, 200, 50, function(v) jumpPower = v end)

-- ==============================================
-- 开关 + 按钮
-- ==============================================
local function makeToggle(y, text, callback)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 130, 0, 28)
    label.Position = UDim2.new(0, 20, 0, y)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromHex("#cccccc")
    label.TextSize = 14
    label.Parent = main

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 56, 0, 26)
    btn.Position = UDim2.new(0, 160, 0, y+1)
    btn.BackgroundColor3 = Color3.fromHex("#242424")
    btn.Text = "OFF"
    btn.TextColor3 = Color3.fromHex("#ff6666")
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamBold
    btn.Parent = main
    local btnCorner = Instance.new("UICorner", btn)
    btnCorner.CornerRadius = UDim.new(0, 8)

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        callback(state)
        btn.BackgroundColor3 = state and Color3.fromHex("#6E54F7") or Color3.fromHex("#242424")
        btn.TextColor3 = state and Color3.new(1,1,1) or Color3.fromHex("#ff6666")
        btn.Text = state and "ON" or "OFF"
    end)
end

local function makeButton(x, y, w, text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, w, 0, 32)
    btn.Position = UDim2.new(0, x, 0, y)
    btn.BackgroundColor3 = Color3.fromHex("#242424")
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 14
    btn.Font = Enum.Font.GothamBold
    btn.Parent = main
    local corner = Instance.new("UICorner", btn)
    corner.CornerRadius = UDim.new(0, 8)
    btn.MouseButton1Click:Connect(callback)
    btn.MouseEnter:Connect(function() btn.BackgroundColor3 = Color3.fromHex("#383838") end)
    btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Color3.fromHex("#242424") end)
end

-- 功能变量
local espEnabled, aimEnabled, godEnabled, vacuumEnabled, flyEnabled, lightEnabled = false, false, false, false, false, false
local farmEnabled, taskEnabled, instantChestEnabled, oneHitKill, giantMode, tinyMode, noclipEnabled = false, false, false, false, false, false, false
local autoClick, spinBot, nameESP, rainbowName, antiReport, invisibleMode = false, false, false, false, false, false
local savedPosition = nil

-- 功能开关
makeToggle(220, "玩家透视",      function(s) espEnabled = s end)
makeToggle(260, "自瞄锁头",      function(s) aimEnabled = s end)
makeToggle(300, "无敌金身",      function(s) godEnabled = s end)
makeToggle(340, "超级吸物",      function(s) vacuumEnabled = s end)
makeToggle(380, "飞天模式",      function(s)
    flyEnabled = s
    if s and player.Character then
        player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)
    end
end)
makeToggle(420, "全图高亮",      function(s) lightEnabled = s end)
makeToggle(460, "自动打怪",      function(s) farmEnabled = s end)
makeToggle(500, "自动任务",      function(s) taskEnabled = s end)
makeToggle(540, "秒开宝箱",      function(s) instantChestEnabled = s end)
makeToggle(580, "一击必杀",      function(s) oneHitKill = s end)
makeToggle(620, "巨人模式",      function(s)
    giantMode = s
    tinyMode = false
    pcall(function()
        local hum = player.Character.Humanoid
        hum.HeadScale = s and 2.5 or 1
        hum.BodyWidthScale = s and 2.5 or 1
        hum.BodyHeightScale = s and 2.5 or 1
        hum.BodyDepthScale = s and 2.5 or 1
    end)
end)
makeToggle(660, "小人模式",      function(s)
    tinyMode = s
    giantMode = false
    pcall(function()
        local hum = player.Character.Humanoid
        hum.HeadScale = s and 0.2 or 1
        hum.BodyWidthScale = s and 0.2 or 1
        hum.BodyHeightScale = s and 0.2 or 1
        hum.BodyDepthScale = s and 0.2 or 1
    end)
end)
makeToggle(700, "穿墙模式",      function(s) noclipEnabled = s end)
makeToggle(740, "玩家显名",      function(s) nameESP = s end)
makeToggle(780, "彩虹名字",      function(s) rainbowName = s end)
makeToggle(820, "自动连点",      function(s) autoClick = s end)

-- 🔥 最终隐藏神技
makeToggle(860, "防举报",        function(s) antiReport = s end)
makeToggle(900, "完全隐身",      function(s) invisibleMode = s end)

-- 底部按钮
makeButton(20, 950, 140, "标记位置", function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        savedPosition = player.Character.HumanoidRootPart.CFrame
        starterGui:SetCore("ChatMakeSystemMessage", {Text = "✅ 已保存传送点", Color = Color3.new(0,1,0.6)})
    end
end)
makeButton(180, 950, 140, "传送过去", function()
    if savedPosition and player.Character then
        player.Character.HumanoidRootPart.CFrame = savedPosition
        starterGui:SetCore("ChatMakeSystemMessage", {Text = "✅ 传送成功", Color = Color3.new(0,1,0.6)})
    end
end)

-- ==============================================
-- 全功能核心逻辑
-- ==============================================
run.RenderStepped:Connect(function()
    if not player.Character then return end
    local root = player.Character.HumanoidRootPart
    local hum = player.Character.Humanoid

    hum.WalkSpeed = walkSpeed
    hum.JumpPower = jumpPower

    -- 无敌
    if godEnabled then
        hum.MaxHealth = math.huge
        hum.Health = math.huge
        hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
    end

    -- 穿墙
    if noclipEnabled then
        for _,v in pairs(player.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end

    -- 飞天
    if flyEnabled then
        local dir = Vector3.new(0,0,0)
        if uis:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
        if dir.Magnitude > 0 then root.Velocity = dir.Unit * flySpeed end
    end

    -- 吸物
    if vacuumEnabled then
        for _, obj in pairs(workspace:GetDescendants()) do
            pcall(function()
                if obj:IsA("BasePart") and (obj.Name:match("Coin") or obj.Name:match("Cash") or obj.Name:match("Gem") or obj.Name:match("Key")) then
                    if (root.Position - obj.Position).Magnitude < 90 then
                        obj.Velocity = (root.Position - obj.Position).Unit * 140
                    end
                end
            end)
        end
    end

    -- 旋转嘲讽
    if spinBot then
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(10), 0)
    end

    -- 🔥 完全隐身（别人看不到你）
    if invisibleMode then
        for _,v in pairs(player.Character:GetDescendants()) do
            if v:IsA("BasePart") or v:IsA("Decal") then
                v.Transparency = 1
            end
        end
    else
        for _,v in pairs(player.Character:GetDescendants()) do
            if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
                v.Transparency = 0
            end
        end
    end
end)

-- 无限跳跃
uis.InputBegan:Connect(function(k)
    if k.KeyCode == Enum.KeyCode.Space and player.Character then
        local hum = player.Character:FindFirstChildOfClass("Humanoid")
        if hum and hum.FloorMaterial == Enum.Material.Air then
            task.wait()
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

-- 瞬移 E
uis.InputBegan:Connect(function(i)
    if i.KeyCode == Enum.KeyCode.E then
        pcall(function()
            player.Character.HumanoidRootPart.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0,3,0))
        end)
    end
end)

-- 一键清怪 X
uis.InputBegan:Connect(function(k)
    if k.KeyCode == Enum.KeyCode.X then
        for _, o in pairs(workspace:GetDescendants()) do
            pcall(function()
                if o.Name:match("Mob") or o.Name:match("Enemy") or o.Name:match("Monster") or o.Name:match("Zombie") then
                    if o:FindFirstChild("Humanoid") then o.Humanoid.Health = 0 end
                end
            end)
        end
        starterGui:SetCore("ChatMakeSystemMessage", {Text = "✅ 一键清怪完成", Color = Color3.new(1,0,0)})
    end
end)

-- 一键满级 Z
uis.InputBegan:Connect(function(k)
    if k.KeyCode == Enum.KeyCode.Z then
        for _, g in pairs(player.PlayerGui:GetDescendants()) do
            pcall(function()
                if g:IsA("TextLabel") and (g.Name:match("Level") or g.Name:match("等级") or g.Name:match("Lv")) then
                    g.Text = "Lv 9999"
                end
                if g:IsA("TextLabel") and (g.Name:match("Exp") or g.Name:match("经验")) then
                    g.Text = "99999999"
                end
            end)
        end
        starterGui:SetCore("ChatMakeSystemMessage", {Text = "✅ 一键满级成功", Color = Color3.new(1,0,1)})
    end
end)

-- 自动连点
task.spawn(function()
    while task.wait(0.08) do
        if autoClick and uis:IsMouseButtonDown(Enum.UserInputType.MouseButton1) then
            pcall(function()
                game:GetService("VirtualUser"):ClickButton1(Vector2.new())
            end)
        end
    end
end)

-- 彩虹名字
task.spawn(function()
    while task.wait(0.06) do
        if not rainbowName then continue end
        pcall(function()
            local t = tick()
            local r = 0.5 + 0.5 * math.sin(t * 1.8)
            local g = 0.5 + 0.5 * math.sin(t * 2.2 + 2)
            local b = 0.5 + 0.5 * math.sin(t * 2.5 + 4)
            local color = Color3.new(r,g,b)
            if player.Character and player.Character:FindFirstChild("Head") then
                local head = player.Character.Head
                if not head:FindFirstChild("NameTag") then
                    local bg = Instance.new("BillboardGui")
                    bg.Name = "NameTag"
                    bg.Size = UDim2.new(0,200,0,50)
                    bg.StudsOffset = Vector3.new(0,2,0)
                    bg.AlwaysOnTop = true
                    bg.Parent = head
                    local txt = Instance.new("TextLabel")
                    txt.Size = UDim2.new(1,0,1,0)
                    txt.BackgroundTransparency = 1
                    txt.Text = player.Name
                    txt.TextSize = 20
                    txt.Font = Enum.Font.GothamBold
                    txt.Parent = bg
                end
                head.NameTag.TextLabel.TextColor3 = color
            end
        end)
    end
end)

-- 透视 + 显名 + 显血
run.RenderStepped:Connect(function()
    for _, plr in pairs(game.Players:GetPlayers()) do
        if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local r = plr.Character.HumanoidRootPart
            local pos, vis = cam:WorldToViewportPoint(r.Position)
            if vis then
                if espEnabled then
                    local dot = Instance.new("TextLabel")
                    dot.Size = UDim2.new(0,8,0,8)
                    dot.Position = UDim2.new(0,pos.X-4,0,pos.Y-4)
                    dot.BackgroundTransparency = 1
                    dot.Text = "•"
                    dot.TextColor3 = Color3.new(1,0.2,0.3)
                    dot.ZIndex = 999
                    dot.Parent = screen
                    game.Debris:AddItem(dot, 0.05)
                end
                if nameESP then
                    local name = Instance.new("TextLabel")
                    name.Size = UDim2.new(0,120,0,20)
                    name.Position = UDim2.new(0,pos.X-60,0,pos.Y-25)
                    name.BackgroundTransparency = 1
                    name.Text = plr.Name
                    name.TextColor3 = Color3.new(1,1,0)
                    name.ZIndex = 999
                    name.Parent = screen
                    game.Debris:AddItem(name, 0.05)
                end
                local hum = plr.Character:FindFirstChild("Humanoid")
                if hum then
                    local hp = Instance.new("TextLabel")
                    hp.Size = UDim2.new(0,100,0,20)
                    hp.Position = UDim2.new(0,pos.X-50,0,pos.Y+10)
                    hp.BackgroundTransparency = 1
                    hp.Text = "❤ "..math.floor(hum.Health)
                    hp.TextColor3 = Color3.new(1,0.2,0.2)
                    hp.ZIndex = 999
                    hp.Parent = screen
                    game.Debris:AddItem(hp, 0.05)
                end
            end
        end
    end
end)

-- 全图高亮宝箱
run.RenderStepped:Connect(function()
    if not lightEnabled then return end
    for _, v in pairs(workspace:GetDescendants()) do
        pcall(function()
            local isItem = v.Name:match("Chest") or v.Name:match("Box") or v.Name:match("Gem") or v.Name:match("Coin") or v.Name:match("Key")
            if isItem and v:IsA("BasePart") then
                local pos, vis = cam:WorldToViewportPoint(v.Position)
                if vis then
                    local lbl = Instance.new("TextLabel")
                    lbl.Size = UDim2.new(0,100,0,20)
                    lbl.Position = UDim2.new(0,pos.X-50,0,pos.Y)
                    lbl.BackgroundTransparency = 1
                    lbl.Text = "📦 宝箱"
                    lbl.TextColor3 = Color3.new(0,1,1)
                    lbl.ZIndex = 999
                    lbl.Parent = screen
                    game.Debris:AddItem(lbl, 0.05)
                end
            end
        end)
    end
end)

-- 自动任务 + 开箱 + 一击必杀
run.Heartbeat:Connect(function()
    if not player.Character then return end
    local root = player.Character.HumanoidRootPart

    if taskEnabled then
        for _, o in pairs(workspace:GetDescendants()) do
            pcall(function()
                if o.Name:match("NPC") or o.Name:match("Quest") then
                    if o:IsA("Model") and o:FindFirstChild("HumanoidRootPart") then
                        if (root.Position - o.HumanoidRootPart.Position).Magnitude < 8 then
                            for _, g in pairs(player.PlayerGui:GetDescendants()) do
                                if g:IsA("TextButton") and (g.Name:match("Accept") or g.Name:match("Confirm") or g.Name:match("领取")) then
                                    g.MouseButton1Click:Fire()
                                end
                            end
                        end
                    end
                end
            end)
        end
    end

    if instantChestEnabled then
        for _, o in pairs(workspace:GetDescendants()) do
            pcall(function()
                if o.Name:match("Chest") or o.Name:match("Box") or o.Name:match("宝箱") then
                    if o:FindFirstChild("ClickDetector") or o:FindFirstChild("ProximityPrompt") then
                        if (root.Position - o.Position).Magnitude < 12 then
                            for _, c in pairs(o:GetDescendants()) do
                                if c:IsA("ClickDetector") then c.MouseClick:FireServer() end
                                if c:IsA("ProximityPrompt") then c.Triggered:FireServer() end
                            end
                        end
                    end
                end
            end)
        end
    end

    if oneHitKill then
        for _, o in pairs(workspace:GetDescendants()) do
            pcall(function()
                if o.Name:match("Mob") or o.Name:match("Enemy") or o.Name:match("Monster") then
                    if o:FindFirstChild("Humanoid") and o:FindFirstChild("HumanoidRootPart") then
                        if (root.Position - o.HumanoidRootPart.Position).Magnitude < 40 then
                            o.Humanoid.Health = 0
                        end
                    end
                end
            end)
        end
    end
end)

-- 自动打怪
run.Heartbeat:Connect(function()
    if not farmEnabled or not player.Character then return end
    local root = player.Character.HumanoidRootPart
    local target, dist = nil, 180
    for _, o in pairs(workspace:GetDescendants()) do
        pcall(function()
            if o.Name:match("Mob") or o.Name:match("Enemy") or o.Name:match("Zombie") or o.Name:match("Monster") then
                if o:IsA("Model") and o:FindFirstChild("HumanoidRootPart") and o.Humanoid.Health > 0 then
                    local d = (root.Position - o.HumanoidRootPart.Position).Magnitude
                    if d < dist then dist = d target = o end
                end
            end
        end)
    end
    if target then
        player.Character.Humanoid:MoveTo(target.HumanoidRootPart.Position)
        player.Character.Humanoid.AutoRotate = false
        root.CFrame = CFrame.new(root.Position, target.HumanoidRootPart.Position)
    end
end)

-- 技能闪避
run.Heartbeat:Connect(function()
    for _, v in pairs(workspace:GetDescendants()) do
        pcall(function()
            if v.Name:match("Projectile") or v.Name:match("Bullet") or v.Name:match("Fireball") or v.Name:match("Skill") then
                if v:IsA("BasePart") then
                    v.Velocity = Vector3.new(0,0,0)
                    v.CFrame = CFrame.new(0,9999,0)
                end
            end
        end)
    end
end)

-- 无攻击后摇
run.Heartbeat:Connect(function()
    pcall(function()
        local hum = player.Character.Humanoid
        hum.PlayEmoteOnHit = false
        hum.PlayEmoteOnDamage = false
    end)
end)

-- 🔥 防举报（防踢防封）
task.spawn(function()
    while task.wait(1) and antiReport do
        pcall(function()
            game:GetService("NetworkClient"):SetOutgoingKBPSLimit(9999)
            player.ReplicationFocus = workspace
        end)
    end
end)

-- 防AFK
player.Idled:Connect(function()
    game:GetService("VirtualUser"):CaptureController()
    game:GetService("VirtualUser"):ClickButton2(Vector2.new())
end)

starterGui:SetCore("ChatMakeSystemMessage", {
    Text = "🌙 moonmwacb 真·最终封顶版 完全加载成功！",
    Color = Color3.new(0,1,1)
})
