-- Decompiled with Potassium's decompiler.

local u1 = {};

local function rgb(p2: number, p3: number, p4: number) -- Line: 121
    return Color3.fromRGB(p2, p3, p4);
end;

local function font(p5, p6) -- Line: 124
    local Font_fromEnum_ret = Font.fromEnum(p5);

    if p6 then
        return Font.new(Font_fromEnum_ret.Family, p6);
    end;

    return Font_fromEnum_ret;
end;

local function twinkle(p7: number) -- Line: 129
    return NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.2, p7), NumberSequenceKeypoint.new(1, 0) });
end;

local NumberRange_new_ret = NumberRange.new(90, 180);

local function fade(p8: number) -- Line: 134
    return NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, p8), NumberSequenceKeypoint.new(1, 1) });
end;

local function one(p9) -- Line: 137
    return ColorSequence.new(p9);
end;

local v10 = {};
local v11 = {
    id = "Developer",
    text = "Owner",
    how = "The game\'s owner",
    owner = true,
    secret = true,
    motion = "sweep",
    ringRate = 1.8
};
local Bold = Enum.FontWeight.Bold;
local Font_fromEnum_ret = Font.fromEnum(Enum.Font.Sarpanch);

if Bold then
    Font_fromEnum_ret = Font.new(Font_fromEnum_ret.Family, Bold);
end;

v11.font = Font_fromEnum_ret;
v11.color = Color3.fromRGB(255, 90, 90);
v11.color2 = Color3.fromRGB(200, 20, 35);
v11.edge = Color3.fromRGB(40, 0, 4);
v11.glow = Color3.fromRGB(255, 45, 55);
local v12 = {};
local v13 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 4,
    lift = 2.4,
    light = 1
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 70, 70);
v13.color = ColorSequence.new(Color3_fromRGB_ret);
v13.size = twinkle(1.1);
v13.life = NumberRange.new(1.2, 1.8);
v13.spin = NumberRange_new_ret;
v12[1], v12[2] = v13, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 5,
    lift = 0.5,
    light = 1,
    orbit = -150,
    color = ColorSequence.new(Color3.fromRGB(255, 235, 235), rgb(255, 40, 50)),
    size = twinkle(0.95),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
};
v11.aura = v12;
v11.lamp = {
    brightness = 1.2,
    range = 9,
    color = Color3.fromRGB(255, 60, 60)
};
local v14 = {
    id = "Pig",
    text = "Pig",
    how = "Given by the owner",
    saved = true,
    award = true,
    ownerAward = true,
    secret = true,
    motion = "pulse",
    font = Font.fromEnum(Enum.Font.FredokaOne),
    color = Color3.fromRGB(255, 205, 225),
    color2 = Color3.fromRGB(240, 105, 165),
    edge = Color3.fromRGB(75, 12, 42),
    glow = Color3.fromRGB(255, 115, 175)
};
local v15 = {};
local v16 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 6,
    lift = 2.2,
    light = 1
};
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 140, 195);
v16.color = ColorSequence.new(Color3_fromRGB_ret2);
v16.size = twinkle(1);
v16.life = NumberRange.new(1.2, 1.8);
v16.spin = NumberRange_new_ret;
v15[1], v15[2] = v16, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 6,
    lift = 0.5,
    light = 1,
    orbit = 130,
    color = ColorSequence.new(Color3.fromRGB(255, 235, 245), rgb(255, 105, 170)),
    size = twinkle(0.85),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
};
v14.aura = v15;
v14.lamp = {
    brightness = 1,
    range = 8,
    color = Color3.fromRGB(255, 120, 185)
};
local v17 = {
    id = "GameAdmin",
    text = "Admin",
    how = "A game admin",
    admin = true,
    secret = true,
    optIn = true,
    motion = "sweep",
    ringRate = 1.6
};
local Bold2 = Enum.FontWeight.Bold;
local Font_fromEnum_ret2 = Font.fromEnum(Enum.Font.Ubuntu);

if Bold2 then
    Font_fromEnum_ret2 = Font.new(Font_fromEnum_ret2.Family, Bold2);
end;

v17.font = Font_fromEnum_ret2;
v17.color = Color3.fromRGB(235, 45, 55);
v17.color2 = Color3.fromRGB(35, 105, 245);
v17.gradient = ColorSequence.new({
    ColorSequenceKeypoint.new(0, rgb(235, 45, 55)),
    ColorSequenceKeypoint.new(0.43, rgb(235, 45, 55)),
    ColorSequenceKeypoint.new(0.61, rgb(35, 105, 245)),
    ColorSequenceKeypoint.new(1, rgb(35, 105, 245))
});
v17.edge = Color3.fromRGB(4, 18, 48);
v17.glow = Color3.fromRGB(60, 150, 255);
local v18 = {};
local v19 = {
    glyph = "★",
    count = 8,
    rise = 4.2,
    period = 3.8,
    radius = 1.8,
    glyphFont = Font.fromEnum(Enum.Font.GothamBold),
    colors = { rgb(255, 255, 255) },
    glyphEdge = Color3.fromRGB(20, 70, 190)
};
local v20 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 4,
    lift = 2.4,
    light = 1
};
local Color3_fromRGB_ret3 = Color3.fromRGB(90, 170, 255);
v20.color = ColorSequence.new(Color3_fromRGB_ret3);
v20.size = twinkle(1.05);
v20.life = NumberRange.new(1.2, 1.8);
v20.spin = NumberRange_new_ret;
v18[1], v18[2], v18[3] = v19, v20, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 5,
    lift = 0.5,
    light = 1,
    orbit = 140,
    color = ColorSequence.new(Color3.fromRGB(230, 245, 255), rgb(50, 130, 255)),
    size = twinkle(0.9),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
};
v17.aura = v18;
v17.lamp = {
    brightness = 1.1,
    range = 9,
    color = Color3.fromRGB(70, 150, 255)
};
local v21 = {
    id = "Kingpin",
    text = "Kingpin",
    how = "Kingpin Bundle",
    bundle = "Kingpin",
    motion = "spin",
    icon = "rbxassetid://73841487152107",
    ringRate = 1.6,
    font = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy),
    color = Color3.fromRGB(255, 238, 150),
    color2 = Color3.fromRGB(232, 146, 18),
    edge = Color3.fromRGB(52, 26, 0),
    glow = Color3.fromRGB(255, 200, 60)
};
local v22 = {};
local v23 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 16,
    lift = 2.6,
    light = 1
};
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 214, 90);
v23.color = ColorSequence.new(Color3_fromRGB_ret4);
v23.size = twinkle(1.15);
v23.life = NumberRange.new(1.2, 1.8);
v23.spin = NumberRange_new_ret;
local v24 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 12,
    lift = 0.4,
    light = 1,
    orbit = 150,
    color = ColorSequence.new(Color3.fromRGB(255, 246, 200), rgb(255, 190, 50)),
    size = twinkle(0.9),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
};
local v25 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "above",
    rate = 8,
    lift = -1.6,
    light = 1
};
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 226, 120);
v25.color = ColorSequence.new(Color3_fromRGB_ret5);
v25.size = twinkle(0.6);
v25.life = NumberRange.new(1.4, 2);
v25.spin = NumberRange_new_ret;
v22[1], v22[2], v22[3] = v23, v24, v25;
v21.aura = v22;
v21.lamp = {
    brightness = 1.3,
    range = 10,
    color = Color3.fromRGB(255, 200, 70)
};
local v26 = {
    id = "God",
    text = "God",
    how = "Reach level 200",
    level = 200,
    motion = "sweep",
    ringRate = 2,
    font = Font.new("rbxasset://fonts/families/Balthazar.json", Enum.FontWeight.Bold),
    color = Color3.fromRGB(255, 250, 225),
    color2 = Color3.fromRGB(255, 196, 60),
    edge = Color3.fromRGB(70, 50, 0),
    glow = Color3.fromRGB(255, 230, 140)
};
local v27 = {};
local v28 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 18,
    lift = 2.6,
    light = 1
};
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 214, 90);
v28.color = ColorSequence.new(Color3_fromRGB_ret6);
v28.size = twinkle(1.2);
v28.life = NumberRange.new(1.4, 2);
v28.spin = NumberRange_new_ret;
v27[1], v27[2] = v28, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 16,
    lift = 0.4,
    light = 1,
    orbit = 120,
    color = ColorSequence.new(Color3.fromRGB(255, 255, 255), rgb(255, 225, 130)),
    size = twinkle(1),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
};
v26.aura = v27;
v26.lamp = {
    brightness = 1.5,
    range = 10,
    color = Color3.fromRGB(255, 236, 170)
};
local v29 = {
    id = "HighRoller",
    text = "High Roller",
    how = "Top 10 richest",
    board = "Richest",
    motion = "sweep",
    icon = "rbxassetid://88295627814315",
    font = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy),
    color = Color3.fromRGB(160, 255, 120),
    color2 = Color3.fromRGB(40, 180, 75),
    edge = Color3.fromRGB(6, 40, 14),
    glow = Color3.fromRGB(70, 225, 100)
};
local v30 = {};
local v31 = {
    glyph = "$",
    from = "body",
    count = 12,
    rise = 4.2,
    period = 2.8,
    radius = 1.7,
    colors = { Color3.fromRGB(120, 255, 120), Color3.fromRGB(255, 214, 80), rgb(80, 220, 110) }
};
local v32 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 9,
    lift = 2.2,
    light = 1
};
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 214, 90);
v32.color = ColorSequence.new(Color3_fromRGB_ret7);
v32.size = twinkle(0.9);
v32.life = NumberRange.new(1.2, 1.8);
v32.spin = NumberRange_new_ret;
v30[1], v30[2] = v31, v32;
v29.aura = v30;
v29.lamp = {
    brightness = 0.8,
    range = 8,
    color = Color3.fromRGB(90, 255, 120)
};
local v33 = {
    id = "RepeatOffender",
    text = "Repeat Offender",
    how = "Top 10 wins",
    board = "Wins",
    motion = "pulse",
    icon = "rbxassetid://88295627814315",
    font = Font.fromEnum(Enum.Font.PermanentMarker),
    color = Color3.fromRGB(255, 196, 70),
    color2 = Color3.fromRGB(255, 110, 40),
    edge = Color3.fromRGB(50, 20, 0),
    glow = Color3.fromRGB(255, 140, 50)
};
local v34 = {};
local v35 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 14,
    lift = 1.4,
    light = 1
};
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 160, 60);
v35.color = ColorSequence.new(Color3_fromRGB_ret8);
v35.size = twinkle(1);
v35.life = NumberRange.new(1.2, 1.8);
v35.spin = NumberRange_new_ret;
local v36 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 5,
    lift = 1,
    light = 1
};
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 232, 205);
v36.color = ColorSequence.new(Color3_fromRGB_ret9);
v36.size = twinkle(0.8);
v36.life = NumberRange.new(1.4, 2);
v36.spin = NumberRange_new_ret;
v34[1], v34[2] = v35, v36;
v33.aura = v34;
local v37 = {
    id = "QuotaKing",
    text = "Quota King",
    how = "Top 10 highest quota",
    board = "BestQuota",
    motion = "sweep",
    icon = "rbxassetid://88295627814315"
};
local Bold3 = Enum.FontWeight.Bold;
local Font_fromEnum_ret3 = Font.fromEnum(Enum.Font.GrenzeGotisch);

