-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Format = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Format"));
local InputKind = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("InputKind"));
local Color3_fromRGB_ret = Color3.fromRGB(110, 235, 110);
local Color3_fromRGB_ret2 = Color3.fromRGB(140, 190, 255);
local TweenInfo_new_ret = TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local LocalPlayer = Players.LocalPlayer;
local HUD = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUD");
local Stats = HUD:WaitForChild("Stats");
local UIListLayout = Stats:WaitForChild("UIListLayout");
local StatsPop = HUD:WaitForChild("StatsPop");
local Gas = Stats:WaitForChild("Gas");
local TextButton = Instance.new("TextButton");
TextButton.Name = "StatsToggle";
TextButton.AnchorPoint = Vector2.new(1, 0.5);
TextButton.AutomaticSize = Enum.AutomaticSize.X;
TextButton.BackgroundColor3 = Gas.BackgroundColor3;
TextButton.BackgroundTransparency = Gas.BackgroundTransparency;
TextButton.FontFace = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Bold);
TextButton.TextSize = 19;
TextButton.TextColor3 = Gas:WaitForChild("Text").TextColor3;
TextButton.TextStrokeTransparency = 0.75;
TextButton.Text = "HIDE STATS";
TextButton.Visible = false;

for _, v in { "UICorner", "UIStroke", "UIPadding" } do
    local v1 = Gas:FindFirstChildOfClass(v);

    if v1 then
        v1:Clone().Parent = TextButton;
    end;
end;

TextButton.Parent = HUD;
local u2 = false;

local function handheld() -- Line: 78
    -- upvalues: InputKind (copy), UserInputService (copy)
    local v3;

    if InputKind.get() == "Touch" then
        v3 = true;
    else
        v3 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
    end;

    return v3;
end;

local UIScale = Instance.new("UIScale");
UIScale.Parent = Stats;

local function place() -- Line: 85
    -- upvalues: InputKind (copy), UserInputService (copy), GuiService (copy), TextButton (copy), Stats (copy), u2 (ref), UIListLayout (copy), UIScale (copy)
    local v4;

    if InputKind.get() == "Touch" then
        v4 = true;
    else
        v4 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
    end;

    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local TopbarInset = GuiService.TopbarInset;
    TextButton.Visible = v4;
    TextButton.Size = UDim2.fromOffset(0, (math.clamp(TopbarInset.Height - 16, 28, 40)));
    TextButton.Position = UDim2.new(1, -12, 0, TopbarInset.Min.Y + TopbarInset.Height / 2);
    local v5;

    if v4 then
        v5 = u2;
    else
        v5 = v4;
    end;

    Stats.Visible = not v5;
    local v6;

    if v4 then
        v6 = Vector2.new(1, 0);
    else
        v6 = Vector2.new(1, 1);
    end;

    Stats.AnchorPoint = v6;
    local v7;

    if v4 then
        v7 = UDim2.new(1, -12, 0, GuiService.TopbarInset.Height + 8);
    else
        v7 = UDim2.new(1, -18, 1, -18);
    end;

    Stats.Position = v7;
    local v8;

    if v4 then
        v8 = Enum.VerticalAlignment.Top;
    else
        v8 = Enum.VerticalAlignment.Bottom;
    end;

    UIListLayout.VerticalAlignment = v8;
    UIScale.Scale = v4 and math.min(ViewportSize.X, ViewportSize.Y) < 500 and 0.7 or (v4 and 0.85 or 1);
end;

place();
InputKind.Changed:Connect(place);
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(place);
GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(place);
TextButton.Activated:Connect(function() -- Line: 102
    -- upvalues: u2 (ref), TextButton (copy), place (copy)
    u2 = not u2;
    TextButton.Text = u2 and "SHOW STATS" or "HIDE STATS";
    place();
end);
local money = Format.money;

local function clockText(p9: number) -- Line: 110
    -- upvalues: ReplicatedStorage (copy)
    local v10 = (ReplicatedStorage:GetAttribute("NightArea") == "Bank" and 9 or 21) * 60 + p9;
    local v11 = v10 // 60 % 24;

    return string.format("%d:%02d %s", v11 % 12 == 0 and 12 or v11 % 12, v10 % 60, v11 >= 12 and "PM" or "AM");
end;

