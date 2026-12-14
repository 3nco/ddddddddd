-- Decompiled with Potassium's decompiler.

local u1 = {
    FRAME = 26,
    WOOD = Color3.fromRGB(86, 56, 34),
    WOOD_LIGHT = Color3.fromRGB(128, 86, 52),
    WOOD_DARK = Color3.fromRGB(54, 34, 20),
    CORK = Color3.fromRGB(180, 132, 84),
    SHADOW = Color3.fromRGB(26, 16, 8),
    YARN = Color3.fromRGB(190, 26, 34)
};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local Color3_fromRGB_ret = Color3.fromRGB(255, 228, 184);

local function rect(p2: userdata, p3: number, p4: number, p5: number, p6: number, p7, p8: number) -- Line: 43
    local Frame = Instance.new("Frame");
    Frame.Position = UDim2.fromOffset(p3, p4);
    Frame.Size = UDim2.fromOffset(p5, p6);
    Frame.BackgroundColor3 = p7;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p8;
    Frame.Parent = p2;

    return Frame;
end;

local function round(p9: userdata, p10: number) -- Line: 54
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p10);
    UICorner.Parent = p9;
end;

function u1.texture(p11: userdata, p12: number, p13: number, p14: table?) -- Line: 60
    -- upvalues: u1 (copy), Color3_new_ret (copy), Color3_new_ret2 (copy), Color3_fromRGB_ret (copy)
    local v15 = p14 or {};
    local v16 = v15.color or u1.CORK;
    p11.BackgroundColor3 = Color3_new_ret;
    p11.BackgroundTransparency = 0;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = ColorSequence.new(v16:Lerp(Color3_new_ret, 0.06), v16:Lerp(Color3_new_ret2, 0.1));
    UIGradient.Rotation = 35;
    UIGradient.Parent = p11;
    local Random_new_ret = Random.new(v15.seed or 21);
    local v17 = v15.density or 360;
    local v18 = v16:Lerp(Color3_new_ret2, 0.35);
    local v19 = v16:Lerp(Color3_fromRGB_ret, 0.5);
    local v20 = v16:Lerp(Color3_new_ret2, 0.62);

    for i = 1, math.floor(p12 * p13 / v17) do
        local v21 = Random_new_ret:NextNumber();
        local v22 = v21 < 0.62 and 2 or (v21 < 0.92 and 3 or Random_new_ret:NextInteger(4, 5));
        local v23 = Random_new_ret:NextNumber(-1, 1);
        local v24 = Random_new_ret:NextInteger(0, (math.max(0, p12 - v22)));
        local v25 = Random_new_ret:NextInteger(0, (math.max(0, p13 - v22)));
        local v26;

        if v23 < 0 then
            v26 = v16:Lerp(v18, -v23);
        else
            v26 = v16:Lerp(v19, v23);
        end;

        local Frame = Instance.new("Frame");
        Frame.Position = UDim2.fromOffset(v24, v25);
        Frame.Size = UDim2.fromOffset(v22, v22);
        Frame.BackgroundColor3 = v26;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 1;
        Frame.Parent = p11;
        local v27;

        if v22 > 2 then
            Frame.Rotation = Random_new_ret:NextInteger(0, 89);
            v27 = i;
        else
            v27 = i;
        end;
    end;

    for i = 1, math.floor(p12 * p13 / (v17 * 9)) do
        local v28 = Random_new_ret:NextInteger(0, (math.max(0, p12 - 2)));
        local v29 = Random_new_ret:NextInteger(0, (math.max(0, p13 - 2)));
        local v30 = Random_new_ret:NextInteger(1, 2);
        local v31 = Random_new_ret:NextInteger(1, 2);
        local Frame = Instance.new("Frame");
        Frame.Position = UDim2.fromOffset(v28, v29);
        Frame.Size = UDim2.fromOffset(v30, v31);
        Frame.BackgroundColor3 = v20;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 1;
        Frame.Parent = p11;
        Frame.BackgroundTransparency = Random_new_ret:NextNumber(0.2, 0.5);
        local _ = i;
    end;

    if v15.edges then
        for _, v in {
            {
                UDim2.new(0, 0, 0, 0),
                UDim2.new(1, 0, 0, 16),
                90,
                0.4,
                1
            },
            {
                UDim2.new(0, 0, 0, 0),
                UDim2.new(0, 14, 1, 0),
                0,
                0.45,
                1
            },
            {
                UDim2.new(0, 0, 1, -8),
                UDim2.new(1, 0, 0, 8),
                90,
                1,
                0.8
            },
            {
                UDim2.new(1, -8, 0, 0),
                UDim2.new(0, 8, 1, 0),
                0,
                1,
                0.82
            }
        } do
            local Frame = Instance.new("Frame");
            Frame.Name = "FrameShadow";
            Frame.Position = v[1];
            Frame.Size = v[2];
            Frame.BackgroundColor3 = u1.SHADOW;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 2;
            local UIGradient2 = Instance.new("UIGradient");
            UIGradient2.Rotation = v[3];
            UIGradient2.Transparency = NumberSequence.new(v[4], v[5]);
            UIGradient2.Parent = Frame;
            Frame.Parent = p11;
        end;
    end;
