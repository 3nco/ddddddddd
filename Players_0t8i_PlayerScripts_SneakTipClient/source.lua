-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local InputKind = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("InputKind"));
local Notify = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Notify");
local LocalPlayer = Players.LocalPlayer;
local Font_new_ret = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Bold);
local Color3_fromRGB_ret = Color3.fromRGB(240, 242, 246);
local Color3_fromRGB_ret2 = Color3.fromRGB(16, 16, 20);
local Color3_fromRGB_ret3 = Color3.fromRGB(70, 146, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(110, 235, 110);
local Color3_fromRGB_ret5 = Color3.fromRGB(34, 38, 48);
local Color3_fromRGB_ret6 = Color3.fromRGB(70, 74, 88);
local Color3_fromRGB_ret7 = Color3.fromRGB(176, 179, 188);
local Color3_fromRGB_ret8 = Color3.fromRGB(40, 44, 56);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 204, 64);
local Color3_fromRGB_ret10 = Color3.fromRGB(110, 175, 255);
local u1 = false;
task.spawn(function() -- Line: 78
    -- upvalues: u1 (ref)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Image = "rbxassetid://106150042580523";
    game:GetService("ContentProvider"):PreloadAsync({ ImageLabel }, function(p2, p3) -- Line: 81
        -- upvalues: u1 (ref)
        if p3 == Enum.AssetFetchStatus.Success then
            u1 = true;
        end;
    end);
    ImageLabel:Destroy();
end);
local Color3_fromRGB_ret11 = Color3.fromRGB(8, 14, 28);
local Color3_fromRGB_ret12 = Color3.fromRGB(16, 124, 222);
local Color3_fromRGB_ret13 = Color3.fromRGB(235, 52, 60);
local math_rad = math.rad;
local v4 = {
    { "LowerTorso", "Root", CFrame.new(0, -1.05, 0) },
    { "LeftUpperLeg", "LeftHip", CFrame.Angles(1.0821041362364843, 0, 0) },
    { "RightUpperLeg", "RightHip", CFrame.Angles(1.0821041362364843, 0, 0) },
    { "LeftLowerLeg", "LeftKnee", CFrame.Angles(-1.8151424220741028, 0, 0) },
    { "RightLowerLeg", "RightKnee", CFrame.Angles(-1.8151424220741028, 0, 0) },
    { "LeftFoot", "LeftAnkle", CFrame.Angles(0.6981317007977318, 0, 0) },
    { "RightFoot", "RightAnkle", CFrame.Angles(0.6981317007977318, 0, 0) },
    { "UpperTorso", "Waist", CFrame.Angles(-0.3141592653589793, 0, 0) },
    { "Head", "Neck", CFrame.Angles(0.24434609527920614, 0, 0) }
};

local function runPose(p5: number) -- Line: 133
    local math_sin_ret = math.sin(p5 * 9);

    return {
        { "LeftUpperLeg", "LeftHip", CFrame.Angles(math_sin_ret * 0.7853981633974483, 0, 0) },
        { "RightUpperLeg", "RightHip", CFrame.Angles(math_sin_ret * -0.7853981633974483, 0, 0) },
        { "LeftLowerLeg", "LeftKnee", CFrame.Angles(-0.3490658503988659 - math.max(0, -math_sin_ret) * 1.0471975511965976, 0, 0) },
        { "RightLowerLeg", "RightKnee", CFrame.Angles(-0.3490658503988659 - math.max(0, math_sin_ret) * 1.0471975511965976, 0, 0) },
        { "LeftUpperArm", "LeftShoulder", CFrame.Angles(math_sin_ret * -0.8726646259971648, 0, 0) },
        { "RightUpperArm", "RightShoulder", CFrame.Angles(math_sin_ret * 0.8726646259971648, 0, 0) },
        { "LeftLowerArm", "LeftElbow", CFrame.Angles(1.3962634015954636, 0, 0) },
        { "RightLowerArm", "RightElbow", CFrame.Angles(1.3962634015954636, 0, 0) },
        { "UpperTorso", "Waist", CFrame.Angles(-0.20943951023931956, 0, 0) }
    };
end;

local function walkPose(p6: number) -- Line: 149
    local math_sin_ret = math.sin(p6 * 6.5);

    return {
        { "LowerTorso", "Root", CFrame.identity },
        { "LeftUpperLeg", "LeftHip", CFrame.Angles(math_sin_ret * 0.4886921905584123, 0, 0) },
        { "RightUpperLeg", "RightHip", CFrame.Angles(math_sin_ret * -0.4886921905584123, 0, 0) },
        { "LeftLowerLeg", "LeftKnee", CFrame.Angles(math.max(0, -math_sin_ret) * -0.5235987755982988, 0, 0) },
        { "RightLowerLeg", "RightKnee", CFrame.Angles(math.max(0, math_sin_ret) * -0.5235987755982988, 0, 0) },
        { "LeftFoot", "LeftAnkle", CFrame.identity },
        { "RightFoot", "RightAnkle", CFrame.identity },
        { "LeftUpperArm", "LeftShoulder", CFrame.Angles(math_sin_ret * -0.4188790204786391, 0, 0) },
        { "RightUpperArm", "RightShoulder", CFrame.Angles(math_sin_ret * 0.4188790204786391, 0, 0) },
        { "UpperTorso", "Waist", CFrame.identity },
        { "Head", "Neck", CFrame.identity }
    };
