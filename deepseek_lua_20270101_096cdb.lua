--[[ pottasium.gg | GitHub Ready Mobile Lua ]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local S = {
    SilentAim=false, Aimbot=false, Ragebot=false, Triggerbot=false, Translocate=false,
    HitPart="Head", Checks="None", OnScope="",
    ShowFOV=true, FollowGunpoint=false, FollowTarget=false, ShowFill=false,
    Radius=180, Lerp=1.00, FillTrans=0.60, FOVTrans=0.20, Thickness=2, RotationSpeed=90,
    Smoothing=0.10, ReactionTime=0.00,
    VoidSpam=false, VoidHideAmount=0.69, AttackSeconds=0.01,
    SwapWeaponOnEmpty=true, PriorityWeapon="primary", SafeMethod="random pos",
    UndergroundDepth=10, AttackMode="gun", SwapWhen="ammo reserve",
    AutoCrouch=false, SmartTarget=true,
    RapidFire=false, NoMeleeCooldown=false, NoWarthornCooldown=false,
    NoSpread=true, FasterReload=false, NoMuzzle=false, NoRecoil=true,
    AutomaticWeapon=false, ThrowableOptions="None", AlwaysBackstab=false, MoreHealth=false,
    AntiAim=false, AIBotEnabled=false, AIBotFollow=false, AIBotChase=false,
    Fly=false, Noclip=false, SpeedHack=false, InfiniteJump=false, TeamCheck=true, ESP=true,
}
_G.pottasiumSettings = S

local FONT = Enum.Font.Montserrat
local FONT_BOLD = Enum.Font.MontserratBold
local BG = Color3.fromRGB(16,16,18)
local PANEL = Color3.fromRGB(24,24,28)
local BUTTON = Color3.fromRGB(32,32,37)
local DROPDOWN = Color3.fromRGB(30,30,35)
local ACCENT = Color3.fromRGB(60,145,255)
local PURPLE = Color3.fromRGB(85,55,140)
local TEXT = Color3.fromRGB(240,240,240)
local DIM = Color3.fromRGB(145,145,155)

local function getRoot()
    if gethui then local ok,h = pcall(gethui); if ok and h then return h end end
    local ok,cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then return cg end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local function corner(p,r)
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0,r or 5); c.Parent = p
end

-- Prevent duplicate load
if _G.pottasiumLoaded and _G.pottasiumGui then
    pcall(function() _G.pottasiumGui:Destroy() end)
end
_G.pottasiumLoaded = true

local gui = Instance.new("ScreenGui")
gui.Name = "pottasium.gg"
gui.ResetOnSpawn = false
gui.Parent = getRoot()
_G.pottasiumGui = gui

local PowerBtn = Instance.new("TextButton")
PowerBtn.Size = UDim2.new(0,38,0,38)
PowerBtn.Position = UDim2.new(0,10,0,110)
PowerBtn.BackgroundColor3 = PANEL
PowerBtn.Text = "</>"
PowerBtn.TextColor3 = ACCENT
PowerBtn.TextSize = 12
PowerBtn.Font = FONT_BOLD
PowerBtn.Parent = gui
corner(PowerBtn, 8)

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0,560,0,420)
Main.Position = UDim2.new(0.5,-280,0.5,-210)
Main.BackgroundColor3 = BG
Main.Parent = gui
corner(Main, 10)

local uiScale = Instance.new("UIScale")
uiScale.Scale = 0.78
uiScale.Parent = Main

local Header = Instance.new("Frame")
Header.BackgroundTransparency = 1
Header.Size = UDim2.new(1,0,0,34)
Header.Parent = Main

local Name1 = Instance.new("TextLabel")
Name1.BackgroundTransparency = 1; Name1.Text = "pottasium."; Name1.TextSize = 16
Name1.Font = FONT_BOLD; Name1.TextColor3 = TEXT; Name1.TextXAlignment = Enum.TextXAlignment.Left
Name1.Size = UDim2.new(0,90,0,24); Name1.Position = UDim2.new(0,14,0,5); Name1.Parent = Header

local Name2 = Instance.new("TextLabel")
Name2.BackgroundTransparency = 1; Name2.Text = "gg"; Name2.TextSize = 16
Name2.Font = FONT_BOLD; Name2.TextColor3 = ACCENT; Name2.TextXAlignment = Enum.TextXAlignment.Left
Name2.Size = UDim2.new(0,30,0,24); Name2.Position = UDim2.new(0,96,0,5); Name2.Parent = Header

