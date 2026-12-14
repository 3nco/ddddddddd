-- Decompiled with Potassium's decompiler.

local u1 = {
    PRODUCT_ID = 3718142735,
    PRICE = 9,
    CASH = 2500,
    TOOLS = { "Lockpick", "GlassCutter", "Bat" },
    ITEMS = { "MedKit" }
};
u1.WORTH_OF = {
    {
        productId = 3717778310,
        share = 1
    },
    {
        productId = 3717778368,
        share = 1
    },
    {
        productId = 3717778538,
        share = 1
    },
    {
        productId = 3717778823,
        share = 1
    },
    {
        productId = 3717813088,
        share = u1.CASH / 5000
    }
};
u1.WORTH = 98;
u1.REPEAT_RATE = 40;

function u1.repeatCash(p2) -- Line: 40
    -- upvalues: u1 (copy)
    local v3 = tonumber(p2);

    if not v3 or v3 ~= v3 then
        v3 = u1.PRICE;
    end;

    local v4 = math.clamp(v3, 0, 100000) * u1.REPEAT_RATE;

    return math.floor(v4);
end;

function u1.record(p5: any, p6: string, p7: any) -- Line: 54
    -- upvalues: u1 (copy)
    local v8 = type(p5) ~= "table" and {} or p5;
    v8.paidReceipts = type(v8.paidReceipts) ~= "table" and {} or v8.paidReceipts;

    if table.find(v8.paidReceipts, p6) then
        return v8, false, 0, false;
    end;

    table.insert(v8.paidReceipts, p6);

    while #v8.paidReceipts > 30 do
        table.remove(v8.paidReceipts, 1);
    end;

    local starterKit = v8.starterKit;
    local v9 = type(starterKit) ~= "table" and true or starterKit.receipt == p6;
    local v10;

    if v9 then
        v10 = u1.CASH;
    else
        v10 = u1.repeatCash(p7);
    end;

    local v11 = tonumber(v8.paidCash) or 0;
    v8.paidCash = math.max(0, v11) + v10;

    if type(starterKit) ~= "table" then
        v8.starterKit = {
            at = os.time(),
            receipt = p6
        };
    end;

    return v8, true, v10, v9;
end;

return u1;