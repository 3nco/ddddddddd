-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local PolicyService = game:GetService("PolicyService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local Format = require(Shared:WaitForChild("Format"));
local Heists = require(Shared:WaitForChild("Heists"));
local CorePrompt = require(Shared:WaitForChild("CorePrompt"));
local HeistShop = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("HeistShop");
local HeistTips = require(script.Parent:WaitForChild("HeistTips"));
local ShopPreviews = ReplicatedStorage:WaitForChild("ShopPreviews");

local function rgb(p1: number, p2: number, p3: number) -- Line: 43
    return Color3.fromRGB(p1, p2, p3);
end;

local Color3_fromRGB_ret = Color3.fromRGB(236, 240, 246);
local Color3_fromRGB_ret2 = Color3.fromRGB(186, 196, 214);
local Color3_fromRGB_ret3 = Color3.fromRGB(110, 230, 120);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 110, 100);
local Color3_fromRGB_ret5 = Color3.fromRGB(232, 208, 150);
local Color3_fromRGB_ret6 = Color3.fromRGB(22, 28, 48);
local Color3_fromRGB_ret7 = Color3.fromRGB(10, 14, 30);
local Color3_fromRGB_ret8 = Color3.fromRGB(46, 140, 70);
local Color3_fromRGB_ret9 = Color3.fromRGB(64, 72, 84);
local Color3_fromRGB_ret10 = Color3.fromRGB(150, 156, 170);
local Color3_fromRGB_ret11 = Color3.fromRGB(24, 26, 32);
local Color3_fromRGB_ret12 = Color3.fromRGB(32, 120, 200);
local utf8_char_ret = utf8.char(57346);
local u4 = {
    Common = Color3.fromRGB(176, 182, 196),
    Uncommon = Color3.fromRGB(110, 214, 122),
    Rare = Color3.fromRGB(88, 160, 255),
    Epic = Color3.fromRGB(196, 112, 255),
    Legendary = Color3.fromRGB(255, 190, 56),
    Deal = Color3.fromRGB(232, 208, 150)
};

local function block(p5: userdata, p6: number, p7: number, p8: number, p9: number, p10, p11: number, p12: number?, p13: number?) -- Line: 95
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p10;
    Frame.Position = UDim2.fromOffset(math.floor(p6 * p11 + 0.5), (math.floor(p7 * p11 + 0.5)));
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_floor_ret = math.floor(p8 * p11 + 0.5);
    local math_max_ret = math.max(1, math_floor_ret);
    local math_floor_ret2 = math.floor(p9 * p11 + 0.5);
    Frame.Size = UDim2_fromOffset(math_max_ret, (math.max(1, math_floor_ret2)));
    Frame.ZIndex = p12 or 1;

    if p13 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, (math.floor(p13 * p11 + 0.5)));
        UICorner.Parent = Frame;
    end;

    Frame.Parent = p5;

    return Frame;
end;

local function mallPicture(p14: userdata, p15: number) -- Line: 113
    -- upvalues: rgb (copy), block (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Mall";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(math.floor(p15 * 206), (math.floor(p15 * 150)));
    Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
    Frame.BorderSizePixel = 0;
    Frame.ClipsDescendants = true;
    Frame.Parent = p14;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = ColorSequence.new(Color3.fromRGB(16, 20, 48), rgb(78, 52, 118));
    UIGradient.Rotation = 90;
    UIGradient.Parent = Frame;
    block(Frame, 172, 12, 14, 14, Color3.fromRGB(232, 234, 242), p15, 1, 7);

    for _, v in { { 20, 14 }, { 48, 30 }, { 120, 10 }, { 150, 36 }, { 196, 46 }, { 8, 40 } } do
        block(Frame, v[1], v[2], 2, 2, Color3.fromRGB(220, 224, 240), p15);
    end;

    block(Frame, 12, 62, 182, 6, Color3.fromRGB(150, 156, 172), p15, 2);
    block(Frame, 12, 66, 182, 58, Color3.fromRGB(196, 200, 212), p15, 2);

    for _, v in { 20, 42, 146, 168 } do
        block(Frame, v, 80, 16, 12, Color3.fromRGB(250, 214, 120), p15, 3);
    end;

    block(Frame, 68, 24, 70, 6, Color3.fromRGB(170, 176, 192), p15, 4);
    block(Frame, 72, 28, 62, 96, Color3.fromRGB(216, 220, 230), p15, 4);
    local v16 = block(Frame, 76, 34, 54, 18, Color3.fromRGB(26, 30, 52), p15, 5);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold);
    TextLabel.Text = "SKYVIEW MALL";
    TextLabel.TextColor3 = Color3.fromRGB(240, 244, 252);
    TextLabel.TextScaled = true;
    TextLabel.ZIndex = 6;
    TextLabel.Parent = v16;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0.07, 0);
    UIPadding.PaddingRight = UDim.new(0.07, 0);
    UIPadding.PaddingTop = UDim.new(0.2, 0);
    UIPadding.PaddingBottom = UDim.new(0.2, 0);
    UIPadding.Parent = TextLabel;
    block(Frame, 84, 92, 38, 32, Color3.fromRGB(96, 156, 226), p15, 5);
    block(Frame, 102, 92, 2, 32, Color3.fromRGB(40, 60, 96), p15, 6);
    block(Frame, 0, 124, 206, 26, Color3.fromRGB(46, 48, 58), p15, 2);

    for i = 0, 7 do
        block(Frame, i * 27 + 8, 130, 3, 14, Color3.fromRGB(200, 200, 190), p15, 3);
        local _ = i;
    end;

    for _, v in { 38, 166 } do
        block(Frame, v, 98, 2, 30, Color3.fromRGB(120, 124, 136), p15, 4);
        block(Frame, v - 4, 96, 10, 3, Color3.fromRGB(255, 226, 150), p15, 4);
    end;
end;

