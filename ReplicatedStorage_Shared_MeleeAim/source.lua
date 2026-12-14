-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Players = game:GetService("Players");
local u1 = { "Npc", "Cop", "Guard", "Dog" };
local u2 = { "HouseWindow", "CameraHitbox" };
local Vector2_new_ret = Vector2.new(3, 4);
local LocalPlayer = Players.LocalPlayer;
local v3 = {};

local function personOf(p4: userdata) -- Line: 28
    local v5 = p4:FindFirstAncestorOfClass("Model");

    while v5 do
        if v5:FindFirstChildOfClass("Humanoid") then
            return v5;
        end;

        v5 = v5:FindFirstAncestorOfClass("Model");
    end;

    return nil;
end;

local function people(p6: boolean) -- Line: 40
    -- upvalues: u1 (copy), CollectionService (copy), Players (copy), LocalPlayer (copy)
    local v7 = {};

    for _, v in u1 do
        for _, v2 in CollectionService:GetTagged(v) do
            if v2:IsA("Model") and v2:IsDescendantOf(workspace) then
                table.insert(v7, v2);
            end;
        end;
    end;

    if p6 then
        for _, v in Players:GetPlayers() do
            if v ~= LocalPlayer and v.Character then
                table.insert(v7, v.Character);
            end;
        end;
    end;

    return v7;
end;

local function bodyPart(p8: userdata, p9: userdata, p10) -- Line: 61
    if p9.Parent == p8 or p9:FindFirstAncestorOfClass("Accessory") then
        return p9;
    end;

    local v11 = (1 / 0);
    local v12 = nil;

    for _, child in p8:GetChildren() do
        if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" then
            local v13 = p10:PointToObjectSpace(child.Position);
            local Magnitude = Vector2.new(v13.X, v13.Y).Magnitude;

            if Magnitude < v11 then
                v12 = child;
                v11 = Magnitude;
            end;
        end;
    end;

    return v12 or (p8:FindFirstChild("HumanoidRootPart") or p9);
end;

local function inSight(p14, p15: userdata, p16: userdata, p17: table) -- Line: 79
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local table_clone_ret = table.clone(p17);
    table.insert(table_clone_ret, p16);
    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
    RaycastParams_new_ret.RespectCanCollide = true;

    return workspace:Raycast(p14.Position, p15.Position - p14.Position, RaycastParams_new_ret) == nil;
end;

local function ballTarget(p18: userdata) -- Line: 89
    -- upvalues: u2 (copy), CollectionService (copy)
    for _, v in u2 do
        if CollectionService:HasTag(p18, v) then
            return true;
        end;
    end;

    return false;
end;

function v3.target(p19: number, p20: table?) -- Line: 105
    -- upvalues: LocalPlayer (copy), u2 (copy), CollectionService (copy), personOf (copy), bodyPart (copy), people (copy), Vector2_new_ret (copy), inSight (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local Character = LocalPlayer.Character;
    local v21 = { workspace_CurrentCamera };

    if Character then
        table.insert(v21, Character);
    end;

    local Loot = workspace:FindFirstChild("Loot");

    if Loot then
        table.insert(v21, Loot);
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v21;
    local v22 = CFrame2.LookVector * p19;
    local v23;

    if p20 then
        v23 = p20.radius;
    else
        v23 = p20;
    end;

    local v24 = workspace:Raycast(CFrame2.Position, v22, RaycastParams_new_ret);

    if v23 then
        if v24 then
            local Instance = v24.Instance;
            local v25 = false;

            for _, v in u2 do
                if CollectionService:HasTag(Instance, v) then
                    v25 = true;
                    break;
                end;
            end;

            if not (v25 or personOf(v24.Instance)) then
                v24 = workspace:Spherecast(CFrame2.Position, v23, v22, RaycastParams_new_ret) or v24;
            end;
        else
            v24 = workspace:Spherecast(CFrame2.Position, v23, v22, RaycastParams_new_ret) or v24;
        end;
    end;

    local v26;

    if v24 then
        v26 = personOf(v24.Instance);
    else
        v26 = v24;
    end;

    if v24 and (v26 and v26 ~= Character) then
        return bodyPart(v26, v24.Instance, CFrame2);
    end;

    local v27;

    if p20 == nil then
        v27 = false;
    else
        v27 = p20.players == true;
    end;

    local v28 = people(v27);
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    OverlapParams_new_ret.FilterDescendantsInstances = v28;
    local v29 = (1 / 0);
    local v30 = nil;
    local v31 = nil;

    for _, v in workspace:GetPartBoundsInBox(CFrame2 * CFrame.new(0, 0, -1.75), Vector3.new(Vector2_new_ret.X, Vector2_new_ret.Y, 3.5), OverlapParams_new_ret) do
        local v32 = personOf(v);

        if v32 and v32 ~= Character then
            local v33 = CFrame2:PointToObjectSpace(v.Position);
            local Magnitude = Vector2.new(v33.X, v33.Y).Magnitude;

            if Magnitude < v29 and inSight(CFrame2, v, v32, v21) then
                v31 = v32;
                v30 = v;
                v29 = Magnitude;
            end;
        end;
    end;

    if v30 and v31 then
        return bodyPart(v31, v30, CFrame2);
    end;

    local RaycastParams_new_ret2 = RaycastParams.new();
    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret2.FilterDescendantsInstances = v28;
    local v34 = workspace:Spherecast(CFrame2.Position, 1.4, v22, RaycastParams_new_ret2);

    if v34 and (not v24 or v34.Distance <= v24.Distance) then
        local v35 = personOf(v34.Instance);

        if v35 and (v35 ~= Character and inSight(CFrame2, v34.Instance, v35, v21)) then
            return bodyPart(v35, v34.Instance, CFrame2);
        end;
    end;

    if v24 then
        return v24.Instance;
    end;

    return nil;
end;

return v3;