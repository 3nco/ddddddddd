-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local GuiService = game:GetService("GuiService");
local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local GamePasses = require(Shared:WaitForChild("GamePasses"));
local Gifts = require(Shared:WaitForChild("Gifts"));
local SafeArea = require(Shared:WaitForChild("SafeArea"));
local GamepadMenu = Shared:FindFirstChild("GamepadMenu");
local u1;

if GamepadMenu then
    u1 = require(GamepadMenu);
else
    u1 = nil;
end;

local Gift = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Gift");
local LocalPlayer = Players.LocalPlayer;
local utf8_char_ret = utf8.char(57346);

local function rgb(p2: number, p3: number, p4: number) -- Line: 39
    return Color3.fromRGB(p2, p3, p4);
end;

local Color3_fromRGB_ret = Color3.fromRGB(236, 240, 246);
local Color3_fromRGB_ret2 = Color3.fromRGB(186, 196, 214);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 110, 100);
local Color3_fromRGB_ret4 = Color3.fromRGB(232, 208, 150);
local Color3_fromRGB_ret5 = Color3.fromRGB(36, 58, 100);
local Color3_fromRGB_ret6 = Color3.fromRGB(74, 106, 162);
local Color3_fromRGB_ret7 = Color3.fromRGB(64, 72, 84);
local Color3_fromRGB_ret8 = Color3.fromRGB(32, 120, 200);
local Color3_fromRGB_ret9 = Color3.fromRGB(120, 150, 200);
local Color3_fromRGB_ret10 = Color3.fromRGB(230, 236, 250);
local UiTheme = Shared:FindFirstChild("UiTheme");
local u5;

if UiTheme then
    u5 = require(UiTheme);
else
    u5 = nil;
end;

local u6;

if u5 == nil then
    u6 = false;
else
    u6 = u5.studs == true;
end;

if u6 then
    Color3_fromRGB_ret5 = u5.KINDS.Dark.fill;
    Color3_fromRGB_ret6 = u5.KINDS.Neutral.fill;
    Color3_fromRGB_ret8 = u5.KINDS.Green.fill;
    Color3_fromRGB_ret7 = u5.KINDS.Disabled.fill;
    Color3_fromRGB_ret4 = u5.COLORS.Text;
    Color3_fromRGB_ret9 = u5.COLORS.PanelEdge;
    Color3_fromRGB_ret10 = u5.COLORS.Gold;
end;

local u7 = {
    VIP = "VIP",
    MedKit = "Extra Med Kit",
    BalanceChecker = "Balance Checker",
    ForeverGod = "Forever God",
    Hacker = "Hacker",
    CarThief = "Car Thief",
    SideHustleMax = "Side Hustle MAX",
    HotbarSlots = "Hotbar Slots",
    StrongBack = "Strong Back",
    DropCrates = "Drop Crates",
    BodyArmor = "Body Armor",
    EyeSight = "Eye Sight",
    ArmoredTruck = "Armored Truck Intel",
    ArmoredTruckGuarantee = "Armored Truck Every Night",
    Crowbar = "Crowbar",
    DuffleBag = "Duffle Bag",
    AllHeists = "Unlimited Heists"
};
local u8 = {};

local function font(p9) -- Line: 92
    return Font.new("rbxasset://fonts/families/RobotoCondensed.json", p9 or Enum.FontWeight.Regular);
end;

local function frame(p10: userdata, p11: table) -- Line: 96
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 1;

    for i, v in p11 do
        Frame[i] = v;
    end;

    Frame.Parent = p10;

    return Frame;
end;

local function label(p12: userdata, p13: string, p14: number, p15, p16: table?) -- Line: 107
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Medium or Enum.FontWeight.Regular);
    TextLabel.TextSize = p14;
    TextLabel.TextColor3 = p15;
    TextLabel.Text = p13;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;

    for i, v in p16 or {} do
        TextLabel[i] = v;
    end;

    TextLabel.Parent = p12;

    return TextLabel;
end;

local function corner(p17: userdata, p18: number) -- Line: 124
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p18);
    UICorner.Parent = p17;
end;

local function stroke(p19: userdata, p20, p21: number, p22: number?) -- Line: 130
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p20;
    UIStroke.Thickness = p21;
    UIStroke.Transparency = p22 or 0;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p19;

    return UIStroke;
end;

local function gradient(p23: userdata, p24, p25) -- Line: 140
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = ColorSequence.new(p24, p25);
    UIGradient.Rotation = 90;
    UIGradient.Parent = p23;
end;

