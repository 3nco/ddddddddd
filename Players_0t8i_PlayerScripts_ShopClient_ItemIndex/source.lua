-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Format = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Format"));
local ItemIndex = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ItemIndex");

local function rgb(p1: number, p2: number, p3: number) -- Line: 25
    return Color3.fromRGB(p1, p2, p3);
end;

local Color3_fromRGB_ret = Color3.fromRGB(236, 240, 246);
local Color3_fromRGB_ret2 = Color3.fromRGB(186, 196, 214);
local Color3_fromRGB_ret3 = Color3.fromRGB(30, 30, 40);
local Color3_fromRGB_ret4 = Color3.fromRGB(20, 20, 28);
local Color3_fromRGB_ret5 = Color3.fromRGB(8, 8, 12);
local Color3_fromRGB_ret6 = Color3.fromRGB(120, 180, 255);
local Color3_fromRGB_ret7 = Color3.fromRGB(110, 230, 120);
local u4 = {
    Common = Color3.fromRGB(176, 182, 196),
    Uncommon = Color3.fromRGB(110, 214, 122),
    Rare = Color3.fromRGB(88, 160, 255),
    Epic = Color3.fromRGB(196, 112, 255),
    Legendary = Color3.fromRGB(255, 190, 56)
};
local Color3_fromRGB_ret8 = Color3.fromRGB(74, 20, 30);
local Color3_fromRGB_ret9 = Color3.fromRGB(16, 54, 40);
local Legendary = u4.Legendary;
local Color3_fromRGB_ret10 = Color3.fromRGB(96, 92, 112);
local Color3_fromRGB_ret11 = Color3.fromRGB(54, 42, 28);

