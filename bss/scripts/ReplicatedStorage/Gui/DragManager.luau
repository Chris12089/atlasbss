-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local TweenService = game:GetService("TweenService");

function u1.new(p2, p3) -- Line: 6
    -- upvalues: u1 (copy)
    local v4 = p3 or {};
    local u5 = {
        HasInput = nil,
        Dragging = nil,
        Pulling = nil,
        ActiveAnimCount = 0,
        Obj = p2,
        GrabAnchorPoint = v4.GrabAnchorPoint or Vector2.new(0.5, 0.5),
        OnStarts = {},
        OnUpdates = {},
        OnEnds = {},
        OnClicks = {},
        OnPresses = {},
        Menu = v4.Menu,
        AnimateReturnToPin = v4.AnimateReturnToPin or true,
        ScalableLayer = v4.ScalableLayer or nil,
        Connections = {},
        DragStartDist = v4.DragStartDist
    };

    if not v4.OnStarts then
        v4.OnStarts = {};
    end;

    if not v4.OnEnds then
        v4.OnEnds = {};
    end;

    if not v4.OnUpdates then
        v4.OnUpdates = {};
    end;

    if not v4.OnClicks then
        v4.OnClicks = {};
    end;

    if not v4.OnPresses then
        v4.OnPresses = {};
    end;

    if v4.OnStart then
        table.insert(u5.OnStarts, v4.OnStart);
    end;

    if v4.OnUpdate then
        table.insert(u5.OnUpdates, v4.OnUpdate);
    end;

    if v4.OnEnd then
        table.insert(u5.OnEnds, v4.OnEnd);
    end;

    if v4.OnClick then
        table.insert(u5.OnClicks, v4.OnClick);
    end;

    if v4.OnPress then
        table.insert(u5.OnPresses, v4.OnPress);
    end;

    setmetatable(u5, u1);
    u5:SetPin();
    local v7 = p2.InputBegan:Connect(function(p6) -- Line: 86
        -- upvalues: u5 (copy)
        if not u5.Obj then
            return;
        end;

        if u5.Menu and u5.Menu():ChildIsOpen() then
            return;
        end;

        u5:OnInputBegin(p6);
    end);
    u5.Connections[v7] = v7;
    u5.Connections[v7] = v7;
    local v8 = p2.Destroying:Connect(function() -- Line: 122
        -- upvalues: u5 (copy)
        u5:Destroy();
    end);
    u5.Connections[v8] = v8;

    return u5;
end;

local function _validateInputIsGamepad(p9) -- Line: 134
    local v10;

    if p9.Value >= Enum.UserInputType.Gamepad1.Value then
        v10 = p9.Value <= Enum.UserInputType.Gamepad8.Value;
    else
        v10 = false;
    end;

    return v10;
end;

local function _resolveContinuityPosition(p11, p12) -- Line: 140
    local UserInputType = p11.UserInputType;
    local UserInputType2 = p12.UserInputType;

    if UserInputType == UserInputType2 then
        return p12.Position;
    end;

    if UserInputType == Enum.UserInputType.MouseButton1 then
        if UserInputType2 == Enum.UserInputType.MouseMovement then
            return p12.Position;
        end;

        local v13;

        if UserInputType2.Value >= Enum.UserInputType.Gamepad1.Value then
            v13 = UserInputType2.Value <= Enum.UserInputType.Gamepad8.Value;
        else
            v13 = false;
        end;

        if v13 and p12.KeyCode == Enum.KeyCode.Thumbstick1 then
            return game:GetService("UserInputService"):GetMouseLocation();
        end;
    end;

    return nil;
end;

function u1.Destroy(p14) -- Line: 175
    for i, _ in pairs(p14.Connections) do
        i:Disconnect();
    end;

    p14.Connections = nil;
    p14.Obj = nil;
end;

