-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
require(game.ReplicatedStorage.Stickers.StickerTypes);
local TweenService = game:GetService("TweenService");

local function getStats() -- Line: 28
    return require(game.ReplicatedStorage.ClientStatCache):Get();
end;

local u2 = {
    Book = {
        ShowSources = false,
        ShowFlavor = true,
        ShowButtons = true
    },
    Index = {
        ShowSources = true,
        ShowFlavor = true,
        ShowButtons = false
    }
};

function u1.new(p3) -- Line: 52
    -- upvalues: u1 (copy), u2 (copy)
    local v4 = {
        IsOpen = true,
        Sticker = nil,
        Mode = p3.Mode or "Book",
        PosOpen = p3.PosOpen,
        PosClosed = p3.PosClosed,
        Grids = {},
        Obj = script.StickerInspector:Clone()
    };
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(v4.Obj);
    setmetatable(v4, u1);
    v4.InfoBox = require(script.Parent.StickerInfoBox).new(u2[v4.Mode]);
    v4.InfoBox.Obj.Parent = v4.Obj;
    ScreenInfo.ResizeGui(v4.InfoBox.Obj);
    v4.InfoBox.ScreenInfoResized = true;
    v4:RegisterButtonListeners();

    return v4;
end;

function u1.SetMode(p5, p6) -- Line: 84
    -- upvalues: u2 (copy)
    if p6 == p5.Mode then
        return;
    end;

    p5:Close();
    p5.Mode = p6;
    p5.InfoBox:UpdateParams(u2[p6]);
end;

local function setButtonTransparency(p7, p8) -- Line: 97
    if p8 >= 1 then
        p7.Visible = false;

        return;
    end;

    p7.ButtonTop.BackgroundTransparency = p8;
    p7.BackgroundTransparency = p8;
    p7.ButtonTop.TextLabel.TextTransparency = p8;
    p7.ButtonTop.AutoButtonColor = p8 <= 0;
    p7.Visible = true;
end;

function u1.HighlightSticker(p9, p10) -- Line: 111
end;

function u1.Open(u11) -- Line: 120
    -- upvalues: TweenService (copy)
    if u11.IsOpen then
        return;
    end;

    u11.IsOpen = true;

    if u11.SlotIndicator then
        u11.SlotIndicator.ImageTransparency = 0;
    end;

    u11.Obj.Visible = true;
    local StickerLabel = u11.InfoBox.StickerLabel;
    StickerLabel.Rotation = -7;
    local v12 = TweenService:Create(StickerLabel, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Rotation = 4
    });
    v12:Play();
    u11.RotateTween = v12;

    if not u11.PosOpen then
        return;
    end;

    if u11.ToggleOpenTween then
        u11.ToggleOpenTween:Pause();
        u11.ToggleOpenTween = nil;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0);
    local u13 = TweenService:Create(u11.Obj, TweenInfo_new_ret, {
        Position = u11.PosOpen
    });
    u13:Play();
    u13.Completed:Connect(function(p14) -- Line: 173
        -- upvalues: u11 (copy), u13 (copy)
        if p14 == Enum.PlaybackState.Completed and u11.ToggleOpenTween == u13 then
            u11.ToggleOpenTween = nil;
        end;
    end);
    u11.ToggleOpenTween = u13;
end;

function u1.ToggleOpen(p15) -- Line: 185
    if p15.IsOpen then
        p15:Close();

        return;
    end;

    p15:Open();
end;

function u1.Close(u16) -- Line: 193
    if not u16.IsOpen then
        return;
    end;

    u16.IsOpen = false;

    if u16.SlotIndicator then
        u16.SlotIndicator:Hide();
    end;

    if not u16.PosClosed then
        u16:Hide();

        return;
    end;

    if u16.ToggleOpenTween then
        u16.ToggleOpenTween:Pause();
        u16.ToggleOpenTween = nil;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
    local v17 = {
        Position = u16.PosClosed
    };
    local u18 = game:GetService("TweenService"):Create(u16.Obj, TweenInfo_new_ret, v17);
    u18:Play();
    u18.Completed:Connect(function(p19) -- Line: 235
        -- upvalues: u16 (copy), u18 (copy)
        if p19 == Enum.PlaybackState.Completed then
            u16:Hide();

            if u16.ToggleOpenTween == u18 then
                u16.ToggleOpenTween = nil;
            end;
        end;
    end);
    u16.ToggleOpenTween = u18;
