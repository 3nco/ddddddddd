-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Players = game:GetService("Players");
local TextService = game:GetService("TextService");
local u1 = {
    REACH = 7,
    SPRAY_TIME = 2.2,
    PAINT = 7,
    MIN_SCALE = 0.6,
    THICK = 0.04
};
local u2 = {
    {
        name = "word",
        weight = 45,
        size = Vector2.new(4.4, 2.2)
    },
    {
        name = "piece",
        weight = 30,
        size = Vector2.new(7.2, 3.6)
    },
    {
        name = "symbol",
        weight = 25,
        size = Vector2.new(3, 3)
    }
};
u1.WORDS = { "NO DEBT", "PAID", "CREW", "HEIST", "$$$", "KINGPIN", "LOOT", "WANTED", "BROKE", "PAYDAY", "CASH", "BOSS" };
local table_clone_ret = table.clone(u1.WORDS);
local u3 = {
    VEAL = {
        image = "rbxassetid://119914503669229",
        rect = { 15, 101, 542, 241 }
    },
    OM = {
        image = "rbxassetid://134278225941806",
        rect = { 15, 129, 413, 252 }
    },
    CHOM = {
        image = "rbxassetid://132172876885711",
        rect = { 22, 125, 406, 244 }
    },
    NOLAN = {
        image = "rbxassetid://125849022995484",
        rect = { 24, 40, 659, 277 }
    }
};

for _, v in { "VEAL", "OM", "CHOM", "NOLAN" } do
    table.insert(table_clone_ret, "@" .. v);
end;

u1.STYLES = {
    {
        font = Enum.Font.PermanentMarker
    },
    {
        font = Enum.Font.Bangers
    },
    {
        font = Enum.Font.LuckiestGuy
    },
    {
        font = Enum.Font.FredokaOne
    },
    {
        font = Enum.Font.Creepster
    }
};
u1.PAINTS = {
    Color3.fromRGB(255, 60, 160),
    Color3.fromRGB(35, 140, 255),
    Color3.fromRGB(130, 230, 40),
    Color3.fromRGB(255, 135, 20),
    Color3.fromRGB(150, 80, 255),
    Color3.fromRGB(235, 45, 45),
    Color3.fromRGB(255, 215, 35),
    Color3.fromRGB(20, 205, 185)
};
local u4 = {
    Color3.fromRGB(245, 245, 240),
    Color3.fromRGB(255, 232, 90),
    Color3.fromRGB(110, 235, 255),
    Color3.fromRGB(18, 18, 24)
};
local Color3_fromRGB_ret = Color3.fromRGB(16, 16, 22);
local Color3_fromRGB_ret2 = Color3.fromRGB(250, 250, 245);
local u5 = {
    Crown = { { "rect", 0.2, 0.52, 0.3, 0.3, 45 }, { "rect", 0.5, 0.42, 0.3, 0.3, 45 }, { "rect", 0.8, 0.52, 0.3, 0.3, 45 }, { "rect", 0.5, 0.65, 0.76, 0.26, 0, 0.08 }, { "rect", 0.5, 0.82, 0.86, 0.12, 0, 0.3 }, {
            "circle",
            0.2,
            0.31,
            0.12,
            0.12,
            detail = "light"
        }, {
            "circle",
            0.5,
            0.21,
            0.12,
            0.12,
            detail = "light"
        }, {
            "circle",
            0.8,
            0.31,
            0.12,
            0.12,
            detail = "light"
        }, {
            "circle",
            0.5,
            0.65,
            0.1,
            0.1,
            detail = "light"
        } },
    MoneyBag = { { "circle", 0.5, 0.64, 0.78, 0.66 }, { "rect", 0.5, 0.31, 0.32, 0.14, 0, 0.2 }, { "rect", 0.33, 0.2, 0.2, 0.2, 45, 0.15 }, { "rect", 0.5, 0.17, 0.2, 0.2, 45, 0.15 }, { "rect", 0.67, 0.2, 0.2, 0.2, 45, 0.15 }, {
            "rect",
            0.5,
            0.31,
            0.38,
            0.05,
            0,
            0.5,
            detail = "ink"
        }, {
            "text",
            0.5,
            0.65,
            0.44,
            0.44,
            glyph = "$",
            detail = "ink"
        } },
    Star = { { "rect", 0.5, 0.5, 0.6, 0.6, 0 }, { "rect", 0.5, 0.5, 0.6, 0.6, 45 }, {
            "circle",
            0.5,
            0.5,
            0.36,
            0.36,
            detail = "light"
        }, {
            "text",
            0.5,
            0.51,
            0.26,
            0.26,
            glyph = "$",
            detail = "ink"
        } },
    Heart = { { "circle", 0.35, 0.4, 0.42, 0.42 }, { "circle", 0.65, 0.4, 0.42, 0.42 }, { "rect", 0.5, 0.56, 0.47, 0.47, 45, 0.06 }, {
            "circle",
            0.32,
            0.35,
            0.1,
            0.1,
            detail = "light"
        } },
    Pig = { {
            "image",
            0.5,
            0.5,
            1.1,
            1.1,
            image = "rbxassetid://70890737223547"
        } },
    SkullCrown = { {
            "image",
            0.5,
            0.5,
            0.8,
            1.1,
            image = "rbxassetid://100025439304706",
            rect = { 212, 92, 597, 817 }
        } },
    ArtDiamond = { {
            "image",
            0.5,
            0.5,
            1.074,
            1.1,
            image = "rbxassetid://84225511233013",
            rect = { 161, 77, 660, 676 }
        } },
    ArtHeart = { {
            "image",
            0.5,
            0.5,
            1.1,
            0.966,
            image = "rbxassetid://112298984677878",
            rect = { 68, 187, 869, 763 }
        } },
    ArtSmiley = { {
            "image",
            0.5,
            0.5,
            1.023,
            1.1,
            image = "rbxassetid://71472689447394",
            rect = { 91, 32, 923, 992 }
        } },
    ArtDollars = { {
            "image",
            0.5,
            0.5,
            1.1,
            1.042,
            image = "rbxassetid://71506612475155",
            rect = { 0, 28, 1024, 970 }
        } },
    ArtXEye = { {
            "image",
            0.5,
            0.5,
            1.031,
            1.1,
            image = "rbxassetid://111336739125270",
            rect = { 96, 55, 796, 849 }
        } },
    ArtSkateboard = { {
            "image",
            0.5,
            0.5,
            1.09,
            1.1,
            image = "rbxassetid://106049846302239",
            rect = { 48, 11, 925, 933 }
        } },
    Gem = { { "rect", 0.5, 0.6, 0.52, 0.52, 45, 0.04 }, { "rect", 0.5, 0.33, 0.78, 0.22, 0, 0.12 }, {
            "rect",
            0.5,
            0.45,
            0.7,
            0.035,
            0,
            detail = "ink"
        }, {
            "rect",
            0.36,
            0.31,
            0.16,
            0.05,
            -20,
            0.5,
            detail = "light"
        } },
    Smiley = { { "circle", 0.5, 0.5, 0.82, 0.82 }, {
            "rect",
            0.38,
            0.4,
            0.08,
            0.18,
            0,
            0.5,
            detail = "ink"
        }, {
            "rect",
            0.62,
            0.4,
            0.08,
            0.18,
            0,
            0.5,
            detail = "ink"
        }, {
            "text",
            0.5,
            0.62,
            0.42,
            0.36,
            glyph = ")",
            turn = 90,
            detail = "ink"
        } },
    Coin = { { "circle", 0.5, 0.5, 0.82, 0.82 }, {
            "circle",
            0.5,
            0.5,
            0.62,
            0.62,
            detail = "light"
        }, {
            "text",
            0.5,
            0.52,
            0.5,
            0.5,
            glyph = "$",
            detail = "ink"
        } },
    Arrow = { { "rect", 0.47, 0.5, 0.8, 0.035, -3, 0.5 }, { "rect", 0.87, 0.48, 0.075, 0.075, 42, 0.1 } }
};
local u6 = { "Crown", "MoneyBag", "Star", "Heart", "Pig", "Gem", "Smiley", "Coin", "SkullCrown", "ArtDiamond", "ArtHeart", "ArtSmiley", "ArtDollars", "ArtXEye", "ArtSkateboard" };
local u7 = {
    [0] = 8,
    [1] = 9,
    [2] = 15,
    [3] = 15
};
local u8 = {
    [0] = 12,
    [1] = 12,
    [2] = 16,
    [3] = 16
};
local u9 = { "Pig", "SkullCrown", "ArtDiamond", "ArtHeart", "ArtSmiley", "ArtDollars", "ArtXEye", "ArtSkateboard", "@VEAL", "@OM", "@CHOM", "@NOLAN" };
local u10 = { "Crown", "MoneyBag", "Star", "Heart", "Gem", "Smiley", "Coin" };