end;

function u1.new(p32: number, p33: number, p34: table?) -- Line: 105
    -- upvalues: u1 (copy), Color3_new_ret2 (copy), Color3_new_ret (copy)
    local v35 = p34 or {};
    local v36 = v35.frame or u1.FRAME;
    local v37 = p32 + v36 * 2;
    local v38 = p33 + v36 * 2;
    local Frame = Instance.new("Frame");
    Frame.Name = "Board";
    Frame.Size = UDim2.fromOffset(v37, v38);
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;

    for _, v in { { 8, 12, 0, 0.5 }, { 12, 18, 6, 0.8 } } do
        local v39 = v[1] - v[3];
        local v40 = v[2] - v[3];
        local v41 = v37 + v[3] * 2;
        local v42 = v38 + v[3] * 2;
        local Frame2 = Instance.new("Frame");
        Frame2.Position = UDim2.fromOffset(v39, v40);
        Frame2.Size = UDim2.fromOffset(v41, v42);
        Frame2.BackgroundColor3 = Color3_new_ret2;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 1;
        Frame2.Parent = Frame;
        Frame2.Name = "BoardShadow";
        Frame2.BackgroundTransparency = v[4];
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 8);
        UICorner.Parent = Frame2;
    end;

    local WOOD_DARK = u1.WOOD_DARK;
    local Frame2 = Instance.new("Frame");
    Frame2.Position = UDim2.fromOffset(0, 0);
    Frame2.Size = UDim2.fromOffset(v37, v38);
    Frame2.BackgroundColor3 = WOOD_DARK;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 2;
    Frame2.Parent = Frame;
    Frame2.Name = "Edge";
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = Frame2;
    local Random_new_ret = Random.new(v35.frameSeed or 7);

    local function rail(p43: string, p44: number, p45: number, p46: number, p47: number, p48: boolean) -- Line: 125
        -- upvalues: Frame (copy), Color3_new_ret (ref), Random_new_ret (copy), u1 (ref)
        local Frame3 = Instance.new("Frame");
        Frame3.Position = UDim2.fromOffset(p44, p45);
        Frame3.Size = UDim2.fromOffset(p46, p47);
        Frame3.BackgroundColor3 = Color3_new_ret;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 3;
        Frame3.Parent = Frame;
        Frame3.Name = p43;
        local v49 = {};

        for i = 0, 10 do
            local v50 = Random_new_ret:NextNumber(-1, 1);
            local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
            local WOOD = u1.WOOD;
            local v51;

            if v50 < 0 then
                v51 = u1.WOOD_DARK;
            else
                v51 = u1.WOOD_LIGHT;
            end;

            local v52 = math.abs(v50) * 0.5;
            table.insert(v49, ColorSequenceKeypoint_new(i / 10, WOOD:Lerp(v51, v52)));
            local _ = i;
        end;

        local UIGradient = Instance.new("UIGradient");
        UIGradient.Color = ColorSequence.new(v49);
        UIGradient.Rotation = p48 and 90 or 0;
        UIGradient.Parent = Frame3;
        local v53;

        if p48 then
            v53 = p46;
        else
            v53 = p47;
        end;

        local v54;

        if p48 then
            v54 = p47;
        else
            v54 = p46;
        end;

        for i = 1, math.floor(v53 / 36) do
            local v55 = Random_new_ret:NextInteger(30, 110);
            local v56 = Random_new_ret:NextInteger(0, (math.max(0, v53 - v55)));
            local v57 = Random_new_ret:NextInteger(3, (math.max(3, v54 - 4)));
            local v58;

            if p48 then
                local WOOD_DARK2 = u1.WOOD_DARK;
                v58 = Instance.new("Frame");
                v58.Position = UDim2.fromOffset(v56, v57);
                v58.Size = UDim2.fromOffset(v55, 1);
                v58.BackgroundColor3 = WOOD_DARK2;
                v58.BorderSizePixel = 0;
                v58.ZIndex = 4;
                v58.Parent = Frame3;
            else
                local WOOD_DARK2 = u1.WOOD_DARK;
                v58 = Instance.new("Frame");
                v58.Position = UDim2.fromOffset(v57, v56);
                v58.Size = UDim2.fromOffset(1, v55);
                v58.BackgroundColor3 = WOOD_DARK2;
                v58.BorderSizePixel = 0;
                v58.ZIndex = 4;
                v58.Parent = Frame3;
            end;

            v58.Name = "Streak";
            v58.BackgroundTransparency = Random_new_ret:NextNumber(0.5, 0.8);
            local _ = i;
        end;

        local v59;

        if p48 then
            local WOOD_LIGHT = u1.WOOD_LIGHT;
            v59 = Instance.new("Frame");
            v59.Position = UDim2.fromOffset(0, 0);
            v59.Size = UDim2.fromOffset(p46, 2);
            v59.BackgroundColor3 = WOOD_LIGHT;
            v59.BorderSizePixel = 0;
            v59.ZIndex = 5;
            v59.Parent = Frame3;
        else
            local WOOD_LIGHT = u1.WOOD_LIGHT;
            v59 = Instance.new("Frame");
            v59.Position = UDim2.fromOffset(0, 0);
            v59.Size = UDim2.fromOffset(2, p47);
            v59.BackgroundColor3 = WOOD_LIGHT;
            v59.BorderSizePixel = 0;
            v59.ZIndex = 5;
            v59.Parent = Frame3;
        end;

        v59.Name = "Lit";
        v59.BackgroundTransparency = 0.2;
        local v60;

        if p48 then
            local WOOD_DARK2 = u1.WOOD_DARK;
            v60 = Instance.new("Frame");
            v60.Position = UDim2.fromOffset(0, p47 - 2);
            v60.Size = UDim2.fromOffset(p46, 2);
            v60.BackgroundColor3 = WOOD_DARK2;
            v60.BorderSizePixel = 0;
            v60.ZIndex = 5;
            v60.Parent = Frame3;
        else
            local WOOD_DARK2 = u1.WOOD_DARK;
            v60 = Instance.new("Frame");
            v60.Position = UDim2.fromOffset(p46 - 2, 0);
            v60.Size = UDim2.fromOffset(2, p47);
            v60.BackgroundColor3 = WOOD_DARK2;
            v60.BorderSizePixel = 0;
            v60.ZIndex = 5;
            v60.Parent = Frame3;
        end;

        v60.Name = "Shade";
        v60.BackgroundTransparency = 0.1;
    end;

    rail("Top", 2, 2, v37 - 4, v36 - 2, true);
    rail("Bottom", 2, v38 - v36, v37 - 4, v36 - 2, true);
    rail("Left", 2, v36, v36 - 2, v38 - v36 * 2, false);
    rail("Right", v37 - v36, v36, v36 - 2, v38 - v36 * 2, false);

    for _, v in {
        {
            2,
            2,
            v36,
            v36
        },
        {
            v37 - 2,
            2,
            v37 - v36,
            v36
        },
        {
            2,
            v38 - 2,
            v36,
            v38 - v36
        },
        {
            v37 - 2,
            v38 - 2,
            v37 - v36,
            v38 - v36
        }
    } do
        local Vector2_new_ret = Vector2.new(v[1], v[2]);
        local Vector2_new_ret2 = Vector2.new(v[3], v[4]);
        local v61 = Vector2_new_ret2 - Vector2_new_ret;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Mitre";
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.fromOffset((Vector2_new_ret.X + Vector2_new_ret2.X) / 2, (Vector2_new_ret.Y + Vector2_new_ret2.Y) / 2);
        Frame3.Size = UDim2.fromOffset(v61.Magnitude, 1);
        local math_atan2_ret = math.atan2(v61.Y, v61.X);
        Frame3.Rotation = math.deg(math_atan2_ret);
        Frame3.BackgroundColor3 = u1.WOOD_DARK;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 6;
        Frame3.Parent = Frame;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Cork";
    Frame3.Position = UDim2.fromOffset(v36, v36);
    Frame3.Size = UDim2.new(1, -v36 * 2, 1, -v36 * 2);
    Frame3.BorderSizePixel = 0;
    Frame3.ClipsDescendants = true;
    Frame3.ZIndex = 3;
    Frame3.Parent = Frame;
    u1.texture(Frame3, p32, p33, {
        edges = true,
        seed = v35.seed,
        density = v35.density
    });

    return Frame, Frame3;