local BlueLine = Instance.new("Frame")
BlueLine.BackgroundColor3 = ACCENT; BlueLine.BorderSizePixel = 0
BlueLine.Size = UDim2.new(0,112,0,2); BlueLine.Position = UDim2.new(0,14,0,29)
BlueLine.Parent = Header; corner(BlueLine, 1)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0,24,0,24); CloseBtn.Position = UDim2.new(1,-32,0,4)
CloseBtn.BackgroundTransparency = 1; CloseBtn.Text = "×"; CloseBtn.TextSize = 18
CloseBtn.TextColor3 = TEXT; CloseBtn.Font = FONT_BOLD; CloseBtn.Parent = Main

local Body = Instance.new("ScrollingFrame")
Body.BackgroundTransparency = 1; Body.BorderSizePixel = 0
Body.ScrollBarThickness = 2; Body.ScrollBarImageColor3 = ACCENT
Body.Position = UDim2.new(0,10,0,38); Body.Size = UDim2.new(1,-20,1,-46)
Body.Parent = Main

local Grid = Instance.new("UIGridLayout")
Grid.CellSize = UDim2.new(0.32,-4,0,390)
Grid.CellPadding = UDim2.new(0,6,0,6)
Grid.SortOrder = Enum.SortOrder.LayoutOrder
Grid.Parent = Body

local function makeCheck(parent, label, key, yPos)
    local box = Instance.new("TextButton")
    box.AutoButtonColor = false
    box.BackgroundColor3 = S[key] and ACCENT or Color3.fromRGB(55,55,60)
    box.Text = ""
    box.Size = UDim2.new(0,12,0,12)
    box.Position = UDim2.new(0,4,0,yPos+2)
    box.Parent = parent
    corner(box, 2)

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1; lbl.Text = label; lbl.TextSize = 10
    lbl.Font = FONT; lbl.TextColor3 = TEXT; lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Size = UDim2.new(1,-24,0,16); lbl.Position = UDim2.new(0,22,0,yPos)
    lbl.Parent = parent

    box.Activated:Connect(function()
        S[key] = not S[key]
        box.BackgroundColor3 = S[key] and ACCENT or Color3.fromRGB(55,55,60)
    end)
end

local function makeDropdown(parent, label, key, options, yPos)
    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1; lbl.Text = label; lbl.TextSize = 10
    lbl.Font = FONT; lbl.TextColor3 = TEXT; lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Size = UDim2.new(1,0,0,14); lbl.Position = UDim2.new(0,4,0,yPos); lbl.Parent = parent

    local btn = Instance.new("TextButton")
    btn.AutoButtonColor = false; btn.BackgroundColor3 = DROPDOWN
    btn.Text = "  " .. tostring(S[key]); btn.TextSize = 10; btn.Font = FONT
    btn.TextColor3 = TEXT; btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Size = UDim2.new(1,-8,0,18); btn.Position = UDim2.new(0,4,0,yPos+15)
    btn.Parent = parent; corner(btn, 3)

    local idx = 1
    for i, v in ipairs(options) do if v == S[key] then idx = i break end end
    btn.Activated:Connect(function()
        idx = idx % #options + 1
        S[key] = options[idx]
        btn.Text = "  " .. tostring(S[key])
    end)
end

