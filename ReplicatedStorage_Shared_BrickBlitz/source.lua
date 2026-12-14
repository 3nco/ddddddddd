-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = { { "WIDE", 3 }, { "MULTI", 3 }, { "SLOW", 2 }, { "LIFE", 1 } };
local u3 = { 10, 20, 30 };

local function clearBonus(p4: number) -- Line: 58
    return p4 * 50 + 200;
end;

u1.NAME = "BRICK BLITZ";
u1.W = 190;
u1.H = 160;
u1.TOP = 14;
u1.PADDLE_Y = 147;
u1.PADDLE_H = 4;
u1.BALL_R = 2.4;
u1.DROP_W = 13;
u1.DROP_H = 6;
u1.LIVES_MOST = 5;
u1.STAGE_TIME = 4;
local u5 = { { "2222222222", "1111111111", "1111111111", "1111111111", "1111111111" }, { "....33....", "...2222...", "..111111..", ".11111111.", "1111111111", "1111111111" }, { "2.2.2.2.2.", ".1.1.1.1.1", "2.2.2.2.2.", ".1.1.1.1.1", "2.2.2.2.2.", ".1.1.1.1.1" }, { "#..#..#..#", "2..2..2..2", "1..1..1..1", "1..1..1..1", "1..1..1..1", "2222222222" }, { "....22....", "...2112...", "..211112..", ".21133112.", "..211112..", "...2112...", "....22...." }, { "#33333333#", "#22222222#", "#11111111#", "#11111111#", "###....###" }, { "1........1", "21......12", "321....123", ".321..123.", "..321123..", "...3223..." }, { "3333333333", "3#222222#3", "3#211112#3", "3#211112#3", "3#222222#3", "3###..###3" } };
u1.LEVEL_COUNT = #u5;

