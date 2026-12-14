-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local CFrame_Angles_ret = CFrame.Angles(-0.5235987755982988, 0, 0);
local u1 = CFrame.Angles(0, 0, -0.3490658503988659) * CFrame.Angles(1.3962634015954636, 0, 0);
local v2 = {};
local u3 = {};

function v2.play(u4: userdata, u5) -- Line: 16
    -- upvalues: u3 (copy), TweenService (copy), CFrame_Angles_ret (copy), u1 (copy)
    local v6 = u3[u4];

    if v6 then
        v6:Cancel();
    end;

    local function step(p7, p8: number, p9: any, u10: function?) -- Line: 21
        -- upvalues: TweenService (ref), u4 (copy), u3 (ref)
        local u11 = TweenService:Create(u4, TweenInfo.new(p8, Enum.EasingStyle.Quad, p9), {
            Grip = p7
        });
        u3[u4] = u11;
        u11.Completed:Once(function(p12) -- Line: 24
            -- upvalues: u10 (copy), u3 (ref), u4 (ref), u11 (copy)
            if p12 ~= Enum.PlaybackState.Completed then
                return;
            end;

            if u10 then
                u10();

                return;
            end;

            if u3[u4] == u11 then
                u3[u4] = nil;
            end;
        end);
        u11:Play();
    end;

    step(u5 * CFrame_Angles_ret, 0.07, Enum.EasingDirection.Out, function() -- Line: 36
        -- upvalues: step (copy), u5 (copy), u1 (ref)
        step(u5 * u1, 0.1, Enum.EasingDirection.In, function() -- Line: 37
            -- upvalues: step (ref), u5 (ref)
            step(u5, 0.25, Enum.EasingDirection.InOut);
        end);
    end);
end;

return v2;