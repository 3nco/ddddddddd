-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Color3_fromRGB_ret = Color3.fromRGB(122, 178, 240);
local Color3_fromRGB_ret2 = Color3.fromRGB(236, 238, 242);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 156, 168);
local Color3_fromRGB_ret4 = Color3.fromRGB(22, 23, 28);
local Color3_fromRGB_ret5 = Color3.fromRGB(5, 6, 8);
local u1 = {
    TIPS = {
        {
            model = "Sneaking",
            title = "Sneaking",
            text = "People inside can hear you walking round their house. Press [C] to sneak - it makes no noise.",
            yaw = 210,
            pitch = 15
        },
        {
            model = "Lockpick",
            title = "Lockpicks",
            text = "Look right at a locked door\'s outside knob and hold [E] to pick it. It only makes a little noise.",
            yaw = 90,
            roll = 30
        },
        {
            model = "GlassCutter",
            title = "Glass cutters",
            text = "Hold [E] on a window to cut the glass out quietly. A rock through it is loud - anyone home will hear it.",
            stand = CFrame.Angles(0, 0, -1.9198621771937625)
        },
        {
            model = "Rock",
            title = "Rocks",
            text = "Rocks lie on the grass round the houses. Press [Right Click] to throw one - through a window, or at someone\'s head."
        },
        {
            model = "Phone",
            title = "Phone calls",
            text = "Anyone who spots you phones the police, but a call takes a few seconds. Knock them out before it gets through.",
            pitch = 55
        },
        {
            model = "ZipTies",
            title = "Zip ties",
            text = "Knocked-out people call the cops when they wake up. Hold [E] on them to tie them up first.",
            pitch = 30
        },
        {
            model = "SecurityCamera",
            title = "Security cameras",
            text = "A camera that sees you sets off a siren. Break it first - or get Eye Sight to see what it sees.",
            yaw = 150
        },
        {
            model = "ACGas",
            title = "AC gas",
            text = "Hold the tank and hold [E] on a building\'s outdoor AC unit - everyone inside falls asleep. Hack any fire alarms first.",
            stand = CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
        },
        {
            model = "Masterpiece",
            title = "Heavy loot",
            text = "Paintings, TVs and computers are worth the most, but they slow you down and won\'t fit in your hotbar. Get Lifter to carry them.",
            yaw = 180
        },
        {
            model = "Package",
            title = "Mailboxes",
            text = "Hold [E] on a house\'s mailbox and a package drops out. Press [F] to tear it open - some hold an axe or a pistol."
        },
        {
            model = "MedKit",
            title = "Med Kits",
            text = "With a Med Kit in your hands or your hotbar, you can get a downed teammate back on their feet."
        },
        {
            model = "Bat",
            title = "Security guards",
            text = "Guards are armed, and rocks just bounce off them. Creep up on one - a single swing of a bat knocks them out.",
            stand = CFrame.Angles(0, 0, 1.2217304763960306)
        },
        {
            model = "PoliceRadio",
            title = "Police radios",
            text = "Cops call for backup over the radio. Stop them before they get through and nobody else comes.",
            yaw = 180
        },
        {
            model = "PoliceDog",
            title = "Police dogs",
            text = "Dogs follow your scent, but they don\'t count as seeing you. Stay out of sight till the search runs out and they give up.",
            yaw = 140
        },
        {
            model = "Blowtorch",
            title = "Safes",
            text = "Safes sit in basements and rich homes. Aim a blowtorch at the door, then click and hold till it burns open.",
            stand = CFrame.Angles(0, 0, 1.5707963267948966)
        },
        {
            model = "DesertMap",
            title = "The desert",
            text = "The Desert Map is on the police chief\'s desk. With it on you, press [E] on the hideout\'s job board and pick the desert.",
            pitch = 50
        }
    }
};
local u2 = 0;
local u3 = false;

