-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {
    PRICE = 1500,
    FLOORS = {
        {
            size = Vector3.new(94, 9.5, 68),
            cf = CFrame.new(0, -9.75, -40)
        },
        {
            size = Vector3.new(94, 11.3, 68),
            cf = CFrame.new(0, -20.85, -40)
        }
    },
    STAIRS = {
        {
            size = Vector3.new(11.6, 9.5, 11.6),
            cf = CFrame.new(41.2, -9.75, -68.2)
        },
        {
            size = Vector3.new(4.4, 9, 11),
            cf = CFrame.new(33.2, -9.5, -68.5)
        },
        {
            size = Vector3.new(17, 21, 5),
            cf = CFrame.new(22.5, -15.5, -71.5)
        }
    },
    FLIGHT = {
        x0 = 35.3,
        x1 = 45,
        z0 = -62.4,
        z1 = -48,
        y = -0.5,
        z = -48.3,
        slope = 0.941,
        under = 0.8
    },
    ZONES = {
        {
            size = Vector3.new(95, 21.5, 69),
            cf = CFrame.new(0, -15.75, -40)
        },
        {
            size = Vector3.new(9.5, 12, 16.5),
            cf = CFrame.new(40.15, 1, -52.25)
        }
    },

    isOpen = function() -- Line: 54, Name: isOpen
        -- upvalues: ReplicatedStorage (copy)
        return ReplicatedStorage:GetAttribute("BasementOpen") == true;
    end,

    floor2Open = function() -- Line: 59, Name: floor2Open
        -- upvalues: ReplicatedStorage (copy)
        return ReplicatedStorage:GetAttribute("BasementFloor2") == true;
    end
};

local function within(p2: table, p3: vector) -- Line: 63
    local v4 = p2.cf:PointToObjectSpace(p3);
    local v5 = p2.size / 2;
    local v6;

    if math.abs(v4.X) <= v5.X and math.abs(v4.Y) <= v5.Y then
        v6 = math.abs(v4.Z) <= v5.Z;
    else
        v6 = false;
    end;

    return v6;
end;

function u1.onStairs(p7: vector) -- Line: 70
    -- upvalues: u1 (copy)
    for _, v in u1.STAIRS do
        local v8 = v.cf:PointToObjectSpace(p7);
        local v9 = v.size / 2;
        local v10;

        if math.abs(v8.X) <= v9.X and math.abs(v8.Y) <= v9.Y then
            v10 = math.abs(v8.Z) <= v9.Z;
        else
            v10 = false;
        end;

        if v10 then
            return true;
        end;
    end;

    local FLIGHT = u1.FLIGHT;

    if p7.X < FLIGHT.x0 or (p7.X > FLIGHT.x1 or (p7.Z < FLIGHT.z0 or p7.Z > FLIGHT.z1)) then
        return false;
    end;

    local v11 = FLIGHT.y + FLIGHT.slope * (p7.Z - FLIGHT.z);
    local v12;

    if p7.Y > v11 - FLIGHT.under then
        v12 = p7.Y < v11 + 8;
    else
        v12 = false;
    end;

    return v12;
end;

local u13 = { -1, 1 };

function u1.blocksStairs(p14, p15: vector) -- Line: 88
    -- upvalues: u1 (copy), u13 (copy)
    if u1.onStairs(p14.Position) then
        return true;
    end;

    local v16 = p15 * 0.45;

    for _, v in u13 do
        local v17 = v;

        for _, v2 in u13 do
            local v18 = v2;

            for _, v3 in u13 do
                if u1.onStairs(p14:PointToWorldSpace(Vector3.new(v17, v18, v3) * v16)) then
                    return true;
                end;
            end;
        end;
    end;

    return false;
end;

function u1.onFloor(p19: vector) -- Line: 106
    -- upvalues: u1 (copy)
    if u1.onStairs(p19) then
        return false;
    end;

    for i, v in u1.FLOORS do
        if i == 1 or u1.floor2Open() then
            local v20 = v.cf:PointToObjectSpace(p19);
            local v21 = v.size / 2;
            local v22;

            if math.abs(v20.X) <= v21.X and math.abs(v20.Y) <= v21.Y then
                v22 = math.abs(v20.Z) <= v21.Z;
            else
                v22 = false;
            end;

            if v22 then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1.inside(p23: vector) -- Line: 119
    -- upvalues: u1 (copy)
    for _, v in u1.ZONES do
        local v24 = v.cf:PointToObjectSpace(p23);
        local v25 = v.size / 2;
        local v26;

        if math.abs(v24.X) <= v25.X and math.abs(v24.Y) <= v25.Y then
            v26 = math.abs(v24.Z) <= v25.Z;
        else
            v26 = false;
        end;

        if v26 then
            return true;
        end;
    end;

    return false;
end;

return u1;