local function isArtSymbol(p11: string) -- Line: 194
    -- upvalues: u5 (copy)
    local v12 = u5[p11];
    local v13;

    if v12 == nil or v12[1] == nil then
        v13 = false;
    else
        v13 = v12[1][1] == "image";
    end;

    return v13;
end;

local function isArtWord(p14: string) -- Line: 198
    -- upvalues: u3 (copy)
    local v15;

    if string.sub(p14, 1, 1) == "@" then
        v15 = u3[string.sub(p14, 2)] ~= nil;
    else
        v15 = false;
    end;

    return v15;
end;

function u1.newSeed(p16: userdata) -- Line: 204
    return 3221225472 + p16:NextInteger(1, 1073741824);
end;

function u1.rayParams() -- Line: 214
    -- upvalues: Players (copy)
    local v17 = {};

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v17, v.Character);
        end;
    end;

    for _, v in { "Loot", "Npcs", "Police", "Guards" } do
        local v18 = workspace:FindFirstChild(v);

        if v18 then
            table.insert(v17, v18);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v17;

    return RaycastParams_new_ret;
end;

function u1.cast(p19: vector, p20: vector, p21: userdata) -- Line: 234
    for i = 1, 6 do
        local v22 = workspace:Raycast(p19, p20, p21);

        if not (v22 and (v22.Instance ~= workspace.Terrain and v22.Instance.Transparency >= 0.95)) then
            return v22;
        end;

        p21:AddToFilter(v22.Instance);
        local _ = i;
    end;

    return nil;
end;

local function paintable(p23: userdata) -- Line: 246
    -- upvalues: CollectionService (copy)
    if p23 == workspace.Terrain then
        return true;
    end;

    if not (p23:IsA("BasePart") and (p23.Transparency <= 0.3 and p23.CollisionGroup ~= "Cars")) then
        return false;
    end;

    local AssemblyRootPart = p23.AssemblyRootPart;

    if not (AssemblyRootPart and AssemblyRootPart.Anchored) then
        return false;
    end;

    local Parent = p23.Parent;
    local v24 = not CollectionService:HasTag(p23, "HouseDoor");

    if v24 then
        if Parent then
            Parent = CollectionService:HasTag(Parent, "HouseDoor");
        end;

        v24 = not Parent;
    end;

    return v24;
