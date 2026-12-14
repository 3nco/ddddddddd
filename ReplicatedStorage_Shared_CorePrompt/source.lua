-- Decompiled with Potassium's decompiler.

local AvatarEditorService = game:GetService("AvatarEditorService");
local GuiService = game:GetService("GuiService");
local MarketplaceService = game:GetService("MarketplaceService");
local u1 = {};
local u2 = 0;
local BindableEvent = Instance.new("BindableEvent");
u1.changed = BindableEvent.Event;

function u1.open() -- Line: 29
    -- upvalues: u2 (ref), BindableEvent (copy)
    u2 = os.clock() + 120;
    BindableEvent:Fire();
end;

function u1.close() -- Line: 34
    -- upvalues: u2 (ref), BindableEvent (copy)
    if u2 == 0 then
        return;
    end;

    u2 = 0;
    BindableEvent:Fire();
end;

function u1.isOpen() -- Line: 42
    -- upvalues: u2 (ref), GuiService (copy)
    return os.clock() < u2 and true or GuiService.MenuIsOpen;
end;

for _, v in {
    MarketplaceService.PromptProductPurchaseFinished,
    MarketplaceService.PromptGamePassPurchaseFinished,
    MarketplaceService.PromptPurchaseFinished,
    MarketplaceService.PromptBundlePurchaseFinished,
    MarketplaceService.PromptSubscriptionPurchaseFinished,
    AvatarEditorService.PromptSetFavoriteCompleted
} do
    v:Connect(function() -- Line: 54
        -- upvalues: u1 (copy)
        u1.close();
    end);
end;

GuiService.MenuClosed:Connect(function() -- Line: 58
    -- upvalues: BindableEvent (copy)
    BindableEvent:Fire();
end);

return u1;