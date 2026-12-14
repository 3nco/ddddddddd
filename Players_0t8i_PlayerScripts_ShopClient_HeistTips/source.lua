-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Format = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Format"));
local HeistTips = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("HeistTips");

local function rgb(p1: number, p2: number, p3: number) -- Line: 20
    return Color3.fromRGB(p1, p2, p3);
end;

local Color3_fromRGB_ret = Color3.fromRGB(236, 240, 246);
local Color3_fromRGB_ret2 = Color3.fromRGB(186, 196, 214);
local Color3_fromRGB_ret3 = Color3.fromRGB(110, 230, 120);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 110, 100);
local Color3_fromRGB_ret5 = Color3.fromRGB(232, 208, 150);
local Color3_fromRGB_ret6 = Color3.fromRGB(22, 28, 48);
local Color3_fromRGB_ret7 = Color3.fromRGB(24, 30, 52);
local Color3_fromRGB_ret8 = Color3.fromRGB(32, 40, 66);
local Color3_fromRGB_ret9 = Color3.fromRGB(10, 14, 30);
local Color3_fromRGB_ret10 = Color3.fromRGB(46, 140, 70);
local Color3_fromRGB_ret11 = Color3.fromRGB(64, 72, 84);
local Color3_fromRGB_ret12 = Color3.fromRGB(150, 156, 170);
local Color3_fromRGB_ret13 = Color3.fromRGB(24, 26, 32);
local Color3_fromRGB_ret14 = Color3.fromRGB(214, 104, 92);
local Color3_fromRGB_ret15 = Color3.fromRGB(232, 208, 150);
local Color3_fromRGB_ret16 = Color3.fromRGB(42, 50, 76);