end;

local function wallUnder(p25: vector, p26: vector, p27: vector, p28: vector, p29, p30: userdata) -- Line: 264
    -- upvalues: u1 (copy), paintable (copy)
    local math_ceil_ret = math.ceil(p29.X * 2 / 0.6);
    local math_max_ret = math.max(2, math_ceil_ret);
    local math_ceil_ret2 = math.ceil(p29.Y * 2 / 0.6);
    local math_max_ret2 = math.max(2, math_ceil_ret2);
    local v31 = (1 / 0);
    local v32 = (-1 / 0);

    for i = 0, math_max_ret do
        local v33 = i;

        for i2 = 0, math_max_ret2 do
            local v34 = u1.cast(p25 + p27 * ((v33 / math_max_ret * 2 - 1) * p29.X * 0.94) + p28 * ((i2 / math_max_ret2 * 2 - 1) * p29.Y * 0.94) + p26 * 0.75, -p26 * 1.5, p30);

            if not (v34 and (paintable(v34.Instance) and v34.Normal:Dot(p26) >= 0.9)) then
                return nil;
            end;

            local v35 = (v34.Position - p25):Dot(p26);
            v31 = math.min(v31, v35);
            v32 = math.max(v32, v35);

            if v32 - v31 > 0.35 then
                return nil;
            end;

            local _ = i2;
        end;
    end;

    return v32;
end;

function u1.truckOf(p36: userdata) -- Line: 286
    -- upvalues: CollectionService (copy)
    local Parent = p36.Parent;

    while Parent and Parent ~= workspace do
        if CollectionService:HasTag(Parent, "TravelTruck") then
            return Parent;
        end;

        Parent = Parent.Parent;
    end;

    return nil;
end;

local function decorOut(p37: userdata, p38, p39) -- Line: 302
    -- upvalues: u1 (copy)
    local v40 = u1.truckOf(p37) or p37:FindFirstAncestorWhichIsA("Model");

    if not v40 then
        return 0;
    end;

    local v41 = p39.X / 2;
    local v42 = p39.Y / 2;
    local v43 = 0;

    for _, descendant in v40:GetDescendants() do
        if descendant:IsA("BasePart") and (not descendant.CanQuery and descendant.Transparency < 0.95) then
            local v44 = p38:ToObjectSpace(descendant.CFrame);
            local v45 = descendant.Size / 2;
            local XVector = v44.XVector;
            local YVector = v44.YVector;
            local ZVector = v44.ZVector;
            local v46 = math.abs(XVector.X) * v45.X + math.abs(YVector.X) * v45.Y + math.abs(ZVector.X) * v45.Z;
            local v47 = math.abs(XVector.Y) * v45.X + math.abs(YVector.Y) * v45.Y + math.abs(ZVector.Y) * v45.Z;
            local v48 = math.abs(XVector.Z) * v45.X + math.abs(YVector.Z) * v45.Y + math.abs(ZVector.Z) * v45.Z;
            local Position = v44.Position;
            local v49 = -Position.Z + v48;

            if v49 > 0.005 and (-Position.Z - v48 < 0.3 and (math.abs(Position.X) < v41 + v46 and math.abs(Position.Y) < v42 + v47)) then
                if v49 > 0.35 then
                    return nil;
                end;

                v43 = math.max(v43, v49);
            end;
        end;
    end;

    return v43;
end;

function u1.placement(p50, p51: userdata, p52) -- Line: 336
    -- upvalues: paintable (copy), u2 (copy), u1 (copy), wallUnder (copy), decorOut (copy)
    local Normal = p50.Normal;

    if math.abs(Normal.Y) > 0.35 or not paintable(p50.Instance) then
        return nil, nil;
    end;

    local v53 = p52 or u2[1].size;
    local Unit = (Vector3.new(0, 1, 0) - Normal * Normal.Y).Unit;
    local v54 = Unit:Cross(Normal);

    for _, v in { 1, 0.8, u1.MIN_SCALE } do
        local v55 = v53 * v;
        local v56 = wallUnder(p50.Position, Normal, v54, Unit, v55 / 2, p51);
        local v57;

        if v56 then
            v57 = decorOut(p50.Instance, CFrame.lookAt(p50.Position, p50.Position + Normal, Unit), v55);
        else
            v57 = nil;
        end;

        if v56 and v57 then
            local v58 = p50.Position + Normal * (math.max(v56, v57) + 0.04 + u1.THICK / 2);

            return CFrame.lookAt(v58, v58 + Normal, Unit), v55;
        end;
    end;

    return nil, nil;
end;

local function local_(p59: userdata, p60: vector) -- Line: 357
    return p59.CFrame:PointToObjectSpace(p60);
end;

function u1.at(p61: vector, p62: userdata?, p63: number?) -- Line: 362
    local v64 = p63 or 0;

    for _, v in not p62 and {} or p62:GetChildren() do
        if v:IsA("BasePart") then
            local v65 = v.CFrame:PointToObjectSpace(p61);

            if math.abs(v65.Z) <= 0.6 and (math.abs(v65.X) <= v.Size.X / 2 + v64 and math.abs(v65.Y) <= v.Size.Y / 2 + v64) then
                return v;
            end;
        end;
    end;

    return nil;
end;

