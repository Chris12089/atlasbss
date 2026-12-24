-- Decompiled with Potassium's decompiler.

local function animateDiamond(u1) -- Line: 4
    local u2 = script.Diamond:Clone();
    local CFrame_new_ret = CFrame.new(u1 + Vector3.new(0, 0, 0));
    local CFrame_new_ret2 = CFrame.new(u1 + Vector3.new(0, 12, 0));
    u2.CFrame = CFrame_new_ret;
    u2.Parent = game.Workspace.Particles;
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Parent = u2;
    CFrameValue.Value = CFrame_new_ret;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Parent = u2;
    NumberValue.Value = 0;

    local function updateCF() -- Line: 24
        -- upvalues: NumberValue (copy), CFrameValue (copy), u2 (copy)
        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(0, math.rad(NumberValue.Value), 0);
        u2.CFrame = CFrameValue.Value * CFrame_fromEulerAnglesXYZ_ret;
    end;

    CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 33
        -- upvalues: u2 (copy), NumberValue (copy), CFrameValue (copy)
        if not (u2 and u2.Parent) then
            return;
        end;

        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(0, math.rad(NumberValue.Value), 0);
        u2.CFrame = CFrameValue.Value * CFrame_fromEulerAnglesXYZ_ret;
    end);
    game:GetService("TweenService"):Create(CFrameValue, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Value = CFrame_new_ret2
    }):Play();
    local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
    CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
    local TweenService = game:GetService("TweenService");
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 54
        -- upvalues: u2 (copy), NumberValue (copy), CFrameValue (copy)
        if not (u2 and u2.Parent) then
            return;
        end;

        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(0, math.rad(NumberValue.Value), 0);
        u2.CFrame = CFrameValue.Value * CFrame_fromEulerAnglesXYZ_ret;
    end);
    local u3 = TweenService:Create(NumberValue, TweenInfo_new_ret, {
        Value = 180
    });
    u3:Play();
    local TweenInfo_new_ret2 = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    local u4 = script.DiamondLarge.Size * 0.8;
    TweenService:Create(u2, TweenInfo_new_ret2, {
        Size = u4
    }):Play();
    task.spawn(function() -- Line: 73
        -- upvalues: u2 (copy), u3 (copy), u1 (copy), TweenService (copy), u4 (copy)
        if not (u2 and u2.parent) then
            return;
        end;

        task.wait(2);
        u3:Pause();
        task.wait(0.5);

        if not (u2 and u2.parent) then
            return;
        end;

        u2.Material = Enum.Material.Neon;
        task.wait(0.5);

        if not (u2 and u2.parent) then
            return;
        end;

        local TweenInfo_new_ret3 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        ({}).Size = script.DiamondLarge.Size;
        TweenService:Create(u2, TweenInfo_new_ret3, {
            Size = u4 * 0.25,
            Position = u1 + Vector3.new(0, -12, 0)
        }):Play();
        task.wait(3);
        u2:Destroy();
    end);
end;

return function(p5) -- Line: 97, Name: run
    -- upvalues: animateDiamond (copy)
    script.Diamond:Clone();
    animateDiamond(p5.Pos);
end;