local function heading(p26: userdata, p27: string, p28: number, p29, p30) -- Line: 148
    -- upvalues: label (copy), Color3_fromRGB_ret (copy)
    local v31 = label(p26, p27, p28, Color3_fromRGB_ret, {
        Position = p29,
        Size = UDim2.new(p30, UDim.new(0, p28 + 8))
    });
    local v32 = {
        BackgroundTransparency = 0.25,
        BackgroundColor3 = Color3.fromRGB(200, 210, 230),
        Position = UDim2.new(0, 0, 1, 2),
        Size = UDim2.new(1, 0, 0, 2)
    };
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 1;

    for i, v in v32 do
        Frame[i] = v;
    end;

    Frame.Parent = v31;

    return v31;
end;

local function button(p33: userdata, p34: string, p35, p36, p37, p38: number) -- Line: 154
    -- upvalues: Color3_fromRGB_ret (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Size = p37;
    TextButton.BackgroundColor3 = p35;
    TextButton.FontFace = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Bold or Enum.FontWeight.Regular);
    TextButton.TextSize = p38;
    TextButton.TextColor3 = Color3_fromRGB_ret;
    TextButton.Text = p34;
    TextButton.Parent = p33;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 3);
    UICorner.Parent = TextButton;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p36;
    UIStroke.Thickness = 1;
    UIStroke.Transparency = 0.5;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = TextButton;

    return TextButton;
end;

local u39 = nil;
local u40 = nil;
local u41 = nil;
local u42 = nil;
local u43 = nil;
local u44 = nil;
local u45 = nil;
local u46 = nil;
local u47 = nil;
local u48 = nil;
local u49 = nil;
local u50 = nil;
local u51 = nil;
local u52 = nil;
local u53 = nil;
local u54 = nil;
local u55 = nil;
local u56 = false;
local u57 = {};
local u58 = {};
local u59 = {};
local u60 = nil;
local u61 = "";

local function gamepadNow() -- Line: 196
    -- upvalues: UserInputService (copy)
    return UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad";
end;

local function selectPad(p62: userdata) -- Line: 200
    -- upvalues: u1 (copy), UserInputService (copy), GuiService (copy)
    if u1 then
        u1.select(p62);

        return;
    end;

    if UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad" then
        GuiService.SelectedObject = p62;
    end;
end;