if Bold3 then
    Font_fromEnum_ret3 = Font.new(Font_fromEnum_ret3.Family, Bold3);
end;

v37.font = Font_fromEnum_ret3;
v37.color = Color3.fromRGB(205, 160, 255);
v37.color2 = Color3.fromRGB(255, 214, 90);
v37.edge = Color3.fromRGB(40, 10, 70);
v37.glow = Color3.fromRGB(170, 120, 255);
local v38 = {};
local v39 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 14,
    lift = 2.4,
    light = 1
};
local Color3_fromRGB_ret10 = Color3.fromRGB(190, 140, 255);
v39.color = ColorSequence.new(Color3_fromRGB_ret10);
v39.size = twinkle(1.05);
v39.life = NumberRange.new(1.2, 1.8);
v39.spin = NumberRange_new_ret;
local v40 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 10,
    lift = 2.4,
    light = 1
};
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 214, 90);
v40.color = ColorSequence.new(Color3_fromRGB_ret11);
v40.size = twinkle(0.95);
v40.life = NumberRange.new(1.2, 1.8);
v40.spin = NumberRange_new_ret;
v38[1], v38[2] = v39, v40;
v37.aura = v38;
local v41 = {
    id = "Infamous",
    text = "Infamous",
    how = "Top 10 level",
    board = "BestLevel",
    motion = "sweep",
    icon = "rbxassetid://88295627814315"
};
local Bold4 = Enum.FontWeight.Bold;
local Font_fromEnum_ret4 = Font.fromEnum(Enum.Font.AmaticSC);

if Bold4 then
    Font_fromEnum_ret4 = Font.new(Font_fromEnum_ret4.Family, Bold4);
end;

v41.font = Font_fromEnum_ret4;
v41.color = Color3.fromRGB(190, 222, 255);
v41.color2 = Color3.fromRGB(70, 130, 245);
v41.edge = Color3.fromRGB(6, 14, 40);
v41.glow = Color3.fromRGB(110, 170, 255);
local v42 = {};
local v43 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 14,
    lift = 2.4,
    light = 1
};
local Color3_fromRGB_ret12 = Color3.fromRGB(110, 170, 255);
v43.color = ColorSequence.new(Color3_fromRGB_ret12);
v43.size = twinkle(1.05);
v43.life = NumberRange.new(1.2, 1.8);
v43.spin = NumberRange_new_ret;
v42[1], v42[2] = v43, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 8,
    lift = 0.6,
    light = 1,
    orbit = -120,
    color = ColorSequence.new(Color3.fromRGB(255, 255, 255), rgb(140, 190, 255)),
    size = twinkle(0.9),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
};
v41.aura = v42;
v41.lamp = {
    brightness = 0.8,
    range = 8,
    color = Color3.fromRGB(110, 170, 255)
};
local v44 = {
    id = "NoLife",
    text = "No Life",
    how = "Top 10 time played",
    board = "PlayTime",
    motion = "spin",
    icon = "rbxassetid://88295627814315",
    font = Font.fromEnum(Enum.Font.Arcade),
    color = Color3.fromRGB(70, 240, 225),
    color2 = Color3.fromRGB(225, 90, 255),
    edge = Color3.fromRGB(10, 10, 30),
    glow = Color3.fromRGB(90, 214, 196)
};
local v45 = {};
local v46 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 10,
    lift = 1.8,
    light = 1
};
local Color3_fromRGB_ret13 = Color3.fromRGB(60, 235, 220);
v46.color = ColorSequence.new(Color3_fromRGB_ret13);
v46.size = twinkle(0.95);
v46.life = NumberRange.new(1, 1.6);
v46.spin = NumberRange.new(200, 360);
local v47 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 10,
    lift = 1.8,
    light = 1
};
local Color3_fromRGB_ret14 = Color3.fromRGB(220, 90, 255);
v47.color = ColorSequence.new(Color3_fromRGB_ret14);
v47.size = twinkle(0.95);
v47.life = NumberRange.new(1, 1.6);
v47.spin = NumberRange.new(200, 360);
v45[1], v45[2] = v46, v47;
v44.aura = v45;
local v48 = {
    id = "Immortal",
    text = "Immortal",
    how = "Forever God pass",
    pass = "ForeverGod",
    motion = "sweep"
};
local Bold5 = Enum.FontWeight.Bold;
local Font_fromEnum_ret5 = Font.fromEnum(Enum.Font.Merriweather);

if Bold5 then
    Font_fromEnum_ret5 = Font.new(Font_fromEnum_ret5.Family, Bold5);
end;