local function new(p4: string, p5: table) -- Line: 60
    local Instance_new_ret = Instance.new(p4);

    for i, v in p5 do
        if i ~= "Parent" then
            Instance_new_ret[i] = v;
        end;
    end;

    Instance_new_ret.Parent = p5.Parent;

    return Instance_new_ret;
end;

local function label(p6: string, p7: userdata, p8: any, p9, p10: table) -- Line: 71
    local v11 = p7:FindFirstChild(p6);

    if v11 then
        return v11;
    end;

    local v12 = {
        BackgroundTransparency = 1,
        TextWrapped = true,
        RichText = true,
        Text = "",
        Name = p6,
        FontFace = Font.new("rbxasset://fonts/families/RobotoCondensed.json", p8),
        TextColor3 = p9,
        Parent = p7
    };

    for i, v in p10 do
        v12[i] = v;
    end;

    local TextLabel = Instance.new("TextLabel");

    for i, v in v12 do
        if i ~= "Parent" then
            TextLabel[i] = v;
        end;
    end;

    TextLabel.Parent = v12.Parent;

    return TextLabel;
end;

function u1.build(p13: userdata) -- Line: 104
    -- upvalues: u3 (ref), ReplicatedStorage (copy), ContentProvider (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret2 (copy), label (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    if not u3 then
        u3 = true;
        task.spawn(function() -- Line: 110
            -- upvalues: ReplicatedStorage (ref), ContentProvider (ref)
            local LoadingModels = ReplicatedStorage:FindFirstChild("LoadingModels");

            if LoadingModels then
                pcall(ContentProvider.PreloadAsync, ContentProvider, { LoadingModels });
            end;
        end);
    end;

    p13.BackgroundColor3 = Color3.new(1, 1, 1);
    p13.BorderSizePixel = 0;

    if not p13:FindFirstChild("Shade") then
        local v14 = {
            Name = "Shade",
            Rotation = 90,
            Color = ColorSequence.new(Color3_fromRGB_ret4, Color3_fromRGB_ret5),
            Parent = p13
        };
        local UIGradient = Instance.new("UIGradient");

        for i, v in v14 do
            if i ~= "Parent" then
                UIGradient[i] = v;
            end;
        end;

        UIGradient.Parent = v14.Parent;
    end;

    local View = p13:FindFirstChild("View");

    if not View then
        local v15 = {
            Name = "View",
            BackgroundTransparency = 1,
            LightDirection = Vector3.new(-0.5, -1, -0.7),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.44),
            Size = UDim2.fromScale(1, 0.56),
            Ambient = Color3.fromRGB(160, 160, 170),
            LightColor = Color3.fromRGB(255, 246, 232),
            Parent = p13
        };
        View = Instance.new("ViewportFrame");

        for i, v in v15 do
            if i ~= "Parent" then
                View[i] = v;
            end;
        end;

        View.Parent = v15.Parent;
        local v16 = {
            AspectRatio = 1.3,
            DominantAxis = Enum.DominantAxis.Height,
            Parent = View
        };
        local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");

        for i, v in v16 do
            if i ~= "Parent" then
                UIAspectRatioConstraint[i] = v;
            end;
        end;

        UIAspectRatioConstraint.Parent = v16.Parent;
        local v17 = {
            FieldOfView = 30,
            Parent = View
        };
        local Camera = Instance.new("Camera");

        for i, v in v17 do
            if i ~= "Parent" then
                Camera[i] = v;
            end;
        end;

        Camera.Parent = v17.Parent;
        View.CurrentCamera = Camera;
    end;

    local Tip = p13:FindFirstChild("Tip");

    if not Tip then
        local v18 = {
            Name = "Tip",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 1),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = p13
        };
        Tip = Instance.new("Frame");

        for i, v in v18 do
            if i ~= "Parent" then
                Tip[i] = v;
            end;
        end;

        Tip.Parent = v18.Parent;
        local v19 = {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4),
            Parent = Tip
        };
        local UIListLayout = Instance.new("UIListLayout");

        for i, v in v19 do
            if i ~= "Parent" then
                UIListLayout[i] = v;
            end;
        end;

        UIListLayout.Parent = v19.Parent;
    end;

    local Corner = p13:FindFirstChild("Corner");

    if not Corner then
        local v20 = {
            Name = "Corner",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 1),
            Size = UDim2.fromOffset(600, 30),
            Parent = p13
        };
        Corner = Instance.new("Frame");

        for i, v in v20 do
            if i ~= "Parent" then
                Corner[i] = v;
            end;
        end;

        Corner.Parent = v20.Parent;
        local v21 = {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10),
            Parent = Corner
        };
        local UIListLayout = Instance.new("UIListLayout");

        for i, v in v21 do
            if i ~= "Parent" then
                UIListLayout[i] = v;
            end;
        end;

        UIListLayout.Parent = v21.Parent;
    end;

    local Dot = Corner:FindFirstChild("Dot");

    if not Dot then
        local v22 = {
            Name = "Dot",
            LayoutOrder = 2,
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(7, 7),
            BackgroundColor3 = Color3_fromRGB_ret2,
            Parent = Corner
        };
        Dot = Instance.new("Frame");

        for i, v in v22 do
            if i ~= "Parent" then
                Dot[i] = v;
            end;
        end;

        Dot.Parent = v22.Parent;
        local v23 = {
            CornerRadius = UDim.new(1, 0),
            Parent = Dot
        };
        local UICorner = Instance.new("UICorner");

        for i, v in v23 do
            if i ~= "Parent" then
                UICorner[i] = v;
            end;
        end;

        UICorner.Parent = v23.Parent;
    end;

    local v24 = {
        root = p13,
        view = View,
        title = label("Title", Tip, Enum.FontWeight.Medium, Color3_fromRGB_ret, {
            LayoutOrder = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
            TextXAlignment = Enum.TextXAlignment.Left
        }),
        body = label("Body", Tip, Enum.FontWeight.Regular, Color3_fromRGB_ret2, {
            LayoutOrder = 2,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
            TextXAlignment = Enum.TextXAlignment.Left
        }),
        where = label("Where", Corner, Enum.FontWeight.Medium, Color3_fromRGB_ret3, {
            LayoutOrder = 1,
            TextWrapped = false,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromScale(0, 1),
            TextXAlignment = Enum.TextXAlignment.Right
        }),
        dot = Dot
    };

    if p13.BackgroundTransparency >= 1 then
        v24.view.ImageTransparency = 1;
        v24.dot.BackgroundTransparency = 1;

        for _, v in { v24.title, v24.body, v24.where } do
            v.TextTransparency = 1;
        end;
    end;

    return v24;
