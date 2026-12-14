-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {
    ATTRIBUTE = "Raining",
    CHANCE = 0.18,
    HEAR = {
        Footsteps = 0.5,
        Sprint = 0.55,
        Smash = 0.55,
        LockPick = 0
    },
    HEAR_OTHER = 0.75,
    LOUD = {
        Gunshot = true,
        RifleShot = true,
        CopGunshot = true,
        CarAlarm = true,
        Siren = true,
        Scream = true,
        BodyFound = true
    },
    SIGHT = 0.45,
    ANGLE = 0.8,
    METER = 0.55,
    TRAIL = {
        pickup = 0.5,
        lag = 8
    },
    PING = {
        every = 2.5,
        off = 18
    },
    DOGS = {
        lose = 0.55,
        near = 16,
        wander = 14,
        speed = 9,
        check = { 2, 3.5 },
        confused = { 5, 9 },
        pause = { 0.6, 1.6 }
    }
};

function u1.raining() -- Line: 59
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    local v2;

    if ReplicatedStorage:GetAttribute(u1.ATTRIBUTE) == true then
        v2 = ReplicatedStorage:GetAttribute("NightArea") ~= "Lab";
    else
        v2 = false;
    end;

    return v2;
end;

function u1.hear(p3: string) -- Line: 64
    -- upvalues: u1 (copy)
    if u1.LOUD[p3] or not u1.raining() then
        return 1;
    end;

    local v4 = u1.HEAR[p3];

    if v4 == nil then
        return u1.HEAR_OTHER;
    end;

    return v4;
end;

function u1.sight(p5: number) -- Line: 74
    -- upvalues: u1 (copy)
    if u1.raining() then
        return p5 * u1.SIGHT;
    end;

    return p5;
end;

function u1.angle(p6: number) -- Line: 78
    -- upvalues: u1 (copy)
    if u1.raining() then
        return p6 * u1.ANGLE;
    end;

    return p6;
end;

function u1.meter(p7: number) -- Line: 82
    -- upvalues: u1 (copy)
    if u1.raining() then
        return p7 * u1.METER;
    end;

    return p7;
end;

return u1;