v48.font = Font_fromEnum_ret5;
v48.color = Color3.fromRGB(255, 255, 255);
v48.color2 = Color3.fromRGB(255, 236, 160);
v48.edge = Color3.fromRGB(70, 60, 20);
v48.glow = Color3.fromRGB(255, 246, 200);
local v49 = {};
local v50 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 16,
    lift = 2,
    light = 1
};
local Color3_fromRGB_ret15 = Color3.fromRGB(255, 250, 225);
v50.color = ColorSequence.new(Color3_fromRGB_ret15);
v50.size = twinkle(1.2);
v50.life = NumberRange.new(1.5, 2.2);
v50.spin = NumberRange_new_ret;
local v51 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 7,
    lift = 1,
    light = 1
};
local Color3_fromRGB_ret16 = Color3.fromRGB(255, 255, 255);
v51.color = ColorSequence.new(Color3_fromRGB_ret16);
v51.size = twinkle(0.95);
v51.life = NumberRange.new(1, 1.6);
v51.spin = NumberRange_new_ret;
v49[1], v49[2] = v50, v51;
v48.aura = v49;
local v52 = {
    id = "Savior",
    text = "Savior",
    how = "Save Rusty\'s Daughter",
    saved = true,
    motion = "sweep",
    raise = 0.45,
    ringRate = 1.5,
    font = Font.new(Font.fromEnum(Enum.Font.Merriweather).Family, Enum.FontWeight.Bold, Enum.FontStyle.Italic),
    color = Color3.fromRGB(255, 255, 255),
    color2 = Color3.fromRGB(255, 234, 160),
    edge = Color3.fromRGB(64, 82, 128),
    glow = Color3.fromRGB(196, 226, 255)
};
local v53 = {};
local v54 = {
    halo = {
        radius = 0.72,
        thick = 0.12,
        over = 0.3,
        color = Color3.fromRGB(255, 216, 96),
        glow = Color3.fromRGB(255, 244, 196)
    }
};
local v55 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 15,
    lift = 2.2,
    light = 1
};
local Color3_fromRGB_ret17 = Color3.fromRGB(255, 250, 232);
v55.color = ColorSequence.new(Color3_fromRGB_ret17);
v55.size = twinkle(1.2);
v55.life = NumberRange.new(1.5, 2.2);
v55.spin = NumberRange_new_ret;
local v56 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 9,
    lift = 0.5,
    light = 1,
    orbit = 80,
    color = ColorSequence.new(Color3.fromRGB(255, 255, 255), rgb(186, 222, 255)),
    size = twinkle(0.9),
    life = NumberRange.new(1.6, 2.2),
    spin = NumberRange_new_ret
};
local v57 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "above",
    rate = 7,
    lift = -1.2,
    light = 1
};
local Color3_fromRGB_ret18 = Color3.fromRGB(255, 240, 200);
v57.color = ColorSequence.new(Color3_fromRGB_ret18);
v57.size = twinkle(0.7);
v57.life = NumberRange.new(2, 2.6);
v57.spin = NumberRange_new_ret;
v53[1], v53[2], v53[3], v53[4] = v54, v55, v56, v57;
v52.aura = v53;
v52.lamp = {
    brightness = 1.4,
    range = 10,
    color = Color3.fromRGB(255, 246, 222)
};
local v58 = {
    id = "HeistCrew",
    text = "Heist Crew",
    how = "Heist Crew Bundle",
    bundle = "HeistCrew",
    motion = "pulse",
    font = Font.fromEnum(Enum.Font.PermanentMarker),
    color = Color3.fromRGB(222, 184, 255),
    color2 = Color3.fromRGB(140, 70, 255),
    edge = Color3.fromRGB(30, 8, 60),
    glow = Color3.fromRGB(170, 100, 255)
};
local v59 = {};
local v60 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 12,
    lift = 1.3,
    light = 1
};
local Color3_fromRGB_ret19 = Color3.fromRGB(190, 120, 255);
v60.color = ColorSequence.new(Color3_fromRGB_ret19);
v60.size = twinkle(1);
v60.life = NumberRange.new(1.2, 1.8);
v60.spin = NumberRange_new_ret;
local v61 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 8,
    lift = 2,
    light = 1
};
local Color3_fromRGB_ret20 = Color3.fromRGB(214, 170, 255);
v61.color = ColorSequence.new(Color3_fromRGB_ret20);
v61.size = twinkle(0.8);
v61.life = NumberRange.new(1.2, 1.8);
v61.spin = NumberRange_new_ret;
v59[1], v59[2] = v60, v61;
v58.aura = v59;
v58.lamp = {
    brightness = 0.8,
    range = 8,
    color = Color3.fromRGB(170, 100, 255)
};
local v62 = {
    id = "Master",
    text = "Master",
    how = "Reach level 100",
    level = 100,
    motion = "sweep",
    font = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.ExtraBold),
    color = Color3.fromRGB(210, 242, 255),
    color2 = Color3.fromRGB(80, 150, 235),
    edge = Color3.fromRGB(6, 20, 45),
    glow = Color3.fromRGB(110, 190, 255)
};
local v63 = {};
local v64 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 14,
    lift = 0.6,
    light = 1,
    orbit = 110,
    color = ColorSequence.new(Color3.fromRGB(255, 255, 255), rgb(120, 200, 255)),
    size = twinkle(1),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
};
local v65 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 10,
    lift = 2.2,
    light = 1
};
local Color3_fromRGB_ret21 = Color3.fromRGB(150, 215, 255);
v65.color = ColorSequence.new(Color3_fromRGB_ret21);
v65.size = twinkle(0.95);
v65.life = NumberRange.new(1.2, 1.8);
v65.spin = NumberRange_new_ret;
v63[1], v63[2] = v64, v65;
v62.aura = v63;
v62.lamp = {
    brightness = 1,
    range = 8,
    color = Color3.fromRGB(120, 190, 255)
};
local v66 = {
    id = "Hardcore",
    text = "Hardcore",
    how = "Pay off a debt in Hardcore mode",
    saved = true,
    solid = true,
    motion = "sweep",
    ringRate = 1.8
};
local Bold6 = Enum.FontWeight.Bold;
local Font_fromEnum_ret6 = Font.fromEnum(Enum.Font.Sarpanch);

if Bold6 then
    Font_fromEnum_ret6 = Font.new(Font_fromEnum_ret6.Family, Bold6);
end;

v66.font = Font_fromEnum_ret6;
v66.color = Color3.fromRGB(16, 16, 18);
v66.color2 = Color3.fromRGB(0, 0, 0);
v66.edge = Color3.fromRGB(236, 236, 242);
v66.glow = Color3.fromRGB(10, 10, 12);
local v67 = {};
local v68 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 9,
    lift = 2.4,
    light = 0,
    bright = 1
};
local Color3_fromRGB_ret22 = Color3.fromRGB(8, 8, 10);
v68.color = ColorSequence.new(Color3_fromRGB_ret22);
v68.size = twinkle(1.3);
v68.life = NumberRange.new(1.2, 1.8);
v68.spin = NumberRange_new_ret;
v67[1], v67[2], v67[3], v67[4] = v68, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 12,
    lift = 0.5,
    light = 0,
    bright = 1,
    orbit = -150,
    color = ColorSequence.new(Color3.fromRGB(240, 240, 245), rgb(0, 0, 0)),
    size = twinkle(1.2),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
}, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 9,
    lift = 0.3,
    light = 0,
    bright = 1,
    orbit = 120,
    color = ColorSequence.new(Color3.fromRGB(0, 0, 0), rgb(70, 70, 78)),
    size = twinkle(1),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
}, {
    glyph = "♥",
    from = "body",
    count = 8,
    rise = 3.8,
    period = 3.6,
    radius = 1.8,
    glyphFont = Font.fromEnum(Enum.Font.GothamBold),
    glyphEdge = Color3.fromRGB(236, 236, 242),
    colors = { Color3.fromRGB(0, 0, 0), rgb(26, 26, 30) }
};
v66.aura = v67;
local v69 = {
    id = "Professional",
    text = "The Professional",
    how = "Pay off a Pro debt",
    badge = "DebtFreePro",
    motion = "sweep"
};
local Bold7 = Enum.FontWeight.Bold;
local Font_fromEnum_ret7 = Font.fromEnum(Enum.Font.Bodoni);

if Bold7 then
    Font_fromEnum_ret7 = Font.new(Font_fromEnum_ret7.Family, Bold7);
end;

v69.font = Font_fromEnum_ret7;
v69.color = Color3.fromRGB(240, 240, 250);
v69.color2 = Color3.fromRGB(170, 172, 192);
v69.edge = Color3.fromRGB(20, 18, 34);
v69.glow = Color3.fromRGB(150, 110, 255);
local v70 = {};
local v71 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 8,
    lift = 0.6,
    light = 1
};
local Color3_fromRGB_ret23 = Color3.fromRGB(160, 115, 255);
v71.color = ColorSequence.new(Color3_fromRGB_ret23);
v71.size = twinkle(0.9);
v71.life = NumberRange.new(2, 3);
v71.spin = NumberRange.new(30, 60);
local v72 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 5,
    lift = 0.6,
    light = 1
};
local Color3_fromRGB_ret24 = Color3.fromRGB(225, 225, 240);
v72.color = ColorSequence.new(Color3_fromRGB_ret24);
v72.size = twinkle(0.8);
v72.life = NumberRange.new(2, 3);
v72.spin = NumberRange.new(30, 60);
v70[1], v70[2] = v71, v72;
v69.aura = v70;
v10[1], v10[2], v10[3], v10[4], v10[5], v10[6], v10[7], v10[8], v10[9], v10[10], v10[11], v10[12], v10[13], v10[14], v10[15], v10[16] = v11, v14, v17, v21, v26, v29, v33, v37, v41, v44, v48, v52, v58, v62, v66, v69;
local v73 = {
    id = "HardenedCriminal",
    text = "Hardened Criminal",
    how = "Pay off a Hard debt",
    badge = "DebtFreeHard",
    motion = "pulse"
};
local Bold8 = Enum.FontWeight.Bold;
local Font_fromEnum_ret8 = Font.fromEnum(Enum.Font.Oswald);

