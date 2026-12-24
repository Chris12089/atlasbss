-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local TweenService = game:GetService("TweenService");
local u2 = script.GuiTile:Clone();
local u3 = script.GuiTileSimple:Clone();

function u1.new(p4) -- Line: 17
    -- upvalues: u1 (copy), u3 (copy), u2 (copy)
    local v5 = p4 or {};
    local u6 = {};
    setmetatable(u6, u1);
    u6.Alive = true;
    u6.Grid = nil;
    u6.InputActive = true;
    u6.Flipped = false;

    if v5.Simple then
        u6.Simple = true;
        u6.Obj = u3:Clone();
        local ObjImage = u6.Obj.ObjImage;
        u6.Image = ObjImage;
        u6.Content = ObjImage;
        u6.StageGrow = ObjImage;
        u6.StagePop = ObjImage;
    else
        u6.Simple = false;
        u6.Obj = u2:Clone();
        u6.StageGrow = u6.Obj.StageGrow;
        u6.StagePop = u6.StageGrow.StagePop;
        u6.StageFlip = u6.StagePop.StageFlip;
        u6.Card = u6.StageFlip.ObjCard;
        u6.Border = u6.Card.ObjBorder;
        u6.Content = u6.Card.ObjContent;
        u6.Button = u6.Card.ObjButton;
        u6.Image = u6.Content.ObjImage;
        u6.FlipTween = nil;
        u6.FlipHidden = false;
        u6.FlippedGoal = false;
        u6.LastFlippedPercent = 0;
        u6.FlippedPercent = Instance.new("NumberValue");
        u6.FlippedPercent:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 77
            -- upvalues: u6 (copy)
            if not u6.Alive then
                return;
            end;

            u6:SetFlippedPercent(u6.FlippedPercent.Value);
        end);
        u6.Button.Visible = false;
    end;

    u6.Overlay = u6.Obj.StageOverlay;
    u6.Backstage = u6.Obj.StageBackstage;
    u6.FreezeHoverGrowth = false;
    u6:SetColor(v5.Color or Color3.fromRGB(255, 255, 255));

    return u6;
end;

function u1.GetCard(p7) -- Line: 103
    return p7.Card;
end;

function u1.SetCount(p8, p9) -- Line: 108
    if not p8.CountLbl then
        p8.CountLbl = script.TextCount:Clone();
        p8.CountLbl.Parent = p8.Image;
    end;

    p8.CountLbl.Text = "x" .. p9;
end;

function u1.GetBorder(p10) -- Line: 119
    return p10.Border;
end;

function u1.GetContent(p11) -- Line: 123
    return p11.Content;
end;

function u1.SetImage(p12, p13, p14) -- Line: 127
    p12.Image.Image = p13;

    if p14 then
        p12.Image.Size = UDim2.new(p14, 0, p14, 0);
    end;
end;

function u1.GetImageObj(p15) -- Line: 136
    return p15.Image;
end;

function u1.SetImageTransparency(p16, p17) -- Line: 140
    p16.Image.ImageTransparency = p17;
end;

function u1.GetImageTransparency(p18) -- Line: 145
    return p18.Image.ImageTransparency;
end;

function u1.SetSize(p19, p20) -- Line: 149
    p19.Obj.Size = p20;
end;

function u1.SetInputActive(p21, p22) -- Line: 153
    p21.InputActive = p22;
end;

function u1.OnClick(u23, u24) -- Line: 157
    if not u23.Button then
        u23.Button = script.ObjButton:Clone();
        u23.Button.Parent = u23.Obj;
    end;

    u23.Button.Visible = true;
    u23.Button.Activated:Connect(function(p25) -- Line: 166
        -- upvalues: u23 (copy), u24 (copy)
        if not u23:CheckInputActive() then
            return;
        end;

        u24();
    end);
end;

function u1.SetRotation(p26, p27) -- Line: 174
    if p26.StageGrow then
        p26.StageGrow.Rotation = p27;

        return;
    end;

    p26.Image.Rotation = p27;
end;