end;

local u62 = setmetatable({}, {
    __mode = "k"
});

function u1.pin(p63: userdata, p64, p65, p66: number) -- Line: 188
    -- upvalues: u1 (copy), Color3_new_ret2 (copy), Color3_new_ret (copy), u62 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "PinShadow";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = p64 + UDim2.fromOffset(2, 3);
    Frame.Size = UDim2.fromOffset(15, 15);
    Frame.BackgroundColor3 = u1.SHADOW;
    Frame.BackgroundTransparency = 0.55;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p66 - 1;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 8);
    UICorner.Parent = Frame;
    Frame.Parent = p63;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Pin";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = p64;
    Frame2.Size = UDim2.fromOffset(16, 16);
    Frame2.BackgroundColor3 = p65;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = p66;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 8);
    UICorner2.Parent = Frame2;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p65:Lerp(Color3_new_ret2, 0.4);
    UIStroke.Thickness = 1;
    UIStroke.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Shine";
    Frame3.Position = UDim2.fromOffset(4, 3);
    Frame3.Size = UDim2.fromOffset(5, 5);
    Frame3.BackgroundColor3 = Color3_new_ret;
    Frame3.BackgroundTransparency = 0.45;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = p66 + 1;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(0, 3);
    UICorner3.Parent = Frame3;
    Frame3.Parent = Frame2;
    Frame2.Parent = p63;
    u62[Frame2] = Frame;

    return Frame2;