if Bold8 then
    Font_fromEnum_ret8 = Font.new(Font_fromEnum_ret8.Family, Bold8);
end;

v73.font = Font_fromEnum_ret8;
v73.color = Color3.fromRGB(255, 140, 70);
v73.color2 = Color3.fromRGB(210, 45, 30);
v73.edge = Color3.fromRGB(40, 10, 5);
v73.glow = Color3.fromRGB(255, 90, 40);
v73.aura = {
    {
        texture = "rbxasset://textures/particles/sparkles_main.dds",
        from = "feet",
        rate = 20,
        lift = 3,
        drag = 0.5,
        light = 1,
        color = ColorSequence.new(Color3.fromRGB(255, 180, 70), rgb(255, 60, 20)),
        size = NumberSequence.new(0.9, 0),
        life = NumberRange.new(0.8, 1.4),
        speed = NumberRange.new(0.4, 1),
        spin = NumberRange_new_ret
    }
};
v73.lamp = {
    brightness = 0.8,
    range = 8,
    color = Color3.fromRGB(255, 110, 40)
};
local v74 = {
    id = "Connoisseur",
    text = "Connoisseur",
    how = "Find every item in the Item Index",
    saved = true,
    motion = "sweep",
    ringRate = 1.4
};
local Bold9 = Enum.FontWeight.Bold;
local Font_fromEnum_ret9 = Font.fromEnum(Enum.Font.Antique);

if Bold9 then
    Font_fromEnum_ret9 = Font.new(Font_fromEnum_ret9.Family, Bold9);
end;

v74.font = Font_fromEnum_ret9;
v74.color = Color3.fromRGB(255, 238, 214);
v74.color2 = Color3.fromRGB(226, 142, 122);
v74.edge = Color3.fromRGB(58, 6, 22);
v74.glow = Color3.fromRGB(196, 42, 86);
local v75 = {};
local v76 = {
    from = "body",
    count = 8,
    rise = 3.6,
    period = 4.2,
    radius = 1.8,
    glyph = { "◆", "◇" },
    glyphFont = Font.fromEnum(Enum.Font.GothamBold),
    colors = {
        Color3.fromRGB(235, 70, 110),
        Color3.fromRGB(255, 226, 170),
        Color3.fromRGB(140, 215, 255),
        rgb(190, 120, 255)
    }
};
local v77 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 10,
    lift = 2.2,
    light = 1
};
local Color3_fromRGB_ret25 = Color3.fromRGB(255, 228, 190);
v77.color = ColorSequence.new(Color3_fromRGB_ret25);
v77.size = twinkle(0.95);
v77.life = NumberRange.new(1.3, 1.9);
v77.spin = NumberRange_new_ret;
v75[1], v75[2], v75[3] = v76, v77, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 8,
    lift = 0.4,
    light = 1,
    orbit = -100,
    color = ColorSequence.new(Color3.fromRGB(255, 210, 200), rgb(220, 60, 100)),
    size = twinkle(0.8),
    life = NumberRange.new(1.6, 2.2),
    spin = NumberRange_new_ret
};
v74.aura = v75;
v74.lamp = {
    brightness = 1,
    range = 9,
    color = Color3.fromRGB(230, 90, 120)
};
local v78 = {
    id = "Millionaire",
    text = "Millionaire",
    how = "Reach $1,000,000",
    saved = true,
    motion = "sweep",
    ringRate = 1.4
};
local Bold10 = Enum.FontWeight.Bold;
local Font_fromEnum_ret10 = Font.fromEnum(Enum.Font.Garamond);

if Bold10 then
    Font_fromEnum_ret10 = Font.new(Font_fromEnum_ret10.Family, Bold10);
end;

v78.font = Font_fromEnum_ret10;
v78.color = Color3.fromRGB(255, 240, 170);
v78.color2 = Color3.fromRGB(205, 150, 30);
v78.edge = Color3.fromRGB(16, 70, 34);
v78.glow = Color3.fromRGB(60, 190, 100);
local v79 = {};
local v80 = {
    glyph = "$",
    from = "above",
    count = 10,
    rise = 4.8,
    period = 3.2,
    radius = 1.9
};
local Bold11 = Enum.FontWeight.Bold;
local Font_fromEnum_ret11 = Font.fromEnum(Enum.Font.Garamond);

if Bold11 then
    Font_fromEnum_ret11 = Font.new(Font_fromEnum_ret11.Family, Bold11);
end;

v80.glyphFont = Font_fromEnum_ret11;
v80.colors = { Color3.fromRGB(140, 255, 150), Color3.fromRGB(255, 222, 110), rgb(70, 210, 110) };
local v81 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "above",
    rate = 9,
    lift = -2.6,
    light = 1
};
local Color3_fromRGB_ret26 = Color3.fromRGB(255, 222, 110);
v81.color = ColorSequence.new(Color3_fromRGB_ret26);
v81.size = twinkle(0.7);
v81.life = NumberRange.new(1.4, 2);
v81.spin = NumberRange_new_ret;
v79[1], v79[2], v79[3] = v80, v81, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 7,
    lift = 0.3,
    light = 1,
    orbit = 90,
    color = ColorSequence.new(Color3.fromRGB(255, 240, 170), rgb(220, 165, 40)),
    size = twinkle(0.8),
    life = NumberRange.new(1.6, 2.2),
    spin = NumberRange_new_ret
};
v78.aura = v79;
v78.lamp = {
    brightness = 1,
    range = 9,
    color = Color3.fromRGB(160, 235, 110)
};
local v82 = {
    id = "ArmoredRobber",
    text = "Armored Robber",
    how = "Open the armored truck",
    badge = "ArmoredTruck",
    motion = "sweep",
    bare = true,
    font = Font.fromEnum(Enum.Font.Michroma),
    color = Color3.fromRGB(236, 240, 248),
    color2 = Color3.fromRGB(130, 140, 158),
    edge = Color3.fromRGB(16, 18, 24),
    glow = Color3.fromRGB(255, 196, 70),
    aura = {}
};
local v83 = {
    id = "BankRobber",
    text = "Bank Robber",
    how = "Steal Pallet of Cash from Bank",
    saved = true,
    motion = "sweep",
    ringRate = 1.5
};
local Bold12 = Enum.FontWeight.Bold;
local Font_fromEnum_ret12 = Font.fromEnum(Enum.Font.Oswald);

if Bold12 then
    Font_fromEnum_ret12 = Font.new(Font_fromEnum_ret12.Family, Bold12);
end;

