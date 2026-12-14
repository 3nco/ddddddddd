-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Titles = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Titles"));
local LocalPlayer = Players.LocalPlayer;
local Font_new_ret = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Bold);
local utf8_char_ret = utf8.char(57344);
local Folder = Instance.new("Folder");
Folder.Name = "TitleAuras";
Folder.Parent = workspace;
local u1 = {};

local function topOf(p2: userdata, p3: userdata) -- Line: 70
    local v4 = p3.Size.Y / 2;

    for _, child in p2:GetChildren() do
        local v5 = child:IsA("Accessory") and child:FindFirstChild("Handle");

        if v5 and v5:IsA("BasePart") then
            local v6 = p3.CFrame:PointToObjectSpace(v5.Position);

            if v6.Y > 0 and (math.abs(v6.X) < p3.Size.X * 0.6 and math.abs(v6.Z) < p3.Size.Z * 0.6) then
                v4 = math.max(v4, v6.Y + v5.Size.Y / 2);
            end;
        end;
    end;

    return math.min(v4, p3.Size.Y / 2 + 1.2);
end;

local function lift(p7: table) -- Line: 84
    -- upvalues: Titles (copy), topOf (copy)
    local v8 = Titles.BY_ID[p7.id];
    local v9 = (not v8 or type(v8.raise) ~= "number") and 0 or v8.raise;
    local billboard = p7.billboard;
    local v10 = topOf(p7.character, p7.head) + 0.25 + v9 + 0.36 + 0.19;
    billboard.StudsOffsetWorldSpace = Vector3.new(0, v10, 0);
end;

local function putOn(p11: userdata) -- Line: 92
    -- upvalues: Titles (copy), u1 (copy), LocalPlayer (copy), Font_new_ret (copy), utf8_char_ret (copy), Folder (copy), topOf (copy)
    local Attribute = p11:GetAttribute("Title");
    local v12;

    if type(Attribute) == "string" then
        v12 = Titles.BY_ID[Attribute];
    else
        v12 = nil;
    end;

    local Character = p11.Character;
    local v13;

    if Character then
        v13 = Character:FindFirstChild("Head");
    else
        v13 = Character;
    end;

    local v14;

    if Character then
        v14 = Character:FindFirstChild("HumanoidRootPart");
    else
        v14 = Character;
    end;

    local v15;

    if Character then
        v15 = Character:FindFirstChildOfClass("Humanoid");
    else
        v15 = Character;
    end;

    local v16 = u1[p11];

    if v16 and (v12 and (v16.id == v12.id and (v16.character == Character and v16.billboard.Parent))) then
        return;
    end;

    local v17 = u1[p11];

    if v17 then
        u1[p11] = nil;
        v17.billboard:Destroy();
        v17.aura:Destroy();

        if v17.nameWas and v17.humanoid.Parent then
            v17.humanoid.DisplayDistanceType = v17.nameWas;
        end;
    end;

    if not (v12 and (Character and (v13 and (v14 and v15)))) then
        return;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "Title";
    BillboardGui.Adornee = v13;
    BillboardGui.Size = UDim2.fromScale(7, 1.541290322580645);
    BillboardGui.MaxDistance = 80;
    BillboardGui.LightInfluence = 0;
    BillboardGui.ResetOnSpawn = false;
    BillboardGui.Parent = v13;
    local Frame = Instance.new("Frame");
    Frame.Name = "Box";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0, 1);
    Frame.Position = UDim2.fromScale(0, 1);
    Frame.Size = UDim2.fromScale(1, 0.7534533277521976);
    Frame.Parent = BillboardGui;
    local v18;

    if p11 == LocalPlayer then
        v18 = nil;
    else
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Name";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Size = UDim2.fromScale(1, 0.24654667224780247);
        TextLabel.TextScaled = true;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.TextColor3 = Color3.new(1, 1, 1);
        TextLabel.TextStrokeTransparency = 0.45;
        TextLabel.Text = p11.DisplayName .. (not p11.HasVerifiedBadge and "" or " " .. utf8_char_ret);
        TextLabel.Parent = BillboardGui;
        v18 = v15.DisplayDistanceType;
        v15.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    end;

    local Folder2 = Instance.new("Folder");
    Folder2.Name = p11.Name;
    Folder2.Parent = Folder;
    local v19 = {
        id = v12.id,
        character = Character,
        head = v13,
        root = v14,
        humanoid = v15,
        billboard = BillboardGui,
        look = Titles.look(v12, Frame, 0.62),
        aura = Folder2,
        auraParts = Titles.aura(v12, Folder2),
        nameWas = v18,
        refitAt = os.clock() + 1
    };
    local v20 = Titles.BY_ID[v19.id];
    local v21 = (not v20 or type(v20.raise) ~= "number") and 0 or v20.raise;
    local billboard = v19.billboard;
    local v22 = topOf(v19.character, v19.head) + 0.25 + v21 + 0.36 + 0.19;
    billboard.StudsOffsetWorldSpace = Vector3.new(0, v22, 0);
    u1[p11] = v19;
