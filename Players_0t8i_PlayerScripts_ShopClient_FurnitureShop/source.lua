-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local FurnitureCatalog = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("FurnitureCatalog"));
local Format = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Format"));
local Furniture = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Furniture");
local FurnitureModels = ReplicatedStorage:WaitForChild("FurnitureModels");

local function rgb(p1: number, p2: number, p3: number) -- Line: 36
    return Color3.fromRGB(p1, p2, p3);
end;

local Color3_fromRGB_ret = Color3.fromRGB(236, 240, 246);
local Color3_fromRGB_ret2 = Color3.fromRGB(186, 196, 214);
local Color3_fromRGB_ret3 = Color3.fromRGB(110, 230, 120);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 110, 100);
local Color3_fromRGB_ret5 = Color3.fromRGB(158, 193, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(30, 32, 36);
local Color3_fromRGB_ret7 = Color3.fromRGB(70, 72, 80);
local Color3_fromRGB_ret8 = Color3.fromRGB(150, 156, 170);
local Color3_fromRGB_ret9 = Color3.fromRGB(150, 38, 38);
local Color3_fromRGB_ret10 = Color3.fromRGB(64, 66, 72);
local Color3_fromRGB_ret11 = Color3.fromRGB(126, 88, 58);
local Color3_fromRGB_ret12 = Color3.fromRGB(200, 194, 184);

return {
    new = function(u4: table) -- Line: 71, Name: new
        -- upvalues: Players (copy), rgb (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), FurnitureCatalog (copy), FurnitureModels (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret12 (copy), ReplicatedStorage (copy), HttpService (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), Format (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret10 (copy), RunService (copy), Furniture (copy), Color3_fromRGB_ret4 (copy)
        local frame = u4.frame;
        local label = u4.label;
        local corner = u4.corner;
        local stroke = u4.stroke;
        local LocalPlayer = Players.LocalPlayer;
        local u5 = frame(u4.parent, {
            Name = "Furniture",
            BackgroundTransparency = 0,
            Visible = false,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        });
        u4.gradient(u5, Color3.fromRGB(44, 46, 50), rgb(20, 21, 24));
        local u6 = u4.closeButton(u5);
        u6.Activated:Connect(u4.close);
        local u7 = label(u5, "", 28, Color3_fromRGB_ret3, {
            Position = UDim2.fromOffset(22, 12),
            Size = UDim2.fromOffset(400, 34),
            FontFace = u4.font(Enum.FontWeight.Medium)
        });
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Back";
        TextButton.AnchorPoint = Vector2.new(1, 0);
        TextButton.Position = UDim2.new(1, -64, 0, 14);
        TextButton.Size = UDim2.fromOffset(80, 30);
        TextButton.BackgroundColor3 = Color3.fromRGB(54, 56, 62);
        TextButton.FontFace = u4.font(Enum.FontWeight.Bold);
        TextButton.TextSize = 18;
        TextButton.TextColor3 = Color3_fromRGB_ret;
        TextButton.Text = "< HOME";
        TextButton.Parent = u5;
        corner(TextButton, 4);
        stroke(TextButton, Color3.fromRGB(120, 124, 136), 1, 0.4);

        local function stage(p8: userdata, p9: string) -- Line: 97
            -- upvalues: FurnitureCatalog (ref), FurnitureModels (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret12 (ref)
            p8:ClearAllChildren();
            p8.Ambient = Color3.fromRGB(150, 150, 150);
            p8.LightColor = Color3.fromRGB(255, 248, 236);
            p8.LightDirection = Vector3.new(-0.5, -1, 0.6);
            local v10 = FurnitureCatalog.BY_ID[p9];
            local v11 = FurnitureModels:FindFirstChild(p9):Clone();
            local Size = v11.PrimaryPart.Size;
            local Part = Instance.new("Part");
            Part.Size = Vector3.new(60, 1, 60);
            Part.CFrame = CFrame.new(0, -0.5, 0);
            Part.Material = Enum.Material.WoodPlanks;
            Part.Color = Color3_fromRGB_ret11;
            Part.Parent = p8;

            if v10.wall then
                local Part2 = Instance.new("Part");
                Part2.Size = Vector3.new(60, 30, 1);
                Part2.CFrame = CFrame.new(0, 15, 0.5);
                Part2.Color = Color3_fromRGB_ret12;
                Part2.Parent = p8;
                v11:PivotTo(CFrame.new(0, Size.Y / 2 + 1.2, -Size.Z / 2));
            else
                v11:PivotTo(CFrame.new(0, Size.Y / 2, 0));
            end;

            v11.Parent = p8;
            local Camera = Instance.new("Camera");
            Camera.FieldOfView = 40;
            Camera.Parent = p8;
            p8.CurrentCamera = Camera;

            return Camera, v11:GetPivot().Position, math.max(Size.Magnitude / 2, 1.2);
        end;

        local function aim(p12: userdata, p13: vector, p14: number, p15: number, p16: number?) -- Line: 131
            local v17 = CFrame.Angles(0, p15, 0) * (Vector3.new(0.5, 0.42, -1)).Unit;
            p12.CFrame = CFrame.lookAt(p13 + v17 * (p14 / 0.36397023426620234 * (p16 or 1.05)), p13);
        end;

        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "Grid";
        ScrollingFrame.Position = UDim2.fromOffset(24, 62);
        ScrollingFrame.Size = UDim2.new(1, -36, 1, -74);
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollBarThickness = 8;
        ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(200, 204, 214);
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.CanvasSize = UDim2.new();
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.Selectable = false;
        ScrollingFrame.Parent = u5;
        local UIGridLayout = Instance.new("UIGridLayout");
        UIGridLayout.CellSize = UDim2.fromOffset(276, 236);
        UIGridLayout.CellPadding = UDim2.fromOffset(16, 16);
        UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIGridLayout.Parent = ScrollingFrame;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingTop = UDim.new(0, 4);
        UIPadding.PaddingLeft = UDim.new(0, 2);
        UIPadding.PaddingRight = UDim.new(0, 14);
        UIPadding.PaddingBottom = UDim.new(0, 10);
        UIPadding.Parent = ScrollingFrame;

        local function lockedBecause(p18) -- Line: 169
            -- upvalues: LocalPlayer (copy), ReplicatedStorage (ref), Players (ref), FurnitureCatalog (ref)
            local v19 = tonumber(LocalPlayer:GetAttribute("Level")) or 1;
            local Attribute = ReplicatedStorage:GetAttribute("RunHost");

            if p18.upgrade and (type(Attribute) == "number" and (Attribute ~= LocalPlayer.UserId and Players:GetPlayerByUserId(Attribute))) then
                return "Host only";
            end;

            if v19 < (p18.level or FurnitureCatalog.LEVEL) then
                return `Reach level {p18.level or FurnitureCatalog.LEVEL}`;
            end;

            if (p18.decor or (p18.upgrade or p18.unlock)) and ReplicatedStorage:GetAttribute("Mode") ~= "Endless" then
                return "Endless only";
            end;

            if p18.upgrade and not ReplicatedStorage:GetAttribute("BasementOpen") then
                return "Buy the basement";
            end;

            if p18.original and not LocalPlayer:GetAttribute((`Stolen_{p18.original}`)) then
                return `Steal {string.gsub(p18.name, " %(print%)$", "")}`;
            end;

            return p18.unlock and not LocalPlayer:GetAttribute((`Unlocked_{p18.unlock}`)) and (p18.unlock == "Lily" and "Save Lily" or (p18.unlock == "EnergyDrink" and "Steal a VOLT" or (p18.unlock == "FirstRelic" and "Find a relic" or (p18.unlock == "Relics" and "Find all 5 relics" or "Visit the island")))) or nil;
        end;

        local function have(p20: string) -- Line: 191
            -- upvalues: FurnitureCatalog (ref), ReplicatedStorage (ref), HttpService (ref)
            if FurnitureCatalog.BY_ID[p20].upgrade then
                return ReplicatedStorage:GetAttribute("BasementFloor2") and 1 or 0;
            end;

            local Attribute = ReplicatedStorage:GetAttribute("FurnitureCounts");
            local JSONDecode = HttpService.JSONDecode;
            local v21 = type(Attribute) ~= "string" and "{}" or Attribute;
            local success, result = pcall(JSONDecode, HttpService, v21);

            return success and type(result) == "table" and (tonumber(result[p20]) or 0) or 0;
        end;

        local u22 = {};
        local u23 = nil;
        local u24 = nil;

        for i, v in FurnitureCatalog.LIST do
            local TextButton2 = Instance.new("TextButton");
            TextButton2.Name = v.id;
            TextButton2.Text = "";
            TextButton2.AutoButtonColor = false;
            TextButton2.BackgroundColor3 = Color3_fromRGB_ret6;
            TextButton2.LayoutOrder = i;
            TextButton2.Parent = ScrollingFrame;
            corner(TextButton2, 4);
            local u25 = stroke(TextButton2, Color3_fromRGB_ret7, 1, 0.2);
            local ViewportFrame = Instance.new("ViewportFrame");
            ViewportFrame.Position = UDim2.fromOffset(6, 6);
            ViewportFrame.Size = UDim2.new(1, -12, 1, -54);
            ViewportFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 18);
            ViewportFrame.Parent = TextButton2;
            local v26, v27, v28 = stage(ViewportFrame, v.id);
            local v29 = CFrame.Angles(0, 0, 0) * (Vector3.new(0.5, 0.42, -1)).Unit;
            v26.CFrame = CFrame.lookAt(v27 + v29 * (v28 / 0.36397023426620234 * 1.05), v27);
            local v30 = label(TextButton2, v.name, #v.name > 18 and 18 or 23, Color3_fromRGB_ret, {
                TextWrapped = true,
                Position = UDim2.new(0, 12, 1, -46),
                Size = UDim2.new(1, -110, 0, 40),
                FontFace = u4.font(Enum.FontWeight.Medium)
            });
            local v31 = label(TextButton2, Format.money(v.price), 23, Color3_fromRGB_ret3, {
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -12, 1, -46),
                Size = UDim2.fromOffset(96, 40),
                TextXAlignment = Enum.TextXAlignment.Right,
                FontFace = u4.font(Enum.FontWeight.Medium)
            });
            local v32 = frame(TextButton2, {
                BackgroundTransparency = 0,
                Visible = false,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(26, 27, 31)
            });
            corner(v32, 4);
            u4.icon(v32, u4.lockImage, 58, Color3_fromRGB_ret, {
                ZIndex = 2,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.42)
            });
            local v33 = label(v32, "", 22, Color3_fromRGB_ret, {
                ZIndex = 2,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(0.5, 0, 1, -10),
                Size = UDim2.new(1, -20, 0, 34),
                TextXAlignment = Enum.TextXAlignment.Center,
                FontFace = u4.font(Enum.FontWeight.Medium)
            });

            local function lit(p34: boolean) -- Line: 244
                -- upvalues: u25 (copy), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret7 (ref)
                local v35;

                if p34 then
                    v35 = Color3_fromRGB_ret8;
                else
                    v35 = Color3_fromRGB_ret7;
                end;

                u25.Color = v35;
                u25.Thickness = p34 and 2 or 1;
            end;

            TextButton2.MouseEnter:Connect(function() -- Line: 248
                -- upvalues: u25 (copy), Color3_fromRGB_ret8 (ref)
                u25.Color = Color3_fromRGB_ret8;
                u25.Thickness = 2;
            end);
            TextButton2.MouseLeave:Connect(function() -- Line: 251
                -- upvalues: u25 (copy), Color3_fromRGB_ret7 (ref)
                u25.Color = Color3_fromRGB_ret7;
                u25.Thickness = 1;
            end);
            TextButton2.SelectionGained:Connect(function() -- Line: 254
                -- upvalues: u25 (copy), Color3_fromRGB_ret8 (ref)
                u25.Color = Color3_fromRGB_ret8;
                u25.Thickness = 2;
            end);
            TextButton2.SelectionLost:Connect(function() -- Line: 257
                -- upvalues: u25 (copy), Color3_fromRGB_ret7 (ref)
                u25.Color = Color3_fromRGB_ret7;
                u25.Thickness = 1;
            end);
            TextButton2.Activated:Connect(function() -- Line: 260
                -- upvalues: u23 (ref), v (copy)
                u23(v.id);
            end);
            u22[v.id] = {
                button = TextButton2,
                view = ViewportFrame,
                name = v30,
                price = v31,
                lock = v32,
                why = v33,
                edge = u25
            };
        end;

        local u36 = frame(u5, {
            Name = "Piece",
            Visible = false,
            Position = UDim2.fromOffset(24, 62),
            Size = UDim2.new(1, -48, 1, -86)
        });
        local ViewportFrame = Instance.new("ViewportFrame");
        ViewportFrame.Position = UDim2.fromOffset(0, 10);
        ViewportFrame.Size = UDim2.new(0.5, -10, 1, -20);
        ViewportFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 18);
        ViewportFrame.Parent = u36;
        corner(ViewportFrame, 4);
        local v37 = frame(u36, {
            BackgroundTransparency = 0.35,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 0, 0, 10),
            Size = UDim2.new(0.5, -14, 1, -20),
            BackgroundColor3 = Color3.fromRGB(26, 27, 31)
        });
        corner(v37, 4);
        local u38 = label(v37, "", 40, Color3_fromRGB_ret, {
            TextScaled = false,
            Position = UDim2.fromOffset(24, 20),
            Size = UDim2.new(1, -48, 0, 48),
            FontFace = u4.font(Enum.FontWeight.Bold)
        });
        local u39 = label(v37, "", 26, Color3_fromRGB_ret3, {
            RichText = true,
            Position = UDim2.fromOffset(24, 74),
            Size = UDim2.new(1, -48, 0, 32),
            FontFace = u4.font(Enum.FontWeight.Medium)
        });
        local v40 = frame(v37, {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(24, 128),
            Size = UDim2.fromOffset(28, 28)
        });
        corner(v40, 14);
        stroke(v40, Color3_fromRGB_ret, 2, 0.1);
        label(v40, "i", 20, Color3_fromRGB_ret, {
            Size = UDim2.fromScale(1, 1),
            TextXAlignment = Enum.TextXAlignment.Center,
            FontFace = u4.font(Enum.FontWeight.Bold)
        });
        local u41 = label(v37, "", 24, Color3_fromRGB_ret, {
            TextWrapped = true,
            Position = UDim2.fromOffset(64, 126),
            Size = UDim2.new(1, -88, 0, 120),
            TextYAlignment = Enum.TextYAlignment.Top
        });
        local u42 = label(v37, "", 22, Color3_fromRGB_ret2, {
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, -24, 1, -88),
            Size = UDim2.new(1, -48, 0, 30),
            TextXAlignment = Enum.TextXAlignment.Right
        });
        local TextButton2 = Instance.new("TextButton");
        TextButton2.Name = "Order";
        TextButton2.AnchorPoint = Vector2.new(1, 1);
        TextButton2.Position = UDim2.new(1, -24, 1, -24);
        TextButton2.Size = UDim2.fromOffset(260, 54);
        TextButton2.BackgroundColor3 = Color3_fromRGB_ret9;
        TextButton2.FontFace = u4.font(Enum.FontWeight.Bold);
        TextButton2.TextSize = 24;
        TextButton2.TextColor3 = Color3_fromRGB_ret;
        TextButton2.Parent = v37;
        corner(TextButton2, 4);
        stroke(TextButton2, Color3.fromRGB(230, 130, 130), 1, 0.5);
        local u43 = nil;
        local u44 = nil;
        local u45 = false;

        local function stopSpin() -- Line: 313
            -- upvalues: u44 (ref)
            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;
        end;

        local function renderPiece() -- Line: 320
            -- upvalues: u43 (ref), FurnitureCatalog (ref), u38 (copy), have (copy), u39 (copy), Format (ref), Color3_fromRGB_ret5 (ref), u41 (copy), lockedBecause (copy), TextButton2 (copy), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret9 (ref)
            local v46 = u43;

            if v46 then
                v46 = FurnitureCatalog.BY_ID[v46];
            end;

            if not v46 then
                return;
            end;

            u38.Text = v46.name;
            local v47;

            if v46.limit then
                v47 = `Limit: {have(v46.id)}/{v46.limit}`;
            else
                v47 = `Owned: {have(v46.id)}`;
            end;

            local v48;

            if v46.upgrade then
                v48 = Format.money(v46.price);
            else
                v48 = `{Format.money(v46.price)}  <font color="#9EA4B0">|</font>  <font color="#{Color3_fromRGB_ret5:ToHex()}">{v47}</font>`;
            end;

            u39.Text = v48;
            u41.Text = v46.about;
            local v49 = lockedBecause(v46);
            local v50 = v46.upgrade and have(v46.id) > 0;
            local v51;

            if v50 then
                v51 = v50;
            elseif v46.limit == nil then
                v51 = false;
            else
                v51 = have(v46.id) >= v46.limit;
            end;

            local v52;

            if v49 then
                v52 = v49;
            elseif v50 then
                v52 = "Bought";
            elseif v51 then
                v52 = "Limit reached";
            elseif v46.upgrade then
                v52 = `Buy ({Format.money(v46.price)})`;
            else
                v52 = `Order ({Format.money(v46.price)})`;
            end;

            TextButton2.Text = v52;
            local v53;

            if v49 or v51 then
                v53 = Color3_fromRGB_ret10;
            else
                v53 = Color3_fromRGB_ret9;
            end;

            TextButton2.BackgroundColor3 = v53;
            TextButton2.AutoButtonColor = not (v49 or v51);
        end;

        local function showPiece(p54: string) -- Line: 345
            -- upvalues: u43 (ref), u42 (copy), ScrollingFrame (copy), u36 (copy), TextButton (copy), stage (copy), ViewportFrame (copy), FurnitureCatalog (ref), u44 (ref), RunService (ref), renderPiece (copy), u24 (ref), u4 (copy)
            u43 = p54;
            u42.Text = "";
            ScrollingFrame.Visible = false;
            u36.Visible = true;
            TextButton.Text = "< BACK";
            local u55, u56, u57 = stage(ViewportFrame, p54);
            local wall = FurnitureCatalog.BY_ID[p54].wall;
            local os_clock_ret = os.clock();

            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            u44 = RunService.RenderStepped:Connect(function() -- Line: 355
                -- upvalues: os_clock_ret (copy), u55 (copy), u56 (copy), u57 (copy), wall (copy)
                local v58 = os.clock() - os_clock_ret;
                local v59 = u56;
                local v60;

                if wall then
                    v60 = math.sin(v58 * 0.5) * 0.4363323129985824;
                else
                    v60 = v58 * 0.5;
                end;

                local v61 = CFrame.Angles(0, v60, 0) * (Vector3.new(0.5, 0.42, -1)).Unit;
                u55.CFrame = CFrame.lookAt(v59 + v61 * (u57 / 0.36397023426620234 * 1.45), v59);
            end);
            renderPiece();
            u24();
            u4.reselect();
        end;

        u24 = function() -- Line: 366
            -- upvalues: u5 (copy), u4 (copy), ScrollingFrame (copy), FurnitureCatalog (ref), u22 (copy), TextButton (copy), TextButton2 (copy), u6 (copy)
            task.defer(function() -- Line: 367
                -- upvalues: u5 (ref), u4 (ref), ScrollingFrame (ref), FurnitureCatalog (ref), u22 (ref), TextButton (ref), TextButton2 (ref), u6 (ref)
                if not (u5.Visible and u4.linkGrid) then
                    return;
                end;

                if ScrollingFrame.Visible then
                    local v62 = {};

                    for _, v in FurnitureCatalog.LIST do
                        table.insert(v62, u22[v.id].button);
                    end;

                    u4.linkGrid(v62, TextButton);
                else
                    TextButton.NextSelectionDown = TextButton2;
                    TextButton2.NextSelectionUp = TextButton;
                    TextButton2.NextSelectionDown = TextButton2;
                    TextButton2.NextSelectionLeft = TextButton2;
                    TextButton2.NextSelectionRight = TextButton2;
                end;

                TextButton.NextSelectionRight = u6;
                u6.NextSelectionLeft = TextButton;
                u6.NextSelectionDown = TextButton.NextSelectionDown;
            end);
        end;

        ScrollingFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(u24);

        local function showGrid() -- Line: 391
            -- upvalues: u43 (ref), u44 (ref), u36 (copy), ScrollingFrame (copy), TextButton (copy), u24 (ref), u4 (copy)
            u43 = nil;

            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            u36.Visible = false;
            ScrollingFrame.Visible = true;
            TextButton.Text = "< HOME";
            u24();
            u4.reselect();
        end;

        TextButton2.Activated:Connect(function() -- Line: 401
            -- upvalues: u43 (ref), FurnitureCatalog (ref), u45 (ref), lockedBecause (copy), have (copy), u42 (copy), Color3_fromRGB_ret2 (ref), Furniture (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), renderPiece (copy)
            local v63 = u43;
            local v64;

            if v63 then
                v64 = FurnitureCatalog.BY_ID[v63];
            else
                v64 = v63;
            end;

            if not v64 or (u45 or (lockedBecause(v64) or v64.limit and have(v64.id) >= v64.limit)) or v64.upgrade and have(v64.id) > 0 then
                return;
            end;

            u45 = true;
            u42.TextColor3 = Color3_fromRGB_ret2;
            u42.Text = v64.upgrade and "Buying..." or "Ordering...";
            local v65, v66, v67 = pcall(Furniture.InvokeServer, Furniture, "Buy", v64.id);
            u45 = false;

            if u43 ~= v63 then
                return;
            end;

            local v68;

            if v65 and v66 then
                v68 = Color3_fromRGB_ret3;
            else
                v68 = Color3_fromRGB_ret4;
            end;

            u42.TextColor3 = v68;
            u42.Text = v65 and (v67 or "") or "Couldn\'t order that.";
            task.delay(0.3, renderPiece);
        end);
        TextButton.Activated:Connect(function() -- Line: 420
            -- upvalues: u36 (copy), u43 (ref), u44 (ref), ScrollingFrame (copy), TextButton (copy), u24 (ref), u4 (copy)
            if not u36.Visible then
                u4.home();

                return;
            end;

            u43 = nil;

            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            u36.Visible = false;
            ScrollingFrame.Visible = true;
            TextButton.Text = "< HOME";
            u24();
            u4.reselect();
        end);
        local u71 = {
            screen = u5,

            render = function() -- Line: 433, Name: render
                -- upvalues: u7 (copy), Format (ref), LocalPlayer (copy), u22 (copy), FurnitureCatalog (ref), lockedBecause (copy), have (copy), u36 (copy), renderPiece (copy)
                u7.Text = Format.money(tonumber(LocalPlayer:GetAttribute("Cash")) or 0);

                for i, v in u22 do
                    local v69 = FurnitureCatalog.BY_ID[i];
                    local v70 = lockedBecause(v69);
                    v.lock.Visible = v70 ~= nil;
                    v.why.Text = v70 or "";

                    if v69.upgrade then
                        v.price.Text = have(i) > 0 and "Bought" or Format.money(v69.price);
                    end;
                end;

                if u36.Visible then
                    renderPiece();
                end;
            end
        };

        function u71.open() -- Line: 450
            -- upvalues: u43 (ref), u44 (ref), u36 (copy), ScrollingFrame (copy), TextButton (copy), u24 (ref), u4 (copy), u71 (copy)
            u43 = nil;

            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            u36.Visible = false;
            ScrollingFrame.Visible = true;
            TextButton.Text = "< HOME";
            u24();
            u4.reselect();
            ScrollingFrame.CanvasPosition = Vector2.zero;
            u71.render();
        end;

        function u71.close() -- Line: 456
            -- upvalues: u44 (ref)
            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;
        end;

        function u71.startButton() -- Line: 461
            -- upvalues: u36 (copy), TextButton2 (copy), u22 (copy), FurnitureCatalog (ref)
            if u36.Visible then
                return TextButton2;
            end;

            return u22[FurnitureCatalog.LIST[1].id].button;
        end;

        function u71.back() -- Line: 470
            -- upvalues: u36 (copy), u43 (ref), u44 (ref), ScrollingFrame (copy), TextButton (copy), u24 (ref), u4 (copy)
            if not u36.Visible then
                return false;
            end;

            u43 = nil;

            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            u36.Visible = false;
            ScrollingFrame.Visible = true;
            TextButton.Text = "< HOME";
            u24();
            u4.reselect();

            return true;
        end;

        local function rerender() -- Line: 480
            -- upvalues: u5 (copy), u71 (copy)
            if u5.Visible then
                u71.render();
            end;
        end;

        Players.PlayerAdded:Connect(rerender);
        Players.PlayerRemoving:Connect(function() -- Line: 486
            -- upvalues: rerender (copy)
            task.defer(rerender);
        end);

        for _, v in { "RunHost", "BasementOpen", "BasementFloor2" } do
            ReplicatedStorage:GetAttributeChangedSignal(v):Connect(function() -- Line: 490
                -- upvalues: u5 (copy), u71 (copy)
                if u5.Visible then
                    u71.render();
                end;
            end);
        end;

        LocalPlayer.AttributeChanged:Connect(function(p72) -- Line: 497
            -- upvalues: u5 (copy), u71 (copy)
            if string.sub(p72, 1, 9) == "Unlocked_" and u5.Visible then
                u71.render();
            end;
        end);
        ReplicatedStorage:GetAttributeChangedSignal("FurnitureCounts"):Connect(function() -- Line: 504
            -- upvalues: u5 (copy), u36 (copy), renderPiece (copy)
            if u5.Visible and u36.Visible then
                renderPiece();
            end;
        end);

        return u71;
    end
};