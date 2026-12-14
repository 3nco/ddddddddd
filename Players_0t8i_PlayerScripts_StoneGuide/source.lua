-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Objectives = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Objectives"));
local Color3_new_ret = Color3.new(1, 1, 1);
local LocalPlayer = Players.LocalPlayer;
local Highlight = Instance.new("Highlight");
Highlight.Name = "StoneGuideGlow";
Highlight.FillColor = Color3_new_ret;
Highlight.OutlineColor = Color3_new_ret;
Highlight.FillTransparency = 0.6;
Highlight.OutlineTransparency = 0;
Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
Highlight.Enabled = false;
local Folder = Instance.new("Folder");
Folder.Name = "StoneGuide";
Folder.Parent = workspace;
Highlight.Parent = Folder;
local u1 = nil;

local function onIt() -- Line: 41
    -- upvalues: LocalPlayer (copy), Objectives (copy)
    local Attribute = LocalPlayer:GetAttribute("Objective");
    local v2;

    if type(Attribute) == "number" then
        v2 = Objectives[Attribute];
    else
        v2 = nil;
    end;

    local v3;

    if v2 == nil then
        v3 = false;
    else
        v3 = v2.id == "FindRock";
    end;

    return v3;
end;

local function nearest(p4: vector) -- Line: 48
    local Loot = workspace:FindFirstChild("Loot");

    if not Loot then
        return nil;
    end;

    local v5 = 300;
    local v6 = nil;

    for _, child in Loot:GetChildren() do
        if child:IsA("Model") and (child:GetAttribute("Kind") == "Stone" and child:GetAttribute("HeldBy") == nil) then
            local Magnitude = (child:GetPivot().Position - p4).Magnitude;

            if Magnitude < v5 then
                v6 = child;
                v5 = Magnitude;
            end;
        end;
    end;

    return v6;
end;

local function lying(p7: userdata?) -- Line: 66
    local Loot = workspace:FindFirstChild("Loot");
    local v8;

    if p7 == nil or (Loot == nil or p7.Parent ~= Loot) then
        v8 = false;
    else
        v8 = p7:GetAttribute("HeldBy") == nil;
    end;

    return v8;
end;

local u9 = 0;
RunService.Heartbeat:Connect(function() -- Line: 72
    -- upvalues: Highlight (copy), u1 (ref), u9 (ref), LocalPlayer (copy), Objectives (copy), nearest (copy)
    local os_clock_ret = os.clock();

    if Highlight.Enabled then
        local v10 = u1;
        local Loot = workspace:FindFirstChild("Loot");
        local v11;

        if v10 == nil or (Loot == nil or v10.Parent ~= Loot) then
            v11 = false;
        else
            v11 = v10:GetAttribute("HeldBy") == nil;
        end;

        if not v11 then
            Highlight.Enabled = false;
            Highlight.Adornee = nil;
            u1 = nil;
        end;
    end;

    if Highlight.Enabled then
        Highlight.FillTransparency = math.sin(os_clock_ret * 4) * 0.2 + 0.55;
    end;

    if os_clock_ret - u9 < 0.4 then
        return;
    end;

    u9 = os_clock_ret;
    local Attribute = LocalPlayer:GetAttribute("Objective");
    local v12;

    if type(Attribute) == "number" then
        v12 = Objectives[Attribute];
    else
        v12 = nil;
    end;

    local v13;

    if v12 == nil then
        v13 = false;
    else
        v13 = v12.id == "FindRock";
    end;

    if not v13 then
        Highlight.Enabled = false;
        Highlight.Adornee = nil;
        u1 = nil;

        return;
    end;

    local v14 = u1;
    local Loot = workspace:FindFirstChild("Loot");
    local v15;

    if v14 == nil or (Loot == nil or v14.Parent ~= Loot) then
        v15 = false;
    else
        v15 = v14:GetAttribute("HeldBy") == nil;
    end;

    if v15 then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    local v16;

    if Character then
        v16 = nearest(Character.Position);
    else
        v16 = nil;
    end;

    u1 = v16;

    if u1 then
        Highlight.Adornee = u1;
        Highlight.Enabled = true;

        return;
    end;

    Highlight.Enabled = false;
    Highlight.Adornee = nil;
end);