function u1.OnInputBegin(u15, u16) -- Line: 184
    -- upvalues: _resolveContinuityPosition (copy)
    if u15.Pulling then
        return;
    end;

    if u15.ActiveAnimCount > 0 then
        return;
    end;

    if u15.Pulling or u15.Dragging then
        return;
    end;

    if u16.UserInputType ~= Enum.UserInputType.MouseButton1 and u16.UserInputType ~= Enum.UserInputType.Touch then
        return;
    end;

    if u16.UserInputState ~= Enum.UserInputState.Begin then
        return;
    end;

    u15.Pulling = true;
    task.spawn(function() -- Line: 202
        -- upvalues: u16 (copy), u15 (copy)
        task.wait();
        local Vector2_new_ret = Vector2.new(math.floor(u16.Position.X), (math.floor(u16.Position.Y)));

        while u15.Pulling or u15.Dragging do
            local math_floor_ret = math.floor(u16.Position.X);
            local math_floor_ret2 = math.floor(u16.Position.Y);

            if math_floor_ret ~= Vector2_new_ret.X or math_floor_ret2 ~= Vector2_new_ret.Y then
                print("drag pos moved to (", math_floor_ret, ",", math_floor_ret2, ") (delta: ", math_floor_ret - Vector2_new_ret.X, ",", math_floor_ret2 - Vector2_new_ret.Y, ")");
                Vector2_new_ret = Vector2.new(math_floor_ret, math_floor_ret2);
            end;

            task.wait();
        end;
    end);

    if u15.OnPresses then
        for _, v in pairs(u15.OnPresses) do
            v(u16.Position);
        end;
    end;

    local Position = u16.Position;
    local u17 = time();

    if u16.UserInputType == Enum.UserInputType.Touch then
        u15.ScrollingFrame = u15.Obj:FindFirstAncestorOfClass("ScrollingFrame");

        if u15.ScrollingFrame then
            u15.OriginalScrollingEnabled = u15.ScrollingFrame.ScrollingEnabled;
            u15.ScrollingFrame.ScrollingEnabled = false;
        end;
    end;

    if u15.ScaleTween then
        u15.ScaleTween:Pause();
        u15.ScaleTween = nil;
    end;

    local ScalableLayer = u15.ScalableLayer;

    if ScalableLayer then
        ScalableLayer.Size = UDim2.new(0.9, 0, 0.9, 0);
    end;

    local u18 = {};
    local u19 = nil;

    local function endPulling(p20) -- Line: 262
        -- upvalues: u15 (copy), u18 (copy), u19 (ref)
        if not p20 and u15.ScrollingFrame then
            u15.ScrollingFrame.ScrollingEnabled = u15.OriginalScrollingEnabled;
            u15.OriginalScrollingEnabled = nil;
            u15.ScrollingFrame = nil;
        end;

        u15:AnimScaleLayerReturn();

        for _, v in ipairs(u18) do
            v:Disconnect();
        end;

        u15.Pulling = nil;

        if u15.InputPositionUpdater == u19 then
            u15.InputPositionUpdater = nil;
        end;
    end;

    local u21 = u15.DragStartDist or (u15.PinAbsSize.X + u15.PinAbsSize.Y) / 2 * 0.33;
    local Vector2_new_ret = Vector2.new(math.floor(u16.Position.X), (math.floor(u16.Position.Y)));

    u19 = function(p22) -- Line: 295
        -- upvalues: Vector2_new_ret (copy), Vector2_new_ret (copy), ScalableLayer (copy), u21 (ref), u15 (copy), u16 (copy), u18 (copy), u19 (ref)
        local Vector2_new_ret2 = Vector2.new(math.floor(p22.X), (math.floor(p22.Y)));

        if Vector2_new_ret2.X == Vector2_new_ret.X and Vector2_new_ret2.Y == Vector2_new_ret.Y then
            return;
        end;

        local Magnitude = (Vector2_new_ret2 - Vector2_new_ret).Magnitude;

        if ScalableLayer then
            local v23 = 0.5 + 0.4 * (1 - math.clamp(Magnitude / u21, 0, 1));
            ScalableLayer.Size = UDim2.new(v23, 0, v23, 0);
        end;

        if u21 > Magnitude then
            return;
        end;

        u15:DragBegin(u16);
        u15:AnimScaleLayerReturn();

        for _, v in ipairs(u18) do
            v:Disconnect();
        end;

        u15.Pulling = nil;

        if u15.InputPositionUpdater == u19 then
            u15.InputPositionUpdater = nil;
        end;
    end;

    u15.InputPositionUpdater = u19;
    local v25 = u16.Changed:Connect(function(p24) -- Line: 323
        -- upvalues: u15 (copy), u16 (copy), u19 (ref), endPulling (copy), u17 (copy), Position (copy)
        if not u15.Obj then
            return;
        end;

        if not u15.Pulling then
            return;
        end;

        if u16.UserInputState == Enum.UserInputState.Change then
            u19(u16.Position);

            return;
        end;

        if u16.UserInputState == Enum.UserInputState.End then
            endPulling();

            if time() - u17 < 0.3 and (u16.Position - Position).Magnitude < 10 then
                for _, v in pairs(u15.OnClicks) do
                    v(u16.Position);
                end;
            end;
        end;
    end);
    u15.Connections[v25] = v25;
    table.insert(u18, v25);
    local v28 = game:GetService("UserInputService").InputChanged:Connect(function(p26) -- Line: 363
        -- upvalues: u15 (copy), _resolveContinuityPosition (ref), u16 (copy), u19 (ref)
        if not u15.Obj then
            return;
        end;

        if not u15.Pulling then
            return;
        end;

        local v27 = _resolveContinuityPosition(u16, p26);

        if v27 then
            u19(v27);
        end;
    end);
    table.insert(u18, v28);
    u15.Connections[v28] = v28;