function u1.crowded(p66, p67, p68: userdata?) -- Line: 376
    for _, v in not p68 and {} or p68:GetChildren() do
        if v:IsA("BasePart") then
            local v69 = v.CFrame:PointToObjectSpace(p66.Position);
            local v70;

            if math.abs(v69.Z) <= 0.6 then
                v70 = v.CFrame.LookVector:Dot(p66.LookVector) > 0.9;
            else
                v70 = false;
            end;

            if v70 then
                if math.abs(v69.X) < (v.Size.X + p67.X) / 2 - 0.15 and math.abs(v69.Y) < (v.Size.Y + p67.Y) / 2 - 0.15 then
                    return true;
                end;
            elseif (v.Position - p66.Position).Magnitude < math.min(v.Size.X, p67.X) / 2 then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1.unfinished(p71: userdata) -- Line: 395
    local v72 = not p71:GetAttribute("SprayDone");

    if v72 then
        if p71:GetAttribute("SprayStart") == nil then
            v72 = p71:GetAttribute("WipeStart") == nil;
        else
            v72 = false;
        end;
    end;

    return v72;
end;

function u1.wipeable(p73: userdata) -- Line: 400
    local v74;

    if p73:GetAttribute("SprayStart") == nil then
        v74 = p73:GetAttribute("WipeStart") == nil;
    else
        v74 = false;
    end;

    return v74;
end;

function u1.progressOf(p75: userdata, p76: number?) -- Line: 407
    local Attribute = p75:GetAttribute("WipeStart");
    local Attribute2 = p75:GetAttribute("WipeFrom");
    local Attribute3 = p75:GetAttribute("WipeTime");

    if type(Attribute) == "number" and (type(Attribute3) == "number" and Attribute3 > 0) then
        local v77 = type(Attribute2) ~= "number" and 1 or Attribute2;
        local v78 = p76 or workspace:GetServerTimeNow();

        return math.clamp(v77 - (v78 - Attribute) / Attribute3, 0, 1);
    end;

    if p75:GetAttribute("SprayDone") then
        return 1;
    end;

    local Attribute4 = p75:GetAttribute("SprayStart");
    local Attribute5 = p75:GetAttribute("SprayFrom");
    local Attribute6 = p75:GetAttribute("SprayTime");

    if type(Attribute4) ~= "number" or (type(Attribute6) ~= "number" or Attribute6 <= 0) then
        local Attribute7 = p75:GetAttribute("Progress");

        return type(Attribute7) ~= "number" and 0 or math.clamp(Attribute7, 0, 1);
    end;

    local v79 = type(Attribute5) ~= "number" and 0 or Attribute5;
    local v80 = p76 or workspace:GetServerTimeNow();

    return math.clamp(v79 + (v80 - Attribute4) / Attribute6, 0, 1);
end;

function u1.show(p81: userdata, p82: number) -- Line: 431
    local Tag = p81:FindFirstChild("Tag");

    if Tag then
        Tag = Tag:FindFirstChild("Paint");
    end;

    if Tag then
        Tag = Tag:FindFirstChild("Art");
    end;

    if not (Tag and Tag:IsA("Frame")) then
        return;
    end;

    local v83 = math.clamp(p82, 0, 1) * Tag.Size.X.Offset;

    for _, descendant in Tag:GetDescendants() do
        local Attribute = descendant:GetAttribute("From");
        local Attribute2 = descendant:GetAttribute("To");

        if type(Attribute) == "number" and (type(Attribute2) == "number" and descendant:IsA("GuiObject")) then
            local v84;

            if Attribute2 <= Attribute then
                v84 = Attribute2 <= v83 and 1 or 0;
            else
                v84 = math.clamp((v83 - Attribute) / (Attribute2 - Attribute), 0, 1);
            end;

            if descendant:IsA("ImageLabel") then
                descendant.ImageTransparency = v84 <= 0 and 1 or 0;
                local Reveal = descendant:FindFirstChild("Reveal");

                if Reveal and Reveal:IsA("UIGradient") then
                    Reveal.Enabled = v84 < 1;
                    Reveal.Offset = Vector2.new(v84 - 0.5, 0);
                end;
            elseif descendant:IsA("TextLabel") then
                local v85 = descendant:GetAttribute("Letters") or 1;
                local math_floor_ret = math.floor(v84 * v85 + 0.5);
                descendant.MaxVisibleGraphemes = v85 <= math_floor_ret and -1 or math_floor_ret;
            else
                descendant.BackgroundTransparency = 1 - (1 - (descendant:GetAttribute("Solid") or 0)) * v84;
                local v86 = descendant:FindFirstChildOfClass("UIStroke");

                if v86 then
                    v86.Transparency = 1 - (1 - (v86:GetAttribute("Solid") or 0)) * v84;
                end;
            end;
        end;
    end;
end;