function u1.AnimSway(u28, p29, p30, p31) -- Line: 184
    local u32 = p29 or 0.4;
    local u33 = p30 or 30;
    local u34 = (u28.SwayAnimId or 0) + 1;
    u28.SwayAnimId = u34;
    local u35 = nil;
    local u36 = 0;
    local u37 = p31 or 0;

    local function updateSway(p38) -- Line: 200
        -- upvalues: u36 (ref), u37 (ref), u28 (copy), u32 (ref), u34 (copy), u35 (ref), u33 (ref)
        u36 = u36 + p38;

        if u36 < u37 then
            return;
        end;

        local v39 = u36 - u37;

        if not (u28.Alive and (u32 > v39 and u28.SwayAnimId == u34)) then
            u28:SetRotation(0);
            u35:Disconnect();

            return;
        end;

        local v40 = v39 / u32;
        local v41;

        if v40 < 0.25 then
            local v42 = v40 / 0.25;
            v41 = -u33 * (v42 * v42);
        elseif v40 < 0.75 then
            local v43 = (v40 - 0.25) / 0.5;
            v41 = -u33 + u33 * 2 * (v43 * v43);
        else
            local v44 = (v40 - 0.75) / 0.25;
            v41 = u33 - u33 * (v44 * v44);
        end;

        u28:SetRotation(v41);
    end;

    u35 = game:GetService("RunService").RenderStepped:Connect(updateSway);
end;

function u1.IsolateImage(p45) -- Line: 253
    if p45.Simple then
        return;
    end;

    p45.Card.ImageTransparency = 1;
    p45.Card.ObjBorder.Visible = false;
    p45.Button.Visible = false;
    p45.Obj.BackgroundTransparency = 1;
    p45.Obj.BackgroundColor3 = Color3.fromRGB(math.random(255), math.random(255), math.random(255));
end;

function u1.CheckInputActive(p46) -- Line: 265
    if p46.InputActive then
        return not p46.Slot and true or p46.Slot:CheckInputActive();
    end;

    return false;
end;

function u1.SetFreezeHoverGrow(p47, p48) -- Line: 277
    p47.FreezeHoverGrow = p48;
end;

function u1.HoverGrow(p49) -- Line: 281
    (p49.StageGrow or p49.Image):TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true);
end;

function u1.HoverShrink(p50) -- Line: 292
    (p50.StageGrow or p50.Image):TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true);
end;

function u1.GrowOnHover(u51, p52) -- Line: 304
    local v53 = u51.GrowOnHoverListeners ~= nil;

    if p52 == v53 then
        return;
    end;

    if v53 then
        for _, v in ipairs(u51.GrowOnHoverListeners) do
            v:Disconnect();
        end;

        u51.GrowOnHoverListners = nil;

        return;
    end;

    local v54 = {};
    u51.GrowOnHoverListeners = v54;
    table.insert(v54, u51.StageGrow.MouseEnter:Connect(function(p55, p56) -- Line: 321
        -- upvalues: u51 (copy)
        if not u51:CheckInputActive() then
            return;
        end;

        if u51.FreezeHoverGrow then
            return;
        end;

        u51:HoverGrow();
    end));
    table.insert(v54, u51.StageGrow.MouseLeave:Connect(function(p57, p58) -- Line: 327
        -- upvalues: u51 (copy)
        if u51.FreezeHoverGrow then
            return;
        end;

        u51:HoverShrink();
    end));
end;

function u1.SetMouseoverText(p59, p60) -- Line: 336
    p59.MouseoverBoxConnections = require(game.ReplicatedStorage.Gui.MouseoverBox).Register(p59.Obj, p60);
end;

function u1.IsInWorkspace(p61) -- Line: 345
    return true;
end;

function u1.Pop(p62, p63, p64) -- Line: 351
    if not p62:IsInWorkspace() then
        return;
    end;

    if p63 then
        if type(p63) == "number" then
            p63 = UDim2.new(p63, 0, p63, 0);
        end;
    else
        p63 = UDim2.new(0.7, 0, 0.7, 0);
    end;

    local v65 = p62.StagePop or p62.Image;
    v65.Size = p63;
    v65:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, p64 or 0.7, true);
end;

function u1.SetFlippedPercent(p66, p67) -- Line: 375
    if p66.Simple then
        return;
    end;

    if p67 == p66.LastFlippedPercent then
        return;
    end;

    p66.LastFlippedPercent = p67;
    local v68 = math.abs(p67 - 0.5) * 2;

    if not p66.StageFlip then
        local _ = p66.Image;
    end;

    UDim2.new(v68, 0, 1, 0);
    local v69 = p67 >= 0.5;

    if v69 ~= p66.FlipHidden then
        p66.FlipHidden = v69;

        if v69 then
            p66.Content.Visible = false;
            p66.Border.Visible = false;
            p66.Card.ImageColor3 = p66.BGColorClosed;

            return;
        end;

        p66.Content.Visible = true;
        p66.Border.Visible = true;
        p66.Card.ImageColor3 = p66.BGColorOpen;
    end;
