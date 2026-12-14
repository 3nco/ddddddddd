-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local v1 = {};
local BindableEvent = Instance.new("BindableEvent");
v1.Changed = BindableEvent.Event;

local function read() -- Line: 19
    -- upvalues: UserInputService (copy)
    local success, result = pcall(function() -- Line: 20
        -- upvalues: UserInputService (ref)
        return UserInputService.PreferredInput;
    end);

    if success and result then
        return result == Enum.PreferredInput.Gamepad and "Gamepad" or (result == Enum.PreferredInput.Touch and "Touch" or "Keyboard");
    end;

    local LastInputType = UserInputService:GetLastInputType();

    return LastInputType == Enum.UserInputType.Touch and "Touch" or (LastInputType.Name:sub(1, 7) == "Gamepad" and "Gamepad" or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and "Touch" or "Keyboard"));
end;

local u2 = read();

function v1.get() -- Line: 45
    -- upvalues: u2 (ref)
    return u2;
end;

local function update() -- Line: 49
    -- upvalues: read (copy), u2 (ref), BindableEvent (copy)
    local v3 = read();

    if v3 ~= u2 then
        u2 = v3;
        BindableEvent:Fire(v3);
    end;
end;

pcall(function() -- Line: 56
    -- upvalues: UserInputService (copy), update (copy)
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(update);
end);
UserInputService.LastInputTypeChanged:Connect(update);
local u4 = {
    { "%f[%a]Press %[Left Click%]", "Press [R2]", "Tap" },
    { "%f[%a]press %[Left Click%]", "press [R2]", "tap" },
    { "%f[%a]Press %[Right Click%]", "Press [L2]", "Tap [THROW]" },
    { "%f[%a]press %[Right Click%]", "press [L2]", "tap [THROW]" },
    { "%f[%a]Hold %[C%]", "Press [R3]", "Tap [SNEAK]" },
    { "%f[%a]hold %[C%]", "press [R3]", "tap [SNEAK]" },
    { "%f[%a]Press %[C%]", "Press [R3]", "Tap [SNEAK]" },
    { "%f[%a]press %[C%]", "press [R3]", "tap [SNEAK]" },
    { "%f[%a]Press %[E%]", "Press [X]", "Tap [STASH]" },
    { "%f[%a]press %[E%]", "press [X]", "tap [STASH]" },
    { "%f[%a]Hold %[E%]", "Hold [X]", "Hold the prompt" },
    { "%f[%a]hold %[E%]", "hold [X]", "hold the prompt" },
    { "%f[%a]Press %[Q%]", "Press [B]", "Tap [DROP]" },
    { "%f[%a]press %[Q%]", "press [B]", "tap [DROP]" },
    { "%f[%a]Press %[F%]", "Press [Y]", "Tap [OPEN]" },
    { "%f[%a]press %[F%]", "press [Y]", "tap [OPEN]" },
    { "Right%-click it", "Press L2 on it", "Tap SWIPE at it" },
    { "right%-click it", "press L2 on it", "tap SWIPE at it" },
    { "Right%-click a card swiper", "Press L2 on a card swiper", "Tap SWIPE at a card swiper" },
    { "right%-click a card swiper", "press L2 on a card swiper", "tap SWIPE at a card swiper" },
    { "Right%-click", "L2", "Tap THROW" },
    { "right%-click", "L2", "tap THROW" },
    { "%f[%a]Click and drag across", "Hold R2 and sweep across", "Hold WIPE and sweep across" },
    { "%f[%a]click and drag across", "hold R2 and sweep across", "hold WIPE and sweep across" },
    { "%f[%a]Click and hold on a wall", "Hold R2 on a wall", "Hold SPRAY on a wall" },
    { "%f[%a]click and hold on a wall", "hold R2 on a wall", "hold SPRAY on a wall" },
    { "%f[%a]Click and hold", "Hold R2", "Hold BURN" },
    { "%f[%a]click and hold", "hold R2", "hold BURN" },
    { "hold the mouse to fire", "hold R2 to fire", "hold FIRE to shoot" },
    { "%f[%a]click to fire", "press R2 to fire", "tap FIRE to shoot" },
    { "%f[%a]Click USE GOD MODE", "Press USE GOD MODE", "Tap USE GOD MODE" },
    { "%f[%a]Click it%f[%A]", "Press R2 on it", "Tap it" },
    { "%f[%a]click it%f[%A]", "press R2 on it", "tap it" },
    { "%f[%a]Click%f[%A]", "Press R2", "Tap" },
    { "%f[%a]click%f[%A]", "press R2", "tap" },
    { "%f[%a]Press E%f[%A]", "Press X", "Tap STASH" },
    { "%f[%a]press E%f[%A]", "press X", "tap STASH" },
    { "%f[%a]Hold E%f[%A]", "Hold X", "Hold the prompt" },
    { "%f[%a]hold E%f[%A]", "hold X", "hold the prompt" },
    { "%f[%a]Press Q%f[%A]", "Press B", "Tap DROP" },
    { "%f[%a]press Q%f[%A]", "press B", "tap DROP" },
    { "%f[%a]Press F%f[%A]", "Press Y", "Tap OPEN" },
    { "%f[%a]press F%f[%A]", "press Y", "tap OPEN" },
    { "%[J%] ", "[D-PAD ↑] ", "" }
};

function v1.words(p5: string, p6: string?) -- Line: 110
    -- upvalues: u2 (ref), u4 (copy)
    local v7 = p6 or u2;

    if v7 == "Keyboard" then
        return p5;
    end;

    local v8 = v7 == "Gamepad" and 2 or 3;

    for _, v in u4 do
        p5 = p5:gsub(v[1], v[v8]);
    end;

    return p5;
end;

return v1;