-- Decompiled with Potassium's decompiler.

local u1 = {
    ID = "DuffleBag",
    SMALL = 3,
    HEAVY = 1
};
local u2 = {
    Tool = true,
    Stone = true,
    MedKit = true,
    BananaPeel = true,
    Package = true,
    ACGas = true,
    SpikeStrip = true,
    Jammer = true,
    TruckKey = true,
    HeliKeys = true,
    DesertMap = true,
    SprayCan = true,
    Sponge = true,
    EmployeeBadge = true,
    Journal = true,
    Daughter = true,
    AmmoBox = true,
    CardSwiper = true,
    FurnitureBox = true,
    HeistPiece = true,
    XmasKey = true
};

function u1.sizeOf(p3: userdata) -- Line: 30
    -- upvalues: u2 (copy)
    if u2[p3:GetAttribute("Kind") or ""] or p3:GetAttribute("AnyoneLifts") then
        return nil;
    end;

    return (p3:GetAttribute("Value") or 0) > 0 and ((p3:GetAttribute("Stashable") == true or (p3:GetAttribute("Weight") or 1) < 2) and "small" or "heavy") or nil;
end;

function u1.room(p4: table, p5: string) -- Line: 45
    -- upvalues: u1 (copy)
    local v6 = 0;

    for _, v in p4 do
        if p5 == "heavy" then
            local v7 = u1.HEAVY - (v:GetAttribute("BagHeavy") or 0);
            v6 = v6 + math.max(0, v7);
        else
            local v8 = u1.SMALL - (v:GetAttribute("BagSmall") or 0);
            v6 = v6 + math.max(0, v8);
        end;
    end;

    return v6;
end;

return u1;