-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {
    LIST = { {
            area = "Town",
            name = "TOWN"
        }, {
            area = "NewMap",
            name = "MIDTOWN",
            price = 2000,
            level = 10,
            cooldown = 1440,
            skipPass = "CityNoCooldown",
            skipCash = 5000,
            passes = { "CityAccess", "CityNoCooldown" },
            waitPasses = { "CityAccess", "CityNoCooldown" }
        }, {
            area = "Desert",
            name = "DESERT",
            needs = "DesertMap"
        } },
    BY_AREA = {}
};

for _, v in u1.LIST do
    u1.BY_AREA[v.area] = v;
end;

function u1.anyoneOwns(p2: table?) -- Line: 44
    -- upvalues: Players (copy)
    for _, v in Players:GetPlayers() do
        local v3 = v;

        for _, v2 in p2 or {} do
            if v3:GetAttribute("Pass_" .. v2) == true then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1.unlocked(p4: string) -- Line: 56
    -- upvalues: u1 (copy), ReplicatedStorage (copy)
    local v5 = u1.BY_AREA[p4];

    if v5 then
        return v5.price == nil and true or (ReplicatedStorage:GetAttribute("MapUnlocked_" .. p4) == true and true or u1.anyoneOwns(v5.passes));
    end;

    return false;
end;

function u1.waitLeft(p6: string) -- Line: 65
    -- upvalues: u1 (copy), ReplicatedStorage (copy)
    local v7 = u1.BY_AREA[p6];

    if not (v7 and v7.cooldown) or u1.anyoneOwns(v7.waitPasses or { v7.skipPass }) then
        return 0;
    end;

    local Attribute = ReplicatedStorage:GetAttribute("Cooldown_" .. p6);

    return (type(Attribute) ~= "number" or Attribute <= 0) and 0 or Attribute;
end;

function u1.clock(p8: number) -- Line: 75
    local math_floor_ret = math.floor(p8 / 60);
    local math_floor_ret2 = math.floor(p8 % 60);

    if math_floor_ret > 0 then
        return `{math_floor_ret}h {math_floor_ret2}m`;
    end;

    return `{math_floor_ret2}m`;
end;

return u1;