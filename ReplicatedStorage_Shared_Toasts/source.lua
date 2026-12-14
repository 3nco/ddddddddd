-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local Font_new_ret = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium);
local Color3_fromRGB_ret = Color3.fromRGB(240, 242, 246);
local Color3_fromRGB_ret2 = Color3.fromRGB(10, 12, 16);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 26, 32);
local Font_new_ret2 = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Medium);
local u1 = {
    Good = "#6EEB6E",
    Info = "#6CB8FF",
    Bad = "#FF6E64",
    Error = "#FF6E64"
};
local u2 = { "[%+%-]?%$[%d,%.]+[KkMm]?", "%+?[%d,%.]+[KkMm]? XP", "LVL [%d,%.]+[KkMm]?" };
local v3 = {};
local u4 = nil;
local u5 = {};

local function escape(p6: string) -- Line: 52
    return p6:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

local function tint(p7: string, p8: string) -- Line: 56
    return `<font color="{p8}">{p7}</font>`;
end;

local function rich(p9: string, u10: string, p11: boolean?) -- Line: 61
    -- upvalues: u2 (copy)
    if p11 then
        return `<font color="{u10}">{p9:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")}</font>`;
    end;

    local v12, v13 = p9:match("^([^:]+:%s+)(.+)$");

    if v12 and #v12 <= 48 then
        return v12:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. `<font color="{u10}">{v13:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")}</font>`;
    end;

    local v14 = p9:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");

    for _, v in u2 do
        v14 = v14:gsub(v, function(p15) -- Line: 71
            -- upvalues: u10 (copy)
            return `<font color="{u10}">{p15}</font>`;
        end);
    end;

    return v14;
end;

local function getHolder() -- Line: 78
    -- upvalues: u4 (ref), Players (copy)
    if u4 and u4.Parent then
        return u4;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "Toasts";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 26;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    local Frame = Instance.new("Frame");
    Frame.Name = "Stack";
    Frame.AnchorPoint = Vector2.new(0.5, 0);
    Frame.Position = UDim2.fromScale(0.5, 0.19);
    Frame.Size = UDim2.fromOffset(660, 0);
    Frame.AutomaticSize = Enum.AutomaticSize.Y;
    Frame.BackgroundTransparency = 1;
    Frame.Parent = ScreenGui;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = Frame;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- Line: 104, Name: fit
        -- upvalues: UIScale (copy), workspace_CurrentCamera (copy)
        UIScale.Scale = math.clamp(workspace_CurrentCamera.ViewportSize.Y / 640, 0.75, 1);
    end);
    UIScale.Scale = math.clamp(workspace_CurrentCamera.ViewportSize.Y / 640, 0.75, 1);
    u4 = Frame;

    return Frame;
end;

local u16 = 0;

local function remove(u17) -- Line: 115
    -- upvalues: u5 (copy), TweenService (copy)
    local table_find_ret = table.find(u5, u17);

    if table_find_ret then
        table.remove(u5, table_find_ret);
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    TweenService:Create(u17.box, TweenInfo_new_ret, {
        BackgroundTransparency = 1
    }):Play();
    local v18 = TweenService:Create(u17.label, TweenInfo_new_ret, {
        TextTransparency = 1
    });
    v18.Completed:Connect(function() -- Line: 123
        -- upvalues: u17 (copy)
        u17.box:Destroy();
    end);
    v18:Play();
end;