v83.font = Font_fromEnum_ret12;
v83.color = Color3.fromRGB(230, 40, 50);
v83.color2 = Color3.fromRGB(45, 95, 235);
v83.gradient = ColorSequence.new({
    ColorSequenceKeypoint.new(0, rgb(230, 40, 50)),
    ColorSequenceKeypoint.new(0.46, rgb(230, 40, 50)),
    ColorSequenceKeypoint.new(0.5, rgb(255, 255, 255)),
    ColorSequenceKeypoint.new(0.57, rgb(255, 255, 255)),
    ColorSequenceKeypoint.new(0.61, rgb(45, 95, 235)),
    ColorSequenceKeypoint.new(1, rgb(45, 95, 235))
});
v83.edge = Color3.fromRGB(12, 18, 50);
v83.glow = Color3.fromRGB(60, 110, 255);
local v84 = {};
local v85 = {
    glyph = "★",
    count = 10,
    rise = 4.4,
    period = 3.6,
    radius = 1.9,
    glyphFont = Font.fromEnum(Enum.Font.GothamBold),
    colors = { Color3.fromRGB(235, 45, 55), Color3.fromRGB(255, 255, 255), rgb(60, 110, 255) },
    glyphEdge = Color3.fromRGB(12, 18, 50)
};
local v86 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 11,
    lift = 0.4,
    light = 1,
    orbit = 130
};
local Color3_fromRGB_ret27 = Color3.fromRGB(235, 45, 55);
v86.color = ColorSequence.new(Color3_fromRGB_ret27);
v86.size = twinkle(0.85);
v86.life = NumberRange.new(1.4, 2);
v86.spin = NumberRange_new_ret;
local v87 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 11,
    lift = 0.4,
    light = 1,
    orbit = -130
};
local Color3_fromRGB_ret28 = Color3.fromRGB(70, 125, 255);
v87.color = ColorSequence.new(Color3_fromRGB_ret28);
v87.size = twinkle(0.85);
v87.life = NumberRange.new(1.4, 2);
v87.spin = NumberRange_new_ret;
local v88 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 12,
    lift = 2.2,
    light = 1
};
local Color3_fromRGB_ret29 = Color3.fromRGB(255, 255, 255);
v88.color = ColorSequence.new(Color3_fromRGB_ret29);
v88.size = twinkle(0.9);
v88.life = NumberRange.new(1.1, 1.7);
v88.spin = NumberRange_new_ret;
v84[1], v84[2], v84[3], v84[4] = v85, v86, v87, v88;
v83.aura = v84;
v83.lamp = {
    brightness = 1,
    range = 9,
    color = Color3.fromRGB(215, 225, 255)
};
local v89 = {
    id = "Phantom",
    text = "Phantom",
    how = "Reach level 50",
    level = 50,
    motion = "pulse",
    font = Font.new("rbxasset://fonts/families/JosefinSans.json", Enum.FontWeight.Bold),
    color = Color3.fromRGB(238, 246, 255),
    color2 = Color3.fromRGB(150, 175, 212),
    edge = Color3.fromRGB(14, 18, 30),
    glow = Color3.fromRGB(170, 200, 240)
};
local v90 = {};
local v91 = {
    texture = "rbxasset://textures/particles/smoke_main.dds",
    from = "feet",
    rate = 9,
    lift = 0.5,
    drag = 1,
    bright = 1.5,
    color = ColorSequence.new(Color3.fromRGB(232, 240, 255), rgb(170, 190, 225)),
    size = NumberSequence.new(1.2, 3),
    transparency = fade(0.45),
    life = NumberRange.new(1.8, 2.6),
    speed = NumberRange.new(0.3, 0.8),
    spin = NumberRange.new(-20, 20)
};
local v92 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 5,
    lift = 0.5,
    light = 1
};
local Color3_fromRGB_ret30 = Color3.fromRGB(200, 222, 255);
v92.color = ColorSequence.new(Color3_fromRGB_ret30);
v92.size = twinkle(0.7);
v92.life = NumberRange.new(1.6, 2.4);
v92.spin = NumberRange.new(30, 60);
v90[1], v90[2] = v91, v92;
v89.aura = v90;
local v93 = {
    id = "Robber",
    text = "Robber",
    how = "Starter or Robber Bundle",
    motion = "sweep",
    bundle = { "Starter", "Robber" },
    font = Font.fromEnum(Enum.Font.Bangers),
    color = Color3.fromRGB(236, 255, 238),
    color2 = Color3.fromRGB(70, 204, 106),
    edge = Color3.fromRGB(4, 32, 12),
    glow = Color3.fromRGB(80, 230, 120)
};
local v94 = {};
local v95 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 9,
    lift = 1.9,
    light = 1
};
local Color3_fromRGB_ret31 = Color3.fromRGB(110, 240, 140);
v95.color = ColorSequence.new(Color3_fromRGB_ret31);
v95.size = twinkle(0.95);
v95.life = NumberRange.new(1.2, 1.8);
v95.spin = NumberRange_new_ret;
v94[1] = v95;
v93.aura = v94;
local v96 = {
    id = "VIP",
    text = "VIP",
    how = "VIP pass",
    pass = "VIP",
    motion = "sweep",
    icon = "rbxassetid://73841487152107",
    ringRate = 1.8,
    font = Font.fromEnum(Enum.Font.LuckiestGuy),
    color = Color3.fromRGB(255, 228, 110),
    color2 = Color3.fromRGB(255, 178, 40),
    edge = Color3.fromRGB(90, 50, 0),
    glow = Color3.fromRGB(255, 200, 60)
};
local v97 = {};
local v98 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "feet",
    rate = 16,
    lift = 2.4,
    light = 1
};
local Color3_fromRGB_ret32 = Color3.fromRGB(255, 215, 90);
v98.color = ColorSequence.new(Color3_fromRGB_ret32);
v98.size = twinkle(1.1);
v98.life = NumberRange.new(1.2, 1.8);
v98.spin = NumberRange_new_ret;
v97[1], v97[2] = v98, {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 16,
    lift = 0.5,
    light = 1,
    orbit = 140,
    color = ColorSequence.new(Color3.fromRGB(255, 242, 180), rgb(255, 186, 50)),
    size = twinkle(0.95),
    life = NumberRange.new(1.4, 2),
    spin = NumberRange_new_ret
};
v96.aura = v97;
v96.lamp = {
    brightness = 1.2,
    range = 9,
    color = Color3.fromRGB(255, 200, 90)
};
local v99 = {
    id = "Hacker",
    text = "Hacker",
    how = "Get the Hacker upgrade",
    pass = "Hacker",
    shop = "Hacker",
    saved = true,
    motion = "pulse",
    font = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold),
    color = Color3.fromRGB(150, 255, 160),
    color2 = Color3.fromRGB(30, 200, 80),
    edge = Color3.fromRGB(0, 24, 8),
    glow = Color3.fromRGB(60, 255, 120),
    aura = {
        {
            from = "body",
            count = 14,
            rise = 4.4,
            period = 3,
            radius = 1.6,
            glyph = { "1", "0" },
            glyphFont = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold),
            colors = { Color3.fromRGB(120, 255, 140), rgb(40, 210, 90) }
        }
    },
    lamp = {
        brightness = 0.7,
        range = 8,
        color = Color3.fromRGB(60, 255, 120)
    }
};
local v100 = {
    id = "BugHunter",
    text = "Bug Hunter",
    how = "Found and Reported a bug in the Server",
    saved = true,
    award = true,
    motion = "pulse"
};
local Bold13 = Enum.FontWeight.Bold;
local Font_fromEnum_ret13 = Font.fromEnum(Enum.Font.SciFi);

if Bold13 then
    Font_fromEnum_ret13 = Font.new(Font_fromEnum_ret13.Family, Bold13);
end;

v100.font = Font_fromEnum_ret13;
v100.color = Color3.fromRGB(170, 255, 190);
v100.color2 = Color3.fromRGB(40, 220, 95);
v100.edge = Color3.fromRGB(4, 10, 6);
v100.glow = Color3.fromRGB(40, 230, 95);
local v101 = {};
local v102 = {
    glyph = "?",
    from = "body",
    count = 12,
    rise = 4.2,
    period = 3.2,
    radius = 1.6
};
local Bold14 = Enum.FontWeight.Bold;
local Font_fromEnum_ret14 = Font.fromEnum(Enum.Font.SciFi);

if Bold14 then
    Font_fromEnum_ret14 = Font.new(Font_fromEnum_ret14.Family, Bold14);
end;

