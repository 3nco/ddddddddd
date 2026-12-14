-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {
    PRODUCTS = {
        VIP = 3723111042,
        MedKit = 3723111140,
        BalanceChecker = 3723111210,
        ForeverGod = 3723111253,
        Hacker = 3723111391,
        CarThief = 3723111518,
        SideHustleMax = 3723111575,
        HotbarSlots = 3723111647,
        StrongBack = 3723111717,
        DropCrates = 3723111783,
        BodyArmor = 3723111846,
        EyeSight = 3723111910,
        ArmoredTruck = 3723111988,
        ArmoredTruckGuarantee = 3723112042,
        CityAccess = 3734108765,
        Pistol = 3734108873,
        Axe = 3734108975,
        AK47 = 3734109058,
        Crowbar = 3736368645,
        DuffleBag = 3736368849,
        AllHeists = 3736369033
    }
};
local u2 = {};

for i, v in u1.PRODUCTS do
    if v ~= 0 then
        u2[v] = i;
    end;
end;

function u1.passFor(p3: number) -- Line: 44
    -- upvalues: u2 (copy)
    return u2[p3];
end;

function u1.on(p4: string) -- Line: 49
    -- upvalues: u1 (copy), RunService (copy)
    return (u1.PRODUCTS[p4] or 0) ~= 0 and true or RunService:IsStudio();
end;

return u1;