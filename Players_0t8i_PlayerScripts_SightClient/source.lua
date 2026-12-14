-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local Color3_fromRGB_ret = Color3.fromRGB(255, 220, 90);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 150, 50);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 60, 60);
local u1 = ReplicatedStorage:WaitForChild("Sounds"):WaitForChild("Heartbeat"):Clone();
u1.Volume = 0;
u1.Looped = true;
u1.Parent = SoundService;
local LocalPlayer = Players.LocalPlayer;
local u2 = "Sight" .. LocalPlayer.UserId;
local u3 = {};

local function makeMeter(p4: userdata) -- Line: 42
    -- upvalues: Color3_fromRGB_ret (copy), LocalPlayer (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "SightMeter";
    BillboardGui.Size = UDim2.fromOffset(74, 24);
    BillboardGui.StudsOffset = Vector3.new(0, 3.5, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.MaxDistance = 150;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Enabled = false;
    BillboardGui.ResetOnSpawn = false;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Size = UDim2.fromOffset(24, 24);
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Font = Enum.Font.GothamBold;
    TextLabel.TextSize = 18;
    TextLabel.Text = "👁";
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Parent = BillboardGui;
    local Frame = Instance.new("Frame");
    Frame.Position = UDim2.fromOffset(26, 8);
    Frame.Size = UDim2.fromOffset(46, 8);
    Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20);
    Frame.BackgroundTransparency = 0.25;
    Frame.BorderSizePixel = 0;
    Frame.Parent = BillboardGui;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Size = UDim2.fromScale(0, 1);
    Frame2.BackgroundColor3 = Color3_fromRGB_ret;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    UICorner:Clone().Parent = Frame2;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3.new(0, 0, 0);
    UIStroke.Transparency = 0.4;
    UIStroke.Parent = Frame;
    BillboardGui.Parent = LocalPlayer:WaitForChild("PlayerGui");

    return {
        shown = 0,
        model = p4,
        gui = BillboardGui,
        fill = Frame2,
        eye = TextLabel
    };
end;

local function watch(p5: userdata) -- Line: 84
    -- upvalues: u3 (copy), makeMeter (copy)
    local function add(p6: userdata) -- Line: 85
        -- upvalues: u3 (ref), makeMeter (ref)
        if p6:IsA("Model") and not u3[p6] then
            u3[p6] = makeMeter(p6);
        end;
    end;

    for _, child in p5:GetChildren() do
        if child:IsA("Model") and not u3[child] then
            u3[child] = makeMeter(child);
        end;
    end;

    p5.ChildAdded:Connect(add);
    p5.ChildRemoved:Connect(function(p7) -- Line: 94
        -- upvalues: u3 (ref)
        local v8 = u3[p7];

        if v8 then
            v8.gui:Destroy();
            u3[p7] = nil;
        end;
    end);
end;

local u9 = { 0.12, 0.5 };
local u10 = { 0.85, 1.45 };
local u11 = 0;

for _, v in { "Npcs", "Guards", "Police" } do
    task.spawn(function() -- Line: 104
        -- upvalues: watch (copy), v (copy)
        watch(workspace:WaitForChild(v));
    end);
end;

RunService.RenderStepped:Connect(function(p12) -- Line: 109
    -- upvalues: u3 (copy), u2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), u11 (ref), u1 (copy), u9 (copy), u10 (copy)
    local v13 = 0;

    for i, v in u3 do
        local v14 = i:FindFirstChildOfClass("Humanoid");
        local v15 = i:GetAttribute("KnockedOutUntil") ~= nil and true or (not v14 or v14.Health <= 0);
        local v16 = v15 and 0 or (i:GetAttribute(u2) or 0);

        if v15 then
            v.shown = 0;
        end;

        local Adornee = v.gui.Adornee;

        if not (Adornee and Adornee.Parent) then
            v.gui.Adornee = i:FindFirstChild("Head");
        end;

        v.shown = v.shown + (v16 - v.shown) * math.min(1, p12 * 12);

        if v16 <= 0 and v.shown < 0.02 then
            v.shown = 0;
        end;

        local v17 = v.shown > 0.01;
        v.gui.Enabled = v17;

        if v17 and v.gui.Adornee then
            v13 = math.max(v13, v.shown);
        end;

        if v17 then
            local v18;

            if v.shown < 0.5 then
                v18 = Color3_fromRGB_ret;
            elseif v.shown < 0.85 then
                v18 = Color3_fromRGB_ret2;
            else
                v18 = Color3_fromRGB_ret3;
            end;

            v.fill.Size = UDim2.fromScale(v.shown, 1);
            v.fill.BackgroundColor3 = v18;
            v.eye.TextColor3 = v18;
        end;
    end;

    u11 = u11 + (v13 - u11) * math.min(1, p12 * (u11 < v13 and 4 or 1.5));

    if v13 <= 0 and u11 < 0.01 then
        u11 = 0;
    end;

    if u11 <= 0 then
        if u1.IsPlaying then
            u1:Stop();
        end;

        return;
    end;

    if not u1.IsPlaying then
        u1.TimePosition = math.random() * math.max(0, u1.TimeLength - 2);
        u1:Play();
    end;

    local v19 = v13 > 0 and 1 or math.min(1, u11 / 0.15);
    u1.Volume = (u9[1] + (u9[2] - u9[1]) * u11) * v19;
    u1.PlaybackSpeed = u10[1] + (u10[2] - u10[1]) * u11;
end);