v102.glyphFont = Font_fromEnum_ret14;
v102.colors = { Color3.fromRGB(90, 255, 130), rgb(30, 200, 80) };
v101[1] = v102;
v100.aura = v101;
v100.lamp = {
    brightness = 0.7,
    range = 8,
    color = Color3.fromRGB(60, 255, 120)
};
local v103 = {
    id = "DebtFree",
    text = "Debt Free",
    how = "Pay off a debt",
    badge = "DebtFree",
    bare = true,
    font = Font.fromEnum(Enum.Font.FredokaOne),
    color = Color3.fromRGB(160, 255, 170),
    color2 = Color3.fromRGB(60, 215, 110),
    edge = Color3.fromRGB(8, 55, 28),
    glow = Color3.fromRGB(80, 240, 130),
    aura = {}
};
local v104 = {
    id = "Wanted",
    text = "Most Wanted",
    how = "Reach level 25",
    level = 25,
    motion = "flash",
    font = Font.fromEnum(Enum.Font.Bangers),
    color = Color3.fromRGB(255, 60, 70),
    color2 = Color3.fromRGB(70, 130, 255),
    edge = Color3.fromRGB(10, 10, 20),
    glow = Color3.fromRGB(255, 60, 70)
};
local v105 = {};
local v106 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 16,
    lift = 1,
    light = 1,
    phase = 1
};
local Color3_fromRGB_ret33 = Color3.fromRGB(255, 50, 60);
v106.color = ColorSequence.new(Color3_fromRGB_ret33);
v106.size = twinkle(1);
v106.life = NumberRange.new(0.8, 1.2);
v106.spin = NumberRange_new_ret;
local v107 = {
    texture = "rbxasset://textures/particles/sparkles_main.dds",
    from = "body",
    rate = 16,
    lift = 1,
    light = 1,
    phase = 2
};
local Color3_fromRGB_ret34 = Color3.fromRGB(60, 120, 255);
v107.color = ColorSequence.new(Color3_fromRGB_ret34);
v107.size = twinkle(1);
v107.life = NumberRange.new(0.8, 1.2);
v107.spin = NumberRange_new_ret;
v105[1], v105[2] = v106, v107;
v104.aura = v105;
v104.lamp = {
    brightness = 1.4,
    range = 10,
    color = Color3.fromRGB(255, 40, 50),
    flash = { Color3.fromRGB(255, 40, 50), rgb(50, 110, 255) }
};
local v108 = {
    id = "MostWanted",
    text = "Wanted",
    how = "Get shot on sight by the police",
    badge = "MostWanted",
    bare = true,
    font = Font.fromEnum(Enum.Font.DenkOne),
    color = Color3.fromRGB(255, 120, 110),
    color2 = Color3.fromRGB(185, 25, 35),
    edge = Color3.fromRGB(30, 4, 6),
    glow = Color3.fromRGB(255, 60, 60),
    aura = {}
};
local v109 = {
    id = "InsideJob",
    text = "Inside Job",
    how = "Get inside the police station",
    badge = "PoliceStation",
    bare = true,
    font = Font.new("rbxasset://fonts/families/Jura.json", Enum.FontWeight.Bold),
    color = Color3.fromRGB(92, 100, 120),
    color2 = Color3.fromRGB(34, 37, 46),
    edge = Color3.fromRGB(236, 240, 250),
    glow = Color3.fromRGB(200, 210, 228),
    aura = {}
};
local v110 = {
    id = "ArtThief",
    text = "Art Thief",
    how = "Steal The Starry Night",
    badge = "ArtThief",
    motion = "spin",
    bare = true
};
local Bold15 = Enum.FontWeight.Bold;
local Font_fromEnum_ret15 = Font.fromEnum(Enum.Font.Fondamento);

if Bold15 then
    Font_fromEnum_ret15 = Font.new(Font_fromEnum_ret15.Family, Bold15);
end;

v110.font = Font_fromEnum_ret15;
v110.color = Color3.fromRGB(255, 215, 80);
v110.color2 = Color3.fromRGB(70, 120, 235);
v110.edge = Color3.fromRGB(10, 16, 45);
v110.glow = Color3.fromRGB(100, 140, 255);
v110.aura = {};
local v111 = {
    id = "Hitman",
    text = "Hitman",
    how = "Get 50 kills in the lobby\'s PVP zone",
    saved = true,
    bare = true
};
local Heavy = Enum.FontWeight.Heavy;
local Font_fromEnum_ret16 = Font.fromEnum(Enum.Font.SourceSans);

if Heavy then
    Font_fromEnum_ret16 = Font.new(Font_fromEnum_ret16.Family, Heavy);
end;

v111.font = Font_fromEnum_ret16;
v111.color = Color3.fromRGB(248, 245, 238);
v111.color2 = Color3.fromRGB(176, 172, 166);
v111.edge = Color3.fromRGB(72, 0, 8);
v111.glow = Color3.fromRGB(205, 22, 32);
v111.aura = {};
v10[17], v10[18], v10[19], v10[20], v10[21], v10[22], v10[23], v10[24], v10[25], v10[26], v10[27], v10[28], v10[29], v10[30], v10[31], v10[32] = v73, v74, v78, v82, v83, v89, v93, v96, v99, v100, v103, v104, v108, v109, v110, v111;
v10[33], v10[34], v10[35] = {
    id = "GetawayDriver",
    text = "Getaway Driver",
    how = "Drive a car",
    saved = true,
    bare = true,
    font = Font.fromEnum(Enum.Font.Highway),
    color = Color3.fromRGB(255, 222, 60),
    color2 = Color3.fromRGB(255, 176, 0),
    edge = Color3.fromRGB(20, 20, 20),
    glow = Color3.fromRGB(255, 200, 40),
    aura = {}
}, {
    id = "Suspect",
    text = "Suspect",
    how = "Reach level 10",
    level = 10,
    bare = true,
    font = Font.new("rbxasset://fonts/families/TitilliumWeb.json", Enum.FontWeight.Bold),
    color = Color3.fromRGB(236, 238, 242),
    color2 = Color3.fromRGB(165, 170, 182),
    edge = Color3.fromRGB(18, 18, 22),
    glow = Color3.fromRGB(140, 150, 170),
    aura = {}
}, {
    id = "DeepInDebt",
    text = "Deep in Debt",
    how = "Everyone starts here",
    starter = true,
    bare = true,
    font = Font.fromEnum(Enum.Font.SpecialElite),
    color = Color3.fromRGB(235, 215, 210),
    color2 = Color3.fromRGB(200, 95, 90),
    edge = Color3.fromRGB(30, 10, 10),
    glow = Color3.fromRGB(170, 45, 45),
    aura = {}
};
u1.LIST = v10;
u1.BY_ID = {};

for _, v in u1.LIST do
    u1.BY_ID[v.id] = v;
end;

u1.STARTER = "DeepInDebt";
local u112 = { {
        width = 0.34,
        transparency = 0.88
    }, {
        width = 0.17,
        transparency = 0.72
    } };
local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.38, 1),
    NumberSequenceKeypoint.new(0.5, 0.25),
    NumberSequenceKeypoint.new(0.62, 1),
    NumberSequenceKeypoint.new(1, 1)
});

