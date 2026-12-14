-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;

local function hideoutTruck() -- Line: 15
    -- upvalues: CollectionService (copy)
    for _, v in CollectionService:GetTagged("TravelTruck") do
        if v:GetAttribute("Location") == "Hideout" then
            return v:GetPivot().Position;
        end;
    end;

    return nil;
end;

local function faceTruck(p1: userdata) -- Line: 24
    -- upvalues: hideoutTruck (copy), workspace_CurrentCamera (copy)
    local HumanoidRootPart = p1:WaitForChild("HumanoidRootPart", 10);

    if not HumanoidRootPart then
        return;
    end;

    for i = 1, 6 do
        task.wait(0.05);
        local v2 = hideoutTruck();

        if not v2 or HumanoidRootPart.Position.Z > 750 then
            return;
        end;

        local v3 = (v2 - HumanoidRootPart.Position) * Vector3.new(1, 0, 1);

        if v3.Magnitude < 1 then
            return;
        end;

        local Position = workspace_CurrentCamera.CFrame.Position;
        workspace_CurrentCamera.CFrame = CFrame.lookAt(Position, Position + (v3.Unit * 0.9902680687415704 - Vector3.new(0, 0.1391731, 0)));
        local _ = i;
    end;
end;

LocalPlayer.CharacterAdded:Connect(faceTruck);

if LocalPlayer.Character then
    task.spawn(faceTruck, LocalPlayer.Character);
end;