end;

function u1.AnimScaleLayerReturn(p29) -- Line: 387
    -- upvalues: TweenService (copy)
    if not p29.ScalableLayer then
        return;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.7, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0);
    local v30 = {
        Size = UDim2.new(1, 0, 1, 0)
    };

    if p29.ScaleTween then
        p29.ScaleTween:Pause();
        p29.ScaleTween = nil;
    end;

    p29.ScaleTween = TweenService:Create(p29.ScalableLayer, TweenInfo_new_ret, v30);
    p29.ScaleTween:Play();
end;

function u1.DragBegin(u31, u32) -- Line: 414
    -- upvalues: _resolveContinuityPosition (copy)
    if u31.Dragging then
        return;
    end;

    u31:MoveToScreen(u32.Position);

    for _, v in ipairs(u31.OnStarts) do
        v(u32.Position);
    end;

    u31.Dragging = true;
    local u33 = {};
    u31.InstanceConnection = u33;
    local Position = u31.Obj.Position;
    local Vector2_new_ret = Vector2.new(math.floor(u32.Position.X), (math.floor(u32.Position.Y)));

    local function updateDrag(p34) -- Line: 437
        -- upvalues: Vector2_new_ret (copy), Vector2_new_ret (copy), Position (copy), u31 (copy)
        local Vector2_new_ret2 = Vector2.new(math.floor(p34.X), (math.floor(p34.Y)));

        if Vector2_new_ret2.X == Vector2_new_ret.X and Vector2_new_ret2.Y == Vector2_new_ret.Y then
            return;
        end;

        local v35 = Vector2_new_ret2 - Vector2_new_ret;
        u31.Obj.Position = UDim2.new(0, Position.X.Offset + v35.X, 0, Position.Y.Offset + v35.Y);

        for _, v in ipairs(u31.OnUpdates) do
            v(Vector2_new_ret2);
        end;
    end;

    u31.InputPositionUpdater = updateDrag;
    local v37 = u32.Changed:Connect(function(p36) -- Line: 458
        -- upvalues: u31 (copy), u32 (copy), updateDrag (copy), u33 (copy)
        if not u31.Obj then
            return;
        end;

        if not u31.Dragging then
            return;
        end;

        if u32.UserInputState == Enum.UserInputState.Change then
            updateDrag(u32.Position);

            return;
        end;

        if u32.UserInputState == Enum.UserInputState.End then
            if u31.InputPositionUpdater == updateDrag then
                u31.InputPositionUpdater = nil;
            end;

            if u31.ScrollingFrame then
                u31.ScrollingFrame.ScrollingEnabled = u31.OriginalScrollingEnabled;
                u31.OriginalScrollingEnabled = nil;
                u31.ScrollingFrame = nil;
            end;

            for _, v in ipairs(u31.OnEnds) do
                v(u32.Position);
            end;

            if u31.Obj then
                u31:ReturnToPin();

                for _, v in ipairs(u33) do
                    u31.Connections[v] = nil;
                    v:Disconnect();
                end;
            end;
        end;
    end);
    u31.Connections[v37] = v37;
    table.insert(u33, v37);
    local v40 = game:GetService("UserInputService").InputChanged:Connect(function(p38) -- Line: 503
        -- upvalues: u31 (copy), _resolveContinuityPosition (ref), u32 (copy), updateDrag (copy)
        if not u31.Obj then
            return;
        end;

        if not u31.Dragging then
            return;
        end;

        local v39 = _resolveContinuityPosition(u32, p38);

        if v39 then
            updateDrag(v39);
        end;
    end);
    table.insert(u33, v40);
    u31.Connections[v40] = v40;
end;

function u1.SetPin(p41, p42) -- Line: 525
    local Obj = p41.Obj;
    p41.PinParent = p42 or Obj.Parent;
    p41.PinLocalPos = Obj.Position;
    p41.PinLocalSize = Obj.Size;
    p41.PinAbsSize = Obj.AbsoluteSize;
    p41.PinAbsPos = Obj.AbsolutePosition;
    p41.PinAbsPosOffset = p41.PinAbsPos - p41.PinParent.AbsolutePosition;