local function makeSlider(parent, label, key, minV, maxV, yPos, suffix)
    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1; lbl.Text = label; lbl.TextSize = 10
    lbl.Font = FONT; lbl.TextColor3 = TEXT; lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Size = UDim2.new(0.6,0,0,14); lbl.Position = UDim2.new(0,4,0,yPos); lbl.Parent = parent

    local val = Instance.new("TextLabel")
    val.BackgroundTransparency = 1; val.Text = tostring(S[key]) .. (suffix or ""); val.TextSize = 10
    val.Font = FONT; val.TextColor3 = TEXT; val.TextXAlignment = Enum.TextXAlignment.Right
    val.Size = UDim2.new(0.35,0,0,14); val.Position = UDim2.new(0.65,0,0,yPos); val.Parent = parent

    local bar = Instance.new("Frame")
    bar.BackgroundColor3 = BUTTON; bar.Size = UDim2.new(1,-8,0,4)
    bar.Position = UDim2.new(0,4,0,yPos+16); bar.Parent = parent; corner(bar, 2)

    local rel = math.clamp((S[key]-minV)/math.max(maxV-minV, 0.001), 0, 1)
    local fill = Instance.new("Frame")
    fill.BackgroundColor3 = Color3.fromRGB(200,200,210); fill.Size = UDim2.new(rel,0,1,0)
    fill.Parent = bar; corner(fill, 2)

    local knob = Instance.new("Frame")
    knob.BackgroundColor3 = Color3.new(1,1,1); knob.Size = UDim2.new(0,8,0,8)
    knob.Position = UDim2.new(rel,-4,0.5,-4); knob.Parent = bar; corner(knob, 4)

    local hit = Instance.new("TextButton")
    hit.BackgroundTransparency = 1; hit.Size = UDim2.new(1,0,0,22)
    hit.Position = UDim2.new(0,0,0,yPos+10); hit.Text = ""; hit.Parent = parent

    local dragging = false
    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local r = math.clamp((i.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
            local v = minV + (maxV - minV) * r
            S[key] = math.floor(v * 100) / 100
            fill.Size = UDim2.new(r,0,1,0)
            knob.Position = UDim2.new(r,-4,0.5,-4)
            val.Text = tostring(S[key]) .. (suffix or "")
        end
    end)
end

local function makeCard(order, header, buildFn)
    local card = Instance.new("Frame")
    card.BackgroundColor3 = PANEL; card.LayoutOrder = order; card.Parent = Body; corner(card, 6)

    local hdr = Instance.new("TextLabel")
    hdr.BackgroundTransparency = 1; hdr.Text = header; hdr.TextSize = 10
    hdr.Font = FONT_BOLD; hdr.TextColor3 = DIM; hdr.TextXAlignment = Enum.TextXAlignment.Center
    hdr.Size = UDim2.new(1,0,0,18); hdr.Parent = card

    local c = Instance.new("Frame")
    c.BackgroundTransparency = 1; c.Size = UDim2.new(1,-8,1,-22)
    c.Position = UDim2.new(0,4,0,20); c.Parent = card
    buildFn(c)
end

makeCard(1, "silent aim", function(c)
    makeCheck(c, "enable", "SilentAim", 2)
    makeDropdown(c, "hit part", "HitPart", {"Head","Torso","HumanoidRootPart","Random"}, 24)
    makeDropdown(c, "checks", "Checks", {"None","Team","Wall","Vis"}, 62)
    makeCheck(c, "show fov", "ShowFOV", 100)
    makeCheck(c, "follow gunpoint", "FollowGunpoint", 122)
    makeCheck(c, "show fill", "ShowFill", 144)
    makeSlider(c, "radius", "Radius", 0, 360, 164, "px")
    makeSlider(c, "lerp", "Lerp", 0, 1, 194, "")
    makeSlider(c, "thickness", "Thickness", 1, 10, 224, "")
end)

makeCard(2, "aimbot", function(c)
    makeCheck(c, "enable", "Aimbot", 2)
    makeDropdown(c, "hit part", "HitPart", {"Head","Torso","Random"}, 24)
    makeSlider(c, "rotation speed", "RotationSpeed", 0, 360, 62, "")
    makeSlider(c, "smoothing", "Smoothing", 0, 1, 92, "")
    makeSlider(c, "reaction time", "ReactionTime", 0, 1, 122, "")
end)

makeCard(3, "ragebot", function(c)
    makeCheck(c, "enable", "Ragebot", 2)
    makeCheck(c, "void spam", "VoidSpam", 24)
    makeSlider(c, "void hide amount", "VoidHideAmount", 0, 2, 46, "s")
    makeSlider(c, "attack seconds", "AttackSeconds", 0, 0.5, 76, "s")
    makeCheck(c, "swap weapon on empty", "SwapWeaponOnEmpty", 106)
    makeDropdown(c, "priority weapon", "PriorityWeapon", {"primary","secondary","melee"}, 126)
    makeDropdown(c, "safe method", "SafeMethod", {"random pos","underground","off"}, 164)
    makeSlider(c, "underground depth", "UndergroundDepth", 0, 50, 202, "studs")
    makeCheck(c, "auto crouch", "AutoCrouch", 232)
    makeCheck(c, "smart target (ffa)", "SmartTarget", 254)
end)

makeCard(4, "weapons", function(c)
    makeCheck(c, "rapid fire", "RapidFire", 2)
    makeCheck(c, "remove melee cooldown", "NoMeleeCooldown", 24)
    makeCheck(c, "remove warhorn cooldown", "NoWarthornCooldown", 46)
    makeCheck(c, "no spread", "NoSpread", 68)
    makeCheck(c, "faster reload", "FasterReload", 90)
    makeCheck(c, "no muzzle", "NoMuzzle", 112)
    makeCheck(c, "no recoil", "NoRecoil", 134)
    makeCheck(c, "automatic weapon", "AutomaticWeapon", 156)
    makeCheck(c, "always backstab", "AlwaysBackstab", 178)
    makeCheck(c, "more health", "MoreHealth", 200)
end)

makeCard(5, "ai bot", function(c)
    makeCheck(c, "enable", "AIBotEnabled", 2)
    makeCheck(c, "follow", "AIBotFollow", 24)
    makeCheck(c, "chase", "AIBotChase", 46)
    makeCheck(c, "anti aim", "AntiAim", 68)
    makeCheck(c, "translocate", "Translocate", 90)
end)

local active = true
local function setPower(state)
    active = state
    Main.Visible = state
    PowerBtn.TextColor3 = state and ACCENT or DIM
end
PowerBtn.Activated:Connect(function() setPower(not active) end)
CloseBtn.Activated:Connect(function() Main.Visible = false end)

Grid.Changed:Connect(function()
    Body.CanvasSize = UDim2.new(0,0,0,Grid.AbsoluteContentSize.Y + 20)
end)
Body.CanvasSize = UDim2.new(0,0,0,Grid.AbsoluteContentSize.Y + 20)

local drag, start, spos
Header.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        drag = true; start = i.Position; spos = Main.Position
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end
end)
UserInputService.InputChanged:Connect(function(i)
    if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - start
        Main.Position = UDim2.new(spos.X.Scale, spos.X.Offset+d.X, spos.Y.Scale, spos.Y.Offset+d.Y)
    end
end)