local function sprayedAcross(p87: userdata, p88: number, p89: number) -- Line: 468
    p87:SetAttribute("From", p88);
    p87:SetAttribute("To", p89);

    if p87:IsA("TextLabel") then
        p87:SetAttribute("Letters", utf8.len(p87.Text) or #p87.Text);

        return;
    end;

    p87:SetAttribute("Solid", p87.BackgroundTransparency);
    local v90 = p87:FindFirstChildOfClass("UIStroke");

    if v90 then
        v90:SetAttribute("Solid", v90.Transparency);
    end;
end;

local function halfAcross(p91, p92: number) -- Line: 483
    local math_rad_ret = math.rad(p92);
    local math_cos_ret = math.cos(math_rad_ret);
    local v93 = math.abs(math_cos_ret) * p91.X;
    local math_sin_ret = math.sin(math_rad_ret);

    return (v93 + math.abs(math_sin_ret) * p91.Y) / 2;
end;

function u1.design(p94: number, p95: number) -- Line: 495
    -- upvalues: u7 (copy), u6 (copy), u8 (copy), table_clone_ret (copy), u9 (copy), u2 (copy), u4 (copy), u1 (copy), u10 (copy), u3 (copy), u5 (copy)
    local Random_new_ret = Random.new(p94);
    local math_clamp_ret = math.clamp((p94 - 1) // 1073741824, 0, 3);
    local v96 = u7[math_clamp_ret] or #u6;
    local v97 = u8[math_clamp_ret] or #table_clone_ret;
    local v98 = Random_new_ret:NextNumber() * 100;
    local v99 = nil;

    if math_clamp_ret >= 3 then
        if v98 < 65 then
            v99 = u9[Random_new_ret:NextInteger(1, #u9)];
        else
            v98 = (v98 - 65) / 35 * 100;
        end;
    end;

    local name = u2[1].name;

    for _, v in u2 do
        if v98 < v.weight then
            name = v.name;
            break;
        end;

        v98 = v98 - v.weight;
    end;

    local v100 = Random_new_ret:NextInteger(1, #u4);
    local v101 = u1.PAINTS[p95] or u1.PAINTS[1];
    local v102 = u4[v100];
    local v103 = math.abs(v102.R - v101.R) + math.abs(v102.G - v101.G) + math.abs(v102.B - v101.B) < 0.6 and (v100 == 1 and 4 or 1) or v100;
    local v104 = math_clamp_ret >= 3;
    local v105 = {
        seed = p94,
        kind = name
    };
    local v106;

    if v104 then
        v106 = u1.WORDS[Random_new_ret:NextInteger(1, 12)];
    else
        v106 = table_clone_ret[Random_new_ret:NextInteger(1, v97)];
    end;

    v105.word = v106;
    local v107;

    if v104 then
        v107 = u10[Random_new_ret:NextInteger(1, #u10)];
    else
        v107 = u6[Random_new_ret:NextInteger(1, v96)];
    end;

    v105.symbol = v107;
    v105.layout = Random_new_ret:NextInteger(1, 4);
    v105.style = Random_new_ret:NextInteger(1, #u1.STYLES);
    v105.paint = p95;
    v105.outline = v103;
    v105.tilt = Random_new_ret:NextNumber(-4, 4);

    if not v99 then
        if v105.kind == "piece" then
            if v105.layout == 2 then
                local v108 = u5[v105.symbol];
                local v109;

                if v108 == nil or v108[1] == nil then
                    v109 = false;
                else
                    v109 = v108[1][1] == "image";
                end;

                if v109 then
                    v105.kind = "symbol";

                    return v105;
                end;
            end;

            local word = v105.word;
            local v110;

            if string.sub(word, 1, 1) == "@" then
                v110 = u3[string.sub(word, 2)] ~= nil;
            else
                v110 = false;
            end;

            if v110 then
                v105.kind = "word";
            end;
        end;

        return v105;
    end;

    local v111;

    if string.sub(v99, 1, 1) == "@" then
        v111 = u3[string.sub(v99, 2)] ~= nil;
    else
        v111 = false;
    end;

    if v111 then
        v105.kind = "word";
        v105.word = v99;

        return v105;
    end;

    v105.kind = "symbol";
    v105.symbol = v99;

    return v105;
end;

function u1.sizeOf(p112: table) -- Line: 553
    -- upvalues: u2 (copy)
    for _, v in u2 do
        if v.name == p112.kind then
            return v.size;
        end;
    end;

    return u2[1].size;
end;

function u1.timeFor(p113) -- Line: 563
    -- upvalues: u1 (copy)
    return u1.SPRAY_TIME * (p113.X * p113.Y / 9.680000000000001) ^ 0.75;
end;

local function stroked(p114: userdata, p115, p116: number, p117: number?) -- Line: 570
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p115;
    UIStroke.Thickness = p116;
    UIStroke.Transparency = p117 or 0;
    UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
    UIStroke.Parent = p114;
end;

local function rounded(p118: userdata, p119: number) -- Line: 579
    if p119 > 0 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(p119, 0);
        UICorner.Parent = p118;
    end;
end;

local function lettering(p120: userdata, p121: string, p122: userdata, p123: any, p124, p125, p126, p127, p128: number, p129: number) -- Line: 590
    -- upvalues: TextService (copy), Color3_fromRGB_ret (copy), sprayedAcross (copy)
    local math_max_ret = math.max(2, p125.Y * 0.05);
    local success, result = pcall(TextService.GetTextSize, TextService, p121, 100, p123, Vector2.new(100000, 100000));
    local X = p125.X;

    if success and (result.X > 0 and result.Y > 0) then
        local math_min_ret = math.min(p125.Y / result.Y, p125.X / result.X, 1);
        X = math.min(p125.X, result.X * math_min_ret);
    end;

    for i, v in {
        { 1, Color3_fromRGB_ret, Vector2.new(math_max_ret * 0.8, math_max_ret * 1.6) },
        { 2, p127, Vector2.zero },
        { 4, Color3.new(1, 1, 1), Vector2.zero }
    } do
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = i == 1 and "Shadow" or (i == 2 and "Outline" or "Fill");
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel.Position = UDim2.fromOffset(p124.X + v[3].X, p124.Y + v[3].Y);
        TextLabel.Size = UDim2.fromOffset(p125.X, p125.Y);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = p122;
        TextLabel.Text = p121;
        TextLabel.TextScaled = true;
        TextLabel.TextColor3 = v[2];
        TextLabel.Rotation = p128;
        TextLabel.ZIndex = p129 + v[1];

        if i == 1 then
            TextLabel.TextTransparency = 0.5;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret;
            UIStroke.Thickness = math_max_ret * 2.5;
            UIStroke.Transparency = 0.5;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke.Parent = TextLabel;
        elseif i == 2 then
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = p127;
            UIStroke.Thickness = math_max_ret * 2.5;
            UIStroke.Transparency = 0;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke.Parent = TextLabel;
        else
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret;
            UIStroke.Thickness = math_max_ret;
            UIStroke.Transparency = 0;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke.Parent = TextLabel;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p126:Lerp(Color3.new(1, 1, 1), 0.3)), ColorSequenceKeypoint.new(0.5, p126), ColorSequenceKeypoint.new(1, p126:Lerp(Color3_fromRGB_ret, 0.3)) });
            UIGradient.Rotation = 90;
            UIGradient.Parent = TextLabel;
        end;

        sprayedAcross(TextLabel, p124.X - X / 2, p124.X + X / 2);
        TextLabel.Parent = p120;
    end;
end;

local function wordPicture(p130: userdata, p131: string, p132, p133, p134: number) -- Line: 633
    -- upvalues: u3 (copy), sprayedAcross (copy)
    local v135 = u3[p131];
    local v136 = v135.rect[3] / v135.rect[4];
    local math_min_ret = math.min(p133.X, p133.Y * v136);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Picture";
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromOffset(p132.X, p132.Y);
    ImageLabel.Size = UDim2.fromOffset(math_min_ret, math_min_ret / v136);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = v135.image;
    ImageLabel.ImageRectOffset = Vector2.new(v135.rect[1], v135.rect[2]);
    ImageLabel.ImageRectSize = Vector2.new(v135.rect[3], v135.rect[4]);
    ImageLabel.ScaleType = Enum.ScaleType.Stretch;
    ImageLabel.ZIndex = p134 + 4;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "Reveal";
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.47, 0),
        NumberSequenceKeypoint.new(0.53, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Parent = ImageLabel;
    sprayedAcross(ImageLabel, p132.X - math_min_ret / 2, p132.X + math_min_ret / 2);
    ImageLabel.Parent = p130;
end;

local function wording(p137: userdata, p138: string, p139: userdata, p140: any, p141, p142, p143, p144, p145: number, p146: number) -- Line: 663
    -- upvalues: u3 (copy), wordPicture (copy), lettering (copy)
    if string.sub(p138, 1, 1) == "@" and u3[string.sub(p138, 2)] then
        wordPicture(p137, string.sub(p138, 2), p141, p142 * Vector2.new(1, 1.25), p146);

        return;
    end;

    lettering(p137, p138, p139, p140, p141, p142, p143, p144, p145, p146);
end;

local function drips(p147: userdata, p148: userdata, p149: number, p150: number, p151: number, p152: number, p153, p154: number) -- Line: 672
    -- upvalues: Color3_fromRGB_ret (copy), sprayedAcross (copy)
    for i = 1, p148:NextInteger(2, 5) do
        local v155 = p152 * p148:NextNumber(0.05, 0.08);
        local math_max_ret = math.max(3, v155);
        local Frame = Instance.new("Frame");
        Frame.Name = "Drip" .. i;
        Frame.AnchorPoint = Vector2.new(0.5, 0);
        Frame.Position = UDim2.fromOffset(p148:NextNumber(p149, p150), p151);
        Frame.Size = UDim2.fromOffset(math_max_ret, p152 * p148:NextNumber(0.5, 1));
        Frame.BackgroundColor3 = p153:Lerp(Color3_fromRGB_ret, 0.12);
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = p154 + 3;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0.5, 0);
        UICorner.Parent = Frame;
        local Offset = Frame.Position.X.Offset;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Drop";
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Position = UDim2.fromScale(0.5, 1);
        Frame2.Size = UDim2.fromOffset(math_max_ret * 1.8, math_max_ret * 1.8);
        Frame2.BackgroundColor3 = Frame.BackgroundColor3;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = Frame.ZIndex;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0.5, 0);
        UICorner2.Parent = Frame2;
        sprayedAcross(Frame, Offset - math_max_ret, Offset + math_max_ret);
        sprayedAcross(Frame2, Offset - math_max_ret, Offset + math_max_ret);
        Frame2.Parent = Frame;
        Frame.Parent = p147;
        local _ = i;
    end;
end;

local function symbol(p156: userdata, p157: string, p158: userdata, p159, p160: number, p161, p162, p163: number) -- Line: 703
    -- upvalues: u5 (copy), sprayedAcross (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local math_max_ret = math.max(2, p160 * 0.03);

    for _, v in u5[p157] or u5.Star do
        local v164 = v[1];
        local v165 = v[4];
        local v166 = v[5];
        local v167 = v.turn or (v[6] or 0);
        local v168 = v164 == "circle" and 0.5 or (v[7] or 0);
        local UDim2_fromOffset_ret = UDim2.fromOffset(p159.X + (v[2] - 0.5) * p160, p159.Y + (v[3] - 0.5) * p160);
        local UDim2_fromOffset_ret2 = UDim2.fromOffset(v165 * p160, v166 * p160);
        local Vector2_new_ret = Vector2.new(v165 * p160, v166 * p160);
        local math_rad_ret = math.rad(v167);
        local math_cos_ret = math.cos(math_rad_ret);
        local v169 = math.abs(math_cos_ret) * Vector2_new_ret.X;
        local math_sin_ret = math.sin(math_rad_ret);
        local v170 = (v169 + math.abs(math_sin_ret) * Vector2_new_ret.Y) / 2;
        local v171 = UDim2_fromOffset_ret.X.Offset - v170;
        local v172 = UDim2_fromOffset_ret.X.Offset + v170;

        if v164 == "image" then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Picture";
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.Position = UDim2_fromOffset_ret;
            ImageLabel.Size = UDim2_fromOffset_ret2;
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = v.image;
            ImageLabel.ScaleType = Enum.ScaleType.Fit;

            if v.rect then
                ImageLabel.ImageRectOffset = Vector2.new(v.rect[1], v.rect[2]);
                ImageLabel.ImageRectSize = Vector2.new(v.rect[3], v.rect[4]);
            end;

            ImageLabel.ZIndex = p163 + 4;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Name = "Reveal";
            UIGradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.47, 0),
                NumberSequenceKeypoint.new(0.53, 1),
                NumberSequenceKeypoint.new(1, 1)
            });
            UIGradient.Parent = ImageLabel;
            sprayedAcross(ImageLabel, v171, v172);
            ImageLabel.Parent = p156;
        elseif v.detail then
            local v173;

            if v.detail == "ink" then
                v173 = Color3_fromRGB_ret;
            else
                v173 = Color3_fromRGB_ret2;
            end;

            local v174;

            if v164 == "text" then
                v174 = Instance.new("TextLabel");
                v174.BackgroundTransparency = 1;
                v174.FontFace = p158;
                v174.Text = v.glyph;
                v174.TextScaled = true;
                v174.TextColor3 = v173;
            else
                v174 = Instance.new("Frame");
                v174.BackgroundColor3 = v173;
                v174.BorderSizePixel = 0;

                if v168 > 0 then
                    local UICorner = Instance.new("UICorner");
                    UICorner.CornerRadius = UDim.new(v168, 0);
                    UICorner.Parent = v174;
                end;
            end;

            v174.Name = "Detail";
            v174.AnchorPoint = Vector2.new(0.5, 0.5);
            v174.Position = UDim2_fromOffset_ret;
            v174.Size = UDim2_fromOffset_ret2;
            v174.Rotation = v167;
            v174.ZIndex = p163 + 5;
            sprayedAcross(v174, v171, v172);
            v174.Parent = p156;
        else
            for i = 1, 2 do
                local Frame = Instance.new("Frame");
                Frame.Name = i == 1 and "Outline" or "Fill";
                Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame.Position = UDim2_fromOffset_ret;
                Frame.Size = UDim2_fromOffset_ret2;
                Frame.Rotation = v167;
                local v175;

                if i == 1 then
                    v175 = p162;
                else
                    v175 = p161;
                end;

                Frame.BackgroundColor3 = v175;
                Frame.BorderSizePixel = 0;
                Frame.ZIndex = p163 + (i == 1 and 2 or 4);

                if v168 > 0 then
                    local UICorner = Instance.new("UICorner");
                    UICorner.CornerRadius = UDim.new(v168, 0);
                    UICorner.Parent = Frame;
                end;

                if i == 1 then
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = p162;
                    UIStroke.Thickness = math_max_ret * 2.5;
                    UIStroke.Transparency = 0;
                    UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
                    UIStroke.Parent = Frame;
                else
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = Color3_fromRGB_ret;
                    UIStroke.Thickness = math_max_ret;
                    UIStroke.Transparency = 0;
                    UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
                    UIStroke.Parent = Frame;
                end;

                sprayedAcross(Frame, v171, v172);
                Frame.Parent = p156;
                local _ = i;
            end;
        end;
    end;
end;

local function sparkle(p176: userdata, p177, p178: number, p179, p180: number) -- Line: 789
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), sprayedAcross (copy)
    for i, v in {
        { 1, p179 },
        { 0.45, Color3_fromRGB_ret2 }
    } do
        local Frame = Instance.new("Frame");
        Frame.Name = "Sparkle";
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromOffset(p177.X, p177.Y);
        Frame.Size = UDim2.fromOffset(p178 * v[1], p178 * v[1]);
        Frame.Rotation = 45;
        Frame.BackgroundColor3 = v[2];
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = p180 + (i == 1 and 4 or 5);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0.15, 0);
        UICorner.Parent = Frame;

        if i == 1 then
            local math_max_ret = math.max(1.5, p178 * 0.07);
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret;
            UIStroke.Thickness = math_max_ret;
            UIStroke.Transparency = 0;
            UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
            UIStroke.Parent = Frame;
        end;

        sprayedAcross(Frame, p177.X - p178 * 0.7, p177.X + p178 * 0.7);
        Frame.Parent = p176;
    end;
