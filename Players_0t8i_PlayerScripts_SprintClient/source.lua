-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local StarterPlayer = game:GetService("StarterPlayer");
local UserInputService = game:GetService("UserInputService");
local CharacterWalkSpeed = StarterPlayer.CharacterWalkSpeed;
local u1 = { Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift };
local u2 = { Enum.KeyCode.C, Enum.KeyCode.LeftControl };
local ButtonL3 = Enum.KeyCode.ButtonL3;
local ButtonR3 = Enum.KeyCode.ButtonR3;
local LocalPlayer = Players.LocalPlayer;
local Upgrades = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Upgrades"));
local workspace_CurrentCamera = workspace.CurrentCamera;
local Breathing = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Breathing");
local Sneak = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Sneak");
local u3 = false;
local StaminaBar = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUD"):WaitForChild("StaminaBar");
local Fill = StaminaBar:WaitForChild("Fill");
local u4 = 100;
local u5 = false;
local u6 = (1 / 0);
local u7 = {
    Sprint = false,
    Sneak = false
};
local u8 = false;
local u9 = 0;
local u10 = false;

local function setLatched(p11: string, p12: boolean) -- Line: 83
    -- upvalues: u7 (copy)
    u7[p11] = p12;

    if p12 then
        u7[p11 == "Sprint" and "Sneak" or "Sprint"] = false;
    end;

    script:SetAttribute("Sprint", u7.Sprint);
    script:SetAttribute("Sneak", u7.Sneak);
end;

u7.Sprint = false;
script:SetAttribute("Sprint", u7.Sprint);
script:SetAttribute("Sneak", u7.Sneak);

local function toggleCrouch() -- Line: 93
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("Setting_ToggleCrouch") == true;
end;

LocalPlayer:GetAttributeChangedSignal("Setting_ToggleCrouch"):Connect(function() -- Line: 97
    -- upvalues: u7 (copy)
    if u7.Sneak then
        u7.Sneak = false;
        script:SetAttribute("Sprint", u7.Sprint);
        script:SetAttribute("Sneak", u7.Sneak);
    end;
end);
local BindableEvent = Instance.new("BindableEvent");
BindableEvent.Name = "Toggle";
BindableEvent.Parent = script;
BindableEvent.Event:Connect(function(p13: string) -- Line: 106
    -- upvalues: u8 (ref), u7 (copy)
    u8 = false;
    local v14 = not u7[p13];
    u7[p13] = v14;

    if v14 then
        u7[p13 == "Sprint" and "Sneak" or "Sprint"] = false;
    end;

    script:SetAttribute("Sprint", u7.Sprint);
    script:SetAttribute("Sneak", u7.Sneak);
end);
UserInputService.InputBegan:Connect(function(p15, p16) -- Line: 110
    -- upvalues: ButtonL3 (copy), u8 (ref), u10 (ref), u7 (copy), ButtonR3 (copy), LocalPlayer (copy), u2 (copy), u1 (copy)
    if p16 then
        return;
    end;

    if p15.KeyCode == ButtonL3 then
        u8 = true;
        u10 = false;
        local v17 = not u7.Sprint;
        u7.Sprint = v17;

        if v17 then
            u7.Sneak = false;
        end;

        script:SetAttribute("Sprint", u7.Sprint);
        script:SetAttribute("Sneak", u7.Sneak);

        return;
    end;

    if p15.KeyCode == ButtonR3 then
        local v18 = not u7.Sneak;
        u7.Sneak = v18;

        if v18 then
            u7.Sprint = false;
        end;

        script:SetAttribute("Sprint", u7.Sprint);
        script:SetAttribute("Sneak", u7.Sneak);

        return;
    end;

    if LocalPlayer:GetAttribute("Setting_ToggleCrouch") ~= true or not table.find(u2, p15.KeyCode) then
        if LocalPlayer:GetAttribute("Setting_ToggleCrouch") == true and (u7.Sneak and table.find(u1, p15.KeyCode)) then
            u7.Sneak = false;
            script:SetAttribute("Sprint", u7.Sprint);
            script:SetAttribute("Sneak", u7.Sneak);
        end;

        return;
    end;

    u8 = false;
    local v19 = not u7.Sneak;
    u7.Sneak = v19;

    if v19 then
        u7.Sprint = false;
    end;

    script:SetAttribute("Sprint", u7.Sprint);
    script:SetAttribute("Sneak", u7.Sneak);
end);
local u20 = 0;
local u21 = nil;