local function build() -- Line: 208
    -- upvalues: u39 (ref), SafeArea (copy), LocalPlayer (copy), u40 (ref), label (copy), u8 (copy), Color3_fromRGB_ret4 (ref), heading (copy), u43 (ref), Color3_fromRGB_ret (copy), u44 (ref), button (copy), Color3_fromRGB_ret5 (ref), u42 (ref), u41 (ref), u45 (ref), u46 (ref), u47 (ref), u49 (ref), u48 (ref), u50 (ref), u51 (ref), Color3_fromRGB_ret2 (copy), u53 (ref), Color3_fromRGB_ret3 (copy), u52 (ref), Color3_fromRGB_ret8 (ref), u6 (copy), u5 (copy), UserInputService (copy), u61 (ref), GuiService (copy)
    u39 = Instance.new("ScreenGui");
    u39.Name = "GiftPicker";
    u39.ResetOnSpawn = false;
    SafeArea.use(u39);
    u39.DisplayOrder = 24;
    u39.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    u39.Enabled = false;
    u39.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local cover = SafeArea.cover;
    local v63 = {
        Name = "Backdrop",
        BackgroundTransparency = 0.45,
        Active = true,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    };
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 1;

    for i, v in v63 do
        Frame[i] = v;
    end;

    Frame.Parent = u39;
    cover(Frame);
    local v64 = {
        Name = "Monitor",
        BackgroundTransparency = 0,
        Active = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(620, 400),
        BackgroundColor3 = Color3.fromRGB(16, 16, 18)
    };
    local Frame2 = Instance.new("Frame");
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundTransparency = 1;

    for i, v in v64 do
        Frame2[i] = v;
    end;

    Frame2.Parent = u39;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 10);
    UICorner.Parent = Frame2;
    local Color3_fromRGB_ret11 = Color3.fromRGB(64, 66, 72);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret11;
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 0;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame2;
    local Color3_fromRGB_ret12 = Color3.fromRGB(34, 34, 38);
    local Color3_fromRGB_ret13 = Color3.fromRGB(12, 12, 14);
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = ColorSequence.new(Color3_fromRGB_ret12, Color3_fromRGB_ret13);
    UIGradient.Rotation = 90;
    UIGradient.Parent = Frame2;
    u40 = Instance.new("UIScale");
    u40.Parent = Frame2;
    Frame2.SelectionGroup = true;
    Frame2.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    Frame2.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    Frame2.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    Frame2.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    local v65 = label(Frame2, "BLACKBOX", 13, Color3.fromRGB(128, 130, 138), {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -9),
        Size = UDim2.fromOffset(200, 18),
        TextXAlignment = Enum.TextXAlignment.Center,
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
    });
    local v66 = {
        BackgroundTransparency = 0,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -24, 1, -15),
        Size = UDim2.fromOffset(6, 6),
        BackgroundColor3 = Color3.fromRGB(90, 230, 120)
    };
    local Frame3 = Instance.new("Frame");
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundTransparency = 1;

    for i, v in v66 do
        Frame3[i] = v;
    end;

    Frame3.Parent = Frame2;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 3);
    UICorner2.Parent = Frame3;
    local v67 = {
        Name = "Screen",
        BackgroundTransparency = 0,
        ClipsDescendants = true,
        Position = UDim2.fromOffset(22, 20),
        Size = UDim2.new(1, -44, 1, -60),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    };
    local Frame4 = Instance.new("Frame");
    Frame4.BorderSizePixel = 0;
    Frame4.BackgroundTransparency = 1;

    for i, v in v67 do
        Frame4[i] = v;
    end;

    Frame4.Parent = Frame2;
    local Color3_fromRGB_ret14 = Color3.fromRGB(30, 54, 100);
    local Color3_fromRGB_ret15 = Color3.fromRGB(14, 26, 58);
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Color = ColorSequence.new(Color3_fromRGB_ret14, Color3_fromRGB_ret15);
    UIGradient2.Rotation = 90;
    UIGradient2.Parent = Frame4;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Close";
    TextButton.AnchorPoint = Vector2.new(1, 0);
    TextButton.Position = UDim2.new(1, -8, 0, 6);
    TextButton.Size = UDim2.fromOffset(34, 34);
    TextButton.BackgroundTransparency = 1;
    TextButton.Selectable = false;
    TextButton.Text = "";
    TextButton.ZIndex = 5;
    TextButton.Parent = Frame4;
    local u68 = {};

    for _, v in { 45, -45 } do
        local v69 = {
            BackgroundTransparency = 0,
            ZIndex = 5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(26, 4),
            Rotation = v,
            BackgroundColor3 = Color3.fromRGB(226, 52, 52)
        };
        local Frame5 = Instance.new("Frame");
        Frame5.BorderSizePixel = 0;
        Frame5.BackgroundTransparency = 1;

        for i, v2 in v69 do
            Frame5[i] = v2;
        end;

        Frame5.Parent = TextButton;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 2);
        UICorner3.Parent = Frame5;
        table.insert(u68, Frame5);
    end;

    TextButton.MouseEnter:Connect(function() -- Line: 276
        -- upvalues: u68 (copy)
        for _, v in u68 do
            v.BackgroundColor3 = Color3.fromRGB(255, 96, 96);
        end;
    end);
    TextButton.MouseLeave:Connect(function() -- Line: 281
        -- upvalues: u68 (copy)
        for _, v in u68 do
            v.BackgroundColor3 = Color3.fromRGB(226, 52, 52);
        end;
    end);
    TextButton.Activated:Connect(function() -- Line: 286
        -- upvalues: u8 (ref)
        u8.close();
    end);
    local v70 = label(Frame4, "Gift", 26, Color3_fromRGB_ret4, {
        Position = UDim2.fromOffset(20, 8),
        Size = UDim2.new(1, -80, 0, 34)
    });
    local v71 = heading(Frame4, "Players", 22, UDim2.fromOffset(20, 52), UDim.new(0, 226));
    u43 = Instance.new("TextBox");
    u43.Name = "Username";
    u43.Position = UDim2.fromOffset(20, 92);
    u43.Size = UDim2.fromOffset(160, 36);
    u43.BackgroundColor3 = Color3.fromRGB(20, 34, 68);
    u43.BackgroundTransparency = 0.1;
    u43.PlaceholderText = "Username";
    u43.PlaceholderColor3 = Color3.fromRGB(120, 136, 168);
    u43.Text = "";
    u43.TextSize = 18;
    u43.TextColor3 = Color3_fromRGB_ret;
    u43.FontFace = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Medium or Enum.FontWeight.Regular);
    u43.ClearTextOnFocus = false;
    u43.TextXAlignment = Enum.TextXAlignment.Left;
    u43.TextTruncate = Enum.TextTruncate.AtEnd;
    u43.Selectable = true;
    u43.Parent = Frame4;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(0, 3);
    UICorner3.Parent = u43;
    local Color3_fromRGB_ret16 = Color3.fromRGB(120, 150, 200);
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_fromRGB_ret16;
    UIStroke2.Thickness = 1;
    UIStroke2.Transparency = 0.45;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = u43;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 10);
    UIPadding.PaddingRight = UDim.new(0, 6);
    UIPadding.Parent = u43;
    u44 = button(Frame4, "FIND", Color3_fromRGB_ret5, Color3.fromRGB(110, 140, 190), UDim2.fromOffset(60, 36), 17);
    u44.Name = "Find";
    u44.Position = UDim2.fromOffset(186, 92);
    u42 = Instance.new("ScrollingFrame");
    u42.Name = "Players";
    u42.Position = UDim2.fromOffset(20, 136);
    u42.Size = UDim2.new(0, 232, 1, -150);
    u42.BackgroundTransparency = 1;
    u42.BorderSizePixel = 0;
    u42.ScrollBarThickness = 5;
    u42.ScrollBarImageColor3 = Color3.fromRGB(200, 210, 230);
    u42.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    u42.CanvasSize = UDim2.new();
    u42.Selectable = false;
    u42.Parent = Frame4;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Padding = UDim.new(0, 7);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = u42;
    local UIPadding2 = Instance.new("UIPadding");
    UIPadding2.PaddingTop = UDim.new(0, 3);
    UIPadding2.PaddingLeft = UDim.new(0, 2);
    UIPadding2.PaddingRight = UDim.new(0, 8);
    UIPadding2.Parent = u42;
    u41 = heading(Frame4, "", 22, UDim2.fromOffset(272, 52), UDim.new(1, -292));
    local v72 = {
        Name = "Detail",
        BackgroundTransparency = 0.25,
        Position = UDim2.fromOffset(272, 90),
        Size = UDim2.new(1, -292, 1, -104),
        BackgroundColor3 = Color3.fromRGB(20, 34, 68)
    };
    local Frame5 = Instance.new("Frame");
    Frame5.BorderSizePixel = 0;
    Frame5.BackgroundTransparency = 1;

    for i, v in v72 do
        Frame5[i] = v;
    end;

    Frame5.Parent = Frame4;
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim.new(0, 4);
    UICorner4.Parent = Frame5;
    local v73 = {
        Name = "Badge",
        BackgroundTransparency = 0.1,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 16),
        Size = UDim2.fromOffset(96, 96)
    };
    local Frame6 = Instance.new("Frame");
    Frame6.BorderSizePixel = 0;
    Frame6.BackgroundTransparency = 1;

    for i, v in v73 do
        Frame6[i] = v;
    end;

    Frame6.Parent = Frame5;
    u45 = Frame6;
    local UICorner5 = Instance.new("UICorner");
    UICorner5.CornerRadius = UDim.new(0, 48);
    UICorner5.Parent = u45;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Color = Color3_fromRGB_ret;
    UIStroke3.Thickness = 2;
    UIStroke3.Transparency = 0;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke3.Parent = u45;
    u46 = UIStroke3;
    u47 = label(u45, "", 26, Color3_fromRGB_ret, {
        Size = UDim2.fromScale(1, 1),
        TextXAlignment = Enum.TextXAlignment.Center,
        FontFace = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Bold or Enum.FontWeight.Regular)
    });
    u49 = Instance.new("ImageLabel");
    u49.BackgroundTransparency = 1;
    u49.AnchorPoint = Vector2.new(0.5, 0.5);
    u49.Position = UDim2.fromScale(0.5, 0.5);
    u49.Size = UDim2.fromScale(1, 1);
    u49.ScaleType = Enum.ScaleType.Fit;
    u49.Parent = u45;
    u48 = Instance.new("ImageLabel");
    u48.BackgroundTransparency = 1;
    u48.Size = UDim2.fromScale(1, 1);
    u48.Parent = u45;
    local UICorner6 = Instance.new("UICorner");
    UICorner6.CornerRadius = UDim.new(0, 48);
    UICorner6.Parent = u48;
    u50 = label(Frame5, "", 22, Color3_fromRGB_ret, {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 120),
        Size = UDim2.new(1, -24, 0, 26),
        TextXAlignment = Enum.TextXAlignment.Center,
        FontFace = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Bold or Enum.FontWeight.Regular)
    });
    u51 = label(Frame5, "", 16, Color3_fromRGB_ret2, {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 146),
        Size = UDim2.new(1, -24, 0, 20),
        TextXAlignment = Enum.TextXAlignment.Center
    });
    u53 = label(Frame5, "", 15, Color3_fromRGB_ret3, {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -60),
        Size = UDim2.new(1, -24, 0, 20),
        TextXAlignment = Enum.TextXAlignment.Center,
        FontFace = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Bold or Enum.FontWeight.Regular)
    });
    u52 = button(Frame5, "", Color3_fromRGB_ret8, Color3.fromRGB(150, 200, 250), UDim2.new(1, -28, 0, 40), 20);
    u52.Name = "Send";
    u52.AnchorPoint = Vector2.new(0.5, 1);
    u52.Position = UDim2.new(0.5, 0, 1, -12);

    if u6 then
        u5.window(Frame2, Frame4, { v65, Frame3 });
        u5.closeButton(TextButton);
        u5.text(v70, "Main", u5.COLORS.Text);

        for _, v in { v71, u41 } do
            u5.text(v, "Main", u5.COLORS.Text);
            local v74 = v:FindFirstChildOfClass("Frame");

            if v74 then
                v74.BackgroundColor3 = u5.COLORS.Underline;
                v74.BackgroundTransparency = 0;
            end;
        end;

        u5.textBox(u43);
        u5.button(u44, "Blue");
        u5.panel(Frame5, "Raised");
        u5.button(u52, "Green");
        u42.ScrollBarImageColor3 = u5.COLORS.Muted;
    end;

    u44.Activated:Connect(function() -- Line: 392
        -- upvalues: u8 (ref)
        u8.find();
    end);
    u43.FocusLost:Connect(function(p75) -- Line: 396
        -- upvalues: UserInputService (ref), u43 (ref), u61 (ref), u8 (ref)
        if p75 or UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad" and u43.Text ~= u61 then
            u8.find();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p76) -- Line: 402
        -- upvalues: u39 (ref), GuiService (ref), u43 (ref)
        if p76.KeyCode == Enum.KeyCode.ButtonA and (u39.Enabled and (GuiService.SelectedObject == u43 and not u43:IsFocused())) then
            u43:CaptureFocus();
        end;
    end);
    u52.Activated:Connect(function() -- Line: 407
        -- upvalues: u8 (ref)
        u8.send();
    end);
    SafeArea.changed:Connect(function() -- Line: 410
        -- upvalues: u8 (ref)
        u8.fit();
    end);