-- Target & Movement Loop
local function getTarget()
    local best, bestD = nil, S.Radius
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and not (S.TeamCheck and p.Team == LocalPlayer.Team) then
            local part = p.Character:FindFirstChild(S.HitPart) or p.Character:FindFirstChild("Head")
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if part and hum and hum.Health > 0 then
                local pos, on = Camera:WorldToViewportPoint(part.Position)
                if on then
                    local d = (Vector2.new(pos.X,pos.Y) - center).Magnitude
                    if d < bestD then bestD = d; best = part end
                end
            end
        end
    end
    return best
end

local function getNearestEnemy()
    local closest, dist = nil, math.huge
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and not (S.TeamCheck and p.Team == LocalPlayer.Team) then
            local thrp = p.Character:FindFirstChild("HumanoidRootPart")
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if thrp and hum and hum.Health > 0 then
                local d = (thrp.Position - hrp.Position).Magnitude
                if d < dist then dist = d; closest = thrp end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    if S.Aimbot or S.SilentAim or S.Ragebot then
        local t = getTarget()
        if t then
            local lerp = math.clamp(S.Lerp, 0.01, 1)
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, t.Position), lerp)
            if S.Ragebot then
                local char = LocalPlayer.Character
                local tool = char and char:FindFirstChildOfClass("Tool")
                if tool then pcall(function() tool:Activate() end) end
            end
        end
    end

    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = S.SpeedHack and 32 or 16 end
    if S.Noclip then
        for _,p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
    if S.Fly and hrp then
        hrp.Velocity = Vector3.new(0, 50, 0)
    end
    if S.AIBotEnabled and hrp and hum then
        local target = getNearestEnemy()
        if target then
            local myPos, tPos = hrp.Position, target.Position
            local dir = tPos - myPos
            if S.AIBotFollow and dir.Magnitude > 12 then
                hum:MoveTo(myPos + dir.Unit * 12)
            elseif S.AIBotChase then
                hum:MoveTo(tPos)
            end
            hrp.CFrame = CFrame.new(myPos, Vector3.new(tPos.X, myPos.Y, tPos.Z))
        end
    end
end)