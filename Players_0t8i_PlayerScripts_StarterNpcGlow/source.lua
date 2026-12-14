-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Color3_fromRGB_ret = Color3.fromRGB(170, 200, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 220, 90);
local LocalPlayer = Players.LocalPlayer;
local u1 = {};

local function firstNight() -- Line: 34
    -- upvalues: ReplicatedStorage (copy)
    return (ReplicatedStorage:GetAttribute("RunNight") or 0) <= 1;
end;

local function alive(p2: userdata) -- Line: 38
    local v3 = p2:FindFirstChildOfClass("Humanoid");
    local v4;

    if v3 == nil then
        v4 = false;
    else
        v4 = v3.Health > 0;
    end;

    return v4;
end;

local function inHouse(p5: userdata, p6: vector, p7: number) -- Line: 44
    local Attribute = p5:GetAttribute("HouseMin");
    local Attribute2 = p5:GetAttribute("HouseMax");

    if typeof(Attribute) ~= "Vector3" or typeof(Attribute2) ~= "Vector3" then
        return false;
    end;

    local v8;

    if p6.X > Attribute.X - p7 and (p6.X < Attribute2.X + p7 and (p6.Z > Attribute.Z - p7 and (p6.Z < Attribute2.Z + p7 and p6.Y > Attribute.Y - 2))) then
        v8 = p6.Y < Attribute2.Y + 2;
    else
        v8 = false;
    end;

    return v8;
end;

local function atHouse(p9: userdata, p10: vector?) -- Line: 55
    -- upvalues: inHouse (copy), u1 (copy)
    if not p10 then
        return false;
    end;

    if inHouse(p9, p10, 0) then
        if p9:GetAttribute("Revealed") == true then
            u1[p9] = true;
        end;

        return true;
    end;

    local v11 = not u1[p9] and inHouse(p9, p10, 26);

    return v11;
end;

local v12 = {};

local function showMark(p13: userdata, p14: boolean) -- Line: 69
    local Head = p13:FindFirstChild("Head");

    if Head then
        Head = Head:FindFirstChild("Mark");
    end;

    if not (Head and Head:IsA("BillboardGui")) then
        return;
    end;

    local v15 = Head:FindFirstChildOfClass("TextLabel");

    if p14 then
        if v15 == nil then
            p14 = false;
        else
            p14 = string.find(v15.Text, "?", 1, true) ~= nil;
        end;
    end;

    if Head.AlwaysOnTop ~= p14 then
        Head.AlwaysOnTop = p14;
    end;
end;

while true do
    local Npcs = workspace:FindFirstChild("Npcs");
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    local v16;

    if Character then
        v16 = Character.Position;
    else
        v16 = nil;
    end;

    local v17 = (ReplicatedStorage:GetAttribute("RunNight") or 0) <= 1;
    local v18 = {};
    local v19 = {};

    if Npcs then
        for _, child in Npcs:GetChildren() do
            if child:IsA("Model") and child:GetAttribute("TutorialNpc") == true then
                v19[child] = true;
                local v20;

                if v17 then
                    if v16 then
                        if inHouse(child, v16, 0) then
                            if child:GetAttribute("Revealed") == true then
                                u1[child] = true;
                                v20 = true;
                            else
                                v20 = true;
                            end;
                        else
                            v20 = not u1[child] and inHouse(child, v16, 26);
                        end;
                    else
                        v20 = false;
                    end;
                else
                    v20 = v17;
                end;

                if v20 and child:GetAttribute("Revealed") == true then
                    local v21 = child:FindFirstChildOfClass("Humanoid");
                    local v22;

                    if v21 == nil then
                        v22 = false;
                    else
                        v22 = v21.Health > 0;
                    end;

                    if v22 then
                        v18[child] = true;
                    end;
                end;

                showMark(child, v20);
            end;
        end;
    end;

    for i in u1 do
        if not v19[i] then
            u1[i] = nil;
        end;
    end;

    for i, v in v12 do
        if not v18[i] or v.Parent ~= i then
            v:Destroy();
            v12[i] = nil;
        end;
    end;

    for i in v18 do
        local v23 = v12[i];

        if not v23 then
            v23 = Instance.new("Highlight");
            v23.Name = "StarterNpcGlow";
            v23.Adornee = i;
            v23.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
            v23.FillTransparency = 0.8;
            v23.OutlineTransparency = 0;
            v23.Parent = i;
            v12[i] = v23;
        end;

        local v24;

        if i:GetAttribute("State") == "Sleep" then
            v24 = Color3_fromRGB_ret;
        else
            v24 = Color3_fromRGB_ret2;
        end;

        v23.FillColor = v24;
        v23.OutlineColor = v24;
    end;

    task.wait(0.25);
end;