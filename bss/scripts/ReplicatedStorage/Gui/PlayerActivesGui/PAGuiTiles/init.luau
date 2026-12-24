-- Decompiled with Potassium's decompiler.

local v1 = {};
local OsTime = require(game.ReplicatedStorage.OsTime);
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local TimeString = require(game.ReplicatedStorage.TimeString);
local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);

local function makeProtoTile() -- Line: 15
    local Frame = Instance.new("Frame");
    Frame.Name = "IconObjTile";
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.new(1, 0, 1, 0);
    Frame.BorderSizePixel = 0;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "BG";
    Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
    Frame2.BackgroundTransparency = 0;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.new(0.5, 0, 0.5, 0);
    Frame2.Size = UDim2.new(1, 0, 1, 0);
    Frame2.Parent = Frame;
    Frame2.BorderSizePixel = 0;
    Frame2.ClipsDescendants = true;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Bar";
    Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    Frame3.BackgroundTransparency = 0.5;
    Frame3.AnchorPoint = Vector2.new(0.5, 1);
    Frame3.Position = UDim2.new(0.5, 0, 1, 0);
    Frame3.Parent = Frame2;
    Frame3.Size = UDim2.new(1, 0, 0, 0);
    Frame3.BorderSizePixel = 0;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "IconObj";
    ImageButton.Parent = Frame2;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.ImageTransparency = 0;
    ImageButton.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageButton.Position = UDim2.new(0.5, 0, 0.5, 0);
    ImageButton.Size = UDim2.new(1, 0, 1, 0);
    ImageButton.ImageTransparency = 0.1;
    ImageButton.BorderSizePixel = 0;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "CooldownObj";
    TextLabel.Text = "";
    TextLabel.AnchorPoint = Vector2.new(1, 1);
    TextLabel.TextSize = 10;
    TextLabel.Size = UDim2.new(1, 0, 0.2, 0);
    TextLabel.Position = UDim2.new(0.04, 0, 1, 0);
    TextLabel.Parent = Frame2;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = "Highway";
    TextLabel.TextColor3 = Color3.new(0.95, 0.95, 0.95);
    TextLabel.TextStrokeTransparency = 0.25;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "CountObj";
    TextLabel2.Text = "";
    TextLabel2.AnchorPoint = Vector2.new(1, 1);
    TextLabel2.TextSize = 10;
    TextLabel2.Size = UDim2.new(1, 0, 0.2, 0);
    TextLabel2.Position = UDim2.new(0.96, 0, 1, 0);
    TextLabel2.Parent = Frame2;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = "Highway";
    TextLabel2.TextColor3 = Color3.new(0.95, 0.95, 0.95);
    TextLabel2.TextStrokeTransparency = 0.25;

    return Frame;
end;

