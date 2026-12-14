-- Decompiled with Potassium's decompiler.

local u1 = {};

local function rgb(p2: number, p3: number, p4: number) -- Line: 37
    return Color3.fromRGB(p2, p3, p4);
end;

u1.LIST = {
    {
        id = "SecondWind",
        name = "Second Wind",
        rarity = "Common",
        max = 5,
        per = 10,
        text = "+%d%% stamina regen",
        icon = "rbxassetid://107680874619407"
    },
    {
        id = "SoftSteps",
        name = "Soft Steps",
        rarity = "Common",
        max = 4,
        per = 5,
        text = "+%d%% sneak speed",
        icon = "rbxassetid://100219188481359"
    },
    {
        id = "LightFeet",
        name = "Light Feet",
        rarity = "Common",
        max = 4,
        per = 10,
        text = "%d%% quieter footsteps",
        icon = "rbxassetid://114842445004296"
    },
    {
        id = "FuelSaver",
        name = "Fuel Saver",
        rarity = "Common",
        max = 4,
        per = 10,
        text = "%d%% less fuel burn",
        icon = "rbxassetid://93021758721811"
    },
    {
        id = "DeepLungs",
        name = "Deep Lungs",
        rarity = "Rare",
        max = 3,
        per = 10,
        text = "+%d%% max stamina",
        icon = "rbxassetid://88262812398412"
    },
    {
        id = "BiggerCut",
        name = "Bigger Cut",
        rarity = "Rare",
        max = 5,
        per = 2,
        text = "+%d%% cut",
        icon = "rbxassetid://92345368787535"
    },
    {
        id = "HotTorch",
        name = "Hot Torch",
        rarity = "Rare",
        max = 3,
        per = 15,
        text = "+%d%% torch speed",
        icon = "rbxassetid://83647388480531"
    },
    {
        id = "Adrenaline",
        name = "Adrenaline",
        rarity = "Rare",
        max = 4,
        per = 3,
        text = "+%ds speed boost when wanted",
        total = "%ds speed boost when wanted",
        icon = "rbxassetid://122265000604533"
    },
    {
        id = "ThickSkin",
        name = "Thick Skin",
        rarity = "Epic",
        max = 3,
        per = 10,
        text = "+%d max health",
        icon = "rbxassetid://117678428656015"
    },
    {
        id = "Haggler",
        name = "Haggler",
        rarity = "Epic",
        max = 3,
        per = 5,
        text = "%d%% off the shop",
        icon = "rbxassetid://98580160550654"
    },
    {
        id = "SilentPicks",
        name = "Silent Picks",
        rarity = "Epic",
        max = 1,
        per = 0,
        text = "Silent lock picking",
        icon = "rbxassetid://113992723771064"
    }
};
u1.CASH = {
    id = "Cash",
    name = "Cash",
    rarity = "Cash",
    max = 1,
    per = 0,
    text = "%s to keep",
    icon = "rbxassetid://102249373856122"
};
u1.CASH_OF = {
    Normal = 5000,
    Hard = 10000,
    Pro = 15000
};
u1.TIERS = { "Common", "Rare", "Epic" };
u1.ODDS = {
    Normal = {
        Common = 60,
        Rare = 30,
        Epic = 10
    },
    Hard = {
        Common = 50,
        Rare = 33,
        Epic = 17
    },
    Pro = {
        Common = 40,
        Rare = 35,
        Epic = 25
    },
    ProHardcore = {
        Common = 30,
        Rare = 37,
        Epic = 33
    }
};
u1.COLORS = {
    Common = Color3.fromRGB(176, 182, 196),
    Rare = Color3.fromRGB(88, 160, 255),
    Epic = Color3.fromRGB(196, 112, 255),
    Cash = Color3.fromRGB(110, 214, 122)
};
u1.BY_ID = {};
local u5 = {
    Normal = "Hard",
    Hard = "Pro",
    Pro = "ProHardcore"
};

for _, v in u1.LIST do
    u1.BY_ID[v.id] = v;
end;

u1.BY_ID.Cash = u1.CASH;

function u1.oddsFor(p6: string?, p7: boolean?) -- Line: 95
    -- upvalues: u1 (copy), u5 (copy)
    local v8 = not (p6 and u1.ODDS[p6]) and "Normal" or p6;

    if p7 then
        v8 = u5[v8] or v8;
    end;

    return u1.ODDS[v8];
end;

