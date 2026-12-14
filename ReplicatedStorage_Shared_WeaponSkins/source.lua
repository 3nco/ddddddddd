-- Decompiled with Potassium's decompiler.

local u1 = {};
local Color3_fromRGB = Color3.fromRGB;
local Enum_Material = Enum.Material;
u1.FACTORY = "Factory";
u1.LIST = {
    {
        id = "Factory",
        name = "Factory",
        swatch = { Color3_fromRGB(150, 152, 158), Color3_fromRGB(62, 64, 70) }
    },
    {
        id = "IceBlue",
        name = "Ice Blue",
        unlock = "Relics",
        locked = "Find all 5 relics",
        weapons = {
            AK47 = true,
            Pistol = true,
            Crowbar = true
        },
        body = { Color3_fromRGB(168, 220, 255), Enum_Material.Ice },
        trim = { Color3_fromRGB(244, 250, 255), Enum_Material.SmoothPlastic },
        swatch = { Color3_fromRGB(168, 220, 255), Color3_fromRGB(244, 250, 255) }
    }
};
u1.BY_ID = {};
u1.WEAPONS = {};

for _, v in u1.LIST do
    u1.BY_ID[v.id] = v;

    for i in v.weapons or {} do
        u1.WEAPONS[i] = true;
    end;
end;

function u1.fits(p2: string, p3: string) -- Line: 60
    -- upvalues: u1 (copy)
    local v4 = u1.BY_ID[p3];
    local v5;

    if v4 == nil or u1.WEAPONS[p2] ~= true then
        v5 = false;
    else
        v5 = v4.weapons == nil and true or v4.weapons[p2] == true;
    end;

    return v5;
end;

function u1.skinsFor(p6: string) -- Line: 66
    -- upvalues: u1 (copy)
    local v7 = {};

    for _, v in u1.LIST do
        if u1.fits(p6, v.id) then
            table.insert(v7, v);
        end;
    end;

    return v7;
end;

function u1.owns(p8: userdata, p9: string) -- Line: 77
    -- upvalues: u1 (copy)
    local v10 = u1.BY_ID[p9];

    if v10 then
        return v10.unlock == nil and true or p8:GetAttribute((`Unlocked_{v10.unlock}`)) == true;
    end;

    return false;
end;

local u11 = {
    Pistol = {
        trim = {
            Magazine = true,
            Suppressor = true,
            Parts = true,
            Barrel = true,
            Bullets = true,
            Trigger = true
        },
        keep = {
            Dots = true
        }
    },
    AK47 = {
        trim = {
            Magazine = true,
            Bolt = true,
            ["Pistol Grip"] = true,
            ["Selector Switch"] = true,
            Trigger = true,
            ["Magazine Follower"] = true,
            ["Magazine Release"] = true,
            ["Rear Sight Leaf"] = true,
            ["Magazine Cartridge"] = true,
            ["Cartridge Casing"] = true,
            ["Rear Sight Adjust"] = true
        }
    },
    Bat = {
        trim = {
            Grip = true,
            Knob = true
        }
    },
    Crowbar = {
        trim = {
            GripPaint = true,
            WearShaft = true,
            Claw = true,
            ChiselBlade = true,
            WearHook = true,
            WearGrip = true
        }
    }
};
local u12 = {
    SurfaceAppearance = true,
    Decal = true,
    Texture = true
};

local function bare(p13: userdata) -- Line: 104
    -- upvalues: u12 (copy)
    for _, child in p13:GetChildren() do
        if u12[child.ClassName] then
            child:Destroy();
        end;
    end;
end;

local function setTexture(u14: userdata, u15: string) -- Line: 112
    pcall(function() -- Line: 113
        -- upvalues: u14 (copy), u15 (copy)
        u14.TextureID = u15;
    end);
end;

function u1.dress(p16: userdata, p17: string, p18: string, p19: userdata?) -- Line: 123
    -- upvalues: u1 (copy), bare (copy), u12 (copy), u11 (copy)
    local v20 = u1.BY_ID[p18];

    if v20 and v20.body then
        local v21 = u11[p17] or {};

        for _, descendant in p16:GetDescendants() do
            if descendant:IsA("BasePart") and (descendant.Transparency < 1 and not (v21.keep and v21.keep[descendant.Name])) then
                local v22;

                if v21.trim and v21.trim[descendant.Name] then
                    v22 = v20.trim or v20.body;
                else
                    v22 = v20.body;
                end;

                bare(descendant);

                if descendant:IsA("MeshPart") then
                    local u23 = "";
                    pcall(function() -- Line: 113
                        -- upvalues: descendant (copy), u23 (copy)
                        descendant.TextureID = u23;
                    end);
                elseif descendant:IsA("PartOperation") then
                    descendant.UsePartColor = true;
                end;

                descendant.Color = v22[1];
                descendant.Material = v22[2];
                descendant.Reflectance = v22[3] or 0;
            end;
        end;

        return;
    end;

    if not p19 then
        return;
    end;

    local v24 = {};

    for _, descendant in p19:GetDescendants() do
        if descendant:IsA("BasePart") then
            v24[descendant.Name] = descendant;
        end;
    end;

    for _, descendant in p16:GetDescendants() do
        local v25;

        if descendant:IsA("BasePart") then
            v25 = v24[descendant.Name];
        else
            v25 = nil;
        end;

        if v25 and v25.ClassName == descendant.ClassName then
            bare(descendant);
            local u26 = descendant;

            for _, child in v25:GetChildren() do
                if u12[child.ClassName] then
                    child:Clone().Parent = u26;
                end;
            end;

            if u26:IsA("MeshPart") then
                local TextureID = v25.TextureID;
                pcall(function() -- Line: 113
                    -- upvalues: u26 (copy), TextureID (copy)
                    u26.TextureID = TextureID;
                end);
            elseif u26:IsA("PartOperation") then
                u26.UsePartColor = v25.UsePartColor;
            end;

            u26.Color = v25.Color;
            u26.Material = v25.Material;
            u26.Reflectance = v25.Reflectance;
        end;
    end;
end;

return u1;