local function itemPicture(p17: userdata, p18: string, p19: number) -- Line: 168
    -- upvalues: block (copy)
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(p19, p19);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = p17;
    local v20 = p19 / 84;

    if p18 == "Keycard" then
        local v21 = block(Frame, 20, 12, 44, 60, Color3.fromRGB(28, 28, 32), v20, 1, 4);
        block(v21, 0, 12, 44, 8, Color3.fromRGB(240, 190, 60), v20, 2);
        block(v21, 8, 28, 14, 12, Color3.fromRGB(196, 170, 96), v20, 2, 2);
        block(v21, 17, 4, 10, 3, Color3.fromRGB(80, 80, 86), v20, 2, 1);

        return;
    end;

    if p18 ~= "VaultCode" then
        if p18 == "DesertMap" then
            for i = 0, 2 do
                local v22;

                if i == 1 then
                    v22 = Color3.fromRGB(206, 174, 118);
                else
                    v22 = Color3.fromRGB(226, 196, 140);
                end;

                block(Frame, i * 22 + 10, 18, 22, 48, v22, v20, 1);
                local _ = i;
            end;

            for _, v in { { 16, 54 }, { 24, 48 }, { 32, 44 }, { 40, 40 }, { 48, 36 } } do
                block(Frame, v[1], v[2], 5, 3, Color3.fromRGB(196, 50, 40), v20, 2);
            end;

            for _, v in { 45, -45 } do
                block(Frame, 52, 26, 14, 4, Color3.fromRGB(196, 50, 40), v20, 3).Rotation = v;
            end;
        end;

        return;
    end;

    local v23 = block(Frame, 14, 14, 56, 56, Color3.fromRGB(246, 240, 214), v20, 1, 2);

    for i = 0, 2 do
        block(v23, 8, i * 11 + 10, 40 - i * 6, 4, Color3.fromRGB(30, 34, 60), v20, 2);
        local _ = i;
    end;

    block(v23, 8, 44, 40, 3, Color3.fromRGB(205, 40, 40), v20, 2);
end;

local u24 = {};

local function previewPicture(p25: userdata, p26: string, p27) -- Line: 205
    -- upvalues: ShopPreviews (copy), u24 (copy)
    local v28 = ShopPreviews:FindFirstChild(p26);

    if not (v28 and v28:IsA("Model")) then
        return;
    end;

    local ViewportFrame = Instance.new("ViewportFrame");
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.Size = UDim2.fromScale(1, 1);
    ViewportFrame.Ambient = Color3.fromRGB(150, 150, 160);
    ViewportFrame.LightColor = Color3.fromRGB(255, 248, 236);
    ViewportFrame.LightDirection = Vector3.new(-0.5, -1, -0.6);
    ViewportFrame.Parent = p25;
    local v29 = v28:Clone();
    local BoundingBox, v30 = v29:GetBoundingBox();

    for _, descendant in v29:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CFrame = (p27 or CFrame.identity) * BoundingBox:ToObjectSpace(descendant.CFrame);
        end;
    end;

    v29.WorldPivot = CFrame.identity;
    v29.Parent = ViewportFrame;
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 34;
    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;
    local math_max_ret = math.max(v30.Magnitude / 2, 0.2);
    local math_rad_ret = math.rad(Camera.FieldOfView / 2);
    local v31 = math_max_ret / math.sin(math_rad_ret) * 1.02;
    Camera.CFrame = CFrame.lookAt(Vector3.new(0, math_max_ret * 0.35, v31), Vector3.new(0, 0, 0));
    table.insert(u24, v29);
end;

local function previews() -- Line: 236
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage:FindFirstChild("HeistShopPreviews");
end;

local function project(p32: userdata, p33, p34: vector) -- Line: 241
    local v35 = p32.CFrame:PointToObjectSpace(p34);
    local math_rad_ret = math.rad(p32.FieldOfView / 2);
    local math_tan_ret = math.tan(math_rad_ret);
    local math_max_ret = math.max(-v35.Z, 0.001);

    return Vector2.new((v35.X / math_max_ret / (math_tan_ret * p33.X / p33.Y) + 1) / 2 * p33.X, (1 - v35.Y / math_max_ret / math_tan_ret) / 2 * p33.Y);
end;

local function faceBox(p36: userdata, p37, p38: userdata, p39: vector) -- Line: 252
    -- upvalues: project (copy)
    local v40 = p38.Size / 2;
    local v41 = math.abs(p39.X) > 0.5 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0);
    local v42 = p39:Cross(v41);
    local Vector2_new_ret = Vector2.new((1 / 0), (1 / 0));
    local Vector2_new_ret2 = Vector2.new((-1 / 0), (-1 / 0));

    for _, v in { { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 } } do
        local v43 = project(p36, p37, p38.CFrame:PointToWorldSpace(p39 * v40 + v41 * v40 * v[1] + v42 * v40 * v[2]));
        Vector2_new_ret = Vector2.new(math.min(Vector2_new_ret.X, v43.X), (math.min(Vector2_new_ret.Y, v43.Y)));
        Vector2_new_ret2 = Vector2.new(math.max(Vector2_new_ret2.X, v43.X), (math.max(Vector2_new_ret2.Y, v43.Y)));
    end;

    return Vector2_new_ret, Vector2_new_ret2;
end;

local function itemModelPicture(p44: userdata, p45: string, p46: vector?) -- Line: 280
    -- upvalues: ReplicatedStorage (copy), project (copy)
    local HeistShopPreviews = ReplicatedStorage:FindFirstChild("HeistShopPreviews");

    if HeistShopPreviews then
        HeistShopPreviews = HeistShopPreviews:FindFirstChild(p45);
    end;

    if not (HeistShopPreviews and HeistShopPreviews:IsA("Model")) then
        return false;
    end;

    local Offset = p44.Size.X.Offset;
    local Offset2 = p44.Size.Y.Offset;
    local ViewportFrame = Instance.new("ViewportFrame");
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.Size = UDim2.fromScale(1, 1);
    ViewportFrame.Ambient = Color3.fromRGB(150, 150, 160);
    ViewportFrame.LightColor = Color3.fromRGB(255, 248, 236);
    ViewportFrame.LightDirection = Vector3.new(-0.3, -1, -0.4);
    ViewportFrame.Parent = p44;
    local v47 = HeistShopPreviews:Clone();
    local v48 = v47:FindFirstChildWhichIsA("SurfaceGui", true);
    v47.Parent = ViewportFrame;
    local BoundingBox, v49 = v47:GetBoundingBox();
    local math_max_ret = math.max(v49.Magnitude / 2, 0.3);
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 30;
    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;
    local v50;

    if v48 then
        v50 = v48.Adornee or v48.Parent;
    else
        v50 = v48;
    end;

    if v48 and (v50 and (v50:IsA("BasePart") and v48.Face == Enum.NormalId.Top)) then
        local v51 = v50.CFrame:VectorToWorldSpace(Vector3.new(0, 1, 0));
        local v52 = v50.CFrame:VectorToWorldSpace(Vector3.new(-1, -0, -0));
        local v53 = v50.CFrame:VectorToWorldSpace(Vector3.new(-0, -0, -1));
        local v54;

        if p46 then
            v54 = v47:GetPivot():VectorToWorldSpace(p46);
        else
            v54 = v52;
        end;

        local math_rad_ret = math.rad(Camera.FieldOfView / 2);
        local v55 = math_max_ret / math.tan(math_rad_ret) * 0.95;
        Camera.CFrame = CFrame.lookAt(BoundingBox.Position + v51 * v55, BoundingBox.Position, v54);
        local Vector2_new_ret = Vector2.new(Offset, Offset2);
        local v56 = v50.Position + v51 * (v50.Size.Y / 2);
        local v57 = project(Camera, Vector2_new_ret, v56);
        local v58 = project(Camera, Vector2_new_ret, v56 + v52 * (v50.Size.X / 2)) - v57;
        local v59 = project(Camera, Vector2_new_ret, v56 + v53 * (v50.Size.Z / 2)) - v57;
        local math_atan2_ret = math.atan2(v58.X, -v58.Y);
        local math_deg_ret = math.deg(math_atan2_ret);
        local v60;

        if v48.SizingMode == Enum.SurfaceGuiSizingMode.PixelsPerStud then
            v60 = Vector2.new(v50.Size.Z, v50.Size.X) * v48.PixelsPerStud;
        else
            v60 = v48.CanvasSize;
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "Drawing";
        Frame.BackgroundTransparency = 1;
        Frame.ClipsDescendants = math.abs(math_deg_ret) < 0.5;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromOffset(v57.X, v57.Y);
        Frame.Size = UDim2.fromOffset(2 * v59.Magnitude, 2 * v58.Magnitude);
        Frame.Rotation = math_deg_ret;
        Frame.ZIndex = 2;
        Frame.Parent = p44;
        local Frame2 = Instance.new("Frame");
        Frame2.BackgroundTransparency = 1;
        Frame2.ZIndex = 2;
        Frame2.Parent = Frame;

        for _, child in v48:GetChildren() do
            child:Clone().Parent = Frame2;
        end;

        local v61 = 2 * v59.Magnitude / math.max(v60.X, 1);
        local v62 = true;

        for _, descendant in Frame2:GetDescendants() do
            if descendant:IsA("GuiObject") and (descendant.Size.X.Offset ~= 0 or (descendant.Size.Y.Offset ~= 0 or (descendant.Position.X.Offset ~= 0 or descendant.Position.Y.Offset ~= 0))) then
                v62 = false;
                break;
            end;
        end;

        if v62 then
            Frame2.Size = UDim2.fromScale(1, 1);

            for _, descendant in Frame2:GetDescendants() do
                if descendant:IsA("UICorner") then
                    descendant.CornerRadius = UDim.new(descendant.CornerRadius.Scale, descendant.CornerRadius.Offset * v61);
                elseif descendant:IsA("UIStroke") then
                    descendant.Thickness = math.max(descendant.Thickness * v61, 1);
                elseif descendant:IsA("UIPadding") then
                    descendant.PaddingLeft = UDim.new(descendant.PaddingLeft.Scale, descendant.PaddingLeft.Offset * v61);
                    descendant.PaddingRight = UDim.new(descendant.PaddingRight.Scale, descendant.PaddingRight.Offset * v61);
                    descendant.PaddingTop = UDim.new(descendant.PaddingTop.Scale, descendant.PaddingTop.Offset * v61);
                    descendant.PaddingBottom = UDim.new(descendant.PaddingBottom.Scale, descendant.PaddingBottom.Offset * v61);
                elseif descendant:IsA("UITextSizeConstraint") then
                    local math_floor_ret = math.floor(descendant.MaxTextSize * v61 + 0.5);
                    descendant.MaxTextSize = math.max(1, math_floor_ret);
                    local math_floor_ret2 = math.floor(descendant.MinTextSize * v61 + 0.5);
                    descendant.MinTextSize = math.max(1, math_floor_ret2);
                elseif (descendant:IsA("TextLabel") or descendant:IsA("TextButton")) and not descendant.TextScaled then
                    local math_floor_ret = math.floor(descendant.TextSize * v61 + 0.5);
                    descendant.TextSize = math.max(1, math_floor_ret);
                end;
            end;
        else
            Frame2.Size = UDim2.fromOffset(v60.X, v60.Y);
            local UIScale = Instance.new("UIScale");
            UIScale.Scale = v61;
            UIScale.Parent = Frame2;
        end;

        v48:Destroy();
    else
        local Rotation = v47.WorldPivot.Rotation;
        local v63 = Rotation * (Vector3.new(0.5, 0.55, -1)).Unit;
        local CFrame_lookAt = CFrame.lookAt;
        local Position = BoundingBox.Position;
        local math_rad_ret = math.rad(Camera.FieldOfView / 2);
        Camera.CFrame = CFrame_lookAt(Position + v63 * (math_max_ret / math.tan(math_rad_ret) * 1.02), BoundingBox.Position, Rotation.UpVector);
    end;

    return true;
end;

local function mallModelPicture(p64: userdata) -- Line: 390
    -- upvalues: ReplicatedStorage (copy), rgb (copy), faceBox (copy)
    local HeistShopPreviews = ReplicatedStorage:FindFirstChild("HeistShopPreviews");

    if HeistShopPreviews then
        HeistShopPreviews = HeistShopPreviews:FindFirstChild("Mall");
    end;

    if not (HeistShopPreviews and HeistShopPreviews:IsA("Model")) then
        return false;
    end;

    local Offset = p64.Size.X.Offset;
    local Offset2 = p64.Size.Y.Offset;
    p64.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = ColorSequence.new(Color3.fromRGB(14, 18, 44), rgb(78, 52, 118));
    UIGradient.Rotation = 90;
    UIGradient.Parent = p64;
    local ViewportFrame = Instance.new("ViewportFrame");
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.Size = UDim2.fromScale(1, 1);
    ViewportFrame.Ambient = Color3.fromRGB(105, 108, 140);
    ViewportFrame.LightColor = Color3.fromRGB(190, 188, 220);
    ViewportFrame.LightDirection = Vector3.new(-0.4, -1, 0.5);
    ViewportFrame.Parent = p64;
    local v65 = HeistShopPreviews:Clone();
    v65.Parent = ViewportFrame;
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = tonumber(HeistShopPreviews:GetAttribute("FieldOfView")) or 50;
    local Attribute = HeistShopPreviews:GetAttribute("CameraAt");
    local Attribute2 = HeistShopPreviews:GetAttribute("LookAt");

    if typeof(Attribute) == "Vector3" and typeof(Attribute2) == "Vector3" then
        Camera.CFrame = CFrame.lookAt(Attribute, Attribute2);
    end;

    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;
    local Header = v65:FindFirstChild("Header");

    if Header and Header:IsA("BasePart") then
        local v66, v67 = faceBox(Camera, Vector2.new(Offset, Offset2), Header, Vector3.new(-0, -0, -1));
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Sign";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Position = UDim2.fromOffset(v66.X, v66.Y);
        TextLabel.Size = UDim2.fromOffset(v67.X - v66.X, v67.Y - v66.Y);
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold);
        TextLabel.Text = "SKYVIEW MALL";
        TextLabel.TextColor3 = Color3.fromRGB(250, 252, 255);
        TextLabel.TextScaled = true;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = p64;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingLeft = UDim.new(0.08, 0);
        UIPadding.PaddingRight = UDim.new(0.08, 0);
        UIPadding.PaddingTop = UDim.new(0.22, 0);
        UIPadding.PaddingBottom = UDim.new(0.22, 0);
        UIPadding.Parent = TextLabel;
    end;

    return true;
end;

return {
    new = function(u68: table) -- Line: 448, Name: new
        -- upvalues: Players (copy), rgb (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret12 (copy), PolicyService (copy), ReplicatedStorage (copy), utf8_char_ret (copy), MarketplaceService (copy), CorePrompt (copy), project (copy), mallModelPicture (copy), mallPicture (copy), itemModelPicture (copy), itemPicture (copy), HeistTips (copy), Heists (copy), Format (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), HeistShop (copy), previewPicture (copy), u4 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret11 (copy), HttpService (copy), u24 (copy), RunService (copy)
        local frame = u68.frame;
        local label = u68.label;
        local corner = u68.corner;
        local stroke = u68.stroke;
        local LocalPlayer = Players.LocalPlayer;
        local u69 = "Shop";
        local u70 = frame(u68.parent, {
            Name = "Heists",
            BackgroundTransparency = 0,
            Visible = false,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        });
        u68.gradient(u70, Color3.fromRGB(30, 22, 54), rgb(12, 12, 22));
        u68.closeButton(u70).Activated:Connect(u68.close);
        local u71 = label(u70, "", 28, Color3_fromRGB_ret3, {
            Position = UDim2.fromOffset(22, 12),
            Size = UDim2.fromOffset(200, 34),
            FontFace = u68.font(Enum.FontWeight.Medium)
        });
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Back";
        TextButton.AnchorPoint = Vector2.new(1, 0);
        TextButton.Position = UDim2.new(1, -64, 0, 14);
        TextButton.Size = UDim2.fromOffset(80, 30);
        TextButton.BackgroundColor3 = Color3.fromRGB(54, 56, 62);
        TextButton.FontFace = u68.font(Enum.FontWeight.Bold);
        TextButton.TextSize = 18;
        TextButton.TextColor3 = Color3_fromRGB_ret;
        TextButton.Text = "< HOME";
        TextButton.Parent = u70;
        corner(TextButton, 4);
        stroke(TextButton, Color3.fromRGB(120, 124, 136), 1, 0.4);
        TextButton.Activated:Connect(u68.home);
        local u72 = frame(u70, {
            Name = "Clock",
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 10),
            Size = UDim2.fromOffset(150, 40)
        });
        local v73 = frame(u72, {
            Position = UDim2.fromOffset(10, 7),
            Size = UDim2.fromOffset(26, 26)
        });
        corner(v73, 13);
        stroke(v73, Color3_fromRGB_ret2, 3);
        frame(v73, {
            BackgroundTransparency = 0,
            Position = UDim2.fromOffset(12, 5),
            Size = UDim2.fromOffset(3, 9),
            BackgroundColor3 = Color3_fromRGB_ret2
        });
        frame(v73, {
            BackgroundTransparency = 0,
            Position = UDim2.fromOffset(12, 12),
            Size = UDim2.fromOffset(8, 3),
            BackgroundColor3 = Color3_fromRGB_ret2
        });
        local u74 = label(u72, "", 30, Color3_fromRGB_ret, {
            Position = UDim2.fromOffset(46, 0),
            Size = UDim2.fromOffset(104, 40),
            FontFace = u68.font(Enum.FontWeight.Medium)
        });
        local TextButton2 = Instance.new("TextButton");
        TextButton2.Name = "Refresh";
        TextButton2.Position = UDim2.new(0.5, 90, 0, 12);
        TextButton2.Size = UDim2.fromOffset(196, 36);
        TextButton2.BackgroundColor3 = Color3_fromRGB_ret12;
        TextButton2.FontFace = u68.font(Enum.FontWeight.Bold);
        TextButton2.TextSize = 22;
        TextButton2.TextColor3 = Color3_fromRGB_ret;
        TextButton2.Text = "REFRESH";
        TextButton2.Visible = false;
        TextButton2.Parent = u70;
        corner(TextButton2, 6);
        local u75 = nil;
        task.spawn(function() -- Line: 497
            -- upvalues: PolicyService (ref), LocalPlayer (copy), u75 (ref)
            local success, result = pcall(PolicyService.GetPolicyInfoForPlayerAsync, PolicyService, LocalPlayer);

            if success then
                if type(result) == "table" then
                    success = result.ArePaidRandomItemsRestricted ~= true;
                else
                    success = false;
                end;
            end;

            u75 = success;
        end);
        local u76 = {};
        local u77 = {};

        local function refreshLook() -- Line: 504
            -- upvalues: ReplicatedStorage (ref), u75 (ref), u69 (ref), TextButton2 (copy), u76 (copy), utf8_char_ret (ref), u77 (copy), MarketplaceService (ref)
            local u78 = tonumber(ReplicatedStorage:GetAttribute("HeistShopRefreshId")) or 0;
            local v79;

            if u78 == 0 or u75 ~= true then
                v79 = false;
            else
                v79 = u69 == "Shop";
            end;

            TextButton2.Visible = v79;

            if not v79 then
                return;
            end;

            local v80 = u76[u78];
            TextButton2.Text = not v80 and "REFRESH" or `REFRESH  {utf8_char_ret}{v80}`;

            if not u77[u78] then
                u77[u78] = true;
                task.spawn(function() -- Line: 515
                    -- upvalues: MarketplaceService (ref), u78 (copy), u76 (ref), u77 (ref)
                    local success, result = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u78, Enum.InfoType.Product);

                    if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                        u76[u78] = result.PriceInRobux;

                        return;
                    end;

                    u77[u78] = nil;
                end);
            end;
        end;

        TextButton2.Activated:Connect(function() -- Line: 525
            -- upvalues: ReplicatedStorage (ref), u75 (ref), CorePrompt (ref), MarketplaceService (ref), LocalPlayer (copy)
            local v81 = tonumber(ReplicatedStorage:GetAttribute("HeistShopRefreshId")) or 0;

            if v81 == 0 or u75 ~= true then
                return;
            end;

            CorePrompt.open();
            pcall(MarketplaceService.PromptProductPurchase, MarketplaceService, LocalPlayer, v81);
        end);
        local u82 = frame(u70, {
            Name = "Stock",
            Size = UDim2.fromScale(1, 1)
        });
        local Color3_fromRGB_ret13 = Color3.fromRGB(132, 142, 172);
        local v83 = frame(u70, {
            Name = "Tabs",
            Position = UDim2.fromOffset(232, 8),
            Size = UDim2.fromOffset(260, 44)
        });
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.Padding = UDim.new(0, 30);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = v83;

        local function u84() -- Line: 547
        end;

        local u85 = {};

        for i, v in { "Shop", "Tips" } do
            local TextButton3 = Instance.new("TextButton");
            TextButton3.Name = v .. "Tab";
            TextButton3.AutomaticSize = Enum.AutomaticSize.X;
            TextButton3.Size = UDim2.fromOffset(0, 44);
            TextButton3.BackgroundTransparency = 1;
            TextButton3.AutoButtonColor = false;
            TextButton3.FontFace = u68.font(Enum.FontWeight.Medium);
            TextButton3.TextSize = 30;
            TextButton3.TextColor3 = Color3_fromRGB_ret13;
            TextButton3.TextXAlignment = Enum.TextXAlignment.Left;
            TextButton3.Text = v;
            TextButton3.LayoutOrder = i;
            TextButton3.Parent = v83;
            frame(TextButton3, {
                Name = "Line",
                BackgroundTransparency = 0.1,
                Visible = false,
                BackgroundColor3 = Color3.fromRGB(200, 210, 230),
                Position = UDim2.new(0, 0, 1, 2),
                Size = UDim2.new(1, 0, 0, 2)
            });
            TextButton3.MouseEnter:Connect(function() -- Line: 563
                -- upvalues: u69 (ref), v (copy), TextButton3 (copy), Color3_fromRGB_ret2 (ref)
                if u69 ~= v then
                    TextButton3.TextColor3 = Color3_fromRGB_ret2;
                end;
            end);
            TextButton3.MouseLeave:Connect(function() -- Line: 568
                -- upvalues: u69 (ref), v (copy), TextButton3 (copy), Color3_fromRGB_ret13 (copy)
                if u69 ~= v then
                    TextButton3.TextColor3 = Color3_fromRGB_ret13;
                end;
            end);
            TextButton3.Activated:Connect(function() -- Line: 573
                -- upvalues: u69 (ref), v (copy), u84 (ref)
                if u69 ~= v then
                    u84(v);
                end;
            end);
            u85[v] = TextButton3;
        end;

        local function lightTabs() -- Line: 581
            -- upvalues: u85 (copy), u69 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret13 (copy)
            for i, v in u85 do
                local v86 = i == u69;
                local v87;

                if v86 then
                    v87 = Color3_fromRGB_ret;
                else
                    v87 = Color3_fromRGB_ret13;
                end;

                v.TextColor3 = v87;
                v.Selectable = not v86;
                local Line = v:FindFirstChild("Line");

                if Line then
                    Line.Visible = v86;
                end;
            end;
        end;

        lightTabs();
        local u88 = {
            ManagerKeycard = "Keycard",
            VaultCode = "VaultCode",
            DesertMap = "DesertMap"
        };
        local u89 = {
            RustysJournal = Vector3.new(0, 0, -1)
        };

        local function fitClose(p90: userdata) -- Line: 604
            -- upvalues: project (ref)
            local v91 = p90:FindFirstChildOfClass("ViewportFrame");
            local v92;

            if v91 then
                v92 = v91.CurrentCamera;
            else
                v92 = v91;
            end;

            if v91 then
                v91 = v91:FindFirstChildOfClass("Model");
            end;

            if not (v92 and (v91 and not p90:FindFirstChild("Drawing"))) then
                return;
            end;

            local Vector2_new_ret = Vector2.new(p90.Size.X.Offset, p90.Size.Y.Offset);
            local Position = v91:GetBoundingBox().Position;

            for i = 1, 3 do
                local _ = i;
                local v93 = 0;

                for _, descendant in v91:GetDescendants() do
                    if descendant:IsA("BasePart") and descendant.Transparency < 0.95 then
                        local v94 = descendant.Size / 2;
                        local v95 = descendant;

                        for _, v in { Vector3.new(-1, -1, -1), Vector3.new(1, -1, -1), Vector3.new(-1, 1, -1), Vector3.new(1, 1, -1), Vector3.new(-1, -1, 1), Vector3.new(1, -1, 1), Vector3.new(-1, 1, 1), Vector3.new(1, 1, 1) } do
                            local v96 = project(v92, Vector2_new_ret, v95.CFrame:PointToWorldSpace(v94 * v));
                            local v97 = math.abs(v96.X - Vector2_new_ret.X / 2) / (Vector2_new_ret.X / 2);
                            local v98 = math.abs(v96.Y - Vector2_new_ret.Y / 2) / (Vector2_new_ret.Y / 2);
                            v93 = math.max(v93, v97, v98);
                        end;
                    end;
                end;

                if v93 <= 0 or math.abs(v93 - 0.74) < 0.03 then
                    break;
                end;

                v92.CFrame = CFrame.lookAt(Position + (v92.CFrame.Position - Position) * (v93 / 0.74), Position, v92.CFrame.UpVector);
            end;
        end;

        local u103 = HeistTips.new(u68, u70, {
            draw = function(p99: userdata, p100: string) -- Line: 631, Name: tipPicture
                -- upvalues: mallModelPicture (ref), mallPicture (ref), itemModelPicture (ref), u89 (copy), fitClose (copy), u88 (copy), itemPicture (ref)
                local Offset = p99.Size.X.Offset;
                local Offset2 = p99.Size.Y.Offset;

                if p100 == "Mall" then
                    if not mallModelPicture(p99) then
                        mallPicture(p99, (math.min(Offset / 206, Offset2 / 150)));
                    end;
                else
                    if itemModelPicture(p99, p100, u89[p100]) then
                        fitClose(p99);

                        return;
                    end;

                    if u88[p100] then
                        local v101 = u88[p100];
                        local v102 = math.min(Offset, Offset2) * 0.92;
                        itemPicture(p99, v101, (math.floor(v102)));
                    end;
                end;
            end,

            up = u85.Shop,
            back = TextButton
        });
        local u104 = {};
        local u105 = nil;
        local u106 = false;
        local u107 = {};

        local function boughtKey(p108) -- Line: 651
            -- upvalues: u105 (ref)
            return `{u105}:{p108.id}`;
        end;

        local function onBoard(p109) -- Line: 656
            -- upvalues: Heists (ref)
            local v110;

            if p109.kind == "Pin" and (type(p109.heist) == "string" and type(p109.piece) == "string") then
                v110 = Heists.pinned(p109.heist, p109.piece);
            else
                v110 = false;
            end;

            return v110;
        end;

        local u111 = {};
        local u112 = nil;

        local function blockedBy(p113) -- Line: 667
            -- upvalues: u112 (ref), u105 (ref), u111 (ref), LocalPlayer (copy)
            local v114;

            if u112 == nil or u112 ~= u105 then
                v114 = nil;
            else
                v114 = u111[p113.id];
            end;

            return (tonumber(LocalPlayer:GetAttribute("Cash")) or 0) < (tonumber(p113.price) or 0) or v114 ~= nil, v114;
        end;

        local function refresh() -- Line: 676
            -- upvalues: LocalPlayer (copy), u71 (copy), Format (ref), u104 (copy), Heists (ref), u107 (copy), u105 (ref), u112 (ref), u111 (ref), u106 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret5 (ref)
            local v115 = tonumber(LocalPlayer:GetAttribute("Cash")) or 0;
            u71.Text = Format.money(v115);

            for _, v in u104 do
                local offer = v.offer;
                local v116;

                if offer.kind == "Pin" and (type(offer.heist) == "string" and type(offer.piece) == "string") then
                    v116 = Heists.pinned(offer.heist, offer.piece);
                else
                    v116 = false;
                end;

                local v117 = u107[`{u105}:{v.offer.id}`] == true;
                local offer2 = v.offer;
                local v118;

                if u112 == nil or u112 ~= u105 then
                    v118 = nil;
                else
                    v118 = u111[offer2.id];
                end;

                local v119 = ((tonumber(LocalPlayer:GetAttribute("Cash")) or 0) < (tonumber(offer2.price) or 0) or v118 ~= nil) and not (v116 or v117);
                v.buy.Text = v116 and "ON THE BOARD" or (v117 and "BOUGHT" or (u106 and "..." or "BUY"));
                local v120;

                if v116 or (v117 or v119) then
                    v120 = Color3_fromRGB_ret9;
                else
                    v120 = Color3_fromRGB_ret8;
                end;

                v.buy.BackgroundColor3 = v120;
                local v121;

                if v119 then
                    v121 = Color3_fromRGB_ret10;
                else
                    v121 = Color3_fromRGB_ret;
                end;

                v.buy.TextColor3 = v121;
                v.buy.AutoButtonColor = not (v116 or (v117 or (u106 or v119)));
                local price = v.price;
                local v122;

                if v116 or (v117 or v115 >= (tonumber(v.offer.price) or 0)) then
                    v122 = Color3_fromRGB_ret5;
                else
                    v122 = Color3_fromRGB_ret4;
                end;

                price.TextColor3 = v122;

                if not (v119 and (v118 ~= "Bought already." and v118 ~= "It\'s up on the heist board already.")) then
                    v118 = nil;
                end;

                if v118 then
                    if v.status.Text == "" or v.auto then
                        v.status.Text = v118;
                        v.status.TextColor3 = Color3_fromRGB_ret4;
                        v.auto = true;
                    end;
                elseif v.auto then
                    v.status.Text = "";
                    v.auto = false;
                end;
            end;
        end;

        local u123 = false;
        local u124 = false;
        local u125 = 0;

        local function askCheck() -- Line: 707
            -- upvalues: u70 (copy), u105 (ref), u69 (ref), u123 (ref), u124 (ref), u125 (ref), HeistShop (ref), u111 (ref), u112 (ref), refresh (copy), askCheck (copy)
            if not (u70.Visible and (u105 and u69 == "Shop")) then
                return;
            end;

            if u123 then
                u124 = true;

                return;
            end;

            u123 = true;
            u125 = os.clock();
            local v126 = u105;
            local v127, v128, v129 = pcall(HeistShop.InvokeServer, HeistShop, "Check", v126);
            u123 = false;

            if v127 and (v128 == true and (type(v129) == "table" and u105 == v126)) then
                local v130 = {};

                for i, v in v129 do
                    if type(i) == "string" and type(v) == "string" then
                        v130[i] = v;
                    end;
                end;

                u111 = v130;
                u112 = v126;
            end;

            refresh();

            if u124 then
                u124 = false;
                task.delay(0.3, askCheck);
            end;
        end;

        local u131 = false;

        local function askSoon() -- Line: 737
            -- upvalues: u131 (ref), askCheck (copy)
            if u131 then
                return;
            end;

            u131 = true;
            task.delay(0.3, function() -- Line: 742
                -- upvalues: u131 (ref), askCheck (ref)
                u131 = false;
                askCheck();
            end);
        end;

        LocalPlayer.AttributeChanged:Connect(function(p132) -- Line: 748
            -- upvalues: u70 (copy), u131 (ref), askCheck (copy)
            if u70.Visible and (p132 == "Level" or (p132:sub(1, 5) == "Shop_" or p132:sub(1, 8) == "Forever_")) then
                if u131 then
                    return;
                end;

                u131 = true;
                task.delay(0.3, function() -- Line: 742
                    -- upvalues: u131 (ref), askCheck (ref)
                    u131 = false;
                    askCheck();
                end);
            end;
        end);

        local function buyOffer(p133: table) -- Line: 754
            -- upvalues: u106 (ref), u105 (ref), Heists (ref), u107 (copy), u112 (ref), u111 (ref), LocalPlayer (copy), refresh (copy), HeistShop (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), u131 (ref), askCheck (copy)
            if not u106 and u105 then
                local offer = p133.offer;
                local v134;

                if offer.kind == "Pin" and (type(offer.heist) == "string" and type(offer.piece) == "string") then
                    v134 = Heists.pinned(offer.heist, offer.piece);
                else
                    v134 = false;
                end;

                if not (v134 or u107[`{u105}:{p133.offer.id}`]) then
                    local offer2 = p133.offer;
                    local v135;

                    if u112 == nil or u112 ~= u105 then
                        v135 = nil;
                    else
                        v135 = u111[offer2.id];
                    end;

                    if (tonumber(LocalPlayer:GetAttribute("Cash")) or 0) >= (tonumber(offer2.price) or 0) and v135 == nil then
                        u106 = true;
                        p133.status.Text = "";
                        refresh();
                        local v136 = `{u105}:{p133.offer.id}`;
                        local v137, v138, v139 = pcall(HeistShop.InvokeServer, HeistShop, "Buy", u105, p133.offer.id);
                        u106 = false;

                        if v137 and v138 then
                            u107[v136] = true;
                        end;

                        if p133.buy.Parent then
                            p133.auto = false;
                            p133.status.Text = (not v137 or type(v139) ~= "string") and "" or v139;
                            local v140;

                            if v137 and v138 then
                                v140 = Color3_fromRGB_ret3;
                            else
                                v140 = Color3_fromRGB_ret4;
                            end;

                            p133.status.TextColor3 = v140;
                        end;

                        refresh();

                        if u131 then
                            return;
                        end;

                        u131 = true;
                        task.delay(0.3, function() -- Line: 742
                            -- upvalues: u131 (ref), askCheck (ref)
                            u131 = false;
                            askCheck();
                        end);
                    end;
                end;
            end;
        end;

        local function picture(p141: userdata, p142: any) -- Line: 776
            -- upvalues: mallModelPicture (ref), mallPicture (ref), previewPicture (ref), u68 (copy), itemModelPicture (ref), itemPicture (ref)
            local Offset = p141.Size.X.Offset;
            local Offset2 = p141.Size.Y.Offset;

            if p142.id == "Mall" then
                if not mallModelPicture(p141) then
                    mallPicture(p141, (math.min(Offset / 206, Offset2 / 150)));
                end;
            else
                if p142.kind == "Deal" then
                    local v143;

                    if u68.showTurn then
                        v143 = u68.showTurn[p142.id];
                    else
                        v143 = nil;
                    end;

                    previewPicture(p141, p142.id, v143);

                    return;
                end;

                if type(p142.template) ~= "string" or not itemModelPicture(p141, p142.template) then
                    local id = p142.id;
                    local v144 = math.min(Offset, Offset2) * 0.92;
                    itemPicture(p141, id, (math.floor(v144)));
                end;
            end;
        end;

        local function makeCard(p145: any, p146: boolean, p147: number, p148: number, p149: number, p150: number) -- Line: 789
            -- upvalues: u4 (ref), frame (copy), u82 (copy), Color3_fromRGB_ret6 (ref), corner (copy), stroke (copy), Color3_fromRGB_ret7 (ref), picture (copy), label (copy), Color3_fromRGB_ret (ref), u68 (copy), Color3_fromRGB_ret11 (ref), Format (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret2 (ref), buyOffer (copy)
            local v151 = u4[p145.rarity] or u4.Common;
            local v152 = frame(u82, {
                BackgroundTransparency = 0,
                Name = tostring(p145.id),
                Position = UDim2.fromOffset(p147, p148),
                Size = UDim2.fromOffset(p149, p150),
                BackgroundColor3 = Color3_fromRGB_ret6
            });
            corner(v152, 10);
            stroke(v152, v151, 2, 0.35);
            local v153;

            if p146 then
                v153 = frame(v152, {
                    Name = "Art",
                    BackgroundTransparency = 0,
                    ClipsDescendants = true,
                    Position = UDim2.fromOffset(16, 16),
                    Size = UDim2.fromOffset(p149 - 32, 380),
                    BackgroundColor3 = Color3_fromRGB_ret7
                });
            else
                v153 = frame(v152, {
                    Name = "Art",
                    BackgroundTransparency = 0,
                    ClipsDescendants = true,
                    Position = UDim2.fromOffset(12, 12),
                    Size = UDim2.fromOffset(p150 - 24, p150 - 24),
                    BackgroundColor3 = Color3_fromRGB_ret7
                });
            end;

            corner(v153, 8);
            picture(v153, p145);
            local v154 = p146 and 22 or p150 + 4;
            local v155 = p146 and 410 or 16;
            local v156 = p146 and 42 or 30;
            local v157 = tostring(p145.name);
            local v158 = {
                Position = UDim2.fromOffset(v154, v155)
            };
            local v159;

            if p146 then
                v159 = p149 - v154 - 280;
            else
                v159 = p149 - v154 - 16;
            end;

            v158.Size = UDim2.fromOffset(v159, v156 + 6);
            v158.FontFace = u68.font(Enum.FontWeight.Bold);
            v158.TextTruncate = Enum.TextTruncate.AtEnd;
            label(v152, v157, v156, Color3_fromRGB_ret, v158);
            local v160;

            if p145.kind == "Deal" then
                v160 = `-{p145.off}%`;
            else
                v160 = string.upper((tostring(p145.rarity)));
            end;

            local v161 = label(v152, v160, p146 and 21 or 18, Color3_fromRGB_ret11, {
                BackgroundTransparency = 0,
                Position = UDim2.fromOffset(v154, v155 + v156 + 12),
                Size = UDim2.fromOffset(0, p146 and 32 or 26),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundColor3 = v151,
                TextXAlignment = Enum.TextXAlignment.Center,
                FontFace = u68.font(Enum.FontWeight.Bold)
            });
            corner(v161, 4);
            local UIPadding = Instance.new("UIPadding");
            UIPadding.PaddingLeft = UDim.new(0, 10);
            UIPadding.PaddingRight = UDim.new(0, 10);
            UIPadding.Parent = v161;
            local v162 = p146 and 42 or 30;
            local v163 = Format.money(tonumber(p145.price) or 0);

            if p145.was then
                v163 = `<s><font color="#7C869A" size="{math.floor(v162 * 0.62)}">{Format.money(tonumber(p145.was) or 0)}</font></s>  {v163}`;
            end;

            local v164;

            if p146 then
                v164 = {
                    RichText = true,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -22, 0, v155),
                    Size = UDim2.fromOffset(260, v162 + 6),
                    TextXAlignment = Enum.TextXAlignment.Right,
                    FontFace = u68.font(Enum.FontWeight.Bold)
                };
            else
                v164 = {
                    RichText = true,
                    Position = UDim2.fromOffset(v154, v155 + v156 + 48),
                    Size = UDim2.fromOffset(p149 - v154 - 16, v162 + 6),
                    FontFace = u68.font(Enum.FontWeight.Bold)
                };
            end;

            local v165 = label(v152, v163, v162, Color3_fromRGB_ret5, v164);
            local TextButton3 = Instance.new("TextButton");
            TextButton3.Name = "Buy";
            TextButton3.AnchorPoint = Vector2.new(1, 1);
            local v166;

            if p146 then
                v166 = UDim2.new(1, -22, 1, -22);
            else
                v166 = UDim2.new(1, -14, 1, -14);
            end;

            TextButton3.Position = v166;
            local v167;

            if p146 then
                v167 = UDim2.fromOffset(230, 62);
            else
                v167 = UDim2.fromOffset(176, 48);
            end;

            TextButton3.Size = v167;
            TextButton3.BackgroundColor3 = Color3_fromRGB_ret8;
            TextButton3.FontFace = u68.font(Enum.FontWeight.Bold);
            TextButton3.TextSize = p146 and 30 or 24;
            TextButton3.TextColor3 = Color3_fromRGB_ret;
            TextButton3.Text = "BUY";
            TextButton3.Parent = v152;
            corner(TextButton3, 6);
            local v168 = {
                TextWrapped = true,
                AnchorPoint = Vector2.new(0, 1)
            };
            local v169;

            if p146 then
                v169 = UDim2.new(0, v154, 1, -24);
            else
                v169 = UDim2.new(0, v154, 1, -14);
            end;

            v168.Position = v169;
            v168.Size = UDim2.new(1, -v154 - (p146 and 270 or 200), 0, 44);
            v168.TextYAlignment = Enum.TextYAlignment.Bottom;
            local u170 = {
                offer = p145,
                buy = TextButton3,
                price = v165,
                status = label(v152, "", p146 and 22 or 18, Color3_fromRGB_ret2, v168)
            };
            TextButton3.Activated:Connect(function() -- Line: 853
                -- upvalues: buyOffer (ref), u170 (copy)
                buyOffer(u170);
            end);

            return u170;
        end;

        local function render() -- Line: 860
            -- upvalues: ReplicatedStorage (ref), HttpService (ref), u105 (ref), u24 (ref), u104 (copy), u82 (copy), makeCard (copy), TextButton (copy), u85 (copy), askCheck (copy), refreshLook (copy), TextButton2 (copy), refresh (copy), u68 (copy)
            local Attribute = ReplicatedStorage:GetAttribute("HeistShopStock");
            local success, result = pcall(function() -- Line: 862
                -- upvalues: HttpService (ref), Attribute (copy)
                return HttpService:JSONDecode(type(Attribute) ~= "string" and "[]" or Attribute);
            end);
            local v171 = (not success or type(result) ~= "table") and {} or result;
            u105 = tonumber(ReplicatedStorage:GetAttribute("HeistShopSlot"));
            table.clear(u24);
            table.clear(u104);
            u82:ClearAllChildren();

            for i, v in v171 do
                if type(v) == "table" then
                    if i == 1 then
                        local v172 = makeCard(v, true, 24, 66, 588, 622);
                        table.insert(u104, v172);
                    elseif i <= 4 then
                        local v173 = makeCard(v, false, 628, 66 + (i - 2) * 212, 568, 197);
                        table.insert(u104, v173);
                    end;
                end;
            end;

            local v174;

            if u104[1] then
                v174 = u104[1].buy;
            else
                v174 = nil;
            end;

            local v175 = {};

            for i = 2, #u104 do
                table.insert(v175, u104[i].buy);
                local _ = i;
            end;

            if v174 then
                v174.NextSelectionRight = v175[1] or v174;
                v174.NextSelectionLeft = v174;
                v174.NextSelectionDown = v174;
                v174.NextSelectionUp = TextButton;
            end;

            for i, v in v175 do
                v.NextSelectionUp = v175[i - 1] or TextButton;
                v.NextSelectionDown = v175[i + 1] or v;
                v.NextSelectionLeft = v174 or v;
                v.NextSelectionRight = v;
            end;

            TextButton.NextSelectionDown = v175[1] or (v174 or TextButton);
            TextButton.NextSelectionLeft = u85.Tips;
            local Tips = u85.Tips;
            Tips.NextSelectionDown = v174 or (v175[1] or Tips);
            Tips.NextSelectionRight = TextButton;
            Tips.NextSelectionLeft = Tips;
            Tips.NextSelectionUp = Tips;
            task.spawn(askCheck);
            refreshLook();

            if TextButton2.Visible then
                TextButton2.NextSelectionDown = v175[1] or (v174 or TextButton2);
                TextButton2.NextSelectionRight = TextButton;
                TextButton2.NextSelectionLeft = Tips;
                TextButton2.NextSelectionUp = TextButton2;
                TextButton.NextSelectionLeft = TextButton2;
                Tips.NextSelectionRight = TextButton2;

                if v174 then
                    v174.NextSelectionUp = TextButton2;
                end;
            end;

            refresh();
            u68.reselect();
        end;

        local function tick() -- Line: 928
            -- upvalues: ReplicatedStorage (ref), u74 (copy)
            local v176 = tonumber(ReplicatedStorage:GetAttribute("HeistShopEnds"));
            local v177;

            if v176 then
                local v178 = v176 - workspace:GetServerTimeNow();
                local math_ceil_ret = math.ceil(v178);
                v177 = math.max(0, math_ceil_ret);
            else
                v177 = 0;
            end;

            u74.Text = string.format("%d:%02d", v177 // 60, v177 % 60);
        end;

        local u179 = 0;
        RunService.RenderStepped:Connect(function(p180) -- Line: 935
            -- upvalues: u70 (copy), u24 (ref), u179 (ref)
            if not u70.Visible or #u24 == 0 then
                return;
            end;

            u179 = u179 + p180 * 0.6;

            for _, v in u24 do
                if v.Parent then
                    v:PivotTo(CFrame.Angles(0.3141592653589793, 0, 0) * CFrame.Angles(0, u179, 0));
                end;
            end;
        end);
        task.spawn(function() -- Line: 946
            -- upvalues: u70 (copy), tick (copy), refresh (copy), refreshLook (copy), u69 (ref), u125 (ref), askCheck (copy)
            while true do
                if u70.Visible then
                    tick();
                    refresh();
                    refreshLook();

                    if u69 == "Shop" and os.clock() - u125 > 3 then
                        task.spawn(askCheck);
                    end;
                end;

                task.wait(0.25);
            end;
        end);
        ReplicatedStorage:GetAttributeChangedSignal("HeistShopSlot"):Connect(function() -- Line: 960
            -- upvalues: u70 (copy), u69 (ref), render (copy)
            if u70.Visible and u69 == "Shop" then
                render();
            end;
        end);

        local function showView() -- Line: 967
            -- upvalues: u69 (ref), u82 (copy), u72 (copy), u103 (copy), lightTabs (copy), refreshLook (copy), render (copy), tick (copy), TextButton (copy), u85 (copy), u68 (copy)
            local v181 = u69 == "Shop";
            u82.Visible = v181;
            u72.Visible = v181;
            u103.view.Visible = not v181;
            lightTabs();
            refreshLook();

            if v181 then
                render();
                tick();

                return;
            end;

            TextButton.NextSelectionLeft = u85.Shop;
            TextButton.NextSelectionDown = u103.startButton() or TextButton;
            u85.Shop.NextSelectionRight = TextButton;
            u85.Shop.NextSelectionLeft = u85.Shop;
            u85.Shop.NextSelectionUp = u85.Shop;
            u103.open();
            u68.reselect();
        end;

        local function _(p182: string) -- Line: 988
            -- upvalues: u69 (ref), showView (copy)
            u69 = p182;
            showView();
        end;

        ReplicatedStorage.AttributeChanged:Connect(function(p183) -- Line: 992
            -- upvalues: u70 (copy), Heists (ref), refresh (copy)
            if u70.Visible and p183:sub(1, #Heists.PIN_PREFIX) == Heists.PIN_PREFIX then
                refresh();
            end;
        end);

        return {
            screen = u70,

            open = function() -- Line: 1000, Name: open
                -- upvalues: showView (copy)
                showView();
            end,

            close = function() -- Line: 1003, Name: close
            end,

            startButton = function() -- Line: 1004, Name: startButton
                -- upvalues: u69 (ref), u103 (copy), TextButton (copy), u104 (copy)
                if u69 == "Tips" then
                    return u103.startButton() or TextButton;
                end;

                local v184 = u104[1];

                if v184 then
                    return v184.buy;
                end;

                return TextButton;
            end
        };
    end
};