end;

local function watch(u23: userdata) -- Line: 158
    -- upvalues: putOn (copy), u1 (copy)
    u23:GetAttributeChangedSignal("Title"):Connect(function() -- Line: 159
        -- upvalues: putOn (ref), u23 (copy)
        putOn(u23);
    end);

    local function onCharacter(p24: userdata) -- Line: 162
        -- upvalues: u23 (copy), u1 (ref), putOn (ref)
        local v25 = u23;
        local v26 = u1[v25];

        if v26 then
            u1[v25] = nil;
            v26.billboard:Destroy();
            v26.aura:Destroy();

            if v26.nameWas and v26.humanoid.Parent then
                v26.humanoid.DisplayDistanceType = v26.nameWas;
            end;
        end;

        p24:WaitForChild("Head", 10);
        p24:WaitForChild("HumanoidRootPart", 10);

        if u23.Character == p24 then
            putOn(u23);
        end;
    end;

    u23.CharacterAdded:Connect(onCharacter);
    u23.CharacterRemoving:Connect(function() -- Line: 172
        -- upvalues: u23 (copy), u1 (ref)
        local v27 = u23;
        local v28 = u1[v27];

        if not v28 then
            return;
        end;

        u1[v27] = nil;
        v28.billboard:Destroy();
        v28.aura:Destroy();

        if v28.nameWas and v28.humanoid.Parent then
            v28.humanoid.DisplayDistanceType = v28.nameWas;
        end;
    end);

    if u23.Character then
        task.spawn(onCharacter, u23.Character);
    end;
end;

Players.PlayerAdded:Connect(watch);

local function takeOff(p29: userdata) -- Line: 55
    -- upvalues: u1 (copy)
    local v30 = u1[p29];

    if not v30 then
        return;
    end;

    u1[p29] = nil;
    v30.billboard:Destroy();
    v30.aura:Destroy();

    if v30.nameWas and v30.humanoid.Parent then
        v30.humanoid.DisplayDistanceType = v30.nameWas;
    end;
end;

for _, v in Players:GetPlayers() do
    watch(v);
end;

Players.PlayerRemoving:Connect(takeOff);

local function lookingOut(p31: vector, p32: userdata) -- Line: 191
    local v33 = p31 - p32.Position;

    if v33.Magnitude < 1.5 then
        return true;
    end;

    local v34;

    if Vector3.new(v33.X, 0, v33.Z).Magnitude < 1.5 and v33.Y > 0 then
        v34 = v33.Y < 6;
    else
        v34 = false;
    end;

    return v34;
end;

RunService:BindToRenderStep("Titles", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 199
    -- upvalues: LocalPlayer (copy), u1 (copy), Titles (copy), topOf (copy)
    local os_clock_ret = os.clock();
    local Position = workspace.CurrentCamera.CFrame.Position;
    local v35 = LocalPlayer:GetAttribute("Setting_LowPerformance") == true;

    for i, v in u1 do
        if v.root.Parent and v.head.Parent then
            local v36;

            if i:GetAttribute("TitleHidden") == true then
                v36 = true;
            elseif i == LocalPlayer then
                local v37 = Position - v.head.Position;

                if v37.Magnitude < 1.5 then
                    v36 = true;
                elseif Vector3.new(v37.X, 0, v37.Z).Magnitude < 1.5 and v37.Y > 0 then
                    v36 = v37.Y < 6;
                else
                    v36 = false;
                end;
            else
                v36 = false;
            end;

            local Magnitude = (Position - v.root.Position).Magnitude;

            if v.billboard.Enabled == v36 then
                v.billboard.Enabled = not v36;

                if v.nameWas then
                    local v38;

                    if v36 then
                        v38 = v.nameWas;
                    else
                        v38 = Enum.HumanoidDisplayDistanceType.None;
                    end;

                    v.humanoid.DisplayDistanceType = v38;
                end;
            end;

            if v.refitAt <= os_clock_ret then
                v.refitAt = os_clock_ret + 1;
                local v39 = Titles.BY_ID[v.id];
                local v40 = (not v39 or type(v39.raise) ~= "number") and 0 or v39.raise;
                local billboard = v.billboard;
                local v41 = topOf(v.character, v.head) + 0.25 + v40 + 0.36 + 0.19;
                billboard.StudsOffsetWorldSpace = Vector3.new(0, v41, 0);
            end;

            if not v36 and Magnitude < 80 then
                Titles.animate(v.look, os_clock_ret);
                Titles.fit(v.look);
            end;

            Titles.place(v.auraParts, v.root, v.humanoid, not (v36 or v35) and Magnitude < 120, os_clock_ret);
        else
            local v42 = u1[i];

            if v42 then
                u1[i] = nil;
                v42.billboard:Destroy();
                v42.aura:Destroy();

                if v42.nameWas and v42.humanoid.Parent then
                    v42.humanoid.DisplayDistanceType = v42.nameWas;
                end;
            end;
        end;
    end;
end);