end;

function u1.Hide(p20) -- Line: 250
    if p20.RotateTween then
        p20.RotateTween:Cancel();
        p20.RotateTween = nil;
    end;

    p20.Obj.Visible = false;
end;

function u1.RegisterButtonListeners(u21) -- Line: 263
    local function assignButton(p22, u23) -- Line: 265
        local u24 = false;
        p22.MouseButton1Click:Connect(function() -- Line: 267
            -- upvalues: u24 (ref), u23 (copy)
            if u24 then
                return;
            end;

            u24 = true;
            u23();
            task.wait(0.1);
            u24 = false;
        end);
    end;

    local function u25() -- Line: 276
        -- upvalues: u21 (copy)
        if u21.Mode == "Index" then
            return;
        end;

        local Sticker = u21.Sticker;

        if not Sticker then
            return;
        end;

        if Sticker.BookIndex == 0 then
            require(script.Parent.StickerBookMenu).PressButtonClaimFromInbox(Sticker);

            return;
        end;

        if not Sticker:IsPlaced() then
            return;
        end;

        Sticker:ClearCanvasPos();
        u21:Update();
        require(game.ReplicatedStorage.Events).ClientCall("StickerPeel", Sticker);
        Sticker.CanvasID = 0;
        Sticker:SetX(0);
        Sticker:SetY(0);
        require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).UpdateSticker(Sticker);
    end;

    local u26 = false;
    u21.InfoBox.ButtonPeel.ButtonTop.MouseButton1Click:Connect(function() -- Line: 267
        -- upvalues: u26 (ref), u25 (copy)
        if u26 then
            return;
        end;

        u26 = true;
        u25();
        task.wait(0.1);
        u26 = false;
    end);
    local StickerBookMenu = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu);

    local function u27() -- Line: 325
        -- upvalues: u21 (copy), StickerBookMenu (copy)
        if u21.Mode == "Index" then
            return;
        end;

        if StickerBookMenu.PromptDiscard(u21.Sticker) then
            u21:Close();
            u21.Sticker = nil;
        end;
    end;

    local u28 = false;
    u21.InfoBox.ButtonDiscard.ButtonTop.MouseButton1Click:Connect(function() -- Line: 267
        -- upvalues: u28 (ref), u27 (copy)
        if u28 then
            return;
        end;

        u28 = true;
        u27();
        task.wait(0.1);
        u28 = false;
    end);

    local function u29() -- Line: 339
        -- upvalues: u21 (copy)
        u21:Close();
    end;

    local u30 = false;
    u21.Obj.TitleBar.CloseBar.MouseButton1Click:Connect(function() -- Line: 267
        -- upvalues: u30 (ref), u29 (copy)
        if u30 then
            return;
        end;

        u30 = true;
        u29();
        task.wait(0.1);
        u30 = false;
    end);
end;

function u1.SetSticker(u31, p32) -- Line: 345
    print(p32:ToString());

    if u31.Sticker == p32 then
        return false;
    end;

    u31.Sticker = p32;
    local TweenInfo_new_ret = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0);
    u31.Obj.Rotation = -30;
    local u33 = game:GetService("TweenService"):Create(u31.Obj, TweenInfo_new_ret, {
        Rotation = 4
    });
    u33:Play();
    u33.Completed:Connect(function(p34) -- Line: 373
        -- upvalues: u31 (copy), u33 (copy)
        if p34 == Enum.PlaybackState.Completed then
            u31.Visible = false;

            if u31.ToggleOpenTween == u33 then
                u31.ToggleOpenTween = nil;
            end;
        end;
    end);
    u31:Update();

    if u31.OnAssigns then
        for _, v in pairs(u31.OnAssigns) do
            v(p32);
        end;
    end;