end;

local function pose(p7: userdata, p8: table) -- Line: 167
    for _, v in p8 do
        local v9 = p7:FindFirstChild(v[1]);

        if v9 then
            v9 = v9:FindFirstChild(v[2]);
        end;

        if v9 and (v9:IsA("AnimationConstraint") or v9:IsA("Motor6D")) then
            v9.Transform = v[3];
        end;
    end;
end;

local u14 = {
    SneakTip = {
        title = "NPCS CAN HEAR YOU WALKING!",
        pulse = true,
        rest = "TO SNEAK",
        walk = true,
        showTime = 14,
        titleColor = Color3_fromRGB_ret9,
        buttons = {
            Keyboard = {
                verb = "PRESS",
                key = "C",
                round = false
            },
            Gamepad = {
                verb = "PRESS",
                key = "R3",
                round = true
            },
            Touch = {
                verb = "TAP",
                key = "SNEAK",
                round = true
            }
        },
        pose = walkPose(0),
        quietPose = v4,

        done = function(p10: userdata) -- Line: 199, Name: done
            return p10:GetAttribute("Sneaking") == true;
        end
    },
    ObjectivesTip = {
        title = "FOLLOW YOUR OBJECTIVES",
        rest = "THEY TEACH YOU HOW TO PLAY",
        checklist = true,
        pointAt = "ObjectivesGui",
        showTime = 6,
        color = Color3_fromRGB_ret10,

        done = function(p11: userdata, p12: any) -- Line: 210, Name: done
            -- upvalues: LocalPlayer (copy)
            return LocalPlayer:GetAttribute("Objective") ~= p12;
        end
    },
    PoliceTip = {
        title = "THE POLICE ARE COMING!",
        rest = "AND RUN FROM THE SCENE",
        rowSize = 25,
        width = 600,
        run = true,
        siren = true,
        buttons = {
            Keyboard = {
                verb = "HOLD",
                key = "SHIFT",
                round = false
            },
            Gamepad = {
                verb = "PRESS",
                key = "L3",
                round = true
            },
            Touch = {
                verb = "TAP",
                key = "SPRINT",
                round = true
            }
        },
        pose = runPose(0),

        done = function(p13: userdata) -- Line: 178, Name: runningAway
            local HumanoidRootPart = p13:FindFirstChild("HumanoidRootPart");

            if not HumanoidRootPart then
                return false;
            end;

            local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;

            return Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude >= 21;
        end
    }
};

local function corner(p15: userdata, p16) -- Line: 227
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p16;
    UICorner.Parent = p15;
end;

local function stroke(p17: userdata, p18, p19: number, p20: number?) -- Line: 233
    local UIStroke = Instance.new("UIStroke");
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = p18;
    UIStroke.Thickness = p19;
    UIStroke.Transparency = p20 or 0;
    UIStroke.Parent = p17;

    return UIStroke;
end;

local function label(p21: userdata, p22: string, p23: number) -- Line: 243
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = p23;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = p22;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.new(0, 0, 1, 0);
    TextLabel.Parent = p21;

    return TextLabel;
end;

local function avatar(p24: userdata, p25: table) -- Line: 257
    -- upvalues: LocalPlayer (copy), pose (copy), math_rad (copy)
    local Character = LocalPlayer.Character;

    if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
        return nil;
    end;

    local Archivable = Character.Archivable;
    Character.Archivable = true;
    local v26 = Character:Clone();
    Character.Archivable = Archivable;

    if not v26 then
        return nil;
    end;

    for _, descendant in v26:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") or (descendant:IsA("Sound") or (descendant:IsA("Tool") or (descendant:IsA("ForceField") or (descendant:IsA("BillboardGui") or descendant:IsA("Highlight"))))) then
            descendant:Destroy();
        end;
    end;

    local v27 = v26:FindFirstChildOfClass("Humanoid");

    if v27 then
        v27.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    end;

    v26:FindFirstChild("HumanoidRootPart").Anchored = true;
    v26:PivotTo(CFrame.identity);
    local WorldModel = Instance.new("WorldModel");
    WorldModel.Parent = p24;
    v26.Parent = WorldModel;
    pose(v26, p25);
    local BoundingBox, v28 = v26:GetBoundingBox();
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 30;
    local v29 = math.max(v28.Y, v28.X * 0.9) * 0.5;
    local v30 = math_rad(Camera.FieldOfView / 2);
    local v31 = v29 / math.tan(v30) / 0.85;
    local Position = BoundingBox.Position;
    local v32 = Position + (CFrame.Angles(0, -0.4363323129985824, 0) * Vector3.new(0, 0.35, -1)).Unit * v31;
    Camera.CFrame = CFrame.lookAt(v32, Position);
    Camera.Parent = p24;
    p24.CurrentCamera = Camera;

    return v26;