local function show(p12: string, p13: string?, p14: string?, p15: string?) -- Line: 121
    -- upvalues: Stats (copy)
    local v16 = Stats:FindFirstChild(p12);
    v16.Visible = p13 ~= nil;

    if p13 then
        v16:FindFirstChild("Text").Text = `{p13}: <font color="{p15}">{p14}</font>`;
    end;
end;

local function xpText() -- Line: 130
    -- upvalues: LocalPlayer (copy), Format (copy)
    local v17 = LocalPlayer:GetAttribute("Level") or 1;
    local v18 = LocalPlayer:GetAttribute("XP") or 0;

    return `{Format.short((math.max(0, v18 - 50 * v17 * (v17 - 1))))} XP`;
end;

local function render() -- Line: 137
    -- upvalues: ReplicatedStorage (copy), Stats (copy), money (copy), LocalPlayer (copy), clockText (copy), Format (copy)
    if ReplicatedStorage:GetAttribute("DebtPaidOff") then
        local Quota = Stats:FindFirstChild("Quota");
        Quota.Visible = true;
        Quota:FindFirstChild("Text").Text = "Quota: <font color=\"#6EEB6E\">DEBT PAID OFF</font>";
        Stats:FindFirstChild("DaysLeft").Visible = false;
    else
        local v19 = ReplicatedStorage:GetAttribute("QuotaProgress") or 0;
        local v20 = ReplicatedStorage:GetAttribute("QuotaTarget") or 0;
        local v21 = ReplicatedStorage:GetAttribute("Mode") ~= "Endless" and "Quota" or `Quota #{ReplicatedStorage:GetAttribute("QuotaNumber") or 1}`;
        local v22 = `{money(v19)}/{money(v20)}`;
        local Quota = Stats:FindFirstChild("Quota");
        Quota.Visible = v21 ~= nil;

        if v21 then
            Quota:FindFirstChild("Text").Text = `{v21}: <font color="#FF6E64">{v22}</font>`;
        end;

        local v23 = ReplicatedStorage:GetAttribute("DaysLeft") or 0;
        local v24 = v23 >= 1000000000 and "∞" or tostring(v23);
        local DaysLeft = Stats:FindFirstChild("DaysLeft");
        DaysLeft.Visible = true;
        DaysLeft:FindFirstChild("Text").Text = `Days left: <font color="#6EA8FF">{v24}</font>`;
    end;

    local v25 = `{LocalPlayer:GetAttribute("CutPercent") or (ReplicatedStorage:GetAttribute("CutPercent") or 0)}%`;
    local Cut = Stats:FindFirstChild("Cut");
    Cut.Visible = true;
    Cut:FindFirstChild("Text").Text = `Your cut: <font color="#F2C04E">{v25}</font>`;
    local v26 = {};
    local Attribute = ReplicatedStorage:GetAttribute("BoostXP");
    local Attribute2 = ReplicatedStorage:GetAttribute("BoostCash");
    local Attribute3 = ReplicatedStorage:GetAttribute("BoostCut");
    local Attribute4 = ReplicatedStorage:GetAttribute("RustyBoost");

    if Attribute4 == "XP" then
        Attribute = (Attribute or 1) * 2;
    elseif Attribute4 == "Cash" then
        Attribute2 = (Attribute2 or 1) * 2;
    end;

    local Attribute5 = ReplicatedStorage:GetAttribute("RustyCut");

    if Attribute5 then
        Attribute3 = (Attribute3 or 0) + Attribute5;
    end;

    if Attribute then
        local v27 = `{Attribute}x XP`;
        table.insert(v26, v27);
    end;

    if Attribute2 then
        local v28 = `{Attribute2}x cash`;
        table.insert(v26, v28);
    end;

    if Attribute3 then
        local v29 = `{Attribute3 > 0 and "+" or ""}{Attribute3}% cut`;
        table.insert(v26, v29);
    end;

    local v30 = #v26 > 0 and "Boost" or nil;
    local table_concat_ret = table.concat(v26, "  ");
    local Boost = Stats:FindFirstChild("Boost");
    Boost.Visible = v30 ~= nil;

    if v30 then
        Boost:FindFirstChild("Text").Text = `{v30}: <font color="#FF8AE2">{table_concat_ret}</font>`;
    end;

    local v31 = ReplicatedStorage:GetAttribute("NightActive") == true and "Time" or nil;
    local v32 = clockText(ReplicatedStorage:GetAttribute("NightMinutes") or 0);
    local Time = Stats:FindFirstChild("Time");
    Time.Visible = v31 ~= nil;

    if v31 then
        Time:FindFirstChild("Text").Text = `{v31}: <font color="#BFAEFF">{v32}</font>`;
    end;

    Stats:FindFirstChild("Ammo").Visible = false;
    Stats:FindFirstChild("Gas").Visible = false;
    Stats:FindFirstChild("ZipTies").Visible = false;
    local v33 = money(LocalPlayer:GetAttribute("Cash") or 0);
    local v34 = Format.level(LocalPlayer:GetAttribute("Level") or 1);
    local Text = Stats.Bottom:FindFirstChild("Text");
    local v35 = LocalPlayer:GetAttribute("Level") or 1;
    local v36 = LocalPlayer:GetAttribute("XP") or 0;
    Text.Text = `<font color="#6EEB6E">{v33}</font><font color="#8A8F99">  |  </font><font color="#7DB4FF">{`{Format.short((math.max(0, v36 - 50 * v35 * (v35 - 1))))} XP`}</font><font color="#8A8F99">  |  </font>LVL {v34}`;