end;

function u8.fit() -- Line: 416
    -- upvalues: u40 (ref), SafeArea (copy)
    if not u40 then
        return;
    end;

    local v77 = SafeArea.size();
    local math_min_ret = math.min(v77.X / 680, v77.Y / 440);
    u40.Scale = math.clamp(math_min_ret, 0.45, 1);
end;

local function say(p78: string?) -- Line: 424
    -- upvalues: u53 (ref)
    u53.Text = p78 or "";
end;

local function ownsHere(p79: userdata, p80: string) -- Line: 428
    return p79:GetAttribute("Pass_" .. p80) == true and true or p79:GetAttribute("Forever_" .. p80) ~= nil;
end;

local function renderButton() -- Line: 433
    -- upvalues: u54 (ref), LocalPlayer (copy), u58 (copy), u55 (ref), u56 (ref), u52 (ref), utf8_char_ret (copy), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret7 (ref)
    local v81 = u54;

    if not v81 then
        return;
    end;

    local v82 = (LocalPlayer:GetAttribute("GiftCredit_" .. v81) or 0) > 0;
    local v83 = u58[v81];
    local v84;

    if u55 == nil then
        v84 = false;
    else
        v84 = not u55.owned and not u56;
    end;

    u52.Text = v82 and "🎁 GIFT  FREE" or (not v83 and "🎁 GIFT" or `🎁 GIFT  {utf8_char_ret} {v83}`);
    local v85;

    if v84 then
        v85 = Color3_fromRGB_ret8;
    else
        v85 = Color3_fromRGB_ret7;
    end;

    u52.BackgroundColor3 = v85;
    u52.AutoButtonColor = v84;