local function watchTools(p22: userdata) -- Line: 135
    -- upvalues: u20 (ref)
    p22.ChildAdded:Connect(function(p23) -- Line: 136
        -- upvalues: u20 (ref)
        if p23:IsA("Tool") then
            p23.Activated:Connect(function() -- Line: 138
                -- upvalues: u20 (ref)
                u20 = os.clock();
            end);
        end;
    end);
end;

if LocalPlayer.Character then
    LocalPlayer.Character.ChildAdded:Connect(function(p24) -- Line: 136
        -- upvalues: u20 (ref)
        if p24:IsA("Tool") then
            p24.Activated:Connect(function() -- Line: 138
                -- upvalues: u20 (ref)
                u20 = os.clock();
            end);
        end;
    end);
end;

LocalPlayer.CharacterAdded:Connect(watchTools);

local function ctrlDown() -- Line: 148
    -- upvalues: UserInputService (copy)
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl);
end;

UserInputService.InputBegan:Connect(function(p25, p26) -- Line: 151
    -- upvalues: UserInputService (copy), LocalPlayer (copy), u20 (ref), u21 (ref)
    if not (not p26 and p25.UserInputType == Enum.UserInputType.MouseButton1 and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl))) then
        return;
    end;

    local Character = LocalPlayer.Character;
    local u27;

    if Character then
        u27 = Character:FindFirstChildOfClass("Tool");
    else
        u27 = Character;
    end;

    if not u27 or u27.ManualActivationOnly then
        return;
    end;

    local os_clock_ret = os.clock();
    task.defer(function() -- Line: 161
        -- upvalues: u20 (ref), os_clock_ret (copy), u27 (copy), Character (copy), u21 (ref)
        if u20 < os_clock_ret and (u27.Parent == Character and not u27.ManualActivationOnly) then
            u21 = u27;
            u27:Activate();
        end;
    end);
end);
UserInputService.InputEnded:Connect(function(p28) -- Line: 168
    -- upvalues: u21 (ref), LocalPlayer (copy)
    if p28.UserInputType == Enum.UserInputType.MouseButton1 and u21 then
        local v29 = u21;
        u21 = nil;

        if v29.Parent == LocalPlayer.Character then
            v29:Deactivate();
        end;
    end;
end);
local Color3_fromRGB_ret = Color3.fromRGB(176, 255, 64);

local function energyLeft() -- Line: 183
    -- upvalues: LocalPlayer (copy)
    local v30 = (tonumber(LocalPlayer:GetAttribute("EnergyUntil")) or 0) - workspace:GetServerTimeNow();

    return math.max(0, v30);
end;

local function stunned() -- Line: 187
    -- upvalues: LocalPlayer (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();

    return ServerTimeNow < (LocalPlayer:GetAttribute("StunnedUntil") or 0) and true or ServerTimeNow < (LocalPlayer:GetAttribute("BittenUntil") or 0);
end;

local function level(p31: string) -- Line: 193
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("Shop_" .. p31) or 0;
end;

local function maxStamina() -- Line: 198
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy), Upgrades (copy)
    return ((LocalPlayer:GetAttribute("Shop_LungCapacity") or 0) * 0.15 + 1) * 100 * (1 + (ReplicatedStorage:GetAttribute("FurnitureStamina") or 0)) * Upgrades.stamina(LocalPlayer);
end;

local function regenRate() -- Line: 204
    -- upvalues: ReplicatedStorage (copy), Upgrades (copy), LocalPlayer (copy)
    local v32 = tonumber(ReplicatedStorage:GetAttribute("FurnitureRegen")) or 0;

    return (math.clamp(v32, 0, 1) + 1) * 16 * Upgrades.regen(LocalPlayer);
end;

