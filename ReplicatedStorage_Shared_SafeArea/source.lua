-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local v1 = {};
local u2 = nil;
local BindableEvent = Instance.new("BindableEvent");
v1.changed = BindableEvent.Event;

local function rulerOf() -- Line: 35
    -- upvalues: u2 (ref), BindableEvent (copy), Players (copy)
    local v3 = u2;

    if v3 and v3.Parent then
        return v3;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SafeAreaRuler";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets;
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 44
        -- upvalues: BindableEvent (ref)
        BindableEvent:Fire();
    end);
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    u2 = ScreenGui;

    return ScreenGui;
end;

function v1.size() -- Line: 53
    -- upvalues: rulerOf (copy), GuiService (copy)
    local AbsoluteSize = rulerOf().AbsoluteSize;

    if AbsoluteSize.X >= 1 and AbsoluteSize.Y >= 1 then
        return AbsoluteSize;
    end;

    local ViewportSize = workspace.CurrentCamera.ViewportSize;

    return Vector2.new(ViewportSize.X, ViewportSize.Y - GuiService:GetGuiInset().Y);
end;

function v1.use(p4: userdata) -- Line: 64
    -- upvalues: rulerOf (copy)
    p4.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets;
    rulerOf();
end;

function v1.cover(p5: userdata) -- Line: 71
    p5.AnchorPoint = Vector2.zero;
    p5.Position = UDim2.fromOffset(-400, -400);
    p5.Size = UDim2.new(1, 800, 1, 800);
end;

return v1;