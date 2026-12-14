-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local StarterPlayer = game:GetService("StarterPlayer");
local UserInputService = game:GetService("UserInputService");
local u1 = {
    [Enum.KeyCode.A] = true,
    [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.DPadLeft] = true,
    [Enum.KeyCode.ButtonL1] = true
};
local u2 = {
    [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Right] = true,
    [Enum.KeyCode.DPadRight] = true,
    [Enum.KeyCode.ButtonR1] = true
};
local LocalPlayer = Players.LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;
local Spectate = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Spectate");
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "SpectateGui";
ScreenGui.ResetOnSpawn = false;
ScreenGui.DisplayOrder = 21;
ScreenGui.Enabled = false;
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
local Frame = Instance.new("Frame");
Frame.AnchorPoint = Vector2.new(0.5, 0);
Frame.Position = UDim2.new(0.5, 0, 0, 10);
Frame.Size = UDim2.fromOffset(380, 46);
Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 18);
Frame.BackgroundTransparency = 0.25;
Frame.Parent = ScreenGui;
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10);
local TextLabel = Instance.new("TextLabel");
TextLabel.BackgroundTransparency = 1;
TextLabel.Position = UDim2.fromOffset(52, 0);
TextLabel.Size = UDim2.new(1, -104, 1, 0);
TextLabel.Font = Enum.Font.GothamBold;
TextLabel.TextSize = 18;
TextLabel.TextColor3 = Color3.new(1, 1, 1);
TextLabel.TextStrokeTransparency = 0.5;
TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel.Parent = Frame;