end;

function u1.SetColor(p70, p71) -- Line: 423
    if p70.Simple then
        return;
    end;

    p70.Color = p71;
    p70.BGColorOpen = p70.Color:lerp(Color3.fromRGB(0, 0, 0), 0.1);
    p70.BGColorClosed = p70.Color;
    p70.Border.ImageColor3 = p70.Color;

    if p70.Flipped then
        p70.Card.ImageColor3 = p70.BGColorClosed;

        return;
    end;

    p70.Card.ImageColor3 = p70.BGColorOpen;
end;

function u1.SetPosition(p72, p73) -- Line: 442
    p72.Obj.Position = p73;
end;

function u1.GetObj(p74) -- Line: 448
    return p74.Obj;
end;

function u1.GetSlot(p75) -- Line: 453
    return p75.Slot;
end;

function u1.SetSlot(p76, p77) -- Line: 458
    p76.Slot = p77;
end;

function u1.AddContent(p78, p79) -- Line: 462
    p79.Parent = p78.Content;
end;

function u1.CancelFlipTween(p80) -- Line: 469
    if not p80.FlipTween then
        return;
    end;

    p80.FlipTween:Pause();
    p80.FlipTween = nil;
end;

function u1.StartFlipTween(u81, p82, p83) -- Line: 475
    -- upvalues: TweenService (copy)
    if u81.Simple then
        return;
    end;

    u81:CancelFlipTween();

    if p83 then
        u81.FlippedPercent.Value = p82;

        return;
    end;

    local v84 = math.abs(p82 - 0.5) * 2 * 0.2;
    local TweenInfo_new_ret = TweenInfo.new(v84, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    local u85 = TweenService:Create(u81.FlippedPercent, TweenInfo_new_ret, {
        Value = p82
    });
    u85.Completed:Connect(function(p86) -- Line: 491
        -- upvalues: u81 (copy), u85 (copy)
        if u81.FlipTween == u85 then
            u81.FlipTween = nil;
        end;
    end);
    u81.FlipTween = u85;
    u85:Play();
end;

function u1.FlipUp(p87, p88) -- Line: 500
    if not p87.Flipped then
        return;
    end;

    p87.Flipped = false;
    p87:StartFlipTween(0, p88);
end;

function u1.FlipDown(p89, p90) -- Line: 506
    if p89.Flipped then
        return;
    end;

    p89.Flipped = true;
    p89:StartFlipTween(1, p90);
end;

function u1.Flip(p91) -- Line: 514
    local v92;

    if p91.Flipped then
        p91.Flipped = false;
        v92 = 0;
    else
        p91.Flipped = true;
        v92 = 1;
    end;

    p91:StartFlipTween(v92);
end;

function u1.DoOnDestroy(p93, p94) -- Line: 529
    if p93.OnDestroys then
        table.insert(p93.OnDestroys, p94);

        return;
    end;

    p93.OnDestroys = { p94 };
end;

function u1.Destroy(p95, p96) -- Line: 543
    if not p95.Alive then
        return;
    end;

    if not p96 and p95.Slot then
        p95.Slot:RemoveTile(true);
    end;

    if p95.OnDestroys then
        for _, v in pairs(p95.OnDestroys) do
            v();
        end;
    end;

    p95.Obj:Destroy();

    if p95.FlippedPercent then
        p95.FlippedPercent:Destroy();
    end;

    p95.Alive = false;
end;

function u1.DoOnPress(u97, p98) -- Line: 567
    if u97.OnPresses then
        table.insert(u97.OnPresses, p98);

        return;
    end;

    u97.OnPresses = { p98 };

    if not u97.Button then
        u97.Button = script.ObjButton:Clone();
        u97.Button.Parent = u97.Obj;
    end;

    u97.Button.Visible = true;
    local u99 = false;
    u97.Button.MouseButton1Click:Connect(function() -- Line: 587
        -- upvalues: u97 (copy), u99 (ref)
        if not u97.Alive then
            return;
        end;

        if u99 then
            return;
        end;

        u99 = true;

        for _, v in ipairs(u97.OnPresses) do
            v();
        end;

        task.wait(0.1);
        u99 = false;
    end);
end;

function u1.ShowCheckMark(p100) -- Line: 603
    local v101 = script.CheckMark:Clone();
    v101.Parent = p100.Overlay;

    return v101;
end;

return u1;