end;

local u35 = {
    Peel = { Color3.fromRGB(255, 157, 20), Color3.fromRGB(166, 100, 13) },
    Claim = { Color3.fromRGB(32, 223, 29), Color3.fromRGB(52, 180, 32) },
    Discard = { Color3.fromRGB(227, 72, 52), Color3.fromRGB(156, 55, 37) }
};

function u1.Update(p36) -- Line: 412
    -- upvalues: u35 (copy)
    local Sticker = p36.Sticker;

    if not Sticker then
        return;
    end;

    local TypeDef = Sticker:GetTypeDef();
    p36.Obj.TitleBar.TextName.Text = TypeDef.Name;
    p36.InfoBox:UpdateToType(TypeDef);

    if not p36.InfoBox.ShowButtons then
        p36.InfoBox.Obj.BoxButtons.Visible = false;

        return;
    end;

    p36.InfoBox.Obj.BoxButtons.Visible = true;
    local ButtonPeel = p36.InfoBox.ButtonPeel;

    if Sticker.BookIndex > 0 then
        ButtonPeel.ButtonTop.TextLabel.Text = "Peel";
        ButtonPeel.ButtonTop.BackgroundColor3 = u35.Peel[1];
        ButtonPeel.BackgroundColor3 = u35.Peel[2];

        if Sticker:IsPlaced() then
            ButtonPeel.ButtonTop.BackgroundTransparency = 0;
            ButtonPeel.BackgroundTransparency = 0;
            ButtonPeel.ButtonTop.TextLabel.TextTransparency = 0;
            ButtonPeel.ButtonTop.AutoButtonColor = true;
            ButtonPeel.Visible = true;
        else
            ButtonPeel.ButtonTop.BackgroundTransparency = 0.8;
            ButtonPeel.BackgroundTransparency = 0.8;
            ButtonPeel.ButtonTop.TextLabel.TextTransparency = 0.8;
            ButtonPeel.ButtonTop.AutoButtonColor = false;
            ButtonPeel.Visible = true;
        end;
    else
        ButtonPeel.ButtonTop.TextLabel.Text = "Claim";
        ButtonPeel.ButtonTop.BackgroundColor3 = u35.Claim[1];
        ButtonPeel.BackgroundColor3 = u35.Claim[2];
        ButtonPeel.ButtonTop.BackgroundTransparency = 0;
        ButtonPeel.BackgroundTransparency = 0;
        ButtonPeel.ButtonTop.TextLabel.TextTransparency = 0;
        ButtonPeel.ButtonTop.AutoButtonColor = true;
        ButtonPeel.Visible = true;
    end;

    local RedeemReqs = Sticker:GetTypeDef().RedeemReqs;
    local v37 = (not RedeemReqs or Sticker:GetDupeFlag()) and true or not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(RedeemReqs);
    local ButtonDiscard = p36.InfoBox.ButtonDiscard;

    if v37 then
        ButtonDiscard.ButtonTop.TextLabel.Text = "Discard";
        ButtonDiscard.ButtonTop.BackgroundColor3 = u35.Discard[1];
        ButtonDiscard.BackgroundColor3 = u35.Discard[2];

        return;
    end;

    ButtonDiscard.ButtonTop.TextLabel.Text = "Redeem";
    ButtonDiscard.ButtonTop.BackgroundColor3 = u35.Claim[1];
    ButtonDiscard.BackgroundColor3 = u35.Claim[2];
end;

function u1.DoOnAssignSticker(p38, p39) -- Line: 506
    if p38.OnAssigns == nil then
        p38.OnAssigns = { p39 };

        return;
    end;

    table.insert(p38.OnAssigns, p39);
end;

function u1.DoStickerAssignmentCalls(p40) -- Line: 518
    if p40.OnAssigns then
        for _, v in pairs(p40.OnAssigns) do
            v(p40.Sticker);
        end;
    end;
end;

return u1;