function v3.show(p19: string, p20: string?, p21: number?, p22: boolean?) -- Line: 131
    -- upvalues: u5 (copy), remove (copy), u1 (copy), rich (copy), u16 (ref), Color3_fromRGB_ret2 (copy), Font_new_ret (copy), Color3_fromRGB_ret (copy), getHolder (copy), TweenService (copy)
    if type(p19) ~= "string" or p19 == "" then
        return;
    end;

    local v23 = p21 or 3;

    for _, v in u5 do
        if v.text == p19 then
            v.untilTime = os.clock() + v23;

            return;
        end;
    end;

    while #u5 >= 3 do
        remove(u5[1]);
    end;

    local v24 = u1[p20 or "Info"] or "#6CB8FF";
    local v25 = rich(p19, v24, p22);

    if not (p22 or p20 ~= "Bad" and p20 ~= "Error" or v25:find("<font", 1, true)) then
        v25 = `<font color="{v24}">{v25}</font>`;
    end;

    u16 = u16 + 1;
    local Frame = Instance.new("Frame");
    Frame.Name = "Toast";
    Frame.LayoutOrder = u16;
    Frame.AutomaticSize = Enum.AutomaticSize.XY;
    Frame.Size = UDim2.new();
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.BackgroundTransparency = 1;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 5);
    UICorner.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 12);
    UIPadding.PaddingRight = UDim.new(0, 12);
    UIPadding.PaddingTop = UDim.new(0, 5);
    UIPadding.PaddingBottom = UDim.new(0, 5);
    UIPadding.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.XY;
    TextLabel.Size = UDim2.new();
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 19;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextTransparency = 1;
    TextLabel.RichText = true;
    TextLabel.TextWrapped = true;
    TextLabel.Text = v25;
    TextLabel.Parent = Frame;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MaxSize = Vector2.new(620, (1 / 0));
    UISizeConstraint.Parent = TextLabel;
    Frame.Parent = getHolder();
    local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(Frame, TweenInfo_new_ret, {
        BackgroundTransparency = 0.25
    }):Play();
    TweenService:Create(TextLabel, TweenInfo_new_ret, {
        TextTransparency = 0
    }):Play();
    local u26 = {
        text = p19,
        box = Frame,
        label = TextLabel,
        untilTime = os.clock() + v23
    };
    table.insert(u5, u26);
    task.spawn(function() -- Line: 193
        -- upvalues: u5 (ref), u26 (copy), remove (ref)
        while table.find(u5, u26) and os.clock() < u26.untilTime do
            task.wait(0.1);
        end;

        if table.find(u5, u26) then
            remove(u26);
        end;
    end);
end;

local u27 = nil;

local function dropAlarm(u28) -- Line: 205
    -- upvalues: u27 (ref), TweenService (copy)
    if u27 == u28 then
        u27 = nil;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    TweenService:Create(u28.box, TweenInfo_new_ret, {
        BackgroundTransparency = 1
    }):Play();
    local v29 = TweenService:Create(u28.label, TweenInfo_new_ret, {
        TextTransparency = 1
    });
    v29.Completed:Connect(function() -- Line: 212
        -- upvalues: u28 (copy)
        u28.box:Destroy();
    end);
    v29:Play();
end;

function v3.alarm(p30: string, p31: number?) -- Line: 220
    -- upvalues: u27 (ref), dropAlarm (copy), Color3_fromRGB_ret3 (copy), Font_new_ret2 (copy), Color3_fromRGB_ret (copy), getHolder (copy), TweenService (copy)
    if type(p30) ~= "string" or p30 == "" then
        return;
    end;

    local v32 = p31 or 3;

    if u27 and u27.text == p30 then
        u27.untilTime = os.clock() + v32;

        return;
    end;

    if u27 then
        dropAlarm(u27);
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Alarm";
    Frame.LayoutOrder = -1;
    Frame.Size = UDim2.fromOffset(560, 0);
    Frame.AutomaticSize = Enum.AutomaticSize.Y;
    Frame.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.22, 0),
        NumberSequenceKeypoint.new(0.78, 0),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 60);
    UIPadding.PaddingRight = UDim.new(0, 60);
    UIPadding.PaddingTop = UDim.new(0, 4);
    UIPadding.PaddingBottom = UDim.new(0, 4);
    UIPadding.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 0);
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel.FontFace = Font_new_ret2;
    TextLabel.TextSize = 22;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextTransparency = 1;
    TextLabel.TextWrapped = true;
    TextLabel.Text = p30;
    TextLabel.Parent = Frame;
    Frame.Parent = getHolder();
    local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(Frame, TweenInfo_new_ret, {
        BackgroundTransparency = 0.12
    }):Play();
    TweenService:Create(TextLabel, TweenInfo_new_ret, {
        TextTransparency = 0
    }):Play();
    local u33 = {
        text = p30,
        box = Frame,
        label = TextLabel,
        untilTime = os.clock() + v32
    };
    u27 = u33;
    task.spawn(function() -- Line: 273
        -- upvalues: u27 (ref), u33 (copy), dropAlarm (ref)
        while u27 == u33 and os.clock() < u33.untilTime do
            task.wait(0.1);
        end;

        if u27 == u33 then
            dropAlarm(u33);
        end;
    end);
end;

return v3;