end;

local function popUp(p37: string, p38) -- Line: 196
    -- upvalues: Stats (copy), TextButton (copy), UIListLayout (copy), StatsPop (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local v39, v40;

    if Stats.Visible then
        if Stats.AnchorPoint.Y == 0 then
            local v41 = Stats.Position.Y.Offset + UIListLayout.AbsoluteContentSize.Y + 34;
            v39 = UDim2.new(1, -12, 0, v41);
            v40 = UDim2.new(1, -12, 0, v41 + 24);
        else
            local v42 = -(UIListLayout.AbsoluteContentSize.Y + 24);
            v39 = UDim2.new(1, -18, 1, v42 + 10);
            v40 = UDim2.new(1, -18, 1, v42 - 14);
        end;
    else
        local v43 = TextButton.Position.Y.Offset + TextButton.Size.Y.Offset / 2 + 34;
        v39 = UDim2.new(1, -12, 0, v43);
        v40 = UDim2.new(1, -12, 0, v43 + 24);
    end;

    StatsPop.Text = p37;
    StatsPop.TextColor3 = p38;
    StatsPop.Position = v39;
    StatsPop.TextTransparency = 0;
    StatsPop.TextStrokeTransparency = 0.5;
    TweenService:Create(StatsPop, TweenInfo_new_ret, {
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        Position = v40
    }):Play();
end;

for _, v in { "QuotaTarget", "QuotaProgress", "QuotaNumber", "Mode", "DaysLeft", "DebtPaidOff", "CutPercent", "NightActive", "NightMinutes", "NightArea", "BoostXP", "BoostCash", "BoostCut", "RustyBoost", "RustyCut" } do
    ReplicatedStorage:GetAttributeChangedSignal(v):Connect(render);
end;

local u44 = LocalPlayer:GetAttribute("Cash") or 0;
local u45 = LocalPlayer:GetAttribute("XP") or 0;
LocalPlayer.AttributeChanged:Connect(function(p46) -- Line: 228
    -- upvalues: render (copy), LocalPlayer (copy), u44 (ref), popUp (copy), money (copy), Color3_fromRGB_ret (copy), u45 (ref), Format (copy), Color3_fromRGB_ret2 (copy)
    if p46 == "Ammo" or (p46 == "Shop_Pistol" or (p46 == "GasCans" or (p46 == "ZipTies" or p46 == "CutPercent"))) then
        render();

        return;
    end;

    if p46 ~= "Cash" and (p46 ~= "XP" and p46 ~= "Level") then
        return;
    end;

    local v47 = LocalPlayer:GetAttribute("Cash") or 0;
    local v48 = LocalPlayer:GetAttribute("XP") or 0;

    if u44 < v47 then
        popUp(`+{money(v47 - u44)}`, Color3_fromRGB_ret);
    elseif u45 < v48 then
        popUp(`+{Format.short(v48 - u45)} XP`, Color3_fromRGB_ret2);
    end;

    u44 = v47;
    u45 = v48;
    render();
end);
render();