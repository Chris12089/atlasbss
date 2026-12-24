-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local TweenService = game:GetService("TweenService");
local u2 = script.GuiTile:Clone();

function u1.new(p3) -- Line: 16
    -- upvalues: u1 (copy), u2 (copy)
    local u4 = {};
    setmetatable(u4, u1);
    u4.Alive = true;
    u4.Grid = nil;
    u4.InputActive = true;
    u4.Flipped = false;
    u4.Obj = u2:Clone();
    u4.StageGrow = u4.Obj.StageGrow;
    u4.StagePop = u4.StageGrow.StagePop;
    u4.StageFlip = u4.StagePop.StageFlip;
    u4.Card = u4.StageFlip.ObjCard;
    u4.Border = u4.Card.ObjBorder;
    u4.Content = u4.Card.ObjContent;
    u4.Button = u4.Card.ObjButton;
    u4.Button.Visible = false;
    u4.FreezeHoverGrowth = false;
    u4.FlipTween = nil;
    u4.FlipHidden = false;
    u4.FlippedGoal = false;
    u4.LastFlippedPercent = 0;
    u4.FlippedPercent = Instance.new("NumberValue");
    u4.FlippedPercent:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 72
        -- upvalues: u4 (copy)
        if not u4.Alive then
            return;
        end;

        u4:SetFlippedPercent(u4.FlippedPercent.Value);
    end);
    u4:SetColor((p3 or {}).Color or Color3.fromRGB(255, 255, 255));

    return u4;
end;

function u1.GetCard(p5) -- Line: 84
    return p5.Card;
end;

function u1.SetCount(p6, p7) -- Line: 89
    if not p6.CountLbl then
        p6.CountLbl = script.TextCount:Clone();
        p6.CountLbl.Parent = p6.Content:FindFirstChild("ObjImage");
    end;

    p6.CountLbl.Text = "x" .. p7;
end;

function u1.GetBorder(p8) -- Line: 100
    return p8.Border;
end;

function u1.GetContent(p9) -- Line: 104
    return p9.Content;
end;

function u1.SetImage(p10, p11) -- Line: 108
    p10.Content.ObjImage.Image = p11;
end;

function u1.SetImageTransparency(p12, p13) -- Line: 112
    p12.Content.ObjImage.ImageTransparency = p13;
end;

function u1.SetSize(p14, p15) -- Line: 117
    p14.Obj.Size = p15;
end;

function u1.SetInputActive(p16, p17) -- Line: 121
    p16.InputActive = p17;
end;

function u1.OnClick(u18, u19) -- Line: 125
    u18.Button.Visible = true;
    u18.Button.Activated:Connect(function(p20) -- Line: 129
        -- upvalues: u18 (copy), u19 (copy)
        if not u18:CheckInputActive() then
            return;
        end;

        u19();
    end);
end;

function u1.SetRotation(p21, p22) -- Line: 137
    p21.StageGrow.Rotation = p22;
end;

function u1.AnimSway(u23, p24, p25, p26) -- Line: 144
    local u27 = p24 or 0.4;
    local u28 = p25 or 30;
    local u29 = (u23.SwayAnimId or 0) + 1;
    u23.SwayAnimId = u29;
    local u30 = nil;
    local u31 = 0;
    local u32 = p26 or 0;

    local function updateSway(p33) -- Line: 160
        -- upvalues: u31 (ref), u32 (ref), u23 (copy), u27 (ref), u29 (copy), u30 (ref), u28 (ref)
        u31 = u31 + p33;

        if u31 < u32 then
            return;
        end;

        local v34 = u31 - u32;

        if not (u23.Alive and (u27 > v34 and u23.SwayAnimId == u29)) then
            u23:SetRotation(0);
            u30:Disconnect();

            return;
        end;

        local v35 = v34 / u27;
        local v36;

        if v35 < 0.25 then
            local v37 = v35 / 0.25;
            v36 = -u28 * (v37 * v37);
        elseif v35 < 0.75 then
            local v38 = (v35 - 0.25) / 0.5;
            v36 = -u28 + u28 * 2 * (v38 * v38);
        else
            local v39 = (v35 - 0.75) / 0.25;
            v36 = u28 - u28 * (v39 * v39);
        end;

        u23:SetRotation(v36);
    end;

    u30 = game:GetService("RunService").RenderStepped:Connect(updateSway);
end;

function u1.CheckInputActive(p40) -- Line: 213
    if p40.InputActive then
        return not p40.Slot and true or p40.Slot:CheckInputActive();
    end;

    return false;
end;

function u1.SetFreezeHoverGrow(p41, p42) -- Line: 225
    p41.FreezeHoverGrow = p42;
end;

function u1.HoverGrow(p43) -- Line: 229
    p43.StageGrow:TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true);
end;

function u1.HoverShrink(p44) -- Line: 239
    p44.StageGrow:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true);
end;

