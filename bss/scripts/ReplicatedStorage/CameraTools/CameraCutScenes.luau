-- Decompiled with Potassium's decompiler.

local u1 = {};
local TweenService = game:GetService("TweenService");
local u2 = {};
u2.__index = u2;

function u2.Complete(p3) -- Line: 14
    if p3.Completed then
        return;
    end;

    p3.Completed = true;

    if p3.OnComplete then
        for _, v in ipairs(p3.OnComplete) do
            v();
        end;
    end;
end;

function u2.DoOnComplete(p4, p5) -- Line: 24
    if not p4.OnComplete then
        p4.OnComplete = {};
    end;

    table.insert(p4.OnComplete, p5);
end;

function u2.Destroy(p6) -- Line: 34
    p6.Completed = true;
end;

local u7 = {};

function u1.CutSceneToCFrame(p8) -- Line: 52
    if p8.Completed then
        return nil, true;
    end;

    local v9 = tick() - p8.StartTick;

    if not p8.Dur or p8.Dur >= v9 then
        return p8:Update(v9);
    end;

    p8:Complete();

    return nil, true;
end;

function u1.Update() -- Line: 75
    -- upvalues: u7 (ref), u1 (copy)
    if #u7 == 0 then
        return nil;
    end;

    local v10 = {};
    local v11 = nil;

    for i, v in ipairs(u7) do
        local v12, v13 = u1.CutSceneToCFrame(v);

        if not v13 then
            table.insert(v10, v);
        end;

        if v12 then
            local v14 = v;
            v11 = v12;

            for i2 = i + 1, #u7 do
                table.insert(v10, v14);
                v12 = v11;
                local _ = i2;
                v11 = v12;
            end;

            break;
        end;
    end;

    u7 = v10;

    return v11;
end;

local function _csZoomeDisplayUpdate(p15, p16) -- Line: 120
    -- upvalues: TweenService (copy)
    if p16 >= p15.ZoomDur then
        return p15.GoalCF;
    end;

    local Value = TweenService:GetValue(p16 / p15.ZoomDur, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);

    return p15.StartCF:Lerp(p15.GoalCF, Value);
end;

function u1.ZoomDisplay(p17, p18, p19, p20, p21) -- Line: 134
    -- upvalues: _csZoomeDisplayUpdate (copy), u2 (copy), u7 (ref)
    local script_Parent = require(script.Parent);
    local v22 = p17 or script_Parent.GetActiveCFrame();
    local u23 = {
        Alive = true,
        Age = 0,
        Completed = false,
        StartTick = tick(),
        Dur = p19 + p20,
        PrecedingCF = script_Parent.GetActiveCFrame(),
        StartCF = v22,
        GoalCF = p18,
        ZoomDur = p19,
        ShowDur = p20,
        Update = _csZoomeDisplayUpdate
    };
    setmetatable(u23, u2);

    if p21 then
        u23:DoOnComplete(function() -- Line: 167
            -- upvalues: script_Parent (copy), u23 (copy)
            script_Parent.GetActiveCamera().CFrame = u23.PrecedingCF;
        end);
    end;

    table.insert(u7, 1, u23);

    return u23;
end;

return u1;