function u1.look(u113: table, p114: userdata, p115: number?) -- Line: 591
    -- upvalues: u112 (copy), NumberSequence_new_ret (copy), u1 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Title";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    local u116 = p115 or 0.62;
    local u117 = {};

    local function layer(p118: string, p119: number) -- Line: 598
        -- upvalues: u116 (copy), u113 (copy), Frame (copy), u117 (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = p118;
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel.Position = UDim2.fromScale(0.5, 0.5);
        TextLabel.Size = UDim2.fromScale(1, u116);
        TextLabel.TextScaled = true;
        TextLabel.FontFace = u113.font;
        TextLabel.Text = u113.text;
        TextLabel.ZIndex = p119;
        TextLabel.Parent = Frame;
        table.insert(u117, TextLabel);

        return TextLabel;
    end;

    local v120 = {};

    for i, v in u112 do
        local v121 = layer("Glow" .. i, i);
        v121.TextColor3 = u113.glow;
        v121.TextTransparency = 0.3;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = u113.glow;
        UIStroke.Transparency = v.transparency;
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke:SetAttribute("Width", v.width);
        UIStroke:SetAttribute("Transparency", v.transparency);
        UIStroke.Parent = v121;
        table.insert(v120, UIStroke);
    end;

    local v122 = layer("Main", 5);
    local v123;

    if u113.solid then
        v123 = u113.color;
    else
        v123 = Color3.new(1, 1, 1);
    end;

    v122.TextColor3 = v123;
    local UIGradient = Instance.new("UIGradient");
    local v124;

    if u113.solid then
        v124 = ColorSequence.new(Color3.new(1, 1, 1));
    elseif u113.gradient then
        v124 = u113.gradient;
    else
        v124 = ColorSequence.new(u113.color, u113.color2);
    end;

    UIGradient.Color = v124;
    UIGradient.Rotation = 90;
    UIGradient.Parent = v122;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = u113.edge;
    UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
    UIStroke.Parent = v122;
    local v125;

    if u113.motion == "sweep" then
        local v126 = layer("Shine", 6);
        v126.TextColor3 = Color3.new(1, 1, 1);
        v125 = Instance.new("UIGradient");
        v125.Transparency = NumberSequence_new_ret;
        v125.Rotation = 20;
        v125.Offset = Vector2.new(-1.2, 0);
        v125.Parent = v126;
    else
        v125 = nil;
    end;

    local v127;

    if u113.icon then
        v127 = Instance.new("ImageLabel");
        v127.Name = "Icon";
        v127.BackgroundTransparency = 1;
        v127.Image = u113.icon;
        v127.ScaleType = Enum.ScaleType.Fit;
        v127.AnchorPoint = Vector2.new(0.5, 0.5);
        v127.Position = UDim2.fromScale(0.5, 0.5);
        v127.Size = UDim2.new();
        v127.ZIndex = 7;
        v127.Parent = Frame;
    else
        v127 = nil;
    end;

    Frame.Parent = p114;
    local v128 = {
        def = u113,
        frame = Frame,
        main = v122,
        gradient = UIGradient,
        edge = UIStroke,
        glows = v120,
        shine = v125,
        icon = v127,
        layers = u117,
        fill = u116
    };
    u1.fit(v128);

    return v128;
end;

function u1.fit(p129: table) -- Line: 670
    local Y = p129.main.AbsoluteSize.Y;

    if Y <= 0 then
        return;
    end;

    p129.edge.Thickness = math.clamp(Y * 0.07, 1, 4);

    for _, v in p129.glows do
        local v130 = Y * v:GetAttribute("Width");
        v.Thickness = math.max(1, v130);
    end;

    local icon = p129.icon;
    local X = p129.frame.AbsoluteSize.X;

    if icon and X > 0 then
        local v131 = Y * 1.45 / X;
        local v132 = Y * 0.12 / X;
        local v133 = p129.main.TextBounds.X / X;
        local v134 = (v131 + v132) / 2;

        for _, v in p129.layers do
            v.Size = UDim2.fromScale(1 - v131 - v132, p129.fill);
            v.Position = UDim2.fromScale(0.5 + v134, 0.5);
        end;

        icon.Size = UDim2.fromScale(v131, p129.fill * 1.45);
        icon.Position = UDim2.fromScale(0.5 + v134 - v133 / 2 - v132 - v131 / 2, 0.5 - p129.fill * 0.08);
    end;
end;

function u1.animate(p135: table, p136: number) -- Line: 700
    -- upvalues: u1 (copy)
    local def = p135.def;

    if def.motion == "sweep" and p135.shine then
        local v137 = p136 % 3.3000000000000003;
        p135.shine.Offset = Vector2.new(v137 >= 1.1 and 1.2 or v137 / 1.1 * 2.4 + -1.2, 0);
    elseif def.motion == "flash" then
        local v138 = u1.phase(p136);

        if p135.flashing ~= v138 then
            p135.flashing = v138;
            local v139;

            if v138 == 1 then
                v139 = def.color;
            else
                v139 = def.color2;
            end;

            p135.gradient.Color = ColorSequence.new(v139:Lerp(Color3.new(1, 1, 1), 0.25), v139);

            for _, v in p135.glows do
                v.Color = v139;
                v.Parent.TextColor3 = v139;
            end;
        end;
    elseif def.motion == "spin" then
        p135.gradient.Rotation = p136 * 70 % 360;
    elseif def.motion == "pulse" then
        local v140 = math.sin(p136 * 2 * 3.141592653589793 / 1.6) * 0.5 + 0.5;

        for _, v in p135.glows do
            local Attribute = v:GetAttribute("Transparency");
            v.Transparency = Attribute + (1 - Attribute) * 0.6 * v140;
        end;
    end;

    if p135.icon then
        p135.icon.Rotation = math.sin(p136 * 2.2) * 8 + -6;
    end;
end;

function u1.phase(p141: number) -- Line: 731
    return math.floor(p141 / 0.45) % 2 + 1;
end;

local Font_fromEnum_ret17 = Font.fromEnum(Enum.Font.LuckiestGuy);
local Color3_fromRGB_ret35 = Color3.fromRGB(8, 30, 12);
local u142 = {
    feet = {
        size = Vector3.new(3.2, 0.2, 3.2),
        shape = Enum.ParticleEmitterShape.Disc,
        style = Enum.ParticleEmitterShapeStyle.Surface
    },
    body = {
        size = Vector3.new(2.6, 4.4, 2.6),
        shape = Enum.ParticleEmitterShape.Cylinder,
        style = Enum.ParticleEmitterShapeStyle.Surface
    },
    above = {
        size = Vector3.new(3.4, 0.2, 3.4),
        shape = Enum.ParticleEmitterShape.Box,
        style = Enum.ParticleEmitterShapeStyle.Volume
    },
    ground = {
        size = Vector3.new(0.2, 0.2, 0.2),
        shape = Enum.ParticleEmitterShape.Box,
        style = Enum.ParticleEmitterShapeStyle.Volume
    }
};

local function ring(p143: table) -- Line: 759
    local v144 = (p143.glow.R + p143.glow.G + p143.glow.B) / 3 < 0.2;

    return {
        texture = "rbxasset://textures/particles/explosion01_shockwave_main.dds",
        from = "ground",
        color = ColorSequence.new(p143.glow),
        size = NumberSequence.new(0.8, 4.5),
        transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, 0.35), NumberSequenceKeypoint.new(1, 1) }),
        rate = p143.ringRate or 1.1,
        life = NumberRange.new(1.5),
        speed = NumberRange.new(0.01),
        light = v144 and 0 or 0.8,
        bright = v144 and 1 or 3
    };
end;

local function holder(p145: vector, p146: userdata) -- Line: 776
    local Part = Instance.new("Part");
    Part.Name = "Aura";
    Part.Size = p145;
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = p146;

    return Part;
end;

