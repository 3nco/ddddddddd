-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local BatSwing = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("BatSwing"));
local MeleeAim = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("MeleeAim"));
local script_Parent = script.Parent;
local BatSwing2 = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("BatSwing");
local PunchWhoosh = ReplicatedStorage:WaitForChild("Sounds"):FindFirstChild("PunchWhoosh");
local Grip = script_Parent.Grip;
local u1 = 0;
script_Parent.Activated:Connect(function() -- Line: 20
    -- upvalues: u1 (ref), BatSwing2 (copy), MeleeAim (copy), PunchWhoosh (copy), BatSwing (copy), script_Parent (copy), Grip (copy)
    if os.clock() - u1 < 0.8 then
        return;
    end;

    u1 = os.clock();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    BatSwing2:FireServer(MeleeAim.target(8, {
        radius = 0.6
    }));

    if PunchWhoosh then
        local v2 = PunchWhoosh:Clone();
        v2.PlaybackSpeed = 0.8;
        v2.Parent = workspace_CurrentCamera;
        v2:Play();
        task.delay(1, v2.Destroy, v2);
    end;

    BatSwing.play(script_Parent, Grip);
end);