local u2 = script.ProtoTile:Clone();
u2.AutoButton.Visible = false;
local u74 = {
    SetIconObjImage = function(p3, p4) -- Line: 109
        p3.IconObj.Image = p4;
    end,

    SetIconObjColor = function(p5, p6) -- Line: 128
        p5.IconObj.ImageColor3 = p6;
    end,

    SetIconObjTransparency = function(p7, p8) -- Line: 132
        p7.IconObj.ImageTransparency = p8;
    end,

    CalibrateCooldownObjSize = function(p9) -- Line: 136
        local CooldownObj = p9.CooldownObj;
        local string_len_ret = string.len(CooldownObj.Text);

        if string_len_ret > 3 then
            CooldownObj.TextSize = p9.Grid.TextSize / (math.pow(string_len_ret - 3, 0.8) / 3 + 1);

            return;
        end;

        CooldownObj.TextSize = p9.Grid.TextSize;
    end,

    Destroy = function(p10) -- Line: 188
        if not p10.Alive then
            return;
        end;

        p10.Alive = false;

        if p10.PA then
            p10.PA.Tile = nil;
            p10.PA = nil;
        end;

        p10.CDInstances = -1;
        p10.AutoPressID = -1;
        p10.Obj:Destroy();

        if p10.HotkeyActionTag then
            game:GetService("ContextActionService"):UnbindAction(p10.HotkeyActionTag);
            p10.HotkeyActionTag = nil;
        end;
    end,

    SetMouseoverDesc = function(p11, p12) -- Line: 231
    end,

    IsInWorkspace = function(p13) -- Line: 249
        if not p13.Obj then
            return false;
        end;

        local Parent = p13.Obj.Parent;

        while Parent ~= nil do
            if Parent.Name == "ScreenGui" then
                return true;
            end;

            Parent = Parent.Parent;
        end;

        return false;
    end,

    ActivatePlayerActive = function(p14) -- Line: 271
        local v15, v16 = p14.PA:CanActivate();

        if not v15 then
            return false, v16;
        end;

        p14.PA:ClientActivate();

        return true;
    end,

    Click = function(p17) -- Line: 284
        if not p17.PA then
            return;
        end;

        if p17.PA.CanAutoPress then
            p17:SetAutoPress(false);
        end;

        p17:ActivatePlayerActive();
    end,

    SetAutoPress = function(u18, p19) -- Line: 333
        if u18.AutoPress == p19 then
            return;
        end;

        u18.AutoPress = p19;
        local u20 = u18.AutoPressID + 1;
        u18.AutoPressID = u20;
        local AutoButton = u18.Obj.AutoButton;

        if not p19 then
            AutoButton.ImageColor3 = Color3.fromRGB(204, 95, 98);
            AutoButton.ImageTransparency = 0.5;
            AutoButton.AutoButton.TextTransparency = 0.5;
            AutoButton.AutoButton.Text = " AUTO: OFF ";

            return;
        end;

        AutoButton.ImageColor3 = Color3.fromRGB(135, 255, 122);
        AutoButton.ImageTransparency = 0.2;
        AutoButton.AutoButton.TextTransparency = 0;
        AutoButton.AutoButton.Text = "  AUTO: ON  ";
        task.spawn(function() -- Line: 354
            -- upvalues: u18 (copy), u20 (copy)
            task.wait();

            while u18.AutoPressID == u20 do
                local v21, v22 = u18.PA:CanActivate();

                if v21 then
                    break;
                end;

                local v23 = not v22 and 0.1 or math.max(0.05, v22);
                task.wait(v23);
            end;

            while u18.AutoPressID == u20 do
                local v24, v25 = u18:ActivatePlayerActive();
                local v26;

                if v24 then
                    v26 = u18.PA.Cooldown + 0.1;
                else
                    v26 = not v25 and 0.1 or math.max(0.05, v25);
                end;

                task.wait(v26);
            end;
        end);
    end,

    Pop = function(p27) -- Line: 415
        if not p27:IsInWorkspace() then
            return;
        end;

        local Obj = p27.Obj;
        Obj.Size = UDim2.new(0.6, 0, 0.6, 0);
        Obj:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
    end,

    SetBarPercent = function(p28, p29) -- Line: 437
        p28.FillBarObj.Size = UDim2.new(1, 0, p29, 0);
    end,

    CancelBarTween = function(p30, p31) -- Line: 445
        if not p30.BarTween then
            return;
        end;

        p30.BarTween:Cancel();
        p30.FillBarObj.Size = UDim2.new(1, 0, p31 or 1, 0);
        p30.BarTween = nil;
    end,

    UpdateColor = function(p32) -- Line: 456
        local v33, v34;

        if p32.Phase == "Inactive" then
            if p32.Grid and p32.Grid.Highlighted then
                v33 = Color3.fromRGB(0, 150, 0);
                v34 = Color3.fromRGB(0, 130, 0);
            else
                v33 = Color3.fromRGB(150, 150, 150);
                v34 = Color3.fromRGB(130, 130, 130);
            end;
        elseif p32.Grid and p32.Grid.Highlighted then
            v33 = Color3.fromRGB(0, 220, 0);
            v34 = Color3.fromRGB(0, 255, 0);
        else
            v33 = Color3.fromRGB(200, 200, 200);
            v34 = Color3.fromRGB(255, 255, 255);
        end;

        p32.BorderObj.ImageColor3 = v33;
        p32.StageObj.BackgroundColor3 = v34;
    end,

    InitToInactive = function(p35, p36) -- Line: 500
        p35:CancelBarTween(p36);

        if p35.Phase == "Inactive" then
            return;
        end;

        p35.Phase = "Inactive";
        p35:SetIconObjTransparency(0.5);
        p35:UpdateColor();
    end,

    InitToActive = function(p37) -- Line: 521
        if p37.Phase == "Active" then
            return;
        end;

        p37.Phase = "Active";
        p37:UpdateColor();
        p37.CanAfford = true;
        p37:Pop();
        p37:SetIconObjTransparency(0);
        p37:SetBarPercent(0);
        p37.CooldownObj.TextTransparency = 1;
    end,

    ResolvePhase = function(p38, p39) -- Line: 551
        local PA = p38.PA;

        if not PA then
            return "Inactive";
        end;

        if not p39 then
            local v40, v41 = PA:IsOnCooldown();

            if v40 then
                return "Inactive", v41;
            end;
        end;

        return PA:CanAfford() and "Active" or "Inactive";
    end,

    InitCooldown = function(u42, p43, p44) -- Line: 605
        -- upvalues: OsTime (copy), TweenService (copy), TimeString (copy)
        local PA = u42.PA;

        if PA and (not PA.Cooldown or PA.Coolown == 0) then
            return;
        end;

        local v45 = p43 or (u42.PA.LastUseTime or 0);
        local v46 = p44 or u42.PA.Cooldown;
        local FillBarObj = u42.FillBarObj;
        local v47 = OsTime() - v45;

        if v46 <= v47 then
            return;
        end;

        u42.TimerStart = v45;
        u42.TimerDur = v46;
        local u48 = v46 - v47;
        u42:InitToInactive();
        local u49 = u42.CDInstances + 1;
        u42.CDInstance = u49;
        FillBarObj.Size = UDim2.new(1, 0, u48 / v46, 0);
        local u50 = TweenService:Create(FillBarObj, TweenInfo.new(u48, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Size = UDim2.new(1, 0, 0, 0)
        });
        u42.BarTween = u50;
        u50.Completed:Connect(function(p51) -- Line: 668
            -- upvalues: u42 (copy), u49 (copy), u50 (copy)
            if u42.CDInstance ~= u49 then
                return;
            end;

            if p51 == Enum.PlaybackState.Completed and u42:ResolvePhase(true) == "Active" then
                u42:InitToActive();
            end;

            if u42.BarTween == u50 then
                u42.BarTween = nil;
            end;
        end);
        u50:Play();
        task.spawn(function() -- Line: 698
            -- upvalues: u42 (copy), u49 (copy), u48 (copy), TimeString (ref)
            task.wait();

            if u42.CDInstance ~= u49 then
                return;
            end;

            u42.CooldownObj.TextTransparency = 0;
            local v52 = u48;

            while v52 > 0 do
                u42.CooldownObj.Text = TimeString(v52);
                task.wait((math.min(1, v52)));
                v52 = v52 - 1;

                if u42.CDInstance ~= u49 then
                    return;
                end;
            end;

            u42.CooldownObj.Text = "";
        end);
    end,

    ResolveCount = function(p53) -- Line: 730
        -- upvalues: ClientStatTools (copy)
        local PA = p53.PA;
        local v54 = true;

        if PA.CountFetch then
            local v55 = PA.CountFetch();
            p53.CountObj.Visible = true;
            p53.CountObj.Text = "x" .. v55;

            if v55 == 0 then
                v54 = false;
            end;
        else
            p53.CountObj.Visible = false;
        end;

        if v54 and (PA.Cost and not ClientStatTools.HasItem(PA.Cost)) then
            v54 = false;
        end;

        if v54 ~= p53.CanAfford then
            p53.CanAfford = v54;

            if v54 then
                p53:InitCooldown();

                return v54;
            end;

            p53:InitToInactive();
        end;

        return v54;
    end,

    ClientLoad = function(p56) -- Line: 793
        if p56.PA then
            p56.PA:ClientLoad();
        end;
    end,

    Refresh = function(p57) -- Line: 801
        local _ = p57.PA;
        p57:InitToActive();
        p57:InitCooldown();
        p57:ResolveCount();
    end,

    InitToHotkey = function(u58, p59) -- Line: 820
        -- upvalues: UserInputService (copy)
        if not UserInputService.KeyboardEnabled then
            u58.HotkeyObj.Visible = false;

            return;
        end;

        if not u58.HotkeyActionTag then
            u58.HotkeyActionTag = tostring(u58) .. "Hotkey";
        end;

        if u58.Hotkey == p59 then
            return;
        end;

        u58.Hotkey = p59;
        local ContextActionService = game:GetService("ContextActionService");
        ContextActionService:UnbindAction(u58.HotkeyActionTag);
        u58.HotkeyObj.Text = "[" .. UserInputService:GetStringForKeyCode(p59) .. "]";
        u58.HotkeyObj.Visible = true;
        local u60 = false;
        ContextActionService:BindAction(u58.HotkeyActionTag, function(p61, p62, p63) -- Line: 849
            -- upvalues: u60 (ref), u58 (copy)
            if p62 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if u60 then
                return Enum.ContextActionResult.Pass;
            end;

            if u58.Alive and u58.PA then
                u58:Click();
            end;

            task.wait(0.03333333333333333);
            u60 = false;
        end, false, p59);
    end,

    InitToGamepadHotkey = function(u64, p65) -- Line: 868
        -- upvalues: UserInputService (copy)
        u64.HotkeyObj.Visible = false;

        if not u64.HotkeyActionTag then
            u64.HotkeyActionTag = tostring(u64) .. "Hotkey" .. UserInputService:GetStringForKeyCode(p65);
        end;

        if u64.Hotkey == p65 then
            return;
        end;

        u64.Hotkey = p65;
        local GamepadHotkey = u64.Obj.Stage.GamepadHotkey;
        GamepadHotkey.Image = game.UserInputService:GetImageForKeyCode(p65);
        GamepadHotkey.Visible = true;
        local ContextActionService = game:GetService("ContextActionService");
        ContextActionService:UnbindAction(u64.HotkeyActionTag);
        local u66 = false;
        ContextActionService:BindAction(u64.HotkeyActionTag, function(p67, p68, p69) -- Line: 902
            -- upvalues: u66 (ref), u64 (copy)
            if p68 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if u66 then
                return Enum.ContextActionResult.Pass;
            end;

            if u64.Alive and u64.PA then
                u64:Click();
            end;

            task.wait(0.03333333333333333);
            u66 = false;
        end, false, p65);
    end,

    InitToPlayerAction = function(p70, p71) -- Line: 928
        if p70.PA then
            if p70.PA == p71 then
                p70:Refresh();

                return;
            end;

            p70.PA.Tile = nil;
        end;

        p70.PA = p71;

        if p71.Tile ~= nil then
            if p71.Tile.Grid then
                p71.Tile.Grid:RemoveTile(p71.Tile);
            else
                p71.Tile:Destroy();
            end;
        end;

        p71.Tile = p70;

        if p71.CanAutoPress then
            p70.Obj.AutoButton.Visible = true;
        end;

        p70:SetIconObjImage(p71.Icon);
        p71:ClientLoad();
    end,

    UpdateCooldown = function(p72) -- Line: 993
        local PA = p72.PA;
        local _ = (PA.LastUseTime or 0) + (PA.Cooldown or 0);
    end,

    Update = function(p73) -- Line: 1016
    end
};

