-- Decompiled with Potassium's decompiler.

local u1 = {
    START = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1",
    LIFT = 0.006
};
local u2 = { { 1, 2 }, { 2, 1 }, { 2, -1 }, { 1, -2 }, { -1, -2 }, { -2, -1 }, { -2, 1 }, { -1, 2 } };
local u3 = { { 1, 0 }, { 1, 1 }, { 0, 1 }, { -1, 1 }, { -1, 0 }, { -1, -1 }, { 0, -1 }, { 1, -1 } };
local u4 = { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } };
local u5 = { { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 } };

local function at(p6: number, p7: number) -- Line: 29
    if p6 < 0 or (p6 > 7 or (p7 < 0 or p7 > 7)) then
        return nil;
    end;

    return p7 * 8 + p6;
end;

function u1.name(p8: number) -- Line: 36
    local v9 = p8 % 8;

    return string.sub("abcdefgh", v9 + 1, v9 + 1) .. tostring(p8 // 8 + 1);
end;

function u1.square(p10) -- Line: 41
    if type(p10) ~= "string" then
        return nil;
    end;

    local string_match_ret, v11 = string.match(p10, "^([a-h])([1-8])$");

    if string_match_ret then
        return (tonumber(v11) - 1) * 8 + (string.byte(string_match_ret) - 97);
    end;

    return nil;
end;

function u1.side(p12: string?) -- Line: 53
    return p12 ~= nil and (p12 == string.upper(p12) and "w" or "b") or nil;
end;

local function other(p13: string) -- Line: 61
    return p13 == "w" and "b" or "w";
end;

local function attacked(p14: table, p15: number, p16: string) -- Line: 66
    -- upvalues: u2 (copy), u3 (copy), u4 (copy), u5 (copy)
    local v17 = p15 % 8;
    local v18 = p15 // 8;
    local v19 = p16 == "w";
    local v20 = v19 and -1 or 1;
    local v21 = v19 and "P" or "p";
    local v22 = v19 and "N" or "n";
    local v23 = v19 and "K" or "k";
    local v24 = v19 and "Q" or "q";

    for _, v in { -1, 1 } do
        local v25 = v17 + v;
        local v26 = v18 + v20;
        local v27;

        if v25 < 0 or (v25 > 7 or (v26 < 0 or v26 > 7)) then
            v27 = nil;
        else
            v27 = v26 * 8 + v25;
        end;

        if v27 and p14[v27] == v21 then
            return true;
        end;
    end;

    for _, v in u2 do
        local v28 = v17 + v[1];
        local v29 = v18 + v[2];
        local v30;

        if v28 < 0 or (v28 > 7 or (v29 < 0 or v29 > 7)) then
            v30 = nil;
        else
            v30 = v29 * 8 + v28;
        end;

        if v30 and p14[v30] == v22 then
            return true;
        end;
    end;

    for _, v in u3 do
        local v31 = v17 + v[1];
        local v32 = v18 + v[2];
        local v33;

        if v31 < 0 or (v31 > 7 or (v32 < 0 or v32 > 7)) then
            v33 = nil;
        else
            v33 = v32 * 8 + v31;
        end;

        if v33 and p14[v33] == v23 then
            return true;
        end;
    end;

    for _, v in {
        { u4, v19 and "R" or "r" },
        { u5, v19 and "B" or "b" }
    } do
        local v34 = v;

        for _, v2 in v[1] do
            local v35 = v17 + v2[1];
            local v36 = v18 + v2[2];
            local v37 = v2;

            while true do
                local v38;

                if true then
                    if v35 < 0 or (v35 > 7 or (v36 < 0 or v36 > 7)) then
                        v38 = nil;
                    else
                        v38 = v36 * 8 + v35;
                    end;
                end;

                if not v38 then
                    break;
                end;

                local v39 = p14[v38];

                if v39 then
                    if v39 == v34[2] or v39 == v24 then
                        return true;
                    end;

                    break;
                end;

                v35 = v35 + v37[1];
                v36 = v36 + v37[2];
            end;
        end;
    end;

    return false;
end;

function u1.inCheck(p40: any, p41: string) -- Line: 113
    -- upvalues: attacked (copy)
    local v42 = p41 == "w" and "K" or "k";

    for i = 0, 63 do
        if p40.board[i] == v42 then
            return attacked(p40.board, i, p41 == "w" and "b" or "w");
        end;

        local _ = i;
    end;

    return false;
end;

function u1.kingOf(p43: any, p44: string) -- Line: 124
    local v45 = p44 == "w" and "K" or "k";

    for i = 0, 63 do
        if p43.board[i] == v45 then
            return i;
        end;

        local _ = i;
    end;

    return nil;
end;

function u1.parse(p46) -- Line: 134
    -- upvalues: u1 (copy)
    if type(p46) ~= "string" or #p46 > 100 then
        return nil;
    end;

    local string_match_ret, v47, v48, v49, v50, v51 = string.match(p46, "^(%S+) ([wb]) (%S+) (%S+) (%d+) (%d+)$");

    if not string_match_ret then
        return nil;
    end;

    local string_split_ret = string.split(string_match_ret, "/");

    if #string_split_ret ~= 8 then
        return nil;
    end;

    local v52 = {};
    local v53 = {
        K = 0,
        k = 0
    };

    for i, v in string_split_ret do
        local v54 = 8 - i;
        local v55 = 0;

        for i2 in string.gmatch(v, ".") do
            local v56 = tonumber(i2);

            if v56 then
                if v56 < 1 or v56 > 8 then
                    return nil;
                end;

                v55 = v55 + v56;
            else
                if not string.find("pnbrqkPNBRQK", i2, 1, true) then
                    return nil;
                end;

                if v55 > 7 then
                    return nil;
                end;

                v52[v54 * 8 + v55] = i2;

                if i2 == "K" or i2 == "k" then
                    v53[i2] = v53[i2] + 1;
                end;

                v55 = v55 + 1;
            end;
        end;

        if v55 ~= 8 then
            return nil;
        end;
    end;

    if v53.K ~= 1 or v53.k ~= 1 then
        return nil;
    end;

    for i = 0, 7 do
        local _ = i;

        for _, v in { i, i + 56 } do
            if v52[v] == "P" or v52[v] == "p" then
                return nil;
            end;
        end;
    end;

    local v57 = {};

    if v48 ~= "-" then
        for i in string.gmatch(v48, ".") do
            if not string.find("KQkq", i, 1, true) or v57[i] then
                return nil;
            end;

            v57[i] = true;
        end;
    end;

    if v52[4] ~= "K" then
        v57.K = nil;
        v57.Q = nil;
    end;

    if v52[60] ~= "k" then
        v57.k = nil;
        v57.q = nil;
    end;

    if v52[7] ~= "R" then
        v57.K = nil;
    end;

    if v52[0] ~= "R" then
        v57.Q = nil;
    end;

    if v52[63] ~= "r" then
        v57.k = nil;
    end;

    if v52[56] ~= "r" then
        v57.q = nil;
    end;

    local v58;

    if v49 == "-" then
        v58 = nil;
    else
        v58 = u1.square(v49);

        if not v58 or v58 // 8 ~= (v47 == "w" and 5 or 2) then
            return nil;
        end;
    end;

    local v59 = {
        board = v52,
        turn = v47,
        castle = v57,
        ep = v58
    };
    local v60 = tonumber(v50);
    v59.half = math.min(v60, 999);
    local v61 = tonumber(v51);
    v59.full = math.clamp(v61, 1, 9999);

    if u1.inCheck(v59, v47 == "w" and "b" or "w") then
        return nil;
    end;

    return v59;
end;

function u1.fen(p62) -- Line: 227
    -- upvalues: u1 (copy)
    local v63 = {};

    for i = 7, 0, -1 do
        local v64 = i;
        local v65 = 0;
        local v66 = "";

        for i2 = 0, 7 do
            local v67 = p62.board[v64 * 8 + i2];
            local v68;

            if v67 then
                if v65 > 0 then
                    v66 = v66 .. tostring(v65);
                    v65 = 0;
                end;

                v66 = v66 .. v67;
                v68 = i2;
            else
                v65 = v65 + 1;
                v68 = i2;
            end;
        end;

        if v65 > 0 then
            v66 = v66 .. tostring(v65);
        end;

        table.insert(v63, v66);
    end;

    local v69 = "";

    for _, v in { "K", "Q", "k", "q" } do
        if p62.castle[v] then
            v69 = v69 .. v;
        end;
    end;

    return `{table.concat(v63, "/")} {p62.turn} {v69 == "" and "-" or v69} {not p62.ep and "-" or u1.name(p62.ep)} {p62.half} {p62.full}`;
end;

local function pseudo(p70: any, u71: number, u72: table) -- Line: 258
    -- upvalues: u2 (copy), u3 (copy), attacked (copy), u4 (copy), u5 (copy)
    local board = p70.board;
    local v73 = board[u71];
    local turn = p70.turn;

    if not v73 or (v73 ~= nil and (v73 == string.upper(v73) and "w" or "b") or nil) ~= turn then
        return;
    end;

    local v74 = u71 % 8;
    local v75 = u71 // 8;
    local string_lower_ret = string.lower(v73);

    local function add(p76: number, p77: table?) -- Line: 267
        -- upvalues: u71 (copy), u72 (copy)
        local v78 = {
            from = u71,
            to = p76
        };

        if p77 then
            for i, v in p77 do
                v78[i] = v;
            end;
        end;

        table.insert(u72, v78);
    end;

    if string_lower_ret == "p" then
        local v79 = turn == "w" and 1 or -1;
        local u80 = turn == "w" and 7 or 0;

        local function pawnTo(p81: number, p82: table?) -- Line: 279
            -- upvalues: u80 (copy), u71 (copy), u72 (copy)
            if p81 // 8 == u80 then
                for _, v in { "q", "r", "b", "n" } do
                    local v83 = {
                        promo = v
                    };

                    if p82 then
                        for i, v2 in p82 do
                            v83[i] = v2;
                        end;
                    end;

                    local v84 = {
                        from = u71,
                        to = p81
                    };

                    if v83 then
                        for i, v2 in v83 do
                            v84[i] = v2;
                        end;
                    end;

                    table.insert(u72, v84);
                end;

                return;
            end;

            local v85 = {
                from = u71,
                to = p81
            };

            if p82 then
                for i, v in p82 do
                    v85[i] = v;
                end;
            end;

            table.insert(u72, v85);
        end;

        local v86 = v75 + v79;
        local v87;

        if v74 < 0 or (v74 > 7 or (v86 < 0 or v86 > 7)) then
            v87 = nil;
        else
            v87 = v86 * 8 + v74;
        end;

        if v87 and not board[v87] then
            pawnTo(v87);
            local v88 = v75 + v79 * 2;
            local v89;

            if v74 < 0 or (v74 > 7 or (v88 < 0 or v88 > 7)) then
                v89 = nil;
            else
                v89 = v88 * 8 + v74;
            end;

            if v75 == (turn == "w" and 1 or 6) and (v89 and not board[v89]) then
                local v90 = {
                    double = true
                };
                local v91 = {
                    from = u71,
                    to = v89
                };

                if v90 then
                    for i, v in v90 do
                        v91[i] = v;
                    end;
                end;

                table.insert(u72, v91);
            end;
        end;

        for _, v in { -1, 1 } do
            local v92 = v74 + v;
            local v93 = v75 + v79;
            local v94;

            if v92 < 0 or (v92 > 7 or (v93 < 0 or v93 > 7)) then
                v94 = nil;
            else
                v94 = v93 * 8 + v92;
            end;

            if v94 then
                local v95 = board[v94];

                if v95 and (v95 ~= nil and (v95 == string.upper(v95) and "w" or "b") or nil) ~= turn then
                    pawnTo(v94);
                elseif not v95 and v94 == p70.ep then
                    local v96 = {
                        ep = true
                    };
                    local v97 = {
                        from = u71,
                        to = v94
                    };

                    if v96 then
                        for i, v2 in v96 do
                            v97[i] = v2;
                        end;
                    end;

                    table.insert(u72, v97);
                end;
            end;
        end;

        return;
    end;

    if string_lower_ret == "n" or string_lower_ret == "k" then
        local v98;

        if string_lower_ret == "n" then
            v98 = u2;
        else
            v98 = u3;
        end;

        for _, v in v98 do
            local v99 = v74 + v[1];
            local v100 = v75 + v[2];
            local v101;

            if v99 < 0 or (v99 > 7 or (v100 < 0 or v100 > 7)) then
                v101 = nil;
            else
                v101 = v100 * 8 + v99;
            end;

            if v101 then
                local v102 = board[v101];

                if (v102 ~= nil and (v102 == string.upper(v102) and "w" or "b") or nil) ~= turn then
                    table.insert(u72, {
                        from = u71,
                        to = v101
                    });
                end;
            end;
        end;

        if string_lower_ret == "k" then
            local v103 = turn == "w" and 4 or 60;
            local v104 = turn == "w" and "b" or "w";
            local v105 = turn == "w" and "R" or "r";

            if u71 == v103 and not attacked(board, v103, v104) then
                if p70.castle[turn == "w" and "K" or "k"] and not (board[v103 + 1] or (board[v103 + 2] or (board[v103 + 3] ~= v105 or (attacked(board, v103 + 1, v104) or attacked(board, v103 + 2, v104))))) then
                    local v106 = {
                        castle = "K"
                    };
                    local v107 = {
                        from = u71,
                        to = v103 + 2
                    };

                    if v106 then
                        for i, v in v106 do
                            v107[i] = v;
                        end;
                    end;

                    table.insert(u72, v107);
                end;

                if p70.castle[turn == "w" and "Q" or "q"] and not (board[v103 - 1] or (board[v103 - 2] or (board[v103 - 3] or (board[v103 - 4] ~= v105 or (attacked(board, v103 - 1, v104) or attacked(board, v103 - 2, v104)))))) then
                    local v108 = {
                        castle = "Q"
                    };
                    local v109 = {
                        from = u71,
                        to = v103 - 2
                    };

                    if v108 then
                        for i, v in v108 do
                            v109[i] = v;
                        end;
                    end;

                    table.insert(u72, v109);
                end;
            end;
        end;
    else
        local v110;

        if string_lower_ret == "r" then
            v110 = u4;
        elseif string_lower_ret == "b" then
            v110 = u5;
        else
            v110 = u3;
        end;

        for _, v in v110 do
            local v111 = v74 + v[1];
            local v112 = v75 + v[2];
            local v113 = v;

            while true do
                local v114;

                if true then
                    if v111 < 0 or (v111 > 7 or (v112 < 0 or v112 > 7)) then
                        v114 = nil;
                    else
                        v114 = v112 * 8 + v111;
                    end;
                end;

                if not v114 then
                    break;
                end;

                local v115 = board[v114];

                if v115 then
                    if (v115 ~= nil and (v115 == string.upper(v115) and "w" or "b") or nil) ~= turn then
                        table.insert(u72, {
                            from = u71,
                            to = v114
                        });
                    end;

                    break;
                end;

                table.insert(u72, {
                    from = u71,
                    to = v114
                });
                v111 = v111 + v113[1];
                v112 = v112 + v113[2];
            end;
        end;
    end;
end;

function u1.apply(p116, p117) -- Line: 359
    local table_clone_ret = table.clone(p116.board);
    local turn = p116.turn;
    local v118 = table_clone_ret[p117.from];
    local v119 = {};
    local v120 = table_clone_ret[p117.to];
    local v121;

    if v120 then
        v121 = p117.to;
    else
        v121 = nil;
    end;

    if p117.ep then
        v121 = p117.to + (turn == "w" and -8 or 8);
        v120 = table_clone_ret[v121];
        table_clone_ret[v121] = nil;
    end;

    table_clone_ret[p117.to] = v118;
    table_clone_ret[p117.from] = nil;

    if p117.promo then
        local v122;

        if turn == "w" then
            v122 = string.upper(p117.promo);
        else
            v122 = p117.promo;
        end;

        table_clone_ret[p117.to] = v122;
        v119.promo = v122;
    end;

    if p117.castle then
        local v123 = turn == "w" and 4 or 60;
        local v124;

        if p117.castle == "K" then
            v124 = v123 + 3;
        else
            v124 = v123 - 4;
        end;

        local v125;

        if p117.castle == "K" then
            v125 = v123 + 1;
        else
            v125 = v123 - 1;
        end;

        table_clone_ret[v125] = table_clone_ret[v124];
        table_clone_ret[v124] = nil;
        v119.rookFrom = v124;
        v119.rookTo = v125;
    end;

    local table_clone_ret2 = table.clone(p116.castle);

    if v118 == "K" then
        table_clone_ret2.K = nil;
        table_clone_ret2.Q = nil;
    elseif v118 == "k" then
        table_clone_ret2.k = nil;
        table_clone_ret2.q = nil;
    end;

    for i, v in {
        [0] = "Q",
        [7] = "K",
        [56] = "q",
        [63] = "k"
    } do
        if p117.from == i or p117.to == i then
            table_clone_ret2[v] = nil;
        end;
    end;

    v119.taken = v120;
    v119.takenAt = v121;
    local v126 = {
        board = table_clone_ret,
        turn = turn == "w" and "b" or "w",
        castle = table_clone_ret2
    };
    local v127;

    if p117.double then
        v127 = (p117.from + p117.to) // 2;
    else
        v127 = nil;
    end;

    v126.ep = v127;
    v126.half = (string.lower(v118) == "p" or v120) and 0 or p116.half + 1;
    v126.full = p116.full + (turn == "b" and 1 or 0);

    return v126, v119;
end;

function u1.moves(p128: any, p129: number?) -- Line: 411
    -- upvalues: pseudo (copy), u1 (copy)
    local v130 = {};

    if p129 then
        pseudo(p128, p129, v130);
    else
        for i = 0, 63 do
            pseudo(p128, i, v130);
            local _ = i;
        end;
    end;

    local v131 = {};

    for _, v in v130 do
        local v132 = u1.apply(p128, v);

        if not u1.inCheck(v132, p128.turn) then
            table.insert(v131, v);
        end;
    end;

    return v131;
end;

function u1.find(p133: any, p134: number, p135: number, p136: string?) -- Line: 430
    -- upvalues: u1 (copy)
    for _, v in u1.moves(p133, p134) do
        if v.to == p135 and (v.promo == nil or v.promo == (p136 or "q")) then
            return v;
        end;
    end;

    return nil;
end;

local function bare(p137: table) -- Line: 440
    local v138 = 0;

    for i = 0, 63 do
        local v139 = p137[i];
        local v140;

        if v139 then
            local string_lower_ret = string.lower(v139);

            if string_lower_ret == "p" or (string_lower_ret == "r" or string_lower_ret == "q") then
                return false;
            end;

            if string_lower_ret == "b" or string_lower_ret == "n" then
                v138 = v138 + 1;
                v140 = i;
            else
                v140 = i;
            end;
        else
            v140 = i;
        end;
    end;

    return v138 <= 1;
end;

function u1.status(p141) -- Line: 456
    -- upvalues: u1 (copy), bare (copy)
    return #u1.moves(p141) == 0 and (u1.inCheck(p141, p141.turn) and "mate" or "stale") or (bare(p141.board) and "draw" or nil);
end;

function u1.squareCFrame(p142: userdata, p143: number) -- Line: 467
    -- upvalues: u1 (copy)
    local v144 = p142.Size.X / 8;

    return p142.CFrame * CFrame.new((3.5 - p143 % 8) * v144, p142.Size.Y / 2 + u1.LIFT, (p143 // 8 - 3.5) * v144);
end;

function u1.squareAt(p145: userdata, p146: vector) -- Line: 474
    local v147 = p145.Size.X / 8;
    local v148 = p145.CFrame:PointToObjectSpace(p146);
    local math_floor_ret = math.floor(4 - v148.X / v147);
    local math_floor_ret2 = math.floor(v148.Z / v147 + 4);

    if math_floor_ret < 0 or (math_floor_ret > 7 or (math_floor_ret2 < 0 or math_floor_ret2 > 7)) then
        return nil;
    end;

    return math_floor_ret2 * 8 + math_floor_ret;
end;

return u1;