end;

local function fit(p25: table) -- Line: 193
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local math_clamp_ret = math.clamp((not workspace_CurrentCamera and 820 or workspace_CurrentCamera.ViewportSize.Y) / 820, 0.62, 1.3);
    local math_floor_ret = math.floor(math_clamp_ret * 44);
    local Parent = p25.title.Parent;
    Parent.Position = UDim2.new(0, math_floor_ret, 1, -math.floor(math_clamp_ret * 38));
    Parent.Size = UDim2.new(0.62, 0, 0, 0);
    p25.title.TextSize = math.floor(math_clamp_ret * 27);
    p25.body.TextSize = math.floor(math_clamp_ret * 21);
    local Parent2 = p25.where.Parent;
    Parent2.Position = UDim2.new(1, -math_floor_ret, 1, -math.floor(math_clamp_ret * 38));
    Parent2.Size = UDim2.fromOffset(600, (math.floor(math_clamp_ret * 24)));
    p25.where.TextSize = math.floor(math_clamp_ret * 17);
end;

function u1.show(p26: table, p27: number?, p28: function?) -- Line: 211
    -- upvalues: ReplicatedStorage (copy), u1 (copy), u2 (ref), fit (copy)
    local LoadingModels = ReplicatedStorage:FindFirstChild("LoadingModels");
    local v29 = {};

    for i, v in u1.TIPS do
        if LoadingModels and (LoadingModels:FindFirstChild(v.model) and i ~= u2) then
            table.insert(v29, i);
        end;
    end;

    local v30 = p27 or (v29[math.random((math.max(#v29, 1)))] or 1);
    u2 = v30;
    local v31 = u1.TIPS[v30];
    fit(p26);
    p26.title.Text = v31.title;
    local v32;

    if p28 then
        v32 = p28(v31.text);
    else
        v32 = v31.text;
    end;

    p26.body.Text = v32:gsub("%[[^%]]+%]", "<font color=\"#F2C04E\">%0</font>");
    local view = p26.view;

    for _, child in view:GetChildren() do
        if child:IsA("Model") then
            child:Destroy();
        end;
    end;

    if LoadingModels then
        LoadingModels = LoadingModels:FindFirstChild(v31.model);
    end;

    if LoadingModels then
        local v33 = LoadingModels:Clone();
        local _, v34 = v33:GetBoundingBox();
        v33.Parent = view;
        view:SetAttribute("Yaw", (math.rad(v31.yaw or 0)));
        view:SetAttribute("Pitch", (math.rad(v31.pitch or 0)));
        view:SetAttribute("Roll", (math.rad(v31.roll or 0)));
        view:SetAttribute("Stand", v31.stand or CFrame.identity);
        local v35 = v34.Magnitude / 2 / 0.2679491924311227 * 1.05;
        view.CurrentCamera.CFrame = CFrame.lookAt(Vector3.new(0, v35 * 0.2, v35), Vector3.new(0, 0, 0));
        u1.spin(p26);
    end;

    return v30;
end;

function u1.spin(p36: table) -- Line: 253
    local v37 = p36.view:FindFirstChildOfClass("Model");

    if not v37 or p36.root.BackgroundTransparency >= 1 then
        return;
    end;

    local v38 = os.clock() * 0.5;
    local v39 = math.sin(v38) * 0.6108652381980153;
    local v40 = p36.view:GetAttribute("Yaw") or 0;
    local v41 = p36.view:GetAttribute("Pitch") or 0;
    local v42 = p36.view:GetAttribute("Roll") or 0;
    local Attribute = p36.view:GetAttribute("Stand");
    local v43 = CFrame.Angles(0, v39 + v40, 0) * CFrame.Angles(v41, 0, 0) * CFrame.Angles(0, 0, v42);

    if typeof(Attribute) ~= "CFrame" then
        Attribute = CFrame.identity;
    end;

    v37:PivotTo(v43 * Attribute);
    local dot = p36.dot;
    local v44;

    if p36.root.BackgroundTransparency > 0 then
        v44 = p36.dot.BackgroundTransparency;
    else
        local v45 = os.clock() * 4;
        v44 = (math.sin(v45) * 0.5 + 0.5) * 0.6 + 0.15;
    end;

    dot.BackgroundTransparency = v44;
end;

function u1.fade(p46: table, p47: boolean, p48: userdata) -- Line: 268
    -- upvalues: fit (copy), TweenService (copy)
    local v49 = p47 and 0 or 1;

    if p47 then
        fit(p46);
    end;

    TweenService:Create(p46.root, p48, {
        BackgroundTransparency = v49
    }):Play();
    TweenService:Create(p46.view, p48, {
        ImageTransparency = v49
    }):Play();
    TweenService:Create(p46.dot, p48, {
        BackgroundTransparency = v49
    }):Play();

    for _, v in { p46.title, p46.body, p46.where } do
        TweenService:Create(v, p48, {
            TextTransparency = v49
        }):Play();
    end;
end;

return u1;