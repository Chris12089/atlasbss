-- Decompiled with Potassium's decompiler.

local GuiTile = require(game.ReplicatedStorage.Gui.GuiTile);
local u1 = {};
u1.__index = u1;
setmetatable(u1, GuiTile);
local StickerTypes = require(game.ReplicatedStorage.Stickers.StickerTypes);

local function assignButton(p2, u3) -- Line: 15
    local u4 = false;
    p2.MouseButton1Click:Connect(function() -- Line: 17
        -- upvalues: u4 (ref), u3 (copy)
        if u4 then
            return;
        end;

        u4 = true;
        u3();
        task.wait(0.1);
        u4 = false;
    end);
end;

function u1.new(p5, p6) -- Line: 27
    -- upvalues: GuiTile (copy), u1 (copy)
    if not p6 and p5 then
        p6 = p5.StickerType;
    end;

    local v7 = {
        Simple = true
    };

    if p5 then
        for i, v in p5 do
            v7[i] = v;
        end;
    end;

    local v8 = GuiTile.new(v7);

    if v7 then
        v8.HideCosmeticIcon = v7.HideCosmeticIcon;
    end;

    setmetatable(v8, u1);

    if p6 then
        v8:SetStickerType(p6);
    end;

    v8:SetImageTransparency(0);

    return v8;
end;

function u1.SetStickerFile(p9, p10) -- Line: 79
    if p9.StickerFile == p10 then
        return;
    end;

    p9.StickerFile = p10;
    p9:SetStickerType(p10:GetTypeName());
end;

function u1.SetStickerType(p11, p12) -- Line: 91
    -- upvalues: StickerTypes (copy)
    local v13 = StickerTypes.Get(p12);

    if not v13 then
        return;
    end;

    p11:SetImage(v13.Image, 1);
    p11:SetCosmeticType(v13.CosmeticType);
end;

function u1.ShowDiscardButton(u14) -- Line: 108
    if not u14.DiscardButton then
        local v15 = script.DiscardButton:Clone();
        v15.Parent = u14.Overlay;
        u14.DiscardButton = v15;

        local function u16() -- Line: 119
            -- upvalues: u14 (copy)
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).PromptDiscard(u14.StickerFile);
        end;

        local u17 = false;
        v15.MouseButton1Click:Connect(function() -- Line: 17
            -- upvalues: u17 (ref), u16 (copy)
            if u17 then
                return;
            end;

            u17 = true;
            u16();
            task.wait(0.1);
            u17 = false;
        end);

        return v15;
    end;

    u14.DiscardButton.Visible = true;
end;

function u1.HideDiscardButton(p18) -- Line: 130
    if not p18.DiscardButton then
        return;
    end;

    p18.DiscardButton.Visible = false;
end;

function u1.ShowClaimButton(u19) -- Line: 140
    if not u19.ClaimButton then
        local v20 = script.ClaimButton:Clone();
        v20.Parent = u19.Overlay;
        u19.ClaimButton = v20;

        local function u21() -- Line: 150
            -- upvalues: u19 (copy)
            require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).PressButtonClaimFromInbox(u19.StickerFile);
        end;

        local u22 = false;
        v20.MouseButton1Click:Connect(function() -- Line: 17
            -- upvalues: u22 (ref), u21 (copy)
            if u22 then
                return;
            end;

            u22 = true;
            u21();
            task.wait(0.1);
            u22 = false;
        end);

        return v20;
    end;

    u19.ClaimButton.Visible = true;
end;

function u1.HideClaimButton(p23) -- Line: 158
    if not p23.ClaimButton then
        return;
    end;

    p23.ClaimButton.Visible = false;
end;

function u1.SaveButtonStates(p24) -- Line: 164
    local v25;

    if p24.ClaimButton == nil then
        v25 = false;
    else
        v25 = p24.ClaimButton.Visible;
    end;

    p24.ClaimButtonWasVisible = v25;
    local v26;

    if p24.DiscardButton == nil then
        v26 = false;
    else
        v26 = p24.DiscardButton.Visible;
    end;

    p24.DiscardButtonWasVisible = v26;
end;

function u1.RevertButtonStates(p27) -- Line: 170
    if p27.ClaimButtonWasVisible then
        p27:ShowClaimButton();
    else
        p27:HideClaimButton();
    end;

    p27.ClaimButtonWasVisible = nil;

    if p27.DiscardButtonWasVisible then
        p27:ShowDiscardButton();
    else
        p27:HideDiscardButton();
    end;

    p27.DiscardButtonWasVisible = nil;
end;

function u1.HideButtons(p28) -- Line: 190
    p28:HideClaimButton();
    p28:HideDiscardButton();
end;

function u1.SetCosmeticType(p29, p30) -- Line: 196
    if p29.HideCosmeticIcon then
        return;
    end;

    if p30 == nil then
        local CategoryIcon = p29.Overlay:FindFirstChild("CategoryIcon");

        if CategoryIcon then
            CategoryIcon:Destroy();
        end;

        return;
    end;

    local v31 = require(game.ReplicatedStorage.CosmeticTypes).Get(p30);
    local v32 = script.CategoryIcon:Clone();
    v32.Image = v31.Icon;
    v32.Parent = p29.Overlay;
end;

function u1.GetCategoryIcon(p33) -- Line: 217
    return p33.Overlay:FindFirstChild("CategoryIcon");
end;

function u1.OnDragStart(p34) -- Line: 226
    p34:SaveButtonStates();
    p34:HideButtons();
end;

function u1.OnDragEnd(p35) -- Line: 233
    p35:RevertButtonStates();
end;

return u1;