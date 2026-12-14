-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = { "k", "m", "b", "t", "qa", "qi" };

function u1.short(p3: number, p4: boolean?) -- Line: 18
    -- upvalues: u2 (copy)
    local v5 = p3 < 0 and "-" or "";
    local math_abs_ret = math.abs(p3);
    local math_floor_ret = math.floor(math_abs_ret);

    if math_floor_ret < 1000 then
        return v5 .. string.format("%.0f", math_floor_ret);
    end;

    local v6 = 0;

    while math_floor_ret >= 1000 and v6 < #u2 do
        math_floor_ret = math_floor_ret / 1000;
        v6 = v6 + 1;
    end;

    local v7 = math_floor_ret >= 100 and 0 or 1;
    local v8 = 10 ^ v7;
    local v9 = math.floor(math_floor_ret * v8 + 1e-9) / v8;
    local string_format_ret = string.format("%." .. v7 .. "f", v9);

    if v7 > 0 then
        string_format_ret = string_format_ret:gsub("%.0$", "");
    end;

    local v10 = u2[v6];

    if p4 then
        v10 = v10:upper();
    end;

    return v5 .. string_format_ret .. v10;
end;

function u1.commas(p11: number) -- Line: 42
    local string_format = string.format;
    local math_abs_ret = math.abs(p11);

    return (p11 < 0 and "-" or "") .. string_format("%.0f", (math.floor(math_abs_ret))):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

function u1.money(p12: number) -- Line: 48
    -- upvalues: u1 (copy)
    if math.abs(p12) >= 1000000 then
        return "$" .. u1.short(p12);
    end;

    return "$" .. u1.commas(p12);
end;

function u1.level(p13: number) -- Line: 55
    -- upvalues: u1 (copy)
    if p13 >= 1000000000 then
        return "⭐";
    end;

    if p13 >= 1000000 then
        return u1.short(p13, true);
    end;

    return u1.commas(p13);
end;

return u1;