end;

local function headshot(u86: userdata, u87: number) -- Line: 446
    -- upvalues: Players (copy)
    task.spawn(function() -- Line: 447
        -- upvalues: Players (ref), u87 (copy), u86 (copy)
        local success, result = pcall(Players.GetUserThumbnailAsync, Players, u87, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150);

        if success and u86.Parent then
            u86.Image = result;
        end;
    end);
end;

local function choose(p88: table?) -- Line: 455
    -- upvalues: u55 (ref), u57 (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret9 (ref), u54 (ref), GamePasses (copy), u59 (copy), u48 (ref), u49 (ref), u47 (ref), u45 (ref), u46 (ref), Players (copy), u50 (ref), u51 (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), u53 (ref), renderButton (copy), u39 (ref), u52 (ref), u1 (copy), UserInputService (copy), GuiService (copy)
    u55 = p88;

    for i, v in u57 do
        local v89;

        if p88 == nil then
            v89 = false;
        else
            v89 = p88.userId == i;
        end;

        local v90;

        if v89 then
            v90 = Color3_fromRGB_ret6;
        else
            v90 = Color3_fromRGB_ret5;
        end;

        v.button.BackgroundColor3 = v90;
        local v91;

        if v89 then
            v91 = Color3_fromRGB_ret10;
        else
            v91 = Color3_fromRGB_ret9;
        end;

        v.stroke.Color = v91;
        v.stroke.Thickness = v89 and 2 or 1;
        v.stroke.Transparency = v89 and 0 or 0.45;
    end;

    local v92 = u54 and GamePasses.LIST[u54];
    local v93;

    if v92 then
        v93 = u59[v92.key];
    else
        v93 = nil;
    end;

    local v94;

    if p88 == nil then
        v94 = v93 ~= nil;
    else
        v94 = false;
    end;

    u48.Image = "";
    u48.Visible = p88 ~= nil;
    u49.Image = v93 or "";
    u49.Visible = v94;
    local v95;

    if p88 == nil then
        v95 = v93 == nil;
    else
        v95 = false;
    end;

    u47.Visible = v95;
    u45.BackgroundTransparency = v94 and 1 or 0.1;
    u46.Enabled = not v94;

    if p88 then
        local u96 = u48;
        local userId = p88.userId;
        task.spawn(function() -- Line: 447
            -- upvalues: Players (ref), userId (copy), u96 (copy)
            local success, result = pcall(Players.GetUserThumbnailAsync, Players, userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150);

            if success and u96.Parent then
                u96.Image = result;
            end;
        end);
        u50.Text = p88.display;
        u51.Text = `@{p88.name}`;
        local v97;

        if p88.owned then
            v97 = Color3_fromRGB_ret2;
        else
            v97 = Color3_fromRGB_ret;
        end;

        u50.TextColor3 = v97;
    else
        u47.Text = not v92 and "" or v92.icon;
        u50.Text = "";
        u51.Text = "";
    end;

    u53.Text = p88 and p88.owned and "Already has it" or nil or "";
    renderButton();

    if p88 and (not p88.owned and u39.Enabled) then
        local v98 = u52;

        if u1 then
            u1.select(v98);

            return;
        end;

        if UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad" then
            GuiService.SelectedObject = v98;
        end;
    end;
end;

local function linkPad() -- Line: 495
    -- upvalues: u57 (copy), u43 (ref), u44 (ref), u52 (ref)
    local v99 = {};

    for _, v in u57 do
        table.insert(v99, v.button);
    end;

    table.sort(v99, function(p100, p101) -- Line: 500
        return p100.LayoutOrder < p101.LayoutOrder;
    end);
    local v102 = v99[1];
    u43.NextSelectionLeft = u43;
    u43.NextSelectionUp = u43;
    u43.NextSelectionRight = u44;
    u43.NextSelectionDown = v102 or u52;
    u44.NextSelectionLeft = u43;
    u44.NextSelectionUp = u44;
    u44.NextSelectionRight = u52;
    u44.NextSelectionDown = v102 or u52;

    for i, v in v99 do
        v.NextSelectionUp = v99[i - 1] or u43;
        v.NextSelectionDown = v99[i + 1] or v;
        v.NextSelectionLeft = v;
        v.NextSelectionRight = u52;
    end;

    u52.NextSelectionLeft = v102 or u44;
    u52.NextSelectionUp = u44;
    u52.NextSelectionDown = u52;
    u52.NextSelectionRight = u52;
end;

local function fillPlayers(p103: string) -- Line: 522
    -- upvalues: u57 (copy), Players (copy), LocalPlayer (copy), Color3_fromRGB_ret5 (ref), u42 (ref), label (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret9 (ref), choose (copy), linkPad (copy)
    for _, v in u57 do
        v.button:Destroy();
    end;

    table.clear(u57);
    local v104 = {};

    for _, v in Players:GetPlayers() do
        if v ~= LocalPlayer then
            table.insert(v104, v);
        end;
    end;

    table.sort(v104, function(p105, p106) -- Line: 533
        return p105.DisplayName:lower() < p106.DisplayName:lower();
    end);

    for i, v in v104 do
        local u107 = v:GetAttribute("Pass_" .. p103) == true and true or v:GetAttribute("Forever_" .. p103) ~= nil;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = v.Name;
        TextButton.Size = UDim2.new(1, 0, 0, 40);
        TextButton.BackgroundColor3 = Color3_fromRGB_ret5;
        TextButton.Text = "";
        TextButton.AutoButtonColor = true;
        TextButton.LayoutOrder = i;
        TextButton.Parent = u42;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 3);
        UICorner.Parent = TextButton;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Size = UDim2.fromOffset(28, 28);
        ImageLabel.Position = UDim2.fromOffset(6, 6);
        ImageLabel.BackgroundColor3 = Color3.fromRGB(20, 34, 68);
        ImageLabel.ImageTransparency = u107 and 0.5 or 0;
        ImageLabel.Parent = TextButton;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 14);
        UICorner2.Parent = ImageLabel;
        local UserId = v.UserId;
        task.spawn(function() -- Line: 447
            -- upvalues: Players (ref), UserId (copy), ImageLabel (copy)
            local success, result = pcall(Players.GetUserThumbnailAsync, Players, UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150);

            if success and ImageLabel.Parent then
                ImageLabel.Image = result;
            end;
        end);
        local v108;

        if u107 then
            v108 = Color3_fromRGB_ret2;
        else
            v108 = Color3_fromRGB_ret;
        end;

        label(TextButton, v.DisplayName, 19, v108, {
            Position = UDim2.fromOffset(42, 0),
            Size = UDim2.new(1, u107 and -110 or -50, 1, 0)
        });

        if u107 then
            label(TextButton, "OWNED", 17, Color3_fromRGB_ret3, {
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -10, 0, 0),
                Size = UDim2.fromOffset(64, 40),
                TextXAlignment = Enum.TextXAlignment.Right
            });
        end;

        local UserId2 = v.UserId;
        local v109 = {
            button = TextButton
        };
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3_fromRGB_ret9;
        UIStroke.Thickness = 1;
        UIStroke.Transparency = 0.45;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = TextButton;
        v109.stroke = UIStroke;
        u57[UserId2] = v109;
        TextButton.Activated:Connect(function() -- Line: 560
            -- upvalues: choose (ref), v (copy), u107 (copy)
            choose({
                userId = v.UserId,
                display = v.DisplayName,
                name = v.Name,
                owned = u107
            });
        end);
    end;

    linkPad();