function u1.GrowOnHover(u45, p46) -- Line: 250
    local v47 = u45.GrowOnHoverListeners ~= nil;

    if p46 == v47 then
        return;
    end;

    if v47 then
        for _, v in ipairs(u45.GrowOnHoverListeners) do
            v:Disconnect();
        end;

        u45.GrowOnHoverListners = nil;

        return;
    end;

    local v48 = {};
    u45.GrowOnHoverListeners = v48;
    table.insert(v48, u45.StageGrow.MouseEnter:Connect(function(p49, p50) -- Line: 267
        -- upvalues: u45 (copy)
        if not u45:CheckInputActive() then
            return;
        end;

        if u45.FreezeHoverGrow then
            return;
        end;

        u45:HoverGrow();
    end));
    table.insert(v48, u45.StageGrow.MouseLeave:Connect(function(p51, p52) -- Line: 273
        -- upvalues: u45 (copy)
        if u45.FreezeHoverGrow then
            return;
        end;

        u45:HoverShrink();
    end));
end;

function u1.IsInWorkspace(p53) -- Line: 284
    return true;
end;

function u1.Pop(p54, p55, p56) -- Line: 290
    if not p54:IsInWorkspace() then
        return;
    end;

    local StagePop = p54.StagePop;
    StagePop.Size = p55 or UDim2.new(0.7, 0, 0.7, 0);
    StagePop:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, p56 or 0.7, true);
end;

function u1.SetFlippedPercent(p57, p58) -- Line: 305
    if p58 == p57.LastFlippedPercent then
        return;
    end;

    p57.LastFlippedPercent = p58;
    local v59 = math.abs(p58 - 0.5) * 2;
    p57.StageFlip.Size = UDim2.new(v59, 0, 1, 0);
    local v60 = p58 >= 0.5;

    if v60 ~= p57.FlipHidden then
        p57.FlipHidden = v60;

        if v60 then
            p57.Content.Visible = false;
            p57.Border.Visible = false;
            p57.Card.ImageColor3 = p57.BGColorClosed;

            return;
        end;

        p57.Content.Visible = true;
        p57.Border.Visible = true;
        p57.Card.ImageColor3 = p57.BGColorOpen;
    end;
end;

function u1.SetColor(p61, p62) -- Line: 347
    p61.Color = p62;
    p61.BGColorOpen = p61.Color:lerp(Color3.fromRGB(0, 0, 0), 0.1);
    p61.BGColorClosed = p61.Color;
    p61.Border.ImageColor3 = p61.Color;

    if p61.Flipped then
        p61.Card.ImageColor3 = p61.BGColorClosed;

        return;
    end;

    p61.Card.ImageColor3 = p61.BGColorOpen;
end;

function u1.SetPosition(p63, p64) -- Line: 364
    p63.Obj.Position = p64;
end;

function u1.GetObj(p65) -- Line: 370
    return p65.Obj;
end;

function u1.GetSlot(p66) -- Line: 375
    return p66.Slot;
end;

function u1.SetSlot(p67, p68) -- Line: 380
    p67.Slot = p68;
end;

function u1.AddContent(p69, p70) -- Line: 384
    p70.Parent = p69.Content;
end;

function u1.CancelFlipTween(p71) -- Line: 391
    if not p71.FlipTween then
        return;
    end;

    p71.FlipTween:Pause();
    p71.FlipTween = nil;
end;

function u1.StartFlipTween(u72, p73, p74) -- Line: 397
    -- upvalues: TweenService (copy)
    u72:CancelFlipTween();

    if p74 then
        u72.FlippedPercent.Value = p73;

        return;
    end;

    local v75 = math.abs(p73 - 0.5) * 2 * 0.2;
    local TweenInfo_new_ret = TweenInfo.new(v75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    local u76 = TweenService:Create(u72.FlippedPercent, TweenInfo_new_ret, {
        Value = p73
    });
    u76.Completed:Connect(function(p77) -- Line: 411
        -- upvalues: u72 (copy), u76 (copy)
        if u72.FlipTween == u76 then
            u72.FlipTween = nil;
        end;
    end);
    u72.FlipTween = u76;
    u76:Play();
end;

function u1.FlipUp(p78, p79) -- Line: 420
    if not p78.Flipped then
        return;
    end;

    p78.Flipped = false;
    p78:StartFlipTween(0, p79);
end;

function u1.FlipDown(p80, p81) -- Line: 426
    if p80.Flipped then
        return;
    end;

    p80.Flipped = true;
    p80:StartFlipTween(1, p81);
end;

function u1.Flip(p82) -- Line: 434
    local v83;

    if p82.Flipped then
        p82.Flipped = false;
        v83 = 0;
    else
        p82.Flipped = true;
        v83 = 1;
    end;

    p82:StartFlipTween(v83);
end;

function u1.Destroy(p84) -- Line: 450
    if not p84.Alive then
        return;
    end;

    p84.Obj:Destroy();
    p84.FlippedPercent:Destroy();
    p84.Alive = false;
end;

return u1;