function v1.new(p75) -- Line: 1025
    -- upvalues: u2 (copy), u74 (copy)
    if typeof(p75) == "string" then
        p75 = require(game.ReplicatedStorage.PlayerActives).Get(p75);

        if not p75 then
            return nil;
        end;
    end;

    local v76 = u2:Clone();
    local u77 = {
        PA = nil,
        Alive = true,
        Phase = "Init",
        CanAfford = true,
        Type = nil,
        Tag = nil,
        Grid = nil,
        SlotX = nil,
        SlotY = nil,
        SlotId = nil,
        TimerStart = nil,
        TimerDur = nil,
        StartTouchTime = 0,
        EndTouchTime = 0,
        AutoPress = false,
        AutoPressID = 0,
        CDInstances = 0,
        Obj = v76,
        StageObj = v76.Stage,
        FillBarObj = v76.Stage.FillBar,
        CooldownObj = v76.Stage.TextCooldown,
        CountObj = v76.Stage.TextCount,
        IconObj = v76.Stage.IconLabel,
        BorderObj = v76.Border,
        HotkeyObj = v76.Stage.TextHotkey
    };

    for i, v in pairs(u74) do
        u77[i] = v;
    end;

    u77:InitToPlayerAction(p75);
    u77.BorderObj.MouseButton1Down:Connect(function() -- Line: 1099
        -- upvalues: u77 (copy)
        u77.StartTouchTime = time();
    end);
    u77.BorderObj.MouseButton1Click:Connect(function() -- Line: 1107
        -- upvalues: u77 (copy)
        u77.EndTouchTime = time();
        u77:Click();
    end);
    u77.Obj.AutoButton.AutoButton.MouseButton1Click:Connect(function() -- Line: 1115
        -- upvalues: u77 (copy)
        u77:SetAutoPress(not u77.AutoPress);
    end);

    return u77;
end;

return v1;