end;

function u8.open(u110: string) -- Line: 569
    -- upvalues: GamePasses (copy), Gifts (copy), u39 (ref), build (copy), u54 (ref), u56 (ref), u41 (ref), u7 (copy), u45 (ref), u46 (ref), u47 (ref), u43 (ref), fillPlayers (copy), choose (copy), u8 (copy), u58 (copy), MarketplaceService (copy), renderButton (copy), u59 (copy), u55 (ref), u60 (ref), GuiService (copy), u57 (copy), u1 (copy), ContextActionService (copy), UserInputService (copy)
    local u111 = GamePasses.LIST[u110];

    if not (u111 and Gifts.on(u110)) then
        return;
    end;

    if not u39 then
        build();
    end;

    u54 = u110;
    u56 = false;
    u41.Text = u7[u110] or u111.name;
    u45.BackgroundColor3 = u111.color:Lerp(Color3.fromRGB(0, 0, 0), 0.6);
    u46.Color = u111.color;
    u47.TextColor3 = u111.color;
    u43.Text = "";
    fillPlayers(u110);
    choose(nil);
    u39.Enabled = true;
    u8.fit();

    if not u58[u110] then
        task.spawn(function() -- Line: 590
            -- upvalues: Gifts (ref), u110 (copy), u111 (copy), MarketplaceService (ref), u58 (ref), renderButton (ref)
            local v112 = Gifts.PRODUCTS[u110] or 0;
            local v113;

            if v112 == 0 then
                v113 = u111.passId;
            else
                v113 = v112;
            end;

            local v114;

            if v112 == 0 then
                v114 = Enum.InfoType.GamePass;
            else
                v114 = Enum.InfoType.Product;
            end;

            local success, result = pcall(MarketplaceService.GetProductInfo, MarketplaceService, v113, v114);

            if success and (type(result) == "table" and type(result.PriceInRobux) == "number") then
                u58[u110] = result.PriceInRobux;
                renderButton();
            end;
        end);
    end;

    if not u59[u110] and u111.passId ~= 0 then
        task.spawn(function() -- Line: 603
            -- upvalues: MarketplaceService (ref), u111 (copy), u59 (ref), u110 (copy), u54 (ref), u55 (ref), choose (ref)
            local success, result = pcall(MarketplaceService.GetProductInfo, MarketplaceService, u111.passId, Enum.InfoType.GamePass);
            local v115 = success and (type(result) == "table" and tonumber(result.IconImageAssetId)) or 0;

            if v115 ~= 0 then
                u59[u110] = `rbxassetid://{v115}`;

                if u54 == u110 and u55 == nil then
                    choose(nil);
                end;
            end;
        end);
    end;

    u60 = GuiService.SelectedObject;
    local v116 = u43;
    local v117 = (1 / 0);

    for _, v in u57 do
        if v.button.LayoutOrder < v117 then
            v116 = v.button;
            v117 = v.button.LayoutOrder;
        end;
    end;

    if u1 then
        u1.open(u39, u8.close);
        u1.select(v116);

        return;
    end;

    ContextActionService:BindActionAtPriority("GiftPickerClose", function(p118, p119) -- Line: 627
        -- upvalues: u8 (ref)
        if p119 == Enum.UserInputState.Begin then
            u8.close();
        end;

        return Enum.ContextActionResult.Sink;
    end, false, Enum.ContextActionPriority.High.Value + 50, Enum.KeyCode.ButtonB);

    if UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad" then
        GuiService.SelectedObject = v116;
    end;