end;

function u1.pinLook(p67: userdata, p68: string) -- Line: 228
    -- upvalues: u62 (copy)
    p67.Visible = p68 ~= "none";
    p67.BackgroundTransparency = p68 == "ghost" and 0.55 or 0;

    for _, child in p67:GetChildren() do
        if child:IsA("Frame") then
            child.BackgroundTransparency = p68 == "ghost" and 0.8 or 0.45;
        elseif child:IsA("UIStroke") then
            child.Transparency = p68 == "ghost" and 0.6 or 0;
        end;
    end;

    local v69 = u62[p67];

    if v69 then
        v69.Visible = p68 == "in";
    end;
end;

function u1.yarn(p70: userdata, p71, p72, p73: number) -- Line: 244
    -- upvalues: u1 (copy)
    local v74 = p72 - p71;

    for _, v in { true, false } do
        local Frame = Instance.new("Frame");
        Frame.Name = v and "YarnShadow" or "Yarn";
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromOffset((p71.X + p72.X) / 2 + (v and 2 or 0), (p71.Y + p72.Y) / 2 + (v and 3 or 0));
        Frame.Size = UDim2.fromOffset(v74.Magnitude, 3);
        local math_atan2_ret = math.atan2(v74.Y, v74.X);
        Frame.Rotation = math.deg(math_atan2_ret);
        local v75;

        if v then
            v75 = u1.SHADOW;
        else
            v75 = u1.YARN;
        end;

        Frame.BackgroundColor3 = v75;
        Frame.BackgroundTransparency = v and 0.72 or 0;
        Frame.BorderSizePixel = 0;
        local v76;

        if v then
            v76 = p73 - 1;
        else
            v76 = p73;
        end;

        Frame.ZIndex = v76;
        Frame.Parent = p70;
    end;
end;

function u1.dropShadow(p77: userdata, p78: number, p79: number, p80: number, p81: number, p82: number, p83: number) -- Line: 261
    -- upvalues: u1 (copy)
    local v84 = {};

    for _, v in { { 3, 5, 0, 0.7 }, { 5, 9, 3, 0.86 } } do
        local v85 = p78 + v[1] - v[3];
        local v86 = p79 + v[2] - v[3];
        local v87 = p80 + v[3] * 2;
        local v88 = p81 + v[3] * 2;
        local SHADOW = u1.SHADOW;
        local Frame = Instance.new("Frame");
        Frame.Position = UDim2.fromOffset(v85, v86);
        Frame.Size = UDim2.fromOffset(v87, v88);
        Frame.BackgroundColor3 = SHADOW;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = p83;
        Frame.Parent = p77;
        Frame.Name = "Shadow";
        Frame.Rotation = p82;
        Frame.BackgroundTransparency = v[4];
        Frame:SetAttribute("Shade", v[4]);
        table.insert(v84, Frame);
    end;

    return v84;
end;

return u1;