return {
    new = function(u5: table) -- Line: 73, Name: new
        -- upvalues: Players (copy), ReplicatedStorage (copy), rgb (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u4 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), Legendary (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret6 (copy), Format (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret11 (copy), ItemIndex (copy), GuiService (copy)
        local frame = u5.frame;
        local label = u5.label;
        local corner = u5.corner;
        local stroke = u5.stroke;
        local LocalPlayer = Players.LocalPlayer;
        local ItemIcons = ReplicatedStorage:WaitForChild("ItemIcons", 10);
        local u6 = frame(u5.parent, {
            Name = "Index",
            BackgroundTransparency = 0,
            Visible = false,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        });
        u5.gradient(u6, Color3.fromRGB(34, 28, 52), rgb(14, 12, 24));
        local u7 = u5.closeButton(u6);
        u7.Activated:Connect(u5.close);
        label(u6, "Item Index", 30, Color3_fromRGB_ret, {
            Position = UDim2.fromOffset(24, 12),
            Size = UDim2.fromOffset(220, 38),
            FontFace = u5.font(Enum.FontWeight.Medium)
        }).TextYAlignment = Enum.TextYAlignment.Center;
        local u8 = label(u6, "", 24, Color3_fromRGB_ret2, {
            Position = UDim2.fromOffset(176, 12),
            Size = UDim2.fromOffset(120, 38),
            FontFace = u5.font(Enum.FontWeight.Medium)
        });
        local v9 = frame(u6, {
            BackgroundTransparency = 0,
            Position = UDim2.fromOffset(300, 25),
            Size = UDim2.new(1, -468, 0, 12),
            BackgroundColor3 = Color3.fromRGB(54, 50, 72)
        });
        corner(v9, 6);
        local u10 = frame(v9, {
            BackgroundTransparency = 0,
            Size = UDim2.fromScale(0, 1),
            BackgroundColor3 = u4.Legendary
        });
        corner(u10, 6);
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Back";
        TextButton.AnchorPoint = Vector2.new(1, 0);
        TextButton.Position = UDim2.new(1, -64, 0, 14);
        TextButton.Size = UDim2.fromOffset(80, 30);
        TextButton.BackgroundColor3 = Color3.fromRGB(54, 50, 72);
        TextButton.FontFace = u5.font(Enum.FontWeight.Bold);
        TextButton.TextSize = 18;
        TextButton.TextColor3 = Color3_fromRGB_ret;
        TextButton.Text = "< HOME";
        TextButton.Parent = u6;
        corner(TextButton, 4);
        stroke(TextButton, Color3.fromRGB(124, 118, 150), 1, 0.4);
        TextButton.Activated:Connect(u5.home);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "Grid";
        ScrollingFrame.Position = UDim2.fromOffset(24, 62);
        ScrollingFrame.Size = UDim2.new(1, -36, 1, -74);
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollBarThickness = 8;
        ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(200, 196, 220);
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.CanvasSize = UDim2.new();
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.Selectable = false;
        ScrollingFrame.Parent = u6;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.Padding = UDim.new(0, 14);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = ScrollingFrame;
        local u11 = frame(ScrollingFrame, {
            Name = "Cards",
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        });
        local UIGridLayout = Instance.new("UIGridLayout");
        UIGridLayout.CellSize = UDim2.fromOffset(152, 196);
        UIGridLayout.CellPadding = UDim2.fromOffset(14, 14);
        UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIGridLayout.Parent = u11;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingTop = UDim.new(0, 4);
        UIPadding.PaddingLeft = UDim.new(0, 4);
        UIPadding.PaddingRight = UDim.new(0, 14);
        UIPadding.PaddingBottom = UDim.new(0, 10);
        UIPadding.Parent = ScrollingFrame;
        local u12 = frame(ScrollingFrame, {
            Name = "Relics",
            LayoutOrder = 1,
            BackgroundTransparency = 0,
            Visible = false,
            Size = UDim2.new(1, 0, 0, 196),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        });
        corner(u12, 8);
        u5.gradient(u12, Color3_fromRGB_ret8, Color3_fromRGB_ret9, 0);
        stroke(u12, Legendary, 2, 0.35);
        local u13 = label(u12, "", 34, Color3_fromRGB_ret, {
            Position = UDim2.new(0, 18, 0.5, -30),
            Size = UDim2.fromOffset(124, 40),
            TextXAlignment = Enum.TextXAlignment.Center,
            FontFace = u5.font(Enum.FontWeight.Bold)
        });
        local v14 = frame(u12, {
            BackgroundTransparency = 0,
            Position = UDim2.new(0, 22, 0.5, 18),
            Size = UDim2.fromOffset(116, 10),
            BackgroundColor3 = Color3.fromRGB(36, 26, 36)
        });
        corner(v14, 5);
        local u15 = frame(v14, {
            BackgroundTransparency = 0,
            Size = UDim2.fromScale(0, 1),
            BackgroundColor3 = Legendary
        });
        corner(u15, 5);
        local u16 = frame(u12, {
            Name = "Strip",
            Position = UDim2.fromOffset(160, 10),
            Size = UDim2.new(1, -170, 0, 176)
        });
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout2.Padding = UDim.new(0, 14);
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Parent = u16;

        local function stage(p17: userdata, p18: string, p19: boolean) -- Line: 160
            -- upvalues: ItemIcons (copy), Color3_fromRGB_ret5 (ref)
            p17:ClearAllChildren();
            local v20 = ItemIcons and ItemIcons:FindFirstChild(p18);

            if not v20 then
                return;
            end;

            local v21 = v20:Clone();

            if not p19 then
                for _, descendant in v21:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Color = Color3_fromRGB_ret5;
                        descendant.Material = Enum.Material.SmoothPlastic;
                        descendant.Reflectance = 0;

                        if descendant:IsA("MeshPart") then
                            pcall(function() -- Line: 174
                                -- upvalues: descendant (copy)
                                descendant.TextureID = "";
                            end);
                        end;
                    elseif descendant:IsA("SpecialMesh") then
                        descendant.TextureId = "";
                    elseif descendant:IsA("Decal") or descendant:IsA("SurfaceAppearance") then
                        descendant:Destroy();
                    end;
                end;
            end;

            v21.Parent = p17;
            local BoundingBox, v22 = v21:GetBoundingBox();
            local math_max_ret = math.max(v22.Magnitude / 2, 0.3);
            local Rotation = v21.WorldPivot.Rotation;
            local Lid = v21:FindFirstChild("Lid", true);
            local v23 = Lid and (Lid:IsA("BasePart") and v21.WorldPivot:PointToObjectSpace(Lid.Position).Z < -0.1) and 1 or -1;
            local v24 = v21:GetAttribute("FrontAtPlusZ") and 1 or v23;
            local v25 = Rotation * Vector3.new(0.5, 0.55, v24).Unit;
            local Camera = Instance.new("Camera");
            Camera.FieldOfView = 30;
            Camera.CFrame = CFrame.lookAt(BoundingBox.Position + v25 * (math_max_ret / 0.2679491924311227 * 1.02), BoundingBox.Position, Rotation.UpVector);
            Camera.Parent = p17;
            p17.CurrentCamera = Camera;
        end;

        local u26 = {};
        local u27 = {};
        local u28 = {};
        local u29 = {};
        local u30 = {};
        local u31 = {};
        local u32 = {};

        local function makeRelic(p33: number, p34: table) -- Line: 224
            -- upvalues: frame (copy), u16 (copy), Color3_fromRGB_ret4 (ref), corner (copy), stroke (copy), Color3_fromRGB_ret10 (ref), label (copy), Color3_fromRGB_ret2 (ref), u5 (copy)
            local v35 = frame(u16, {
                BackgroundTransparency = 0,
                Name = p34.id,
                LayoutOrder = p33,
                Size = UDim2.fromOffset(152, 176),
                BackgroundColor3 = Color3_fromRGB_ret4
            });
            corner(v35, 6);
            local v36 = stroke(v35, Color3_fromRGB_ret10, 2, 0.3);
            local v37 = frame(v35, {
                BackgroundTransparency = 0,
                Position = UDim2.fromOffset(8, 8),
                Size = UDim2.new(1, -16, 0, 124),
                BackgroundColor3 = Color3_fromRGB_ret4
            });
            corner(v37, 4);
            local ViewportFrame = Instance.new("ViewportFrame");
            ViewportFrame.Size = UDim2.fromScale(1, 1);
            ViewportFrame.BackgroundTransparency = 1;
            ViewportFrame.Ambient = Color3.fromRGB(160, 160, 168);
            ViewportFrame.LightColor = Color3.fromRGB(255, 250, 240);
            ViewportFrame.LightDirection = Vector3.new(-0.4, -1, 0.5);
            ViewportFrame.Parent = v37;

            return {
                box = v35,
                window = v37,
                view = ViewportFrame,
                name = label(v35, p34.name, 17, Color3_fromRGB_ret2, {
                    TextWrapped = true,
                    TextTransparency = 0.4,
                    Position = UDim2.fromOffset(6, 136),
                    Size = UDim2.new(1, -12, 0, 34),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    FontFace = u5.font(Enum.FontWeight.Medium)
                }),
                edge = v36
            };
        end;

        local function rewardText(p38: table) -- Line: 248
            -- upvalues: Color3_fromRGB_ret6 (ref), Format (ref), Color3_fromRGB_ret7 (ref)
            local v39 = `<font color="#{Color3_fromRGB_ret6:ToHex()}">+{Format.commas(p38.xp)} XP</font>`;

            if p38.cash > 0 then
                return `{v39}  <font color="#{Color3_fromRGB_ret7:ToHex()}">{Format.money(p38.cash)}</font>`;
            end;

            return v39;
        end;

        local function makeCard(p40: number, p41: table) -- Line: 253
            -- upvalues: u4 (ref), Color3_fromRGB_ret3 (ref), u11 (copy), corner (copy), stroke (copy), frame (copy), label (copy), u5 (copy), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret (ref), rewardText (copy), Color3_fromRGB_ret2 (ref)
            local v42 = u4[p41.rarity] or u4.Common;
            local TextButton2 = Instance.new("TextButton");
            TextButton2.Name = p41.id;
            TextButton2.Text = "";
            TextButton2.AutoButtonColor = false;
            TextButton2.LayoutOrder = p40;
            TextButton2.BackgroundColor3 = Color3_fromRGB_ret3;
            TextButton2.Parent = u11;
            corner(TextButton2, 6);
            local u43 = stroke(TextButton2, v42, 2, 0.15);
            local v44 = frame(TextButton2, {
                BackgroundTransparency = 0,
                Size = UDim2.new(1, 0, 0, 24),
                BackgroundColor3 = v42
            });
            corner(v44, 6);
            frame(v44, {
                BackgroundTransparency = 0,
                Position = UDim2.new(0, 0, 1, -6),
                Size = UDim2.new(1, 0, 0, 6),
                BackgroundColor3 = v42
            });
            label(v44, string.upper(p41.rarity), 15, Color3.fromRGB(20, 18, 26), {
                Size = UDim2.fromScale(1, 1),
                TextXAlignment = Enum.TextXAlignment.Center,
                FontFace = u5.font(Enum.FontWeight.Bold)
            });
            local v45 = frame(TextButton2, {
                BackgroundTransparency = 0,
                Position = UDim2.fromOffset(8, 30),
                Size = UDim2.new(1, -16, 0, 104),
                BackgroundColor3 = Color3_fromRGB_ret4
            });
            corner(v45, 4);
            local ViewportFrame = Instance.new("ViewportFrame");
            ViewportFrame.Size = UDim2.fromScale(1, 1);
            ViewportFrame.BackgroundTransparency = 1;
            ViewportFrame.Ambient = Color3.fromRGB(160, 160, 168);
            ViewportFrame.LightColor = Color3.fromRGB(255, 250, 240);
            ViewportFrame.LightDirection = Vector3.new(-0.4, -1, 0.5);
            ViewportFrame.Parent = v45;
            local v46 = label(TextButton2, "???", 17, Color3_fromRGB_ret, {
                TextWrapped = true,
                Position = UDim2.fromOffset(6, 138),
                Size = UDim2.new(1, -12, 0, 34),
                TextXAlignment = Enum.TextXAlignment.Center,
                FontFace = u5.font(Enum.FontWeight.Medium)
            });
            local v47 = label(TextButton2, rewardText(p41), 15, Color3_fromRGB_ret2, {
                RichText = true,
                Position = UDim2.fromOffset(4, 172),
                Size = UDim2.new(1, -8, 0, 18),
                TextXAlignment = Enum.TextXAlignment.Center,
                FontFace = u5.font(Enum.FontWeight.Bold)
            });
            TextButton2.SelectionGained:Connect(function() -- Line: 297
                -- upvalues: u43 (copy)
                u43.Thickness = 3;
                u43.Transparency = 0;
            end);
            TextButton2.SelectionLost:Connect(function() -- Line: 301
                -- upvalues: u43 (copy)
                u43.Thickness = 2;
                u43.Transparency = 0.15;
            end);

            return {
                button = TextButton2,
                view = ViewportFrame,
                name = v46,
                reward = v47,
                edge = u43
            };
        end;

        ScrollingFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 310, Name: relink
            -- upvalues: u6 (copy), u5 (copy), u27 (copy), u26 (copy), TextButton (copy), u7 (copy)
            task.defer(function() -- Line: 311
                -- upvalues: u6 (ref), u5 (ref), u27 (ref), u26 (ref), TextButton (ref), u7 (ref)
                if u6.Visible and u5.linkGrid then
                    local v48 = {};

                    for _, v in u27 do
                        table.insert(v48, u26[v].button);
                    end;

                    u5.linkGrid(v48, TextButton);
                    TextButton.NextSelectionRight = u7;
                    u7.NextSelectionLeft = TextButton;
                    u7.NextSelectionDown = TextButton.NextSelectionDown;
                end;
            end);
        end);
        local u62 = {
            screen = u6,

            render = function() -- Line: 329, Name: render
                -- upvalues: u28 (copy), u26 (copy), u29 (ref), stage (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), u8 (copy), u10 (copy), u30 (copy), u31 (copy), u32 (ref), Color3_fromRGB_ret11 (ref), Legendary (ref), Color3_fromRGB_ret10 (ref), u12 (copy), u13 (copy), u15 (copy)
                local v49 = 0;

                for _, v in u28 do
                    local v50 = u26[v.id];
                    local v51 = u29[v.id] == true;

                    if v51 then
                        v49 = v49 + 1;
                    end;

                    if v50 and v50.found ~= v51 then
                        v50.found = v51;
                        stage(v50.view, v.id, v51);
                        v50.name.Text = not v51 and "???" or v.name;
                        local v52;

                        if v51 then
                            v52 = Color3_fromRGB_ret;
                        else
                            v52 = Color3_fromRGB_ret2;
                        end;

                        v50.name.TextColor3 = v52;
                        local v53;

                        if v51 then
                            v53 = Color3_fromRGB_ret3;
                        else
                            v53 = Color3_fromRGB_ret4;
                        end;

                        v50.button.BackgroundColor3 = v53;
                        v50.reward.TextTransparency = v51 and 0 or 0.45;
                    end;
                end;

                u8.Text = `{v49} / {#u28}`;
                u10.Size = UDim2.fromScale(#u28 <= 0 and 0 or v49 / #u28, 1);
                local v54 = 0;

                for _, v in u30 do
                    local v55 = u31[v.id];
                    local v56 = u32[v.id] == true;

                    if v56 then
                        v54 = v54 + 1;
                    end;

                    if v55 and v55.found ~= v56 then
                        v55.found = v56;
                        stage(v55.view, v.id, v56);
                        local v57;

                        if v56 then
                            v57 = Color3_fromRGB_ret;
                        else
                            v57 = Color3_fromRGB_ret2;
                        end;

                        v55.name.TextColor3 = v57;
                        v55.name.TextTransparency = v56 and 0 or 0.4;
                        local v58;

                        if v56 then
                            v58 = Color3_fromRGB_ret3;
                        else
                            v58 = Color3_fromRGB_ret4;
                        end;

                        v55.box.BackgroundColor3 = v58;
                        local v59;

                        if v56 then
                            v59 = Color3_fromRGB_ret11;
                        else
                            v59 = Color3_fromRGB_ret4;
                        end;

                        v55.window.BackgroundColor3 = v59;
                        local v60;

                        if v56 then
                            v60 = Legendary;
                        else
                            v60 = Color3_fromRGB_ret10;
                        end;

                        v55.edge.Color = v60;
                        v55.edge.Transparency = v56 and 0 or 0.3;
                    end;
                end;

                u12.Visible = #u30 > 0;
                u13.Text = `{v54} / {#u30}`;
                local v61;

                if #u30 > 0 and v54 == #u30 then
                    v61 = Legendary;
                else
                    v61 = Color3_fromRGB_ret;
                end;

                u13.TextColor3 = v61;
                u15.Size = UDim2.fromScale(#u30 <= 0 and 0 or v54 / #u30, 1);
            end
        };
        local u63 = false;

        local function fetch() -- Line: 375
            -- upvalues: u63 (ref), ItemIndex (ref), u28 (copy), u27 (copy), u26 (copy), makeCard (copy), u29 (ref), u30 (copy), u31 (copy), makeRelic (copy), u32 (ref), u62 (copy), u6 (copy), u5 (copy), TextButton (copy), u7 (copy), GuiService (ref)
            if u63 then
                return;
            end;

            u63 = true;
            local success, result = pcall(ItemIndex.InvokeServer, ItemIndex, "Get");
            u63 = false;

            if not success or type(result) ~= "table" then
                return;
            end;

            local v64 = #u28 == 0;

            if v64 and type(result.items) == "table" then
                for i, v in result.items do
                    if type(v) == "table" and type(v.id) == "string" then
                        table.insert(u28, v);
                        table.insert(u27, v.id);
                        u26[v.id] = makeCard(i, v);
                    end;
                end;
            end;

            u29 = type(result.found) ~= "table" and {} or result.found;

            if #u30 == 0 and type(result.relics) == "table" then
                for i, v in result.relics do
                    if type(v) == "table" and (type(v.id) == "string" and type(v.name) == "string") then
                        table.insert(u30, v);
                        u31[v.id] = makeRelic(i, v);
                    end;
                end;
            end;

            u32 = type(result.relicsFound) ~= "table" and {} or result.relicsFound;
            u62.render();
            task.defer(function() -- Line: 311
                -- upvalues: u6 (ref), u5 (ref), u27 (ref), u26 (ref), TextButton (ref), u7 (ref)
                if u6.Visible and u5.linkGrid then
                    local v65 = {};

                    for _, v in u27 do
                        table.insert(v65, u26[v].button);
                    end;

                    u5.linkGrid(v65, TextButton);
                    TextButton.NextSelectionRight = u7;
                    u7.NextSelectionLeft = TextButton;
                    u7.NextSelectionDown = TextButton.NextSelectionDown;
                end;
            end);

            if v64 and (u6.Visible and (GuiService.SelectedObject == TextButton and u27[1])) then
                GuiService.SelectedObject = u26[u27[1]].button;
            end;

            u5.reselect();
        end;

        function u62.open() -- Line: 415
            -- upvalues: ScrollingFrame (copy), u62 (copy), u6 (copy), u5 (copy), u27 (copy), u26 (copy), TextButton (copy), u7 (copy), fetch (copy)
            ScrollingFrame.CanvasPosition = Vector2.zero;
            u62.render();
            task.defer(function() -- Line: 311
                -- upvalues: u6 (ref), u5 (ref), u27 (ref), u26 (ref), TextButton (ref), u7 (ref)
                if u6.Visible and u5.linkGrid then
                    local v66 = {};

                    for _, v in u27 do
                        table.insert(v66, u26[v].button);
                    end;

                    u5.linkGrid(v66, TextButton);
                    TextButton.NextSelectionRight = u7;
                    u7.NextSelectionLeft = TextButton;
                    u7.NextSelectionDown = TextButton.NextSelectionDown;
                end;
            end);
            task.spawn(fetch);
        end;

        function u62.close() -- Line: 422
        end;

        function u62.startButton() -- Line: 424
            -- upvalues: u27 (copy), u26 (copy), TextButton (copy)
            local v67 = u27[1] and u26[u27[1]];

            if v67 then
                return v67.button;
            end;

            return TextButton;
        end;

        for _, v in { "IndexFound", "RelicsFound" } do
            LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 431
                -- upvalues: u6 (copy), fetch (copy)
                if u6.Visible then
                    task.spawn(fetch);
                end;
            end);
        end;

        return u62;
    end
};