local function arrow(p3: string, p4: boolean) -- Line: 63
    -- upvalues: Frame (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.AnchorPoint = Vector2.new(p4 and 0 or 1, 0.5);
    TextButton.Position = UDim2.new(p4 and 0 or 1, p4 and 6 or -6, 0.5, 0);
    TextButton.Size = UDim2.fromOffset(40, 36);
    TextButton.BackgroundColor3 = Color3.fromRGB(60, 64, 74);
    TextButton.Font = Enum.Font.GothamBlack;
    TextButton.TextSize = 22;
    TextButton.TextColor3 = Color3.new(1, 1, 1);
    TextButton.Text = p3;
    TextButton.Selectable = false;
    TextButton.Parent = Frame;
    Instance.new("UICorner", TextButton).CornerRadius = UDim.new(0, 8);

    return TextButton;
end;

local v5 = arrow("<", true);
local v6 = arrow(">", false);

local function aliveHumanoid(p7: userdata?) -- Line: 85
    if p7 then
        p7 = p7:FindFirstChildOfClass("Humanoid");
    end;

    if p7 and p7.Health > 0 then
        return p7;
    end;

    return nil;
end;

local function targets() -- Line: 91
    -- upvalues: Players (copy), LocalPlayer (copy), RunService (copy)
    local v8 = {};

    for _, v in Players:GetPlayers() do
        local Character = v.Character;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        if not Character or Character.Health <= 0 then
            Character = nil;
        end;

        if v ~= LocalPlayer and (Character and not (v:GetAttribute("Downed") or (v:GetAttribute("BustedUntil") or v:GetAttribute("HardcoreOut")))) then
            table.insert(v8, {
                key = v,
                name = v.DisplayName,
                humanoid = Character
            });
        end;
    end;

    local v9 = RunService:IsStudio() and workspace:GetAttribute("SpectateTestTarget");

    if type(v9) == "string" then
        for _, descendant in workspace:GetDescendants() do
            if descendant:IsA("Model") and descendant:GetFullName() == v9 then
                local v10;

                if descendant then
                    v10 = descendant:FindFirstChildOfClass("Humanoid");
                else
                    v10 = descendant;
                end;

                if not v10 or v10.Health <= 0 then
                    v10 = nil;
                end;

                if v10 then
                    table.insert(v8, {
                        key = descendant,
                        name = descendant.Name,
                        humanoid = v10
                    });
                end;

                break;
            end;
        end;
    end;

    table.sort(v8, function(p11, p12) -- Line: 111
        return p11.name < p12.name;
    end);

    return v8;
end;

local u13 = nil;
local u14 = nil;
local u15 = nil;

local function focus(p16: table?) -- Line: 122
    -- upvalues: u15 (ref), Spectate (copy)
    local v17;

    if p16 then
        v17 = p16.humanoid;
    else
        v17 = p16;
    end;

    if v17 == u15 then
        return;
    end;

    u15 = v17;

    if p16 then
        p16 = p16.key;
    end;

    if p16 and p16:IsA("Player") then
        p16 = p16.UserId;
    end;

    Spectate:FireServer(p16);
end;

local function watch(p18: table) -- Line: 132
    -- upvalues: u13 (ref), u15 (ref), Spectate (copy), LocalPlayer (copy), workspace_CurrentCamera (copy), TextLabel (copy), ScreenGui (copy)
    u13 = p18.key;
    local v19;

    if p18 then
        v19 = p18.humanoid;
    else
        v19 = p18;
    end;

    if v19 ~= u15 then
        u15 = v19;
        local v20;

        if p18 then
            v20 = p18.key;
        else
            v20 = p18;
        end;

        if v20 and v20:IsA("Player") then
            v20 = v20.UserId;
        end;

        Spectate:FireServer(v20);
    end;

    LocalPlayer.CameraMode = Enum.CameraMode.Classic;
    LocalPlayer.CameraMinZoomDistance = 10;
    workspace_CurrentCamera.CameraSubject = p18.humanoid;
    TextLabel.Text = `WATCHING  {p18.name}`;
    ScreenGui.Enabled = true;
end;

local function stop() -- Line: 144
    -- upvalues: u13 (ref), ScreenGui (copy), u15 (ref), Spectate (copy), LocalPlayer (copy), workspace_CurrentCamera (copy), StarterPlayer (copy)
    u13 = nil;
    ScreenGui.Enabled = false;

    if u15 ~= nil then
        u15 = nil;
        Spectate:FireServer(nil);
    end;

    local Character = LocalPlayer.Character;
    local v21;

    if Character then
        v21 = Character:FindFirstChildOfClass("Humanoid");
    else
        v21 = Character;
    end;

    if not v21 or v21.Health <= 0 then
        v21 = nil;
    end;

    if not (LocalPlayer:GetAttribute("Downed") and Character) then
        if v21 then
            LocalPlayer.CameraMinZoomDistance = StarterPlayer.CameraMinZoomDistance;
            LocalPlayer.CameraMode = StarterPlayer.CameraMode;
            workspace_CurrentCamera.CameraSubject = v21;
        end;

        return;
    end;

    local v22 = Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("HumanoidRootPart");
    LocalPlayer.CameraMinZoomDistance = 12;
    workspace_CurrentCamera.CameraSubject = v22 or Character:FindFirstChildOfClass("Humanoid");
end;

local function step(p23: number) -- Line: 162
    -- upvalues: u13 (ref), targets (copy), stop (copy), u15 (ref), Spectate (copy), LocalPlayer (copy), workspace_CurrentCamera (copy), TextLabel (copy), ScreenGui (copy)
    if not u13 then
        return;
    end;

    local v24 = targets();

    if #v24 == 0 then
        stop();

        return;
    end;

    local v25 = 0;

    for i, v in v24 do
        if v.key == u13 then
            v25 = i;
        end;
    end;

    local v26 = v24[(v25 - 1 + p23) % #v24 + 1];
    u13 = v26.key;
    local v27;

    if v26 then
        v27 = v26.humanoid;
    else
        v27 = v26;
    end;

    if v27 ~= u15 then
        u15 = v27;
        local v28;

        if v26 then
            v28 = v26.key;
        else
            v28 = v26;
        end;

        if v28 and v28:IsA("Player") then
            v28 = v28.UserId;
        end;

        Spectate:FireServer(v28);
    end;

    LocalPlayer.CameraMode = Enum.CameraMode.Classic;
    LocalPlayer.CameraMinZoomDistance = 10;
    workspace_CurrentCamera.CameraSubject = v26.humanoid;
    TextLabel.Text = `WATCHING  {v26.name}`;
    ScreenGui.Enabled = true;
end;

v5.Activated:Connect(function() -- Line: 180
    -- upvalues: step (copy)
    step(-1);
end);
v6.Activated:Connect(function() -- Line: 183
    -- upvalues: step (copy)
    step(1);
end);
UserInputService.InputBegan:Connect(function(p29, p30) -- Line: 186
    -- upvalues: u13 (ref), u1 (copy), step (copy), u2 (copy)
    if p30 or not u13 then
        return;
    end;

    if u1[p29.KeyCode] then
        step(-1);

        return;
    end;

    if u2[p29.KeyCode] then
        step(1);
    end;
end);
RunService.Heartbeat:Connect(function() -- Line: 197
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy), u14 (ref), u13 (ref), ScreenGui (copy), stop (copy), targets (copy), workspace_CurrentCamera (copy), u15 (ref), Spectate (copy), TextLabel (copy)
    local v31;

    if LocalPlayer:GetAttribute("Downed") == true or (LocalPlayer:GetAttribute("BustedUntil") ~= nil or LocalPlayer:GetAttribute("HardcoreOut") == true) then
        v31 = ReplicatedStorage:GetAttribute("WipeActive") ~= true;
    else
        v31 = false;
    end;

    if not v31 then
        u14 = nil;

        if u13 or ScreenGui.Enabled then
            stop();
        end;

        return;
    end;

    u14 = u14 or os.clock();

    if os.clock() - u14 < 2 then
        return;
    end;

    local v32 = targets();
    local v33 = nil;

    for _, v in v32 do
        if v.key == u13 then
            v33 = v;
        end;
    end;

    if v33 then
        if workspace_CurrentCamera.CameraSubject ~= v33.humanoid then
            workspace_CurrentCamera.CameraSubject = v33.humanoid;
        end;

        local v34;

        if v33 then
            v34 = v33.humanoid;
        else
            v34 = v33;
        end;

        if v34 == u15 then
            return;
        end;

        u15 = v34;

        if v33 then
            v33 = v33.key;
        end;

        if v33 and v33:IsA("Player") then
            v33 = v33.UserId;
        end;

        Spectate:FireServer(v33);

        return;
    end;

    if #v32 <= 0 then
        if u13 or ScreenGui.Enabled then
            stop();
        end;

        return;
    end;

    local v35 = v32[1];
    u13 = v35.key;
    local v36;

    if v35 then
        v36 = v35.humanoid;
    else
        v36 = v35;
    end;

    if v36 ~= u15 then
        u15 = v36;
        local v37;

        if v35 then
            v37 = v35.key;
        else
            v37 = v35;
        end;

        if v37 and v37:IsA("Player") then
            v37 = v37.UserId;
        end;

        Spectate:FireServer(v37);
    end;

    LocalPlayer.CameraMode = Enum.CameraMode.Classic;
    LocalPlayer.CameraMinZoomDistance = 10;
    workspace_CurrentCamera.CameraSubject = v35.humanoid;
    TextLabel.Text = `WATCHING  {v35.name}`;
    ScreenGui.Enabled = true;
end);