function u1.aura(p147: table, p148: userdata) -- Line: 790
    -- upvalues: ring (copy), Font_fromEnum_ret17 (copy), Color3_fromRGB_ret35 (copy), u142 (copy)
    local v149 = {};

    if p147.bare then
        return v149;
    end;

    local table_clone_ret = table.clone(p147.aura);
    local v150 = ring(p147);
    table.insert(table_clone_ret, v150);

    for _, v in table_clone_ret do
        if v.halo then
            local halo = v.halo;
            local v151 = (halo.radius + halo.thick) * 2 + 0.6;
            local Vector3_new_ret = Vector3.new(v151, 0.05, v151);
            local Part = Instance.new("Part");
            Part.Name = "Aura";
            Part.Size = Vector3_new_ret;
            Part.Transparency = 1;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Parent = p148;
            local v152 = {};

            for _, v2 in { Enum.NormalId.Top, Enum.NormalId.Bottom } do
                local SurfaceGui = Instance.new("SurfaceGui");
                SurfaceGui.Face = v2;
                SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
                SurfaceGui.PixelsPerStud = 100;
                SurfaceGui.LightInfluence = 0;
                SurfaceGui.Brightness = 2.5;
                SurfaceGui.Enabled = false;

                for i, v3 in {
                    {
                        transparency = 0.72,
                        spread = halo.thick,
                        width = halo.thick * 3,
                        color = halo.glow
                    },
                    {
                        spread = 0,
                        transparency = 0,
                        width = halo.thick,
                        color = halo.color
                    }
                } do
                    local Frame = Instance.new("Frame");
                    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame.Position = UDim2.fromScale(0.5, 0.5);
                    local v153 = (halo.radius - v3.spread) * 2 * 100;
                    Frame.Size = UDim2.fromOffset(v153, v153);
                    Frame.BackgroundTransparency = 1;
                    Frame.ZIndex = i;
                    local UICorner = Instance.new("UICorner");
                    UICorner.CornerRadius = UDim.new(0.5, 0);
                    UICorner.Parent = Frame;
                    local UIStroke = Instance.new("UIStroke");
                    UIStroke.Color = v3.color;
                    UIStroke.Thickness = v3.width * 100;
                    UIStroke.Transparency = v3.transparency;
                    UIStroke.Parent = Frame;
                    Frame.Parent = SurfaceGui;
                end;

                SurfaceGui.Parent = Part;
                table.insert(v152, SurfaceGui);
            end;

            table.insert(v149, {
                part = Part,
                halo = v152,
                spec = v
            });
        elseif v.glyph then
            local Part = Instance.new("Part");
            Part.Name = "Aura";
            Part.Size = Vector3.new(1, 1, 1);
            Part.Transparency = 1;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Parent = p148;
            local v154 = v.colors or { Color3.new(1, 1, 1) };
            local v155 = v;
            local v156 = {};

            for i = 1, v.count or 6 do
                local BillboardGui = Instance.new("BillboardGui");
                BillboardGui.Size = UDim2.fromScale(0.9, 0.9);
                BillboardGui.LightInfluence = 0;
                BillboardGui.Adornee = Part;
                BillboardGui.Enabled = false;
                local TextLabel = Instance.new("TextLabel");
                TextLabel.BackgroundTransparency = 1;
                TextLabel.Size = UDim2.fromScale(1, 1);
                TextLabel.TextScaled = true;
                TextLabel.FontFace = v155.glyphFont or Font_fromEnum_ret17;
                local v157;

                if type(v155.glyph) == "table" then
                    v157 = v155.glyph[(i - 1) % #v155.glyph + 1];
                else
                    v157 = v155.glyph;
                end;

                TextLabel.Text = v157;
                TextLabel.TextColor3 = v154[(i - 1) % #v154 + 1];
                TextLabel.Parent = BillboardGui;
                local UIStroke = Instance.new("UIStroke");
                UIStroke.Color = v155.glyphEdge or Color3_fromRGB_ret35;
                UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
                UIStroke.Parent = TextLabel;
                BillboardGui.Parent = Part;
                table.insert(v156, {
                    gui = BillboardGui,
                    label = TextLabel,
                    stroke = UIStroke
                });
                local _ = i;
            end;

            table.insert(v149, {
                part = Part,
                glyphs = v156,
                spec = v155
            });
        else
            local v158 = u142[v.from] or u142.body;
            local size = v158.size;
            local Part = Instance.new("Part");
            Part.Name = "Aura";
            Part.Size = size;
            Part.Transparency = 1;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Parent = p148;
            local ParticleEmitter = Instance.new("ParticleEmitter");
            ParticleEmitter.Texture = v.texture;
            ParticleEmitter.Shape = v158.shape;
            ParticleEmitter.ShapeStyle = v158.style;
            ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
            ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
            ParticleEmitter.Color = v.color;
            ParticleEmitter.Size = v.size;
            ParticleEmitter.Transparency = v.transparency or NumberSequence.new(0);
            ParticleEmitter.Rate = v.rate;
            ParticleEmitter.Lifetime = v.life;
            ParticleEmitter.Speed = v.speed or NumberRange.new(0, 0.2);
            ParticleEmitter.Acceleration = Vector3.new(0, v.lift or 0, 0);
            ParticleEmitter.Drag = v.drag or 0;
            ParticleEmitter.RotSpeed = v.spin or NumberRange.new(0);
            local v159;

            if v.spin then
                v159 = NumberRange.new(0, 360);
            else
                v159 = NumberRange.new(0);
            end;

            ParticleEmitter.Rotation = v159;
            ParticleEmitter.LightEmission = v.light or 0;
            ParticleEmitter.LightInfluence = 0;
            ParticleEmitter.Brightness = v.bright or 2;

            if v.from == "ground" then
                ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular;
            end;

            ParticleEmitter.LockedToPart = v.orbit ~= nil;
            ParticleEmitter.Enabled = false;
            ParticleEmitter.Parent = Part;
            table.insert(v149, {
                part = Part,
                emitter = ParticleEmitter,
                spec = v
            });
        end;
    end;

    local lamp = p147.lamp;

    if lamp then
        local Part = Instance.new("Part");
        Part.Name = "Aura";
        Part.Size = Vector3.new(1, 1, 1);
        Part.Transparency = 1;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = p148;
        local PointLight = Instance.new("PointLight");
        PointLight.Color = lamp.color;
        PointLight.Brightness = lamp.brightness;
        PointLight.Range = lamp.range;
        PointLight.Shadows = false;
        PointLight.Enabled = false;
        PointLight.Parent = Part;
        table.insert(v149, {
            part = Part,
            light = PointLight,
            spec = {
                from = "body",
                flash = lamp.flash
            }
        });
    end;

    return v149;
end;

function u1.place(p160: table, p161: userdata, p162: userdata, p163: boolean, p164: number) -- Line: 914
    -- upvalues: u1 (copy)
    local v165 = p162.HipHeight + p161.Size.Y / 2;
    local v166 = u1.phase(p164);

    for _, v in p160 do
        if v.halo then
            local Parent = p162.Parent;
            local v167;

            if Parent then
                v167 = Parent:FindFirstChild("Head");
            else
                v167 = Parent;
            end;

            local v168;

            if p163 then
                if v167 == nil then
                    v168 = false;
                else
                    v168 = v167:IsA("BasePart");
                end;
            else
                v168 = p163;
            end;

            local v169;

            if v168 and (v167 and (v167:IsA("BasePart") and Parent)) then
                if v.topAt and v.topAt > p164 then
                    v169 = v;
                else
                    v.topAt = p164 + 1;
                    local v170 = v167.Size.Y / 2;
                    v169 = v;

                    for _, child in Parent:GetChildren() do
                        local v171 = child:IsA("Accessory") and child:FindFirstChild("Handle");

                        if v171 and v171:IsA("BasePart") then
                            local v172 = v167.CFrame:PointToObjectSpace(v171.Position);

                            if v172.Y > 0 and (math.abs(v172.X) < v167.Size.X * 0.6 and math.abs(v172.Z) < v167.Size.Z * 0.6) then
                                v170 = math.max(v170, v172.Y + v171.Size.Y / 2);
                            end;
                        end;
                    end;

                    v169.top = math.min(v170, v167.Size.Y / 2 + 1.2);
                end;

                local halo = v169.spec.halo;
                local LookVector = v167.CFrame.LookVector;
                local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
                local v173 = (v169.top or v167.Size.Y / 2) + (halo.over or 0.3) + math.sin(p164 * 1.6) * 0.05;
                v169.part.CFrame = CFrame.new(v167.Position + Vector3.new(0, v173, 0)) * CFrame.Angles(0, math_atan2_ret, 0) * CFrame.Angles(-0.20943951023931956, 0, 0);
            else
                v169 = v;
            end;

            for _, v2 in v169.halo do
                if v2.Enabled ~= v168 then
                    v2.Enabled = v168;
                end;
            end;
        else
            local glyphs = v.glyphs;

            if glyphs then
                local spec = v.spec;
                local v174 = spec.period or 2.5;
                local v175 = spec.rise or 4;
                local v176 = spec.radius or 1.6;
                v.part.CFrame = CFrame.new(p161.Position);

                for i, v2 in glyphs do
                    local v177 = p164 / v174 + (i - 1) / #glyphs;
                    local v178 = v177 % 1;
                    local v179 = (i - 1) * 2.4 + math.floor(v177) * 1.3 + v178 * 1.2;
                    local v180;

                    if spec.from == "above" then
                        v180 = 4.4 - v178 * v175;
                    else
                        v180 = -v165 + 0.5 + v178 * v175;
                    end;

                    local gui = v2.gui;
                    local v181 = math.cos(v179) * v176;
                    local v182 = math.sin(v179) * v176;
                    gui.StudsOffsetWorldSpace = Vector3.new(v181, v180, v182);
                    local v183;

                    if v178 < 0.15 then
                        v183 = 1 - v178 / 0.15;
                    else
                        v183 = v178 <= 0.7 and 0 or (v178 - 0.7) / 0.3;
                    end;

                    v2.label.TextTransparency = v183;
                    v2.stroke.Transparency = v183;
                    v2.stroke.Thickness = math.max(1, v2.label.AbsoluteSize.Y * 0.08);

                    if v2.gui.Enabled ~= p163 then
                        v2.gui.Enabled = p163;
                    end;
                end;
            else
                local from = v.spec.from;
                local v184;

                if from == "feet" then
                    v184 = -v165 + 0.15;
                elseif from == "ground" then
                    v184 = -v165 + 0.35;
                else
                    v184 = from == "above" and 4.4 or -0.4;
                end;

                local v185 = p161.CFrame * CFrame.new(0, v184, 0);

                if v.spec.orbit then
                    v185 = v185 * CFrame.Angles(0, math.rad(p164 * v.spec.orbit % 360), 0);
                end;

                v.part.CFrame = v185;
                local v186;

                if p163 then
                    v186 = v.spec.phase == nil and true or v.spec.phase == v166;
                else
                    v186 = p163;
                end;

                local v187 = v.emitter or v.light;

                if v187 and v187.Enabled ~= v186 then
                    v187.Enabled = v186;
                end;

                local flash = v.spec.flash;

                if v.light and (flash and v.light.Color ~= flash[v166]) then
                    v.light.Color = flash[v166];
                end;
            end;
        end;
    end;
end;

return u1;