end;

local function chevronArrow(u33: userdata, p34: number, p35: number, u36, p37: number?, u38: number?) -- Line: 310
    local u39 = p37 or 0;
    local v40 = p35 * 0.2;
    local v41 = p35 / 2 * 1.4142135623730951;
    local v42 = v40 / 2.8284271247461903;

    local function piece(p43: number, p44: number, p45: number, p46: number, p47: number) -- Line: 315
        -- upvalues: u39 (copy), u36 (copy), u38 (copy), u33 (copy)
        local Frame = Instance.new("Frame");
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromOffset(p43, p44);
        Frame.Size = UDim2.fromOffset(p45 + u39 * 2, p46 + u39 * 2);
        Frame.Rotation = p47;
        Frame.BackgroundColor3 = u36;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = u38 or 1;
        Frame.Parent = u33;
    end;

    piece(p35 / 4 + v42, p35 / 4 + v42, v41, v40, -45);
    piece(p35 / 4 + v42, p35 * 3 / 4 - v42, v41, v40, 45);
    local v48 = v40 * 0.75;
    piece((v48 + p34) / 2, p35 / 2, p34 - v48, v40, 0);
end;

local u49 = nil;
local u50 = nil;
local u51 = nil;

local function show(p52: string) -- Line: 338
    -- upvalues: u14 (copy), u49 (ref), u51 (ref), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret3 (copy), LocalPlayer (copy), u50 (ref), InputKind (copy), Color3_fromRGB_ret2 (copy), avatar (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy), Font_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), TweenService (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret12 (copy), u1 (ref), show (copy), RunService (copy), pose (copy), walkPose (copy), runPose (copy), Color3_fromRGB_ret4 (copy)
    local u53 = u14[p52];

    if not u53 then
        return;
    end;

    if u49 then
        u51 = p52;

        return;
    end;

    local v54 = u53.width or 560;
    local v55 = u53.rowSize or 28;
    local u56 = u53.showTime or 9;
    local color = u53.color;

    if not color then
        if u53.siren then
            color = Color3_fromRGB_ret13;
        else
            color = Color3_fromRGB_ret3;
        end;
    end;

    local Attribute = LocalPlayer:GetAttribute("Objective");
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SneakTipGui";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 6;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    u49 = ScreenGui;
    u50 = p52;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = ScreenGui;

    local function fit() -- Line: 363
        -- upvalues: InputKind (ref), UIScale (copy)
        UIScale.Scale = InputKind.get() ~= "Touch" and 1 or math.clamp(workspace.CurrentCamera.ViewportSize.Y / 700, 0.6, 1);
    end;

    UIScale.Scale = InputKind.get() ~= "Touch" and 1 or math.clamp(workspace.CurrentCamera.ViewportSize.Y / 700, 0.6, 1);
    local Frame = Instance.new("Frame");
    Frame.Name = "Card";
    Frame.AnchorPoint = Vector2.new(0.5, 0);
    Frame.Position = UDim2.new(0.5, 0, 0, -166);
    Frame.Size = UDim2.fromOffset(v54, 136);
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.BackgroundTransparency = 0.12;
    Frame.Parent = ScreenGui;
    local UDim_new_ret = UDim.new(0, 4);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = color;
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 0;
    UIStroke.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Picture";
    Frame2.Position = UDim2.fromOffset(12, 12);
    Frame2.Size = UDim2.fromOffset(112, 112);
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.ClipsDescendants = true;
    Frame2.Parent = Frame;
    local UDim_new_ret2 = UDim.new(0, 3);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2;
    UICorner2.Parent = Frame2;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Color = color;
    UIStroke2.Thickness = 1.5;
    UIStroke2.Transparency = 0.45;
    UIStroke2.Parent = Frame2;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3.fromRGB(44, 66, 110), Color3.fromRGB(12, 16, 28));
    UIGradient.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.84);
    Frame3.Size = UDim2.fromScale(0.62, 0.12);
    Frame3.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame3.BackgroundTransparency = 0.55;
    Frame3.Parent = Frame2;
    local UDim_new_ret3 = UDim.new(1, 0);
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim_new_ret3;
    UICorner3.Parent = Frame3;
    local ViewportFrame = Instance.new("ViewportFrame");
    ViewportFrame.Size = UDim2.fromScale(1, 1);
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.Ambient = Color3.fromRGB(150, 156, 172);
    ViewportFrame.LightColor = Color3.fromRGB(255, 250, 240);
    ViewportFrame.LightDirection = Vector3.new(-0.6, -1, 0.8);
    ViewportFrame.ZIndex = 2;
    ViewportFrame.Parent = Frame2;
    local u57;

    if u53.checklist then
        u57 = nil;
    else
        u57 = avatar(ViewportFrame, u53.pose);
    end;

    local u58 = {};

    if u53.walk then
        for i = 1, 3 do
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "Noise";
            Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame4.Position = UDim2.fromScale(0.5, 0.84);
            Frame4.BackgroundTransparency = 1;
            Frame4.ZIndex = 1;
            Frame4.Parent = Frame2;
            local UDim_new_ret4 = UDim.new(1, 0);
            local UICorner4 = Instance.new("UICorner");
            UICorner4.CornerRadius = UDim_new_ret4;
            UICorner4.Parent = Frame4;
            local UIStroke3 = Instance.new("UIStroke");
            UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke3.Color = Color3_fromRGB_ret9;
            UIStroke3.Thickness = 2.5;
            UIStroke3.Transparency = 1;
            UIStroke3.Parent = Frame4;
            table.insert(u58, Frame4);
            local _ = i;
        end;
    end;

    local u59 = nil;

    if u53.checklist then
        Frame3.Visible = false;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Checklist";
        Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame4.Position = UDim2.fromScale(0.5, 0.52);
        Frame4.Size = UDim2.fromScale(0.74, 0.8);
        Frame4.Rotation = -4;
        Frame4.BackgroundColor3 = Color3.fromRGB(236, 238, 244);
        Frame4.ZIndex = 2;
        Frame4.Parent = Frame2;
        local UDim_new_ret4 = UDim.new(0, 5);
        local UICorner4 = Instance.new("UICorner");
        UICorner4.CornerRadius = UDim_new_ret4;
        UICorner4.Parent = Frame4;
        local Frame5 = Instance.new("Frame");
        Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame5.Position = UDim2.fromScale(0.5, 0);
        Frame5.Size = UDim2.fromScale(0.42, 0.1);
        Frame5.BackgroundColor3 = Color3.fromRGB(70, 76, 92);
        Frame5.ZIndex = 3;
        Frame5.Parent = Frame4;
        local UDim_new_ret5 = UDim.new(0, 3);
        local UICorner5 = Instance.new("UICorner");
        UICorner5.CornerRadius = UDim_new_ret5;
        UICorner5.Parent = Frame5;

        for i, v in { 0.5, 0.42, 0.46 } do
            local v60 = 0.27 + (i - 1) * 0.26;
            local Frame6 = Instance.new("Frame");
            Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame6.Position = UDim2.fromScale(0.2, v60);
            Frame6.Size = UDim2.fromOffset(16, 16);
            Frame6.BackgroundTransparency = 1;
            Frame6.ZIndex = 3;
            Frame6.Parent = Frame4;
            local v61;

            if i == 1 then
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Size = UDim2.fromScale(1.25, 1.25);
                ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Image = "rbxassetid://9754130783";
                ImageLabel.ImageColor3 = Color3.fromRGB(70, 190, 90);
                ImageLabel.ZIndex = 4;
                ImageLabel.Parent = Frame6;
                v61 = u59;
            else
                local UDim_new_ret6 = UDim.new(1, 0);
                local UICorner6 = Instance.new("UICorner");
                UICorner6.CornerRadius = UDim_new_ret6;
                UICorner6.Parent = Frame6;
                local v62;

                if i == 2 then
                    v62 = Color3_fromRGB_ret10;
                else
                    v62 = Color3.fromRGB(168, 172, 186);
                end;

                v61 = Instance.new("UIStroke");
                v61.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                v61.Color = v62;
                v61.Thickness = 2.5;
                v61.Transparency = 0;
                v61.Parent = Frame6;

                if i == 2 then
                    local Frame7 = Instance.new("Frame");
                    Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame7.Position = UDim2.fromScale(0.5, 0.5);
                    Frame7.Size = UDim2.fromOffset(6, 6);
                    Frame7.BackgroundColor3 = Color3_fromRGB_ret10;
                    Frame7.ZIndex = 4;
                    Frame7.Parent = Frame6;
                    local UDim_new_ret7 = UDim.new(1, 0);
                    local UICorner7 = Instance.new("UICorner");
                    UICorner7.CornerRadius = UDim_new_ret7;
                    UICorner7.Parent = Frame7;
                else
                    v61 = u59;
                end;
            end;

            local Frame7 = Instance.new("Frame");
            Frame7.AnchorPoint = Vector2.new(0, 0.5);
            Frame7.Position = UDim2.fromScale(0.36, v60);
            Frame7.Size = UDim2.new(v, 0, 0, 6);
            local v63;

            if i == 2 then
                v63 = Color3.fromRGB(70, 76, 92);
            else
                v63 = Color3.fromRGB(160, 165, 180);
            end;

            Frame7.BackgroundColor3 = v63;
            Frame7.ZIndex = 3;
            Frame7.Parent = Frame4;
            local UDim_new_ret6 = UDim.new(1, 0);
            local UICorner6 = Instance.new("UICorner");
            UICorner6.CornerRadius = UDim_new_ret6;
            UICorner6.Parent = Frame7;
            u59 = v61;
        end;
    end;

    local title = u53.title;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 32;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = title;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.new(0, 0, 1, 0);
    TextLabel.Parent = Frame;
    TextLabel.AutomaticSize = Enum.AutomaticSize.None;
    TextLabel.Position = UDim2.fromOffset(142, 20);
    TextLabel.Size = UDim2.new(1, -154, 0, 36);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextColor3 = u53.titleColor or Color3_fromRGB_ret;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Hint";
    Frame4.BackgroundTransparency = 1;
    Frame4.Position = UDim2.fromOffset(142, 66);
    Frame4.Size = UDim2.new(1, -154, 0, 44);
    Frame4.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 10);
    UIListLayout.Parent = Frame4;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.TextSize = v55;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel2.Size = UDim2.new(0, 0, 1, 0);
    TextLabel2.Parent = Frame4;
    TextLabel2.LayoutOrder = 1;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Key";
    Frame5.LayoutOrder = 2;
    Frame5.BackgroundTransparency = 1;
    Frame5.AutomaticSize = Enum.AutomaticSize.X;
    Frame5.Size = UDim2.fromOffset(0, 44);
    Frame5.Parent = Frame4;
    local Frame6 = Instance.new("Frame");
    Frame6.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame6.Position = UDim2.fromOffset(0, 4);
    Frame6.Size = UDim2.new(1, 0, 1, -4);
    Frame6.Parent = Frame5;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.BackgroundColor3 = Color3_fromRGB_ret5;
    TextLabel3.FontFace = Font_new_ret;
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel3.Size = UDim2.fromOffset(0, 40);
    TextLabel3.Parent = Frame5;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 12);
    UIPadding.PaddingRight = UDim.new(0, 12);
    UIPadding.Parent = TextLabel3;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MinSize = Vector2.new(40, 40);
    UISizeConstraint.Parent = TextLabel3;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke3.Color = Color3_fromRGB_ret7;
    UIStroke3.Thickness = 2;
    UIStroke3.Transparency = 0;
    UIStroke3.Parent = TextLabel3;
    local UICorner4 = Instance.new("UICorner");
    UICorner4.Parent = TextLabel3;
    local UICorner5 = Instance.new("UICorner");
    UICorner5.Parent = Frame6;
    local rest = u53.rest;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = Font_new_ret;
    TextLabel4.TextSize = v55;
    TextLabel4.TextColor3 = Color3_fromRGB_ret;
    TextLabel4.Text = rest;
    TextLabel4.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel4.Size = UDim2.new(0, 0, 1, 0);
    TextLabel4.Parent = Frame4;
    TextLabel4.LayoutOrder = 3;

    if not u53.buttons then
        TextLabel2.Visible = false;
        Frame5.Visible = false;
    end;

    local function words() -- Line: 559
        -- upvalues: u53 (copy), InputKind (ref), UIScale (copy), TextLabel2 (copy), TextLabel3 (copy), UIPadding (copy), Frame5 (copy), UICorner4 (copy), UICorner5 (copy), UIStroke3 (copy), color (copy), Color3_fromRGB_ret7 (ref)
        if not u53.buttons then
            UIScale.Scale = InputKind.get() ~= "Touch" and 1 or math.clamp(workspace.CurrentCamera.ViewportSize.Y / 700, 0.6, 1);

            return;
        end;

        local v64 = u53.buttons[InputKind.get()] or u53.buttons.Keyboard;
        TextLabel2.Text = v64.verb;
        TextLabel3.Text = v64.key;
        TextLabel3.TextSize = #v64.key > 2 and 13 or 24;
        local v65;

        if v64.round then
            v65 = Enum.AutomaticSize.None;
        else
            v65 = Enum.AutomaticSize.X;
        end;

        TextLabel3.AutomaticSize = v65;
        local v66;

        if v64.round then
            v66 = UDim2.fromOffset(48, 48);
        else
            v66 = UDim2.fromOffset(0, 40);
        end;

        TextLabel3.Size = v66;
        UIPadding.PaddingLeft = UDim.new(0, v64.round and 0 or 12);
        UIPadding.PaddingRight = UIPadding.PaddingLeft;
        local v67;

        if v64.round then
            v67 = Enum.AutomaticSize.None;
        else
            v67 = Enum.AutomaticSize.X;
        end;

        Frame5.AutomaticSize = v67;
        Frame5.Size = UDim2.fromOffset(v64.round and 48 or 0, v64.round and 52 or 44);
        local v68;

        if v64.round then
            v68 = UDim.new(1, 0);
        else
            v68 = UDim.new(0, 6);
        end;

        UICorner4.CornerRadius = v68;
        UICorner5.CornerRadius = v68;
        local v69;

        if v64.round then
            v69 = color;
        else
            v69 = Color3_fromRGB_ret7;
        end;

        UIStroke3.Color = v69;
        UIScale.Scale = InputKind.get() ~= "Touch" and 1 or math.clamp(workspace.CurrentCamera.ViewportSize.Y / 700, 0.6, 1);
    end;

    words();
    local u70 = InputKind.Changed:Connect(words);
    local Frame7 = Instance.new("Frame");
    Frame7.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame7.BorderSizePixel = 0;
    Frame7.Position = UDim2.new(0, 142, 1, -16);
    Frame7.Size = UDim2.new(1, -154, 0, 4);
    Frame7.Parent = Frame;
    local UDim_new_ret4 = UDim.new(1, 0);
    local UICorner6 = Instance.new("UICorner");
    UICorner6.CornerRadius = UDim_new_ret4;
    UICorner6.Parent = Frame7;
    local Frame8 = Instance.new("Frame");
    Frame8.BackgroundColor3 = color;
    Frame8.BorderSizePixel = 0;
    Frame8.Size = UDim2.fromScale(1, 1);
    Frame8.Parent = Frame7;
    local UDim_new_ret5 = UDim.new(1, 0);
    local UICorner7 = Instance.new("UICorner");
    UICorner7.CornerRadius = UDim_new_ret5;
    UICorner7.Parent = Frame8;
    TweenService:Create(Frame, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0, 18)
    }):Play();
    TweenService:Create(Frame8, TweenInfo.new(u56, Enum.EasingStyle.Linear), {
        Size = UDim2.fromScale(0, 1)
    }):Play();
    local u71, u72, u73, u74, u75, u76;

    if u53.pointAt then
        u71 = Instance.new("ScreenGui");
        u71.Name = "TipPointer";
        u71.ResetOnSpawn = false;
        u71.DisplayOrder = 5;
        u71.Parent = LocalPlayer:WaitForChild("PlayerGui");
        u72 = Instance.new("Frame");
        u72.Name = "Glow";
        u72.BackgroundTransparency = 1;
        u72.Visible = false;
        u72.Parent = u71;
        local UDim_new_ret6 = UDim.new(0, 6);
        local UICorner8 = Instance.new("UICorner");
        UICorner8.CornerRadius = UDim_new_ret6;
        UICorner8.Parent = u72;
        local UIStroke4 = Instance.new("UIStroke");
        UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke4.Color = Color3_fromRGB_ret10;
        UIStroke4.Thickness = 3;
        UIStroke4.Transparency = 0;
        UIStroke4.Parent = u72;
        u73 = UIStroke4;
        u74 = Instance.new("Frame");
        u74.Name = "Arrow";
        u74.AnchorPoint = Vector2.new(0, 0.5);
        u74.Size = UDim2.fromOffset(76, 42);
        u74.BackgroundTransparency = 1;
        u74.Visible = false;
        u74.Parent = u71;
        u75 = Instance.new("Frame");
        u75.Name = "Drawn";
        u75.Size = UDim2.fromScale(1, 1);
        u75.BackgroundTransparency = 1;
        u75.Parent = u74;
        local u77 = Color3_fromRGB_ret11;
        local u78 = 2.5;
        local u79 = 1;

        local function v85(p80: number, p81: number, p82: number, p83: number, p84: number) -- Line: 315
            -- upvalues: u78 (copy), u77 (copy), u79 (copy), u75 (copy)
            local Frame9 = Instance.new("Frame");
            Frame9.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame9.Position = UDim2.fromOffset(p80, p81);
            Frame9.Size = UDim2.fromOffset(p82 + u78 * 2, p83 + u78 * 2);
            Frame9.Rotation = p84;
            Frame9.BackgroundColor3 = u77;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = u79 or 1;
            Frame9.Parent = u75;
        end;

        v85(13.469848480983499, 13.469848480983499, 29.698484809834998, 8.4, -45);
        v85(13.469848480983499, 28.5301515190165, 29.698484809834998, 8.4, 45);
        v85(41.15, 21, 69.7, 8.4, 0);
        local u86 = Color3_fromRGB_ret12;
        local u87 = 0;
        local u88 = 2;

        local function v94(p89: number, p90: number, p91: number, p92: number, p93: number) -- Line: 315
            -- upvalues: u87 (copy), u86 (copy), u88 (copy), u75 (copy)
            local Frame9 = Instance.new("Frame");
            Frame9.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame9.Position = UDim2.fromOffset(p89, p90);
            Frame9.Size = UDim2.fromOffset(p91 + u87 * 2, p92 + u87 * 2);
            Frame9.Rotation = p93;
            Frame9.BackgroundColor3 = u86;
            Frame9.BorderSizePixel = 0;
            Frame9.ZIndex = u88 or 1;
            Frame9.Parent = u75;
        end;

        v94(13.469848480983499, 13.469848480983499, 29.698484809834998, 8.4, -45);
        v94(13.469848480983499, 28.5301515190165, 29.698484809834998, 8.4, 45);
        v94(41.15, 21, 69.7, 8.4, 0);
        u76 = Instance.new("ImageLabel");
        u76.Name = "Icon";
        u76.AnchorPoint = Vector2.new(0, 0.5);
        u76.Position = UDim2.fromScale(0, 0.5);
        u76.Size = UDim2.fromOffset(64, 64);
        u76.BackgroundTransparency = 1;
        u76.ScaleType = Enum.ScaleType.Fit;
        u76.Image = "rbxassetid://106150042580523";
        u76.ZIndex = 3;
        u76.Visible = u1;
        u76.Parent = u74;
        u75.Visible = not u1;
    else
        u71 = nil;
        u72 = nil;
        u73 = nil;
        u74 = nil;
        u76 = nil;
        u75 = nil;
    end;

    local function pointAt(p95: number) -- Line: 656
        -- upvalues: u71 (ref), u72 (ref), u73 (ref), u74 (ref), LocalPlayer (ref), u53 (copy), u76 (ref), u75 (ref), u1 (ref)
        if not (u71 and (u72 and (u73 and u74))) then
            return;
        end;

        local v96 = LocalPlayer.PlayerGui:FindFirstChild(u53.pointAt);
        local v97;

        if v96 then
            v97 = v96:FindFirstChild("Panel");
        else
            v97 = v96;
        end;

        local v98;

        if v97 == nil then
            v98 = false;
        else
            v98 = v97:IsA("GuiObject") and (v97.Visible and v96.Enabled) and v97.AbsoluteSize.Y > 4;
        end;

        u72.Visible = v98;
        u74.Visible = v98;

        if not v98 then
            return;
        end;

        local AbsolutePosition = v97.AbsolutePosition;
        local AbsoluteSize = v97.AbsoluteSize;
        local AbsolutePosition2 = u71.AbsolutePosition;
        u72.Position = UDim2.fromOffset(AbsolutePosition.X - AbsolutePosition2.X - 5, AbsolutePosition.Y - AbsolutePosition2.Y - 5);
        u72.Size = UDim2.fromOffset(AbsoluteSize.X + 10, AbsoluteSize.Y + 10);
        u73.Transparency = (math.sin(p95 * 5) * 0.5 + 0.5) * 0.45 + 0.15;

        if u76 and (u75 and (u1 and not u76.Visible)) then
            u76.Visible = true;
            u75.Visible = false;
        end;

        local v99 = math.cos(p95 * 4.5) * 0.5 + 0.5;
        u74.Position = UDim2.fromOffset(AbsolutePosition.X - AbsolutePosition2.X + AbsoluteSize.X + 12 + v99 * 11, AbsolutePosition.Y - AbsolutePosition2.Y + AbsoluteSize.Y / 2);
    end;

    local os_clock_ret = os.clock();
    local u100 = false;
    local u101 = nil;
    local u102 = nil;

    local function close() -- Line: 688
        -- upvalues: u100 (ref), u70 (copy), u71 (ref), TweenService (ref), Frame (copy), u102 (ref), ScreenGui (copy), u49 (ref), u50 (ref), u51 (ref), show (ref)
        if u100 then
            return;
        end;

        u100 = true;
        u70:Disconnect();

        if u71 then
            u71:Destroy();
        end;

        local v103 = TweenService:Create(Frame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, 0, 0, -166)
        });
        v103.Completed:Connect(function() -- Line: 698
            -- upvalues: u102 (ref), ScreenGui (ref), u49 (ref), u50 (ref), u51 (ref), show (ref)
            u102:Disconnect();
            ScreenGui:Destroy();
            u49 = nil;
            u50 = nil;
            local v104 = u51;
            u51 = nil;

            if v104 then
                show(v104);
            end;
        end);
        v103:Play();
    end;

    u102 = RunService.RenderStepped:Connect(function() -- Line: 711
        -- upvalues: pointAt (copy), u59 (ref), u53 (copy), u101 (ref), TextLabel (copy), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret (ref), u58 (copy), os_clock_ret (copy), u57 (copy), pose (ref), walkPose (ref), runPose (ref), u100 (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret3 (ref), UIStroke (copy), Frame8 (copy), LocalPlayer (ref), Attribute (copy), Color3_fromRGB_ret4 (ref), u56 (copy), close (copy)
        local os_clock_ret2 = os.clock();
        pointAt(os_clock_ret2);

        if u59 then
            u59.Transparency = 0.5 - math.sin(os_clock_ret2 * 5) * 0.5;
        end;

        if u53.pulse and not u101 then
            TextLabel.TextColor3 = Color3_fromRGB_ret9:Lerp(Color3_fromRGB_ret, math.sin(os_clock_ret2 * 5) * 0.5 + 0.5);
        end;

        for i, v in u58 do
            local v105 = ((os_clock_ret2 - os_clock_ret) / 1.2 + (i - 1) / #u58) % 1;
            local v106 = v:FindFirstChildOfClass("UIStroke");

            if u101 then
                v106.Transparency = 1;
            else
                v.Size = UDim2.fromScale(0.25 + 0.85 * v105, (0.25 + 0.85 * v105) * 0.32);
                v106.Transparency = 0.1 + 0.9 * v105;
            end;
        end;

        if u57 and u57.Parent then
            if u53.walk then
                if u101 then
                    pose(u57, u53.quietPose);
                    u57:PivotTo(CFrame.Angles(0, math.sin((os_clock_ret2 - os_clock_ret) * 0.9) * 0.5585053606381855, 0));
                else
                    pose(u57, (walkPose(os_clock_ret2 - os_clock_ret)));
                    local math_sin_ret = math.sin((os_clock_ret2 - os_clock_ret) * 6.5);
                    local v107 = math.abs(math_sin_ret) * 0.06;
                    u57:PivotTo(CFrame.new(0, v107, 0) * CFrame.Angles(0, 0.9599310885968813, 0));
                end;
            elseif u53.run then
                pose(u57, (runPose(os_clock_ret2 - os_clock_ret)));
                local math_sin_ret = math.sin((os_clock_ret2 - os_clock_ret) * 9);
                local v108 = math.abs(math_sin_ret) * 0.12;
                u57:PivotTo(CFrame.new(0, v108, 0) * CFrame.Angles(0, 0.9599310885968813, 0));
            else
                u57:PivotTo(CFrame.Angles(0, math.sin((os_clock_ret2 - os_clock_ret) * 0.9) * 0.5585053606381855, 0));
            end;
        end;

        if u100 then
            return;
        end;

        if u53.siren and not u101 then
            local v109;

            if math.floor((os_clock_ret2 - os_clock_ret) / 0.3) % 2 == 0 then
                v109 = Color3_fromRGB_ret13;
            else
                v109 = Color3_fromRGB_ret3;
            end;

            UIStroke.Color = v109;
            Frame8.BackgroundColor3 = v109;
        end;

        local Character = LocalPlayer.Character;

        if not u101 and (Character and u53.done(Character, Attribute)) then
            u101 = os_clock_ret2;
            UIStroke.Color = Color3_fromRGB_ret4;
            Frame8.BackgroundColor3 = Color3_fromRGB_ret4;

            if u53.titleColor then
                TextLabel.TextColor3 = Color3_fromRGB_ret4;
            end;
        end;

        if u101 and (os_clock_ret2 - u101 >= 0.9 and os_clock_ret2 - os_clock_ret >= 3) or u56 <= os_clock_ret2 - os_clock_ret then
            close();
        end;
    end);
end;

local u110 = {};

local function enqueue(p111: string) -- Line: 780
    -- upvalues: u50 (ref), u110 (copy), u49 (ref), show (copy)
    if p111 == u50 or table.find(u110, p111) then
        return;
    end;

    if u49 or #u110 > 0 then
        table.insert(u110, p111);

        return;
    end;

    show(p111);
end;

task.spawn(function() -- Line: 790
    -- upvalues: u49 (ref), u51 (ref), u110 (copy), show (copy)
    while true do
        repeat
            task.wait(0.25);
        until not (u49 or (u51 or (#u110 <= 0 or u110[1] == "__ride")));

        show(table.remove(u110, 1));
    end;
end);
Notify.OnClientEvent:Connect(function(u112: string) -- Line: 799
    -- upvalues: u50 (ref), u110 (copy), u49 (ref), show (copy), LocalPlayer (copy)
    if u112 == "SneakTip" or u112 == "PoliceTip" then
        if u112 ~= u50 then
            if table.find(u110, u112) then
                return;
            end;

            if u49 or #u110 > 0 then
                table.insert(u110, u112);

                return;
            end;

            show(u112);
        end;
    elseif u112 == "ObjectivesTip" then
        table.insert(u110, 1, "__ride");
        task.spawn(function() -- Line: 804
            -- upvalues: LocalPlayer (ref), u110 (ref), u49 (ref), u112 (copy), show (ref)
            local TravelGui = LocalPlayer.PlayerGui:FindFirstChild("TravelGui");

            if TravelGui then
                TravelGui = TravelGui:FindFirstChild("Cover");
            end;

            local os_clock_ret = os.clock();

            while TravelGui and (TravelGui:IsA("GuiObject") and (TravelGui.BackgroundTransparency < 0.99 and os.clock() - os_clock_ret < 12)) do
                task.wait(0.1);
            end;

            task.wait(0.8);
            local table_find_ret = table.find(u110, "__ride");

            if table_find_ret then
                table.remove(u110, table_find_ret);
            end;

            if u49 then
                table.insert(u110, 1, u112);

                return;
            end;

            show(u112);
        end);
    end;
end);

if RunService:IsStudio() then
    local BindableEvent = Instance.new("BindableEvent");
    BindableEvent.Name = "Preview";
    BindableEvent.Event:Connect(function(p113: string?) -- Line: 829
        -- upvalues: show (copy)
        show(p113 or "SneakTip");
    end);
    BindableEvent.Parent = script;
end;