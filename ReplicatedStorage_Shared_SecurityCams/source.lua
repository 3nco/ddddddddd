-- Decompiled with Potassium's decompiler.

local u1 = {
    RANGE = 32,
    HALF_WIDTH = 0.3839724354387525,
    HALF_HEIGHT = 0.2617993877991494,
    PITCH = 0.6108652381980153,
    SWEEP = 0.6981317007977318,
    PERIOD = 10
};

function u1.headCFrame(p2: userdata, p3: number) -- Line: 22
    -- upvalues: u1 (copy)
    local CFrame2 = p2.PrimaryPart.CFrame;

    if p2:GetAttribute("Broken") then
        return CFrame2 * CFrame.Angles(0, p2:GetAttribute("BrokenYaw") or 0, 0) * CFrame.Angles(-1.2217304763960306, 0, 0.4363323129985824);
    end;

    local v4 = p2:GetAttribute("HackedAt") or p3;
    local v5 = p2:GetAttribute("Phase") or 0;
    local v6 = p2:GetAttribute("Sweep") or u1.SWEEP;
    local v7 = (p2:GetAttribute("YawCentre") or 0) + v6 * math.sin((v4 / u1.PERIOD + v5) * 2 * 3.141592653589793);

    return CFrame2 * CFrame.Angles(0, v7, 0) * CFrame.Angles(-u1.PITCH, 0, 0);
end;

function u1.eyeCFrame(p8: userdata, p9: number) -- Line: 39
    -- upvalues: u1 (copy)
    return u1.headCFrame(p8, p9) * CFrame.new(p8:GetAttribute("LensOffset") or Vector3.new(0, 0, 0));
end;

function u1.inView(p10, p11: vector) -- Line: 44
    -- upvalues: u1 (copy)
    local v12 = p10:PointToObjectSpace(p11);
    local v13 = -v12.Z;

    if v13 < 0.5 or u1.RANGE < v13 then
        return false;
    end;

    local v14;

    if math.abs(v12.X) <= v13 * math.tan(u1.HALF_WIDTH) then
        v14 = math.abs(v12.Y) <= v13 * math.tan(u1.HALF_HEIGHT);
    else
        v14 = false;
    end;

    return v14;
end;

return u1;