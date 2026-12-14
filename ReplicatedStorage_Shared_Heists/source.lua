-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {
    LIST = { {
            key = "Bank",
            area = "Bank",
            name = "THE BANK",
            level = 25,
            pieces = { {
                    id = "Blueprints",
                    template = "BankBlueprints",
                    name = "Bank Blueprints",
                    from = "Rusty",
                    uses = 3
                }, {
                    id = "Keycard",
                    template = "ManagerKeycard",
                    name = "Manager\'s Keycard",
                    from = "Town"
                }, {
                    id = "VaultCode",
                    template = "VaultCode",
                    name = "Vault Code",
                    from = "Midtown",
                    perk = "the vault\'s day gate opens"
                } }
        }, {
            key = "Mall",
            area = "Mall",
            name = "THE MALL",
            level = 10,
            pieces = { {
                    id = "MallKeys",
                    template = "MallKeys",
                    name = "Mall Keys",
                    from = "Shop"
                } }
        }, {
            key = "Lab",
            area = "Lab",
            name = "THE LAB",
            level = 15,
            cooldown = 300,
            limited = true,
            pieces = {}
        } },
    BY_KEY = {},
    BY_TEMPLATE = {}
};

for _, v in u1.LIST do
    u1.BY_KEY[v.key] = v;
    local v2 = v;

    for _, v3 in v.pieces do
        u1.BY_TEMPLATE[v3.template] = {
            heist = v2,
            piece = v3
        };
    end;
end;

u1.PIN_PREFIX = "HeistPin_";
u1.PERK_PREFIX = "HeistPerk_";

function u1.pinName(p3: string, p4: string) -- Line: 116
    -- upvalues: u1 (copy)
    return `{u1.PIN_PREFIX}{p3}_{p4}`;
end;

function u1.pinned(p5: string, p6: string) -- Line: 120
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    return ReplicatedStorage:GetAttribute(u1.pinName(p5, p6)) == true;
end;

u1.USES_PREFIX = "HeistUses_";

function u1.usesName(p7: string, p8: string) -- Line: 129
    -- upvalues: u1 (copy)
    return `{u1.USES_PREFIX}{p7}_{p8}`;
end;

function u1.usesLeft(p9: string, p10: string) -- Line: 132
    -- upvalues: u1 (copy), ReplicatedStorage (copy)
    if not u1.pinned(p9, p10) then
        return 0;
    end;

    local v11 = u1.BY_KEY[p9];
    local v12 = 1;

    for _, v in not v11 and {} or v11.pieces do
        if v.id == p10 then
            v12 = v.uses or 1;
        end;
    end;

    local Attribute = ReplicatedStorage:GetAttribute(u1.usesName(p9, p10));

    if type(Attribute) ~= "number" or Attribute < 1 then
        return v12;
    end;

    local math_floor_ret = math.floor(Attribute);

    return math.min(math_floor_ret, v12);
end;

function u1.perkName(p13: string, p14: string) -- Line: 148
    -- upvalues: u1 (copy)
    return `{u1.PERK_PREFIX}{p13}_{p14}`;
end;

function u1.perk(p15: string, p16: string) -- Line: 153
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    return ReplicatedStorage:GetAttribute(u1.perkName(p15, p16)) == true;
end;

u1.PASS = "AllHeists";

function u1.passOpen() -- Line: 167
    -- upvalues: Players (copy), u1 (copy)
    for _, v in Players:GetPlayers() do
        if v:GetAttribute("Pass_" .. u1.PASS) == true then
            return true;
        end;
    end;

    return false;
end;

u1.COOLDOWN_PREFIX = "HeistCooldown_";

function u1.cooldownLeft(p17: string) -- Line: 179
    -- upvalues: u1 (copy), ReplicatedStorage (copy)
    if u1.passOpen() then
        return 0;
    end;

    local Attribute = ReplicatedStorage:GetAttribute(u1.COOLDOWN_PREFIX .. p17);

    return (type(Attribute) ~= "number" or Attribute <= 0) and 0 or math.ceil(Attribute);
end;

function u1.levelOk(p18: string, p19: userdata) -- Line: 188
    -- upvalues: u1 (copy)
    local v20 = u1.BY_KEY[p18];

    return not (v20 and v20.level) and true or (tonumber(p19:GetAttribute("Level")) or 1) >= v20.level;
end;

function u1.ready(p21: string) -- Line: 197
    -- upvalues: u1 (copy)
    local v22 = u1.BY_KEY[p21];

    if not v22 then
        return false;
    end;

    if u1.passOpen() then
        return true;
    end;

    if u1.cooldownLeft(p21) > 0 then
        return false;
    end;

    for _, v in v22.pieces do
        if not u1.pinned(p21, v.id) then
            return false;
        end;
    end;

    return true;
end;

return u1;