end;

function u1.ChangePinParent(p43, p44) -- Line: 536
    local _ = p43.Obj;
    p43.PinParent = p44;
end;

function u1.ReturnToPin(u45) -- Line: 544
    -- upvalues: TweenService (copy)
    if not u45.Obj then
        return;
    end;

    if u45.ActiveAnimCount > 0 then
        return;
    end;

    local Obj = u45.Obj;

    if not Obj.Parent then
        return;
    end;

    if not u45.AnimateReturnToPin then
        Obj.Parent = u45.PinParent;
        Obj.Position = u45.PinLocalPos;
        Obj.Size = u45.PinLocalSize;
        u45.Dragging = nil;

        return;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0);
    local v46 = u45.PinParent.AbsolutePosition + u45.PinAbsPosOffset;
    local AbsolutePosition = Obj.Parent.AbsolutePosition;
    local v47 = TweenService:Create(Obj, TweenInfo_new_ret, {
        Position = UDim2.new(0, v46.X - AbsolutePosition.X, 0, v46.Y - AbsolutePosition.Y),
        Size = UDim2.new(0, u45.PinAbsSize.X, 0, u45.PinAbsSize.Y)
    });
    v47:Play();
    v47.Completed:Connect(function(p48) -- Line: 595
        -- upvalues: Obj (copy), u45 (copy)
        if not (Obj and Obj.Parent) then
            return;
        end;

        Obj.Parent = u45.PinParent;
        Obj.Size = u45.PinLocalSize;
        Obj.Position = u45.PinLocalPos;
        u45.Dragging = nil;

        if u45.DoPostReturnToPinOnce then
            u45.DoPostReturnToPinOnce();
            u45.DoPostReturnToPinOnce = nil;
        end;
    end);
end;

function u1.MoveToScreen(p49, p50) -- Line: 613
    local Obj = p49.Obj;
    local _ = Obj.AnchorPoint;
    local CursorLayer = require(game.ReplicatedStorage.Menus).GetCursorLayer();
    local AbsolutePosition = CursorLayer.AbsolutePosition;
    local v51;

    if p49.GrabAnchorPoint then
        local v52 = Vector2.new(p50.X, p50.Y) - AbsolutePosition;
        local AnchorPoint = Obj.AnchorPoint;
        v51 = v52 - Vector2.new(p49.PinAbsSize.X * (p49.GrabAnchorPoint.X - AnchorPoint.X), p49.PinAbsSize.Y * (p49.GrabAnchorPoint.Y - AnchorPoint.Y));
    else
        v51 = Obj.AbsolutePosition - AbsolutePosition;
    end;

    Obj.Size = UDim2.new(0, p49.PinAbsSize.X, 0, p49.PinAbsSize.Y);
    Obj.Parent = CursorLayer;
    Obj.Position = UDim2.new(0, v51.X, 0, v51.Y);
end;

function u1.TweenToPin(u53, p54, u55) -- Line: 641
    -- upvalues: TweenService (copy)
    u53.ActiveAnimCount = u53.ActiveAnimCount + 1;

    if p54 then
        u53.PinParent = p54;
    else
        p54 = u53.PinParent;
    end;

    local Obj = u53.Obj;
    local _ = Obj.AnchorPoint;

    if not u55 then
        local CursorLayer = require(game.ReplicatedStorage.Menus).GetCursorLayer();
        local v56 = Obj.AbsolutePosition - CursorLayer.AbsolutePosition;
        Obj.Size = UDim2.new(0, u53.PinAbsSize.X, 0, u53.PinAbsSize.Y);
        Obj.Parent = CursorLayer;
        Obj.Position = UDim2.new(0, v56.X, 0, v56.Y);
    end;

    local v57 = p54.AbsolutePosition + u53.PinAbsPosOffset;
    local v58 = TweenService:Create(Obj, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, 0), {
        Position = UDim2.new(0, v57.X, 0, v57.Y)
    });
    v58:Play();
    v58.Completed:Connect(function(p59) -- Line: 688
        -- upvalues: u53 (copy), u55 (copy), Obj (copy)
        local v60 = u53;
        v60.ActiveAnimCount = v60.ActiveAnimCount - 1;

        if not u55 then
            Obj.Parent = u53.PinParent;
        end;

        Obj.Size = u53.PinLocalSize;
        Obj.Position = u53.PinLocalPos;
        u53.Dragging = nil;
    end);
end;

function u1.Interrupt(p61) -- Line: 701
end;

return u1;