local function layoutOf(p6: number) -- Line: 138
    -- upvalues: u5 (copy)
    return u5[(p6 - 1) % #u5 + 1];
end;

local function push(p7: any, p8: string) -- Line: 142
    table.insert(p7.events, p8);
end;

local function steep(p9: number, p10: number) -- Line: 147
    local math_sqrt_ret = math.sqrt(p9 * p9 + p10 * p10);

    if math_sqrt_ret < 1e-6 then
        return 0, -100;
    end;

    local v11 = math_sqrt_ret * 0.42;
    local v12;

    if math.abs(p10) < v11 then
        if p10 < 0 then
            v11 = -v11;
        end;

        local math_max_ret = math.max(math_sqrt_ret * math_sqrt_ret - v11 * v11, 0);
        v12 = math.sqrt(math_max_ret);

        if p9 < 0 then
            return -v12, v11;
        end;
    else
        v11 = p10;
        v12 = p9;
    end;

    return v12, v11;
end;

local function stuckBall(p13) -- Line: 161
    return {
        y = 144.54999999999998,
        vx = 0,
        vy = 0,
        stuck = true,
        x = p13.paddle.x,
        offset = p13.rng:NextNumber(-7, 7)
    };
end;

local function buildLevel(p14) -- Line: 165
    -- upvalues: u5 (copy)
    local v15 = u5[(p14.stage - 1) % #u5 + 1];
    local v16 = (p14.stage - 1) // #u5;
    p14.speed = math.min(100 + 6 * (p14.stage - 1), 170) * 1.06 ^ v16;
    p14.speed = math.min(p14.speed, 210);
    p14.most = math.min(p14.speed + 55, 230);
    local v17 = {};
    local v18 = 0;

    for i, v in v15 do
        local v19 = i;
        local v20 = v;

        for i2 = 1, 10 do
            local v21 = v20:sub(i2, i2);
            local v22 = tonumber(v21);
            local v23;

            if v22 or v21 == "#" then
                table.insert(v17, {
                    w = 17,
                    h = 7,
                    alive = true,
                    x = (i2 - 1) * 18 + 5.5,
                    y = 24 + (v19 - 1) * 8,
                    hits = v22 or 0,
                    max = v22 or 0,
                    steel = v22 == nil,
                    row = v19,
                    col = i2
                });

                if v22 then
                    v18 = v18 + 1;
                    v23 = i2;
                else
                    v23 = i2;
                end;
            else
                v23 = i2;
            end;
        end;
    end;

    p14.bricks = v17;
    p14.left = v18;
    p14.drops = {};
    p14.balls = {
        {
            y = 144.54999999999998,
            vx = 0,
            vy = 0,
            stuck = true,
            x = p14.paddle.x,
            offset = p14.rng:NextNumber(-7, 7)
        }
    };
    p14.pauseUntil = p14.t + 1.4;
    p14.serveAt = p14.t + 1.4 + 3;
end;

function u1.new(p24: number?) -- Line: 204
    -- upvalues: buildLevel (copy)
    local v25 = {
        stage = 1,
        score = 0,
        lives = 3,
        left = 0,
        wideUntil = 0,
        slowUntil = 0,
        t = 0,
        pauseUntil = 0,
        serveAt = 0,
        speed = 100,
        most = 155,
        over = false
    };
    local Random_new = Random.new;

    if not p24 then
        local v26 = os.clock() * 1000;
        p24 = math.floor(v26);
    end;

    v25.rng = Random_new(p24);
    v25.paddle = {
        x = 95,
        w = 30
    };
    v25.balls = {};
    v25.bricks = {};
    v25.drops = {};
    v25.events = {};
    buildLevel(v25);

    return v25;
end;

local function launch(p27, p28) -- Line: 229
    local v29 = p28.offset / (p27.paddle.w / 2) * 50 + p27.rng:NextNumber(-10, 10);
    local math_clamp_ret = math.clamp(v29, -45, 45);
    local math_rad_ret = math.rad(math_clamp_ret);
    local v30 = p27.speed * math.sin(math_rad_ret);
    local v31 = -p27.speed * math.cos(math_rad_ret);
    p28.vx = v30;
    p28.vy = v31;
    p28.stuck = false;
end;

local function pickDrop(p32) -- Line: 237
    -- upvalues: u2 (copy)
    local v33 = 0;

    for _, v in u2 do
        v33 = v33 + v[2];
    end;

    local v34 = p32.rng:NextNumber() * v33;

    for _, v in u2 do
        v34 = v34 - v[2];

        if v34 <= 0 then
            return v[1];
        end;
    end;

    return u2[1][1];
end;

local function hitBrick(p35, p36) -- Line: 252
    -- upvalues: u3 (copy), pickDrop (copy)
    for _, v in p35.bricks do
        if v.alive then
            local v37 = v.x + v.w / 2;
            local v38 = v.y + v.h / 2;
            local v39 = p36.x - v37;
            local v40 = p36.y - v38;
            local v41 = v.w / 2 + 2.4 - math.abs(v39);
            local v42 = v.h / 2 + 2.4 - math.abs(v40);

            if v41 > 0 and v42 > 0 then
                if v41 < v42 then
                    if v39 <= 0 then
                        v41 = -v41;
                    end;

                    p36.x = p36.x + v41;
                    local v43;

                    if v39 > 0 then
                        v43 = math.abs(p36.vx);
                    else
                        v43 = -math.abs(p36.vx);
                    end;

                    p36.vx = v43;
                else
                    if v40 <= 0 then
                        v42 = -v42;
                    end;

                    p36.y = p36.y + v42;
                    local v44;

                    if v40 > 0 then
                        v44 = math.abs(p36.vy);
                    else
                        v44 = -math.abs(p36.vy);
                    end;

                    p36.vy = v44;
                end;

                if v.steel then
                    table.insert(p35.events, "steel");

                    return;
                end;

                v.hits = v.hits - 1;

                if v.hits <= 0 then
                    v.alive = false;
                    p35.left = p35.left - 1;
                    p35.score = p35.score + (u3[v.max] or u3[1]);
                    table.insert(p35.events, "brick");

                    if p35.rng:NextNumber() < 0.12 then
                        local drops = p35.drops;
                        local v45 = {
                            x = v37,
                            y = v38,
                            kind = pickDrop(p35)
                        };
                        table.insert(drops, v45);

                        return;
                    end;
                else
                    table.insert(p35.events, "hit");
                end;

                return;
            end;
        end;
    end;
end;

local function loseLife(p46) -- Line: 290
    p46.lives = p46.lives - 1;
    p46.drops = {};
    p46.wideUntil = 0;
    p46.slowUntil = 0;

    if p46.lives <= 0 then
        p46.over = true;
        table.insert(p46.events, "over");

        return;
    end;

    table.insert(p46.events, "lose");
    p46.balls = {
        {
            y = 144.54999999999998,
            vx = 0,
            vy = 0,
            stuck = true,
            x = p46.paddle.x,
            offset = p46.rng:NextNumber(-7, 7)
        }
    };
    p46.pauseUntil = p46.t + 0.8;
    p46.serveAt = p46.t + 0.8 + 3;
end;

local function moveBalls(p47: any, p48: number) -- Line: 305
    -- upvalues: hitBrick (copy), loseLife (copy)
    local v49 = p47.t < p47.slowUntil and 0.65 or 1;
    local paddle = p47.paddle;
    local v50 = 1;

    while true do
        if v50 > #p47.balls then
            if #p47.balls == 0 then
                loseLife(p47);
            end;

            return;
        end;

        local v51 = p47.balls[v50];

        if not v51.stuck then
            local v52 = math.sqrt(v51.vx * v51.vx + v51.vy * v51.vy) * p48 * v49 / 1.5;
            local math_ceil_ret = math.ceil(v52);
            local math_max_ret = math.max(1, math_ceil_ret);
            local v53 = p48 * v49 / math_max_ret;

            for i = 1, math_max_ret do
                v51.x = v51.x + v51.vx * v53;
                v51.y = v51.y + v51.vy * v53;

                if v51.x - 2.4 < 0 then
                    v51.x = 2.4;
                    v51.vx = math.abs(v51.vx);
                    table.insert(p47.events, "wall");
                elseif v51.x + 2.4 > 190 then
                    v51.x = 187.6;
                    v51.vx = -math.abs(v51.vx);
                    table.insert(p47.events, "wall");
                end;

                if v51.y - 2.4 < 14 then
                    v51.y = 16.4;
                    v51.vy = math.abs(v51.vy);
                    table.insert(p47.events, "wall");
                end;

                if v51.vy > 0 and (v51.y + 2.4 >= 147 and (v51.y + 2.4 <= 154 and math.abs(v51.x - paddle.x) <= paddle.w / 2 + 2.4)) then
                    v51.y = 144.6;
                    local v54 = math.clamp((v51.x - paddle.x) / (paddle.w / 2), -1, 1) * 62;
                    local v55 = math.abs(v54) < 8 and (v54 < 0 and -8 or 8) or v54;
                    local math_rad_ret = math.rad(v55);
                    local v56 = math.sqrt(v51.vx * v51.vx + v51.vy * v51.vy) + 1.2;
                    local math_min_ret = math.min(v56, p47.most);
                    local v57 = math_min_ret * math.sin(math_rad_ret);
                    local v58 = -math_min_ret * math.cos(math_rad_ret);
                    v51.vx = v57;
                    v51.vy = v58;
                    table.insert(p47.events, "paddle");
                end;

                hitBrick(p47, v51);

                if v51.y - 2.4 > 160 then
                    break;
                end;

                local _ = i;
            end;
        end;

        if v51.y - 2.4 > 160 then
            table.remove(p47.balls, v50);
        else
            v50 = v50 + 1;
        end;
    end;
end;

local function catch(p59: any, p60: string) -- Line: 364
    p59.score = p59.score + 50;

    if p60 == "WIDE" then
        p59.wideUntil = p59.t + 15;
    elseif p60 == "SLOW" then
        p59.slowUntil = p59.t + 10;
    elseif p60 == "LIFE" then
        p59.lives = math.min(p59.lives + 1, 5);
    elseif p60 == "MULTI" then
        local v61 = {};

        for _, v in p59.balls do
            if not v.stuck then
                local v62 = v;

                for _, v2 in { -0.45, 0.45 } do
                    if #p59.balls + #v61 < 12 then
                        local math_cos_ret = math.cos(v2);
                        local math_sin_ret = math.sin(v2);
                        local v63 = v62.vx * math_cos_ret - v62.vy * math_sin_ret;
                        local v64 = v62.vx * math_sin_ret + v62.vy * math_cos_ret;
                        local math_sqrt_ret = math.sqrt(v63 * v63 + v64 * v64);
                        local v65, v66;

                        if math_sqrt_ret < 1e-6 then
                            v65 = 0;
                            v66 = -100;
                        else
                            v66 = math_sqrt_ret * 0.42;

                            if math.abs(v64) < v66 then
                                if v64 < 0 then
                                    v66 = -v66;
                                end;

                                local math_max_ret = math.max(math_sqrt_ret * math_sqrt_ret - v66 * v66, 0);
                                v65 = math.sqrt(math_max_ret);

                                if v63 < 0 then
                                    v65 = -v65;
                                end;
                            else
                                v66 = v64;
                                v65 = v63;
                            end;
                        end;

                        table.insert(v61, {
                            stuck = false,
                            offset = 0,
                            x = v62.x,
                            y = v62.y,
                            vx = v65,
                            vy = v66
                        });
                    end;
                end;
            end;
        end;

        for _, v in v61 do
            table.insert(p59.balls, v);
        end;
    end;

    table.insert(p59.events, "catch");
end;

local function moveDrops(p67: any, p68: number) -- Line: 392
    -- upvalues: catch (copy)
    local paddle = p67.paddle;
    local v69 = 1;

    while v69 <= #p67.drops do
        local v70 = p67.drops[v69];
        v70.y = v70.y + p68 * 42;
        local v71;

        if v70.y + 3 >= 147 and v70.y - 3 <= 151 then
            v71 = math.abs(v70.x - paddle.x) <= paddle.w / 2 + 6.5;
        else
            v71 = false;
        end;

        if v71 then
            table.remove(p67.drops, v69);
            catch(p67, v70.kind);
        elseif v70.y - 3 > 160 then
            table.remove(p67.drops, v69);
        else
            v69 = v69 + 1;
        end;
    end;
end;

function u1.step(p72: any, p73: number, p74: any) -- Line: 416
    -- upvalues: launch (copy), moveBalls (copy), moveDrops (copy), buildLevel (copy)
    table.clear(p72.events);

    if p72.over then
        return p72.events;
    end;

    local math_clamp_ret = math.clamp(p73, 0, 0.05);
    p72.t = p72.t + math_clamp_ret;
    local paddle = p72.paddle;
    paddle.w = p72.t < p72.wideUntil and 46 or 30;
    local v75 = paddle.w / 2;

    if type(p74.target) == "number" then
        paddle.x = paddle.x + math.clamp(p74.target - paddle.x, math_clamp_ret * -900, math_clamp_ret * 900);
    elseif type(p74.move) == "number" then
        paddle.x = paddle.x + math.clamp(p74.move, -1, 1) * 240 * math_clamp_ret;
    end;

    paddle.x = math.clamp(paddle.x, v75, 190 - v75);
    local v76 = p72.t < p72.pauseUntil;

    for _, v in p72.balls do
        if v.stuck then
            v.x = math.clamp(paddle.x + v.offset, 2.4, 187.6);
            v.y = 144.54999999999998;

            if not (v76 or not p74.launch and p72.t < p72.serveAt) then
                launch(p72, v);
            end;
        end;
    end;

    if not v76 then
        moveBalls(p72, math_clamp_ret);

        if not p72.over then
            moveDrops(p72, math_clamp_ret);
        end;
    end;

    if p72.left <= 0 and not p72.over then
        p72.score = p72.score + (p72.stage * 50 + 200);
        table.insert(p72.events, "clear");
        p72.stage = p72.stage + 1;
        buildLevel(p72);
    end;

    return p72.events;
end;

function u1.waiting(p77) -- Line: 459
    local v78 = false;

    for _, v in p77.balls do
        v78 = v78 or v.stuck;
    end;

    return v78, p77.t < p77.pauseUntil;
end;

local u79 = {};

function u1.mostScore(p80: number) -- Line: 471
    -- upvalues: u79 (copy), u1 (copy), u5 (copy), u3 (copy)
    local math_floor_ret = math.floor(p80);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 5000);
    local v81 = u79[math_clamp_ret];

    if v81 then
        return v81;
    end;

    local v82 = math_clamp_ret <= 1 and 0 or u1.mostScore(math_clamp_ret - 1);

    for _, v in u5[(math_clamp_ret - 1) % #u5 + 1] do
        for i in v:gmatch(".") do
            local v83 = tonumber(i);

            if v83 then
                v82 = v82 + ((u3[v83] or u3[1]) + 50);
            end;
        end;
    end;

    local v84 = v82 + (math_clamp_ret * 50 + 200);
    u79[math_clamp_ret] = v84;

    return v84;
end;

return u1;