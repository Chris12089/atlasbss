-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2) -- Line: 7
    -- upvalues: u1 (copy)
    local v3 = p2 or {};
    local v4 = {
        ScreenInfoResized = nil,
        Obj = v3.Obj or script.StickerInfoBox:Clone(),
        ShowSources = v3.ShowSources,
        ShowButtons = v3.ShowButtons,
        ShowFlavor = v3.ShowFlavor
    };
    setmetatable(v4, u1);
    v4.ButtonPeel = v4.Obj.BoxButtons.ButtonPeel;
    v4.ButtonDiscard = v4.Obj.BoxButtons.ButtonDiscard;
    v4.StickerLabel = v4.Obj.BoxGenInfo.BoxIcon.Icon;

    return v4;
end;

function u1.UpdateParams(p5, p6) -- Line: 28
    p5.ShowSources = p6.ShowSources;
    p5.ShowButtons = p6.ShowButtons;
    p5.ShowFlavor = p6.ShowFlavor;
    p5.Obj.BoxSources.Visible = p5.ShowSources;
    p5.Obj.BoxButtons.Visible = p5.ShowButtons;
    p5.Obj.TextFlavor.Visible = p5.ShowFlavor;
end;

function u1.SetSticker(p7, p8, p9) -- Line: 39
    p7:UpdateToType(p8:GetTypeDef());
end;

function u1.UpdateToType(p10, p11, p12) -- Line: 46
    local Obj = p10.Obj;
    local BoxGenInfo = Obj.BoxGenInfo;
    BoxGenInfo.BoxIcon.Icon.Image = p11.Image;
    BoxGenInfo.BoxCategory.TextLabel.Text = p11.CosmeticType;
    local CosmeticTypes = require(game.ReplicatedStorage.CosmeticTypes);
    BoxGenInfo.BoxCategory.IconLabel.Image = CosmeticTypes.Get(p11.CosmeticType).Icon;
    BoxGenInfo.BoxTags.ProtoTagBeesmas.Visible = p11.Beesmas;
    BoxGenInfo.BoxTags.ProtoTagLimited.Visible = p11.Limited;

    if p11.Limited then
        pcall(function() -- Line: 71
            -- upvalues: BoxGenInfo (copy)
            require(game.ReplicatedStorage.Gui.LimitedTag).Gleam(BoxGenInfo.BoxTags.ProtoTagLimited);
        end);
    end;

    if p10.ShowFlavor then
        Obj.TextFlavor.TextScaled = false;
        Obj.TextFlavor.Text = "\"" .. p11.Description .. "\"";
        Obj.TextFlavor.Visible = true;
        Obj.TextFlavor.TextScaled = not Obj.TextFlavor.TextFits;
    else
        Obj.TextFlavor.Visible = false;
    end;

    Obj.TextStackBonus.TextScaled = true;

    if p11.StackBuffDesc then
        Obj.TextStackBonus.Text = "Stack Boost: " .. p11.StackBuffDesc;
    else
        Obj.TextStackBonus.Text = "Stack Boost: None";
    end;

    local v13 = p11.StackReward or {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 1
    };
    local v14 = require(game.ReplicatedStorage.ItemPackages).NumericDescription(v13);
    Obj.TextStackReward.TextScaled = true;
    Obj.TextStackReward.Text = "Stack Reward: " .. v14;
    local v15 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v15 then
        local Stickers = require(game.ReplicatedStorage.Stickers);
        local v16 = Stickers.CountStickersOfTypeInBook(v15, p11.Name);
        Obj.BoxGenInfo.BoxInBook.TextLabel.Text = tostring(v16);
        local v17 = Stickers.PlayerHasInStack(v15, p11.Name) and "Yes" or "No";
        Obj.BoxGenInfo.BoxInStack.TextLabel.Text = v17;
    end;

    if p10.ShowSources and p11.DescSources then
        local v18 = "";

        for i, v in ipairs(p11.DescSources) do
            v18 = v18 .. "•" .. " " .. v;

            if i < #p11.DescSources then
                v18 = v18 .. "\n";
            end;
        end;

        local TextService = game:GetService("TextService");
        local TextSources = Obj.BoxSources.TextSources;
        local Vector2_new_ret = Vector2.new(191, 1000);
        local TextSize = TextService:GetTextSize(v18, 14, Enum.Font.Highway, Vector2_new_ret);

        if p10.ScreenInfoResized then
            local TileScale = require(game.ReplicatedStorage.ScreenInfo).GetTileScale();
            TextSize = Vector2.new(TextSize.X * TileScale, TextSize.Y * TileScale);
        end;

        Obj.BoxSources.Size = UDim2.new(0, Obj.BoxSources.Size.X.Offset, 0, Obj.BoxSources.Size.Y.Offset + (TextSize.Y - TextSources.Size.Y.Offset));
        TextSources.Size = UDim2.new(0, TextSources.Size.X.Offset, 0, TextSize.Y);
        TextSources.Text = v18;
        Obj.BoxSources.Visible = true;
        TextSources.TextScaled = false;
        TextSources.TextScaled = not TextSources.TextFits;
    else
        Obj.BoxSources.Visible = false;
    end;

    if p10.ShowButtons then
        p10.Obj.BoxButtons.Visible = true;
    else
        p10.Obj.BoxButtons.Visible = false;
    end;

    p10:ResizeToContent();

    return Obj;
end;

function u1.HideSources(p19) -- Line: 197
    p19.Obj.BoxSources.Visible = false;
    p19:ResizeToContent();
end;

function u1.ShowSources(p20) -- Line: 202
    p20.Obj.BoxSources.Visible = true;
    p20:ResizeToContent();
end;

function u1.ChangeHeight(p21, p22) -- Line: 207
    local Obj = p21.Obj;
    Obj.Size = UDim2.new(0, Obj.Size.X.Offset, 0, Obj.Size.Y.Offset + p22);
end;

function u1.ResizeToContent(p23) -- Line: 218
    local Obj = p23.Obj;
    local AbsoluteContentSize = Obj.UIListLayout.AbsoluteContentSize;
    Obj.Size = UDim2.new(0, AbsoluteContentSize.X, 0, AbsoluteContentSize.Y + Obj.UIListLayout.Padding.Offset);
end;

function u1.ShowOptionsButtons(p24) -- Line: 225
    p24.Obj.BoxButtons.Visible = true;
    p24:ResizeToContent();
end;

function u1.HideOptionsButtons(p25) -- Line: 232
    p25.Obj.BoxButtons.Visible = false;
    p25:ResizeToContent();
end;

function u1.Test(u26) -- Line: 240
    -- upvalues: u1 (copy)
    local u27 = u1.new();
    u27:UpdateToType();
    u27.Obj.Position = UDim2.new(0.5, 0, 0.25, 0);
    task.spawn(function() -- Line: 250
        -- upvalues: u27 (copy), u26 (copy)
        while task.wait(1) do
            if u27.Obj.BoxSources.Visible then
                u27:HideSources();
            else
                u27:ShowSources();
                task.wait(1);
                local _ = u27.Obj.BoxButtons;
                u27:ShowOptionsButtons();
                u27:HideSources();
                u27.Obj.Parent = u26;
                task.wait(1);
                u27:HideOptionsButtons();
                task.wait(1);
            end;
        end;
    end);
end;

return u1;