function u1.level(p9: userdata, p10: string) -- Line: 105
    -- upvalues: u1 (copy)
    local v11 = u1.BY_ID[p10];
    local Attribute = p9:GetAttribute("Upgrade_" .. p10);

    if not (v11 and (type(Attribute) == "number" and Attribute == Attribute)) then
        return 0;
    end;

    local math_floor_ret = math.floor(Attribute);

    return math.clamp(math_floor_ret, 0, v11.max);
end;

local function amount(p12: userdata, p13: string) -- Line: 114
    -- upvalues: u1 (copy)
    return u1.level(p12, p13) * u1.BY_ID[p13].per;
end;

function u1.regen(p14: userdata) -- Line: 119
    -- upvalues: u1 (copy)
    return u1.level(p14, "SecondWind") * u1.BY_ID.SecondWind.per / 100 + 1;
end;

function u1.stamina(p15: userdata) -- Line: 123
    -- upvalues: u1 (copy)
    return u1.level(p15, "DeepLungs") * u1.BY_ID.DeepLungs.per / 100 + 1;
end;

function u1.sneak(p16: userdata) -- Line: 127
    -- upvalues: u1 (copy)
    return u1.level(p16, "SoftSteps") * u1.BY_ID.SoftSteps.per / 100 + 1;
end;

function u1.cut(p17: userdata) -- Line: 131
    -- upvalues: u1 (copy)
    return u1.level(p17, "BiggerCut") * u1.BY_ID.BiggerCut.per;
end;

function u1.health(p18: userdata) -- Line: 135
    -- upvalues: u1 (copy)
    return u1.level(p18, "ThickSkin") * u1.BY_ID.ThickSkin.per;
end;

function u1.price(p19: userdata, p20: number) -- Line: 140
    -- upvalues: u1 (copy)
    local v21 = u1.level(p19, "Haggler") * u1.BY_ID.Haggler.per;

    if v21 <= 0 or p20 <= 0 then
        return p20;
    end;

    local math_floor_ret = math.floor(p20 * (100 - v21) / 100 + 0.5);

    return math.max(1, math_floor_ret);
end;

local u22 = {
    Footsteps = true,
    Sprint = true
};

function u1.quiet(p23: any, p24: string) -- Line: 151
    -- upvalues: u22 (copy), u1 (copy)
    if p24 ~= "LockPick" and not u22[p24] then
        return 1;
    end;

    if typeof(p23) ~= "Instance" or not p23:IsA("Player") then
        return 1;
    end;

    if p24 == "LockPick" then
        return u1.level(p23, "SilentPicks") >= 1 and 0 or 1;
    end;

    local v25 = 1 - u1.level(p23, "LightFeet") * u1.BY_ID.LightFeet.per / 100;

    return math.max(0, v25);
end;

function u1.torch(p26: userdata) -- Line: 165
    -- upvalues: u1 (copy)
    return u1.level(p26, "HotTorch") * u1.BY_ID.HotTorch.per / 100 + 1;
end;

function u1.fuel(p27: userdata) -- Line: 170
    -- upvalues: u1 (copy)
    local v28 = 1 - u1.level(p27, "FuelSaver") * u1.BY_ID.FuelSaver.per / 100;

    return math.max(0, v28);
end;

u1.RUSH_SPEED = 0.25;
u1.RUSH_AGAIN = 30;
u1.RUSH_GRACE = 2;

function u1.rushSeconds(p29: userdata) -- Line: 181
    -- upvalues: u1 (copy)
    return u1.level(p29, "Adrenaline") * u1.BY_ID.Adrenaline.per;
end;

function u1.rush(p30: userdata, p31: number?) -- Line: 186
    -- upvalues: u1 (copy)
    local Attribute = p30:GetAttribute("RushUntil");

    return (type(Attribute) ~= "number" or (Attribute ~= Attribute or Attribute + (p31 or 0) <= workspace:GetServerTimeNow())) and 1 or 1 + u1.RUSH_SPEED;
end;

function u1.line(p32: table, p33: string?) -- Line: 195
    if p32.id == "Cash" then
        return string.format(p32.text, p33 or "");
    end;

    if p32.per == 0 then
        return p32.text;
    end;

    return string.format(p32.text, p32.per);
end;

function u1.total(p34: table, p35: number) -- Line: 205
    if p34.id == "Cash" or p34.per == 0 then
        return p34.text;
    end;

    return string.format(p34.total or p34.text, p34.per * math.max(p35, 1));
end;

return u1;