local function held(p33: table) -- Line: 208
    -- upvalues: UserInputService (copy)
    if UserInputService:GetFocusedTextBox() then
        return false;
    end;

    for _, v in p33 do
        if UserInputService:IsKeyDown(v) then
            return true;
        end;
    end;

    return false;
end;

local function setWinded(p34: boolean) -- Line: 220
    -- upvalues: u5 (ref), Breathing (copy)
    if u5 ~= p34 then
        u5 = p34;
        Breathing:FireServer(p34);
    end;
end;

local function noTripping(p35: userdata) -- Line: 227
    local Humanoid = p35:WaitForChild("Humanoid", 10);

    if Humanoid then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false);
    end;
end;

if LocalPlayer.Character then
    task.spawn(noTripping, LocalPlayer.Character);
end;

LocalPlayer.CharacterAdded:Connect(function(p36) -- Line: 238
    -- upvalues: noTripping (copy), u4 (ref), LocalPlayer (copy), ReplicatedStorage (copy), Upgrades (copy), u5 (ref), u6 (ref), u7 (copy), u3 (ref)
    task.spawn(noTripping, p36);
    u4 = ((LocalPlayer:GetAttribute("Shop_LungCapacity") or 0) * 0.15 + 1) * 100 * (1 + (ReplicatedStorage:GetAttribute("FurnitureStamina") or 0)) * Upgrades.stamina(LocalPlayer);
    u5 = false;
    u6 = (1 / 0);
    u7.Sneak = false;
    script:SetAttribute("Sprint", u7.Sprint);
    script:SetAttribute("Sneak", u7.Sneak);
    u7.Sprint = false;
    script:SetAttribute("Sprint", u7.Sprint);
    script:SetAttribute("Sneak", u7.Sneak);
    u3 = false;
    script:SetAttribute("Crouching", false);
end);
RunService.RenderStepped:Connect(function(p37) -- Line: 249
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy), Upgrades (copy), u9 (ref), u10 (ref), u7 (copy), u8 (ref), u2 (copy), UserInputService (copy), u3 (ref), Sneak (copy), u4 (ref), u5 (ref), Breathing (copy), u1 (copy), u6 (ref), CharacterWalkSpeed (copy), StarterPlayer (copy), workspace_CurrentCamera (copy), StaminaBar (copy), Fill (copy), Color3_fromRGB_ret (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if not Character or Character.Health <= 0 then
        return;
    end;

    local v38 = ((LocalPlayer:GetAttribute("Shop_LungCapacity") or 0) * 0.15 + 1) * 100 * (1 + (ReplicatedStorage:GetAttribute("FurnitureStamina") or 0)) * Upgrades.stamina(LocalPlayer);
    local v39;

    if (LocalPlayer:GetAttribute("Shop_StrongBack") or 0) < 1 then
        v39 = (LocalPlayer:GetAttribute("CarryWeight") or 0) >= 2;
    else
        v39 = false;
    end;

    local v40 = Character.MoveDirection.Magnitude > 0.1;
    u9 = v40 and 0 or u9 + p37;
    u10 = u10 or v40;

    if u7.Sprint and (u8 and (u10 and u9 >= 0.25)) then
        u7.Sprint = false;
        script:SetAttribute("Sprint", u7.Sprint);
        script:SetAttribute("Sneak", u7.Sneak);
    end;

    local v41;

    if LocalPlayer:GetAttribute("Setting_ToggleCrouch") == true then
        v41 = u7.Sneak;
    else
        local v42 = u2;

        if UserInputService:GetFocusedTextBox() then
            v41 = false;
        else
            v41 = false;

            for _, v in v42 do
                if UserInputService:IsKeyDown(v) then
                    v41 = true;
                    break;
                end;
            end;
        end;

        if not v41 then
            v41 = u7.Sneak;
        end;
    end;

    if v41 ~= u3 then
        u3 = v41;
        Sneak:FireServer(v41);
        script:SetAttribute("Crouching", v41);
    end;

    local v43 = (tonumber(LocalPlayer:GetAttribute("EnergyUntil")) or 0) - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v43);

    if LocalPlayer:GetAttribute("God") or math_max_ret > 0 then
        u4 = v38;

        if u5 ~= false then
            u5 = false;
            Breathing:FireServer(false);
        end;
    end;

    local v44 = Character.SeatPart ~= nil;

    if v40 then
        v40 = not v44;

        if v40 then
            v40 = not v39;

            if v40 then
                v40 = not u5;

                if v40 then
                    v40 = not v41;

                    if v40 then
                        local v45 = u1;

                        if UserInputService:GetFocusedTextBox() then
                            v40 = false;
                        else
                            v40 = false;

                            for _, v in v45 do
                                if UserInputService:IsKeyDown(v) then
                                    v40 = true;
                                    break;
                                end;
                            end;
                        end;

                        if not v40 then
                            v40 = u7.Sprint;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if v40 and (LocalPlayer:GetAttribute("God") or math_max_ret > 0) then
        u6 = 0;
    elseif v40 then
        u4 = math.max(0, u4 - 22 * p37);
        u6 = 0;

        if u4 <= 0 and u5 ~= true then
            u5 = true;
            Breathing:FireServer(true);
        end;
    else
        u6 = u6 + p37;

        if u6 >= 0.8 then
            local v46 = tonumber(ReplicatedStorage:GetAttribute("FurnitureRegen")) or 0;
            local v47 = u4 + (math.clamp(v46, 0, 1) + 1) * 16 * Upgrades.regen(LocalPlayer) * p37;
            u4 = math.min(v38, v47);
        end;

        if u5 and (u4 >= v38 * 0.35 and u5 ~= false) then
            u5 = false;
            Breathing:FireServer(false);
        end;
    end;

    local v48 = (LocalPlayer:GetAttribute("Shop_RunningShoes") or 0) * 2 + 26;
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v49 = ServerTimeNow < (LocalPlayer:GetAttribute("StunnedUntil") or 0) and true or ServerTimeNow < (LocalPlayer:GetAttribute("BittenUntil") or 0);
    local v50 = 1 + (ReplicatedStorage:GetAttribute("FurnitureSpeed") or 0);

    if (LocalPlayer:GetAttribute("SlowedUntil") or 0) > workspace:GetServerTimeNow() then
        v50 = v50 * 0.8;
    end;

    local v51 = Upgrades.rush(LocalPlayer);
    local v52 = v50 * v51;
    local v53;

    if v49 then
        v53 = 0;
    elseif v41 then
        v53 = 8 * Upgrades.sneak(LocalPlayer) * v52;
    elseif v39 then
        v53 = 11 * v52;
    elseif v40 then
        v53 = v48 * v52;
    else
        v53 = CharacterWalkSpeed * v52;
    end;

    Character.WalkSpeed = v53;

    if Character.UseJumpPower then
        Character.JumpPower = v49 and 0 or StarterPlayer.CharacterJumpPower;
    else
        Character.JumpHeight = v49 and 0 or StarterPlayer.CharacterJumpHeight;
    end;

    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
        local v54 = workspace_CurrentCamera;
        v54.FieldOfView = v54.FieldOfView + ((v40 and 80 or (v41 and 66 or 70)) + (v51 > 1 and 6 or 0) - workspace_CurrentCamera.FieldOfView) * math.min(1, p37 * 10);
        local Vector3_new_ret = Vector3.new(0, v41 and -1.4 or 0, 0);
        Character.CameraOffset = Character.CameraOffset:Lerp(Vector3_new_ret, (math.min(1, p37 * 8)));
    end;

    if math_max_ret > 0 then
        StaminaBar.Visible = true;
        Fill.Size = UDim2.fromScale(math.clamp(math_max_ret / 15, 0, 1), 1);
        Fill.BackgroundColor3 = Color3_fromRGB_ret;

        return;
    end;

    StaminaBar.Visible = u4 < v38 - 0.01;
    Fill.Size = UDim2.fromScale(u4 / v38, 1);
    local v55;

    if u5 then
        v55 = Color3.fromRGB(230, 70, 70);
    else
        v55 = Color3.fromRGB(235, 235, 235);
    end;

    Fill.BackgroundColor3 = v55;
end);