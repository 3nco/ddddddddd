-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local u1 = {};

for _, v in require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("ShopCatalog")) do
    u1[v.id] = v.name;
end;

local u2 = {};

local function heldKind() -- Line: 30
    -- upvalues: LocalPlayer (copy)
    local Loot = workspace:FindFirstChild("Loot");

    for _, v in not Loot and {} or Loot:GetChildren() do
        if v:GetAttribute("HeldBy") == LocalPlayer.UserId then
            return v:GetAttribute("Kind");
        end;
    end;

    return nil;
end;

local function update(p3: userdata, p4: string?) -- Line: 40
    -- upvalues: LocalPlayer (copy), u1 (copy), u2 (copy)
    local Attribute = p3:GetAttribute("Requires");
    local Attribute2 = p3:GetAttribute("NeedsHeld");
    local v5 = nil;

    if Attribute == nil or (LocalPlayer:GetAttribute("Shop_" .. Attribute) or 0) >= 1 then
        if Attribute2 ~= nil and p4 ~= Attribute2 then
            v5 = p3:GetAttribute("NeedsText") or `Needs {u1[Attribute2] or Attribute2}`;
        end;
    else
        v5 = `Requires {u1[Attribute] or Attribute}`;
    end;

    if v5 then
        if not u2[p3] then
            u2[p3] = {
                action = p3.ActionText,
                hold = p3.HoldDuration
            };
        end;

        p3.ActionText = v5;
        p3.HoldDuration = 0;
    elseif u2[p3] then
        p3.ActionText = u2[p3].action;
        p3.HoldDuration = u2[p3].hold;
        u2[p3] = nil;
    end;

    local Attribute3 = p3:GetAttribute("NeedsItem");

    if Attribute3 then
        p3.Enabled = (LocalPlayer:GetAttribute(Attribute3) or 0) > 0;
    end;
end;

local u6 = nil;

local function updateAll() -- Line: 69
    -- upvalues: CollectionService (copy), update (copy), u6 (ref)
    for _, v in CollectionService:GetTagged("SkillPrompt") do
        if v:IsA("ProximityPrompt") then
            update(v, u6);
        end;
    end;
end;

local function watch(u7: userdata) -- Line: 77
    -- upvalues: u2 (copy), update (copy), u6 (ref)
    if not u7:IsA("ProximityPrompt") then
        return;
    end;

    u7:GetAttributeChangedSignal("Requires"):Connect(function() -- Line: 81
        -- upvalues: u7 (copy), u2 (ref), update (ref), u6 (ref)
        if u7:GetAttribute("Requires") == nil then
            u2[u7] = nil;
        end;

        update(u7, u6);
    end);
    update(u7, u6);
end;

CollectionService:GetInstanceAddedSignal("SkillPrompt"):Connect(watch);
CollectionService:GetInstanceRemovedSignal("SkillPrompt"):Connect(function(p8) -- Line: 92
    -- upvalues: u2 (copy)
    u2[p8] = nil;
end);

for _, v in CollectionService:GetTagged("SkillPrompt") do
    watch(v);
end;

LocalPlayer.AttributeChanged:Connect(function(p9) -- Line: 99
    -- upvalues: updateAll (copy)
    if p9:sub(1, 5) == "Shop_" or (p9 == "GasCans" or p9 == "ZipTies") then
        updateAll();
    end;
end);
task.spawn(function() -- Line: 106
    -- upvalues: heldKind (copy), u6 (ref), updateAll (copy)
    while true do
        local v10;

        repeat
            task.wait(0.25);
            v10 = heldKind();
        until v10 ~= u6;

        u6 = v10;
        updateAll();
    end;
end);