end;

function u1.paint(p181: userdata, p182: table) -- Line: 812
    -- upvalues: u1 (copy), u4 (copy), symbol (copy), u5 (copy), drips (copy), wording (copy), sparkle (copy), u3 (copy), wordPicture (copy), lettering (copy)
    local Random_new_ret = Random.new(p182.seed + 7);
    local v183 = u1.STYLES[p182.style] or u1.STYLES[1];
    local v184 = u1.PAINTS[p182.paint] or u1.PAINTS[1];
    local v185 = u4[p182.outline] or u4[1];
    local Font_fromEnum_ret = Font.fromEnum(v183.font);
    local math_round_ret = math.round(p181.Size.X * 60);
    local math_round_ret2 = math.round(p181.Size.Y * 60);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "Tag";
    SurfaceGui.Face = Enum.NormalId.Front;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
    SurfaceGui.PixelsPerStud = 60;
    SurfaceGui.LightInfluence = 0.7;
    SurfaceGui.MaxDistance = 160;
    SurfaceGui.ClipsDescendants = false;
    local Frame = Instance.new("Frame");
    Frame.Name = "Paint";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = SurfaceGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Art";
    Frame2.Size = UDim2.fromOffset(math_round_ret, math_round_ret2);
    Frame2.BackgroundTransparency = 1;
    Frame2.Parent = Frame;
    local font = v183.font;
    local tilt = p182.tilt;

    if p182.kind == "symbol" then
        symbol(Frame2, p182.symbol, Font_fromEnum_ret, Vector2.new(math_round_ret / 2, math_round_ret2 / 2), math_round_ret2 * 0.84, v184, v185, 0);
        local v186 = u5[p182.symbol];

        if not (v186 and (v186[1] and v186[1][1] == "image")) then
            drips(Frame2, Random_new_ret, math_round_ret * 0.3, math_round_ret * 0.7, math_round_ret2 * 0.7, math_round_ret2 * 0.26, v184, 0);
        end;
    elseif p182.kind == "piece" then
        local layout = p182.layout;

        if layout == 1 then
            symbol(Frame2, "Crown", Font_fromEnum_ret, Vector2.new(math_round_ret * 0.5, math_round_ret2 * 0.24), math_round_ret2 * 0.46, v184, v185, 0);
            wording(Frame2, p182.word, Font_fromEnum_ret, font, Vector2.new(math_round_ret * 0.5, math_round_ret2 * 0.64), Vector2.new(math_round_ret * 0.9, math_round_ret2 * 0.56), v184, v185, tilt, 5);
            drips(Frame2, Random_new_ret, math_round_ret * 0.15, math_round_ret * 0.85, math_round_ret2 * 0.78, math_round_ret2 * 0.2, v184, 5);
        elseif layout == 2 then
            symbol(Frame2, p182.symbol, Font_fromEnum_ret, Vector2.new(math_round_ret * 0.19, math_round_ret2 * 0.5), math_round_ret2 * 0.84, v184, v185, 0);
            wording(Frame2, p182.word, Font_fromEnum_ret, font, Vector2.new(math_round_ret * 0.64, math_round_ret2 * 0.5), Vector2.new(math_round_ret * 0.66, math_round_ret2 * 0.6), v184, v185, tilt, 5);
            drips(Frame2, Random_new_ret, math_round_ret * 0.38, math_round_ret * 0.9, math_round_ret2 * 0.66, math_round_ret2 * 0.26, v184, 5);
        elseif layout == 3 then
            symbol(Frame2, "Star", Font_fromEnum_ret, Vector2.new(math_round_ret * 0.5, math_round_ret2 * 0.5), math_round_ret2 * 1.05, v185:Lerp(v184, 0.35), v184, 0);
            wording(Frame2, p182.word, Font_fromEnum_ret, font, Vector2.new(math_round_ret * 0.5, math_round_ret2 * 0.5), Vector2.new(math_round_ret * 0.94, math_round_ret2 * 0.6), v184, v185, tilt, 5);
            drips(Frame2, Random_new_ret, math_round_ret * 0.12, math_round_ret * 0.88, math_round_ret2 * 0.66, math_round_ret2 * 0.26, v184, 5);
        else
            wording(Frame2, p182.word, Font_fromEnum_ret, font, Vector2.new(math_round_ret * 0.5, math_round_ret2 * 0.42), Vector2.new(math_round_ret * 0.92, math_round_ret2 * 0.6), v184, v185, tilt, 5);
            symbol(Frame2, "Arrow", Font_fromEnum_ret, Vector2.new(math_round_ret * 0.5, math_round_ret2 * 0.84), math_round_ret, v184, v185, 0);

            for _, v in { Vector2.new(0.06, 0.16), Vector2.new(0.93, 0.2), Vector2.new(0.96, 0.62) } do
                sparkle(Frame2, Vector2.new(math_round_ret * v.X, math_round_ret2 * v.Y), math_round_ret2 * 0.13, v185, 5);
            end;
        end;
    elseif string.sub(p182.word, 1, 1) == "@" and u3[string.sub(p182.word, 2)] then
        wordPicture(Frame2, string.sub(p182.word, 2), Vector2.new(math_round_ret * 0.5, math_round_ret2 * 0.5), Vector2.new(math_round_ret * 0.94, math_round_ret2 * 0.9), 0);
    else
        lettering(Frame2, p182.word, Font_fromEnum_ret, font, Vector2.new(math_round_ret * 0.5, math_round_ret2 * 0.44), Vector2.new(math_round_ret * 0.9, math_round_ret2 * 0.62), v184, v185, tilt, 0);
        drips(Frame2, Random_new_ret, math_round_ret * 0.16, math_round_ret * 0.84, math_round_ret2 * 0.5, math_round_ret2 * 0.42, v184, 0);
    end;

    SurfaceGui.Parent = p181;
    u1.show(p181, 0);
end;

function u1.dry(p187: userdata) -- Line: 879
    -- upvalues: u1 (copy)
    u1.show(p187, 1);
end;

return u1;