end;

function u8.close() -- Line: 639
    -- upvalues: u39 (ref), u54 (ref), u55 (ref), u1 (copy), ContextActionService (copy), UserInputService (copy), u60 (ref), GuiService (copy)
    if not (u39 and u39.Enabled) then
        return;
    end;

    u39.Enabled = false;
    u54 = nil;
    u55 = nil;

    if u1 then
        u1.closed(u39);
    else
        ContextActionService:UnbindAction("GiftPickerClose");

        if UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad" and (u60 and u60.Parent) then
            GuiService.SelectedObject = u60;
        end;
    end;

    u60 = nil;
end;

function u8.isOpen() -- Line: 657
    -- upvalues: u39 (ref)
    local v120;

    if u39 == nil then
        v120 = false;
    else
        v120 = u39.Enabled;
    end;

    return v120;
end;

function u8.find() -- Line: 663
    -- upvalues: u54 (ref), u43 (ref), u56 (ref), u61 (ref), u53 (ref), Gift (copy), choose (copy), renderButton (copy)
    local v121 = u54;
    local Text = u43.Text;

    if not (v121 and (not u56 and Text:gsub("%s", "") ~= "")) then
        return;
    end;

    u56 = true;
    u61 = Text;
    u53.Text = "";
    local success, result = pcall(Gift.InvokeServer, Gift, "Look", v121, Text);
    u56 = false;

    if u54 ~= v121 then
        return;
    end;

    if success and type(result) == "table" then
        if result.error then
            u53.Text = tostring(result.error) or "";
        else
            choose({
                userId = result.userId,
                display = tostring(result.display),
                name = tostring(result.name),
                owned = result.owned == true
            });
        end;
    else
        u53.Text = "Try again in a moment";
    end;

    renderButton();
end;

function u8.send() -- Line: 687
    -- upvalues: u54 (ref), u55 (ref), u56 (ref), renderButton (copy), u53 (ref), Gift (copy), u8 (copy)
    local v122 = u54;
    local v123 = u55;

    if not (v122 and (v123 and not (v123.owned or u56))) then
        return;
    end;

    u56 = true;
    renderButton();
    u53.Text = "";
    local CorePrompt = require(script.Parent:WaitForChild("CorePrompt"));
    CorePrompt.open();
    local v124, v125, v126 = pcall(Gift.InvokeServer, Gift, "Send", v122, v123.userId);

    if not (v124 and (v125 and v126 == nil)) then
        CorePrompt.close();
    end;

    u56 = false;

    if u54 ~= v122 then
        return;
    end;

    if v124 and v125 then
        u8.close();

        return;
    end;

    u53.Text = not (v124 and v126) and "Try again in a moment" or tostring(v126) or "";
    renderButton();
end;

LocalPlayer.AttributeChanged:Connect(function(p127) -- Line: 716
    -- upvalues: u54 (ref), renderButton (copy)
    if u54 and p127 == "GiftCredit_" .. u54 then
        renderButton();
    end;
end);

return u8;