return {
    new = function(u4: any, p5: userdata, u6: table) -- Line: 54, Name: new
        -- upvalues: Players (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret12 (copy), Format (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret8 (copy), HeistTips (copy)
        local frame = u4.frame;
        local label = u4.label;
        local corner = u4.corner;
        local stroke = u4.stroke;
        local LocalPlayer = Players.LocalPlayer;
        local u7 = frame(p5, {
            Name = "Tips",
            Visible = false,
            Size = UDim2.fromScale(1, 1)
        });
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "List";
        ScrollingFrame.Position = UDim2.fromOffset(24, 66);
        ScrollingFrame.Size = UDim2.fromOffset(588, 622);
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollBarThickness = 6;
        ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(200, 210, 230);
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.CanvasSize = UDim2.new();
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.Selectable = false;
        ScrollingFrame.Parent = u7;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.Padding = UDim.new(0, 6);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = ScrollingFrame;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingTop = UDim.new(0, 2);
        UIPadding.PaddingLeft = UDim.new(0, 2);
        UIPadding.Parent = ScrollingFrame;
        local u8 = frame(u7, {
            Name = "Tip",
            BackgroundTransparency = 0,
            Position = UDim2.fromOffset(628, 66),
            Size = UDim2.fromOffset(568, 622),
            BackgroundColor3 = Color3_fromRGB_ret6
        });
        corner(u8, 10);
        stroke(u8, Color3_fromRGB_ret2, 2, 0.6);
        local u9 = frame(u8, {
            Name = "Art",
            BackgroundTransparency = 0,
            ClipsDescendants = true,
            Position = UDim2.fromOffset(16, 16),
            Size = UDim2.fromOffset(536, 228),
            BackgroundColor3 = Color3_fromRGB_ret9
        });
        corner(u9, 8);
        local u10 = label(u8, "", 38, Color3_fromRGB_ret, {
            Position = UDim2.fromOffset(24, 256),
            Size = UDim2.fromOffset(520, 44),
            FontFace = u4.font(Enum.FontWeight.Bold),
            TextTruncate = Enum.TextTruncate.AtEnd
        });
        local u11 = label(u8, "", 20, Color3_fromRGB_ret13, {
            BackgroundTransparency = 0,
            Position = UDim2.fromOffset(24, 306),
            Size = UDim2.fromOffset(0, 30),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Color3_fromRGB_ret2,
            TextXAlignment = Enum.TextXAlignment.Center,
            FontFace = u4.font(Enum.FontWeight.Bold)
        });
        corner(u11, 4);
        local UIPadding2 = Instance.new("UIPadding");
        UIPadding2.PaddingLeft = UDim.new(0, 10);
        UIPadding2.PaddingRight = UDim.new(0, 10);
        UIPadding2.Parent = u11;
        local u12 = label(u8, "", 24, Color3_fromRGB_ret, {
            Name = "Words",
            TextWrapped = true,
            TextScaled = true,
            Position = UDim2.fromOffset(24, 352),
            Size = UDim2.fromOffset(520, 250),
            TextYAlignment = Enum.TextYAlignment.Top
        });
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint.MaxTextSize = 25;
        UITextSizeConstraint.MinTextSize = 14;
        UITextSizeConstraint.Parent = u12;
        local u13 = frame(u8, {
            Name = "Hidden",
            Position = UDim2.fromOffset(24, 358),
            Size = UDim2.fromOffset(520, 140)
        });

        for i, v in { 0.97, 0.9, 0.94, 0.72 } do
            corner(frame(u13, {
                BackgroundTransparency = 0,
                BackgroundColor3 = Color3_fromRGB_ret16,
                Position = UDim2.fromOffset(0, (i - 1) * 32),
                Size = UDim2.new(v, 0, 0, 16)
            }), 4);
        end;

        local u14 = label(u8, "", 42, Color3_fromRGB_ret5, {
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 24, 1, -26),
            Size = UDim2.fromOffset(240, 52),
            FontFace = u4.font(Enum.FontWeight.Bold)
        });
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Buy";
        TextButton.AnchorPoint = Vector2.new(1, 1);
        TextButton.Position = UDim2.new(1, -22, 1, -22);
        TextButton.Size = UDim2.fromOffset(230, 62);
        TextButton.BackgroundColor3 = Color3_fromRGB_ret10;
        TextButton.FontFace = u4.font(Enum.FontWeight.Bold);
        TextButton.TextSize = 30;
        TextButton.TextColor3 = Color3_fromRGB_ret;
        TextButton.Text = "BUY";
        TextButton.Parent = u8;
        corner(TextButton, 6);
        local u15 = label(u8, "", 20, Color3_fromRGB_ret4, {
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, -22, 1, -92),
            Size = UDim2.fromOffset(520, 26),
            TextXAlignment = Enum.TextXAlignment.Right
        });
        local u16 = {};
        local u17 = {};
        local u18 = {};
        local u19 = nil;
        local u20 = false;
        local u21 = false;

        local function knows(p22) -- Line: 144
            -- upvalues: LocalPlayer (copy)
            return LocalPlayer:GetAttribute("Tip_HeistTip" .. tostring(p22.id)) == true;
        end;

        local function level() -- Line: 147
            -- upvalues: LocalPlayer (copy)
            return tonumber(LocalPlayer:GetAttribute("Level")) or 0;
        end;

        local function cash() -- Line: 150
            -- upvalues: LocalPlayer (copy)
            return tonumber(LocalPlayer:GetAttribute("Cash")) or 0;
        end;

        local function pickedTip() -- Line: 153
            -- upvalues: u16 (ref), u19 (ref)
            for _, v in u16 do
                if v.id == u19 then
                    return v;
                end;
            end;

            return nil;
        end;

        local function blockedBy(p23) -- Line: 162
            -- upvalues: LocalPlayer (copy)
            if (tonumber(LocalPlayer:GetAttribute("Level")) or 0) < (tonumber(p23.level) or 0) then
                return true, `Reach level {p23.level} first.`;
            end;

            return (tonumber(LocalPlayer:GetAttribute("Cash")) or 0) < (tonumber(p23.price) or 0), nil;
        end;

        local function padlock(p24: userdata, p25: number, p26: number, p27) -- Line: 170
            -- upvalues: frame (copy), corner (copy), stroke (copy)
            local v28 = frame(p24, {
                Position = UDim2.fromOffset(p25 + 3, p26),
                Size = UDim2.fromOffset(10, 12)
            });
            corner(v28, 5);
            stroke(v28, p27, 2);
            frame(p24, {
                BackgroundTransparency = 0,
                BackgroundColor3 = p27,
                Position = UDim2.fromOffset(p25, p26 + 7),
                Size = UDim2.fromOffset(16, 12)
            });
        end;

        local function tick(p29: userdata, p30: number, p31: number) -- Line: 177
            -- upvalues: frame (copy), Color3_fromRGB_ret3 (ref), corner (copy)
            corner(frame(p29, {
                BackgroundTransparency = 0,
                Rotation = 45,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = Color3_fromRGB_ret3,
                Position = UDim2.fromOffset(p30 + 6, p31 + 15),
                Size = UDim2.fromOffset(12, 5)
            }), 2);
            corner(frame(p29, {
                BackgroundTransparency = 0,
                Rotation = -50,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = Color3_fromRGB_ret3,
                Position = UDim2.fromOffset(p30 + 17, p31 + 11),
                Size = UDim2.fromOffset(22, 5)
            }), 2);
        end;

        local function drawSide(p32: table) -- Line: 185
            -- upvalues: LocalPlayer (copy), tick (copy), padlock (copy), Color3_fromRGB_ret12 (ref), label (copy), u4 (copy), Format (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref), u19 (ref)
            p32.side:ClearAllChildren();
            local tip = p32.tip;

            if LocalPlayer:GetAttribute("Tip_HeistTip" .. tostring(tip.id)) == true then
                tick(p32.side, 92, 10);
            elseif (tonumber(LocalPlayer:GetAttribute("Level")) or 0) < (tonumber(tip.level) or 0) then
                padlock(p32.side, 0, 11, Color3_fromRGB_ret12);
                label(p32.side, `LEVEL {tip.level}`, 22, Color3_fromRGB_ret12, {
                    Position = UDim2.fromOffset(24, 0),
                    Size = UDim2.fromOffset(96, 40),
                    FontFace = u4.font(Enum.FontWeight.Bold)
                });
            else
                local side = p32.side;
                local v33 = Format.money(tonumber(tip.price) or 0);
                local v34;

                if (tonumber(LocalPlayer:GetAttribute("Cash")) or 0) < (tonumber(tip.price) or 0) then
                    v34 = Color3_fromRGB_ret4;
                else
                    v34 = Color3_fromRGB_ret5;
                end;

                label(side, v33, 24, v34, {
                    Size = UDim2.fromOffset(120, 40),
                    TextXAlignment = Enum.TextXAlignment.Right,
                    FontFace = u4.font(Enum.FontWeight.Bold)
                });
            end;

            local name = p32.name;
            local v35;

            if (tonumber(LocalPlayer:GetAttribute("Level")) or 0) < (tonumber(tip.level) or 0) and LocalPlayer:GetAttribute("Tip_HeistTip" .. tostring(tip.id)) ~= true then
                v35 = Color3_fromRGB_ret12;
            else
                v35 = Color3_fromRGB_ret;
            end;

            name.TextColor3 = v35;
            p32.edge.Transparency = tip.id == u19 and 0 or 1;
        end;

        local function paint() -- Line: 205
            -- upvalues: u18 (copy), drawSide (copy), u16 (ref), u19 (ref), u8 (copy), LocalPlayer (copy), u17 (copy), u11 (copy), Color3_fromRGB_ret14 (ref), Color3_fromRGB_ret2 (ref), u12 (copy), u13 (copy), u14 (copy), TextButton (copy), Format (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret5 (ref), u20 (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret (ref), u15 (copy)
            for _, v in u18 do
                drawSide(v);
            end;

            local v36 = nil;

            for _, v in u16 do
                if v.id == u19 then
                    v36 = v;
                    break;
                end;
            end;

            u8.Visible = v36 ~= nil;

            if not v36 then
                return;
            end;

            local v37 = LocalPlayer:GetAttribute("Tip_HeistTip" .. tostring(v36.id)) == true;
            local v38 = u17[v36.id];
            local v39 = (tonumber(LocalPlayer:GetAttribute("Level")) or 0) < (tonumber(v36.level) or 0);
            u11.Text = `LEVEL {v36.level}`;
            local v40;

            if v39 and not v37 then
                v40 = Color3_fromRGB_ret14;
            else
                v40 = Color3_fromRGB_ret2;
            end;

            u11.BackgroundColor3 = v40;
            local v41;

            if v37 then
                v41 = v38 ~= nil;
            else
                v41 = v37;
            end;

            u12.Visible = v41;
            u12.Text = v38 or "";
            local v42;

            if v37 then
                v42 = v38 ~= nil;
            else
                v42 = v37;
            end;

            u13.Visible = not v42;
            u14.Visible = not v37;
            TextButton.Visible = not v37;
            local v43, v44;

            if (tonumber(LocalPlayer:GetAttribute("Level")) or 0) < (tonumber(v36.level) or 0) then
                v43 = `Reach level {v36.level} first.`;
                v44 = true;
            else
                v44 = (tonumber(LocalPlayer:GetAttribute("Cash")) or 0) < (tonumber(v36.price) or 0);
                v43 = nil;
            end;

            u14.Text = Format.money(tonumber(v36.price) or 0);
            local v45;

            if (tonumber(LocalPlayer:GetAttribute("Cash")) or 0) < (tonumber(v36.price) or 0) then
                v45 = Color3_fromRGB_ret4;
            else
                v45 = Color3_fromRGB_ret5;
            end;

            u14.TextColor3 = v45;
            TextButton.Text = u20 and "..." or "BUY";
            local v46;

            if v44 then
                v46 = Color3_fromRGB_ret11;
            else
                v46 = Color3_fromRGB_ret10;
            end;

            TextButton.BackgroundColor3 = v46;
            local v47;

            if v44 then
                v47 = Color3_fromRGB_ret12;
            else
                v47 = Color3_fromRGB_ret;
            end;

            TextButton.TextColor3 = v47;
            TextButton.AutoButtonColor = not (v44 or u20);

            if v37 then
                u15.Text = "";
            elseif v43 and (u15.Text == "" or u15:GetAttribute("Auto")) then
                u15.Text = v43;
                u15.TextColor3 = Color3_fromRGB_ret4;
                u15:SetAttribute("Auto", true);
            elseif not v43 and u15:GetAttribute("Auto") then
                u15.Text = "";
                u15:SetAttribute("Auto", nil);
            end;

            for _, v in u18 do
                local v48;

                if TextButton.Visible then
                    v48 = TextButton;
                else
                    v48 = v.button;
                end;

                v.button.NextSelectionRight = v48;
            end;
        end;

        local function showPicked() -- Line: 247
            -- upvalues: u16 (ref), u19 (ref), u9 (copy), Color3_fromRGB_ret9 (ref), u10 (copy), u6 (copy), u15 (copy), u18 (copy), TextButton (copy), paint (copy)
            local v49 = nil;

            for _, v in u16 do
                if v.id == u19 then
                    v49 = v;
                    break;
                end;
            end;

            u9:ClearAllChildren();
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 8);
            UICorner.Parent = u9;
            u9.BackgroundColor3 = Color3_fromRGB_ret9;

            if v49 then
                u10.Text = tostring(v49.name);
                u6.draw(u9, (tostring(v49.picture)));
            end;

            u15.Text = "";
            u15:SetAttribute("Auto", nil);

            for _, v in u18 do
                if v.tip.id == u19 then
                    TextButton.NextSelectionLeft = v.button;
                end;
            end;

            paint();
        end;

        local function pick(p50: string) -- Line: 268
            -- upvalues: u19 (ref), showPicked (copy)
            if u19 == p50 then
                return;
            end;

            u19 = p50;
            showPicked();
        end;

        local function keepInView(p51: number) -- Line: 282
            -- upvalues: ScrollingFrame (copy)
            local Y = ScrollingFrame.AbsoluteWindowSize.Y;
            local v52 = Y / 622;
            local v53 = ((p51 - 1) * 68 + 2) * v52;
            local v54 = v53 + 62 * v52;
            local Y2 = ScrollingFrame.CanvasPosition.Y;

            if v53 - 2 < Y2 then
                Y2 = v53 - 2;
            elseif v54 + 4 > Y2 + Y then
                Y2 = v54 + 4 - Y;
            end;

            ScrollingFrame.CanvasPosition = Vector2.new(0, (math.max(0, Y2)));
        end;

        local function render() -- Line: 297
            -- upvalues: ScrollingFrame (copy), u18 (copy), u16 (ref), Color3_fromRGB_ret7 (ref), corner (copy), stroke (copy), Color3_fromRGB_ret15 (ref), frame (copy), Color3_fromRGB_ret9 (ref), u6 (copy), label (copy), Color3_fromRGB_ret (ref), u4 (copy), Color3_fromRGB_ret8 (ref), u19 (ref), showPicked (copy), keepInView (copy), TextButton (copy), LocalPlayer (copy)
            for _, child in ScrollingFrame:GetChildren() do
                if child:IsA("GuiButton") then
                    child:Destroy();
                end;
            end;

            table.clear(u18);

            for i, v in u16 do
                local TextButton2 = Instance.new("TextButton");
                TextButton2.Name = tostring(v.id);
                TextButton2.LayoutOrder = i;
                TextButton2.Size = UDim2.new(1, -10, 0, 62);
                TextButton2.BackgroundColor3 = Color3_fromRGB_ret7;
                TextButton2.AutoButtonColor = false;
                TextButton2.Text = "";
                TextButton2.Parent = ScrollingFrame;
                corner(TextButton2, 8);
                local v55 = stroke(TextButton2, Color3_fromRGB_ret15, 2);
                v55.Transparency = 1;
                local v56 = frame(TextButton2, {
                    Name = "Art",
                    BackgroundTransparency = 0,
                    ClipsDescendants = true,
                    Position = UDim2.fromOffset(6, 6),
                    Size = UDim2.fromOffset(50, 50),
                    BackgroundColor3 = Color3_fromRGB_ret9
                });
                corner(v56, 6);
                u6.draw(v56, (tostring(v.picture)));
                local v57 = {
                    tip = v,
                    button = TextButton2,
                    edge = v55,
                    name = label(TextButton2, tostring(v.name), 26, Color3_fromRGB_ret, {
                        Position = UDim2.fromOffset(68, 0),
                        Size = UDim2.new(1, -208, 1, 0),
                        FontFace = u4.font(Enum.FontWeight.Bold),
                        TextTruncate = Enum.TextTruncate.AtEnd
                    }),
                    side = frame(TextButton2, {
                        Name = "Side",
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.new(1, -14, 0.5, 0),
                        Size = UDim2.fromOffset(120, 40)
                    })
                };
                table.insert(u18, v57);
                TextButton2.MouseEnter:Connect(function() -- Line: 323
                    -- upvalues: TextButton2 (copy), Color3_fromRGB_ret8 (ref)
                    TextButton2.BackgroundColor3 = Color3_fromRGB_ret8;
                end);
                TextButton2.MouseLeave:Connect(function() -- Line: 326
                    -- upvalues: TextButton2 (copy), Color3_fromRGB_ret7 (ref)
                    TextButton2.BackgroundColor3 = Color3_fromRGB_ret7;
                end);
                TextButton2.Activated:Connect(function() -- Line: 329
                    -- upvalues: v (copy), u19 (ref), showPicked (ref)
                    local id = v.id;

                    if u19 == id then
                        return;
                    end;

                    u19 = id;
                    showPicked();
                end);
                TextButton2.SelectionGained:Connect(function() -- Line: 332
                    -- upvalues: v (copy), u19 (ref), showPicked (ref), keepInView (ref), i (copy)
                    local id = v.id;

                    if u19 ~= id then
                        u19 = id;
                        showPicked();
                    end;

                    keepInView(i);
                end);
            end;

            for i, v in u18 do
                local v58;

                if u18[i - 1] then
                    v58 = u18[i - 1].button;
                else
                    v58 = u6.up;
                end;

                v.button.NextSelectionUp = v58;
                local v59;

                if u18[i + 1] then
                    v59 = u18[i + 1].button;
                else
                    v59 = v.button;
                end;

                v.button.NextSelectionDown = v59;
                v.button.NextSelectionLeft = v.button;
            end;

            TextButton.NextSelectionUp = u6.back;
            TextButton.NextSelectionRight = TextButton;
            TextButton.NextSelectionDown = TextButton;

            if u18[1] then
                u6.up.NextSelectionDown = u18[1].button;
                u6.back.NextSelectionDown = u18[1].button;
            end;

            local v60;

            if u19 then
                local v61 = nil;

                for _, v in u16 do
                    if v.id == u19 then
                        v61 = v;
                        break;
                    end;
                end;

                if not v61 then
                    u19 = nil;

                    for i, v in u16 do
                        if LocalPlayer:GetAttribute("Tip_HeistTip" .. tostring(v.id)) ~= true and (tonumber(LocalPlayer:GetAttribute("Level")) or 0) >= (tonumber(v.level) or 0) then
                            u19 = v.id;
                            break;
                        end;
                    end;

                    v60 = u19;

                    if not v60 then
                        if u16[1] then
                            v60 = u16[1].id;
                        else
                            v60 = nil;
                        end;
                    end;

                    u19 = v60;
                end;
            else
                u19 = nil;

                for i, v in u16 do
                    if LocalPlayer:GetAttribute("Tip_HeistTip" .. tostring(v.id)) ~= true and (tonumber(LocalPlayer:GetAttribute("Level")) or 0) >= (tonumber(v.level) or 0) then
                        u19 = v.id;
                        break;
                    end;
                end;

                v60 = u19;

                if not v60 then
                    if u16[1] then
                        v60 = u16[1].id;
                    else
                        v60 = nil;
                    end;
                end;

                u19 = v60;
            end;

            showPicked();
            u4.reselect();
        end;

        local function ask() -- Line: 365
            -- upvalues: u21 (ref), HeistTips (ref), u17 (copy), u16 (ref), u7 (copy), render (copy)
            if u21 then
                return;
            end;

            u21 = true;
            local v62, v63, v64 = pcall(HeistTips.InvokeServer, HeistTips, "List");
            u21 = false;

            if not (v62 and (v63 == true and type(v64) == "table")) then
                return;
            end;

            local v65 = {};

            for _, v in v64 do
                if type(v) == "table" and (type(v.id) == "string" and type(v.name) == "string") then
                    table.insert(v65, v);

                    if type(v.text) == "string" then
                        u17[v.id] = v.text;
                    end;
                end;
            end;

            u16 = v65;

            if u7.Visible then
                render();
            end;
        end;

        TextButton.Activated:Connect(function() -- Line: 390, Name: buyPicked
            -- upvalues: u16 (ref), u19 (ref), u20 (ref), LocalPlayer (copy), u15 (copy), paint (copy), HeistTips (ref), u17 (copy), TextButton (copy), Color3_fromRGB_ret4 (ref)
            local v66 = nil;

            for _, v in u16 do
                if v.id == u19 then
                    v66 = v;
                    break;
                end;
            end;

            if not u20 and v66 and LocalPlayer:GetAttribute("Tip_HeistTip" .. tostring(v66.id)) ~= true then
                local v67;

                if (tonumber(LocalPlayer:GetAttribute("Level")) or 0) < (tonumber(v66.level) or 0) then
                    ("Reach level %* first."):format(v66.level);
                    v67 = true;
                else
                    v67 = (tonumber(LocalPlayer:GetAttribute("Cash")) or 0) < (tonumber(v66.price) or 0);
                end;

                if not v67 then
                    u20 = true;
                    u15.Text = "";
                    u15:SetAttribute("Auto", nil);
                    paint();
                    local v68, v69, v70 = pcall(HeistTips.InvokeServer, HeistTips, "Buy", v66.id);
                    u20 = false;

                    if v68 and (v69 == true and type(v70) == "string") then
                        u17[v66.id] = v70;
                    elseif TextButton.Parent then
                        u15.Text = (not v68 or type(v70) ~= "string") and "" or v70;
                        u15.TextColor3 = Color3_fromRGB_ret4;
                    end;

                    paint();
                end;
            end;
        end);
        LocalPlayer.AttributeChanged:Connect(function(p71) -- Line: 412
            -- upvalues: u7 (copy), paint (copy), LocalPlayer (copy), u17 (copy), ask (copy)
            if not u7.Visible then
                return;
            end;

            if p71 == "Cash" or p71 == "Level" then
                paint();

                return;
            end;

            if string.sub(p71, 1, 12) == "Tip_HeistTip" then
                local string_sub_ret = string.sub(p71, 13);

                if LocalPlayer:GetAttribute(p71) == true and u17[string_sub_ret] == nil then
                    task.spawn(ask);
                end;

                paint();
            end;
        end);

        return {
            view = u7,

            open = function() -- Line: 429, Name: open
                -- upvalues: u16 (ref), render (copy), ask (copy)
                if #u16 > 0 then
                    render();
                end;

                task.spawn(ask);
            end,

            startButton = function() -- Line: 435, Name: startButton
                -- upvalues: u18 (copy), u19 (ref)
                for _, v in u18 do
                    if v.tip.id == u19 then
                        return v.button;
                    end;
                end;

                if u18[1] then
                    return u18[1].button;
                end;

                return nil;
            end
        };
    end
};