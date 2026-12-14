-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Debris = game:GetService("Debris");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local SoundService = game:GetService("SoundService");
local u1 = {
    RANGE = 250,
    GUNS = {
        Pistol = {
            gap = 0.35,
            spread = 0,
            pitch = { 0.9, 1.1 }
        },
        AK47 = {
            gap = 0.11,
            spread = 0.024434609527920613,
            pitch = { 0.95, 1.05 }
        }
    }
};
local LocalPlayer = Players.LocalPlayer;
local GunFire = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("GunFire");
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
local u2 = 0;
local u3 = 0;
local u4 = LocalPlayer:GetAttribute("Ammo") or 0;
LocalPlayer:GetAttributeChangedSignal("Ammo"):Connect(function() -- Line: 47
    -- upvalues: LocalPlayer (copy), u4 (ref), u2 (ref)
    local v5 = LocalPlayer:GetAttribute("Ammo") or 0;

    if v5 < u4 then
        u2 = math.max(0, u2 - (u4 - v5));
    end;

    u4 = v5;
end);

function u1.bullets() -- Line: 54
    -- upvalues: u2 (ref), u3 (ref), LocalPlayer (copy)
    if u2 > 0 and os.clock() - u3 > 0.6 then
        u2 = 0;
    end;

    return (LocalPlayer:GetAttribute("Ammo") or 0) - u2;
end;

local function npcOf(p6: userdata) -- Line: 63
    -- upvalues: Players (copy)
    local v7 = p6:FindFirstAncestorOfClass("Model");

    while v7 and not v7:FindFirstChildOfClass("Humanoid") do
        v7 = v7:FindFirstAncestorOfClass("Model");
    end;

    if v7 and not Players:GetPlayerFromCharacter(v7) then
        return v7;
    end;

    return nil;
end;

local function canShoot(p8: userdata) -- Line: 79
    -- upvalues: LocalPlayer (copy)
    local v9 = p8:FindFirstChildOfClass("Humanoid");

    if v9 and v9.Health > 0 then
        return not (LocalPlayer:GetAttribute("Downed") or (LocalPlayer:GetAttribute("Arrested") or LocalPlayer:GetAttribute("BustedUntil") or (LocalPlayer:GetAttribute("StunnedUntil") or 0) > workspace:GetServerTimeNow()));
    end;

    return false;
end;

local function deadOf(p10: userdata) -- Line: 93
    local v11 = p10:FindFirstAncestorOfClass("Model");

    while v11 and not v11:FindFirstChildOfClass("Humanoid") do
        v11 = v11:FindFirstAncestorOfClass("Model");
    end;

    local v12;

    if v11 then
        v12 = v11:FindFirstChildOfClass("Humanoid");
    else
        v12 = v11;
    end;

    if v12 and v12.Health <= 0 then
        return v11;
    end;

    return nil;
end;

local RaycastParams_new_ret2 = RaycastParams.new();
RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret2.CollisionGroup = "Cars";

local function shootThrough(p13: userdata) -- Line: 114
    if not p13:IsA("BasePart") then
        return false;
    end;

    if p13:GetAttribute("ShootThrough") == true then
        return true;
    end;

    if p13.Transparency < 0.9 then
        return false;
    end;

    for _, child in p13:GetChildren() do
        if child:IsA("Texture") and string.find(child.Texture, "2514582911", 1, true) then
            return true;
        end;
    end;

    return false;
end;

local function cast(p14: vector, p15: vector, p16: table) -- Line: 134
    -- upvalues: RaycastParams_new_ret (copy), deadOf (copy), shootThrough (copy), RaycastParams_new_ret2 (copy)
    local v17 = 0;
    local v18 = 0;

    while true do
        RaycastParams_new_ret.FilterDescendantsInstances = p16;
        local v19 = workspace:Raycast(p14, p15, RaycastParams_new_ret);
        local v20 = nil;
        local v21;

        if v19 then
            v21 = deadOf(v19.Instance);

            if v21 then
                v17 = v17 + 1;
            elseif v18 < 4 and shootThrough(v19.Instance) then
                v18 = v18 + 1;
                v21 = v19.Instance;
            else
                v21 = v20;
            end;
        else
            v21 = v20;
        end;

        if v21 then
            table.insert(p16, v21);
            v19 = nil;
        end;

        if not v21 or v17 >= 6 then
            local ArmoredTruck = workspace:FindFirstChild("ArmoredTruck");

            if ArmoredTruck and #ArmoredTruck:GetChildren() > 0 then
                RaycastParams_new_ret2.FilterDescendantsInstances = { ArmoredTruck };
                local v22 = workspace:Raycast(p14, p15, RaycastParams_new_ret2);

                if v22 and (not v19 or v22.Distance < v19.Distance) then
                    return v22;
                end;
            end;

            return v19;
        end;
    end;
end;

local function streak(p23: vector, p24: vector) -- Line: 167
    -- upvalues: Debris (copy)
    local Magnitude = (p24 - p23).Magnitude;

    if Magnitude < 0.1 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3.fromRGB(255, 225, 150);
    Part.Size = Vector3.new(0.06, 0.06, Magnitude);
    Part.CFrame = CFrame.lookAt(p23, p24) * CFrame.new(0, 0, -Magnitude / 2);
    Part.Parent = workspace;
    Debris:AddItem(Part, 0.05);
end;

function u1.fire(p25: userdata) -- Line: 187
    -- upvalues: u1 (copy), LocalPlayer (copy), canShoot (copy), u2 (ref), u3 (ref), GunFire (copy), CollectionService (copy), cast (copy), npcOf (copy), SoundService (copy), Debris (copy), streak (copy)
    local v26 = u1.GUNS[p25.Name];
    local Character = LocalPlayer.Character;

    if not (v26 and (Character and (p25.Parent == Character and canShoot(Character)))) then
        return false;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local LookVector = CFrame2.LookVector;

    if v26.spread > 0 then
        LookVector = (CFrame.lookAt(Vector3.new(0, 0, 0), LookVector) * CFrame.Angles((math.random() * 2 - 1) * v26.spread, (math.random() * 2 - 1) * v26.spread, 0)).LookVector;
    end;

    if u2 > 0 and os.clock() - u3 > 0.6 then
        u2 = 0;
    end;

    if (LocalPlayer:GetAttribute("Ammo") or 0) - u2 <= 0 then
        GunFire:FireServer(LookVector, CFrame2.Position);

        return false;
    end;

    local v27 = { Character };

    for _, v in CollectionService:GetTagged("RustyHitBox") do
        table.insert(v27, v);
    end;

    local v28 = cast(CFrame2.Position, LookVector * u1.RANGE, v27);
    local v29;

    if v28 then
        v29 = v28.Position;
    else
        v29 = CFrame2.Position + LookVector * u1.RANGE;
    end;

    local v30;

    if v28 and npcOf(v28.Instance) then
        v30 = v28.Instance;
    else
        v30 = nil;
    end;

    u2 = u2 + 1;
    u3 = os.clock();
    GunFire:FireServer(LookVector, CFrame2.Position, v30, v29);
    local Handle = p25:FindFirstChild("Handle");

    if Handle then
        Handle = Handle:FindFirstChild("Fire");
    end;

    if Handle and Handle:IsA("Sound") then
        local v31 = Handle:Clone();
        v31.Name = "LocalShot";
        v31.PlaybackSpeed = v26.pitch[1] + math.random() * (v26.pitch[2] - v26.pitch[1]);
        v31.Parent = SoundService;
        SoundService:PlayLocalSound(v31);
        Debris:AddItem(v31, 3);
    end;

    p25:SetAttribute("FiredAt", os.clock());
    local GunViewmodel = workspace_CurrentCamera:FindFirstChild("GunViewmodel");
    local v32 = GunViewmodel and GunViewmodel:FindFirstChild("Muzzle", true) or p25:FindFirstChild("Muzzle", true);
    local v33;

    if v32 and v32:IsA("Attachment") then
        v33 = v32.WorldPosition;
    else
        v33 = CFrame2.Position;
    end;

    streak(v33, v29);

    return true;
end;

return u1;