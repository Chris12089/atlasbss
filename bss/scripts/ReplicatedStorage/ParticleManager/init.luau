-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
local u3 = 0;
local script_BuffSparkles = script.BuffSparkles;
local u4 = nil;

function u1.InitUpdateLoop() -- Line: 16
    -- upvalues: u4 (ref), u1 (copy), u3 (ref)
    if u4 then
        return;
    end;

    local u5 = 0;
    u4 = game:GetService("RunService").Stepped:Connect(function(p6) -- Line: 23
        -- upvalues: u5 (ref), u1 (ref), u3 (ref), u4 (ref)
        u5 = u5 + p6;

        if u5 < 0.2 then
            return;
        end;

        u1.UpdateSparkles();

        if u3 <= 0 then
            u4:Disconnect();
            u4 = nil;
        end;
    end);
end;

function u1.CreateSparkles(p7, p8, p9) -- Line: 40
    -- upvalues: u3 (ref), script_BuffSparkles (copy), u2 (ref), u1 (copy)
    if not p7 then
        return nil;
    end;

    if u3 >= 2500 then
        return nil;
    end;

    local v10 = script_BuffSparkles:Clone();
    v10.Parent = p7;

    if p8 then
        v10.Color = ColorSequence.new(p8);
    end;

    u2[v10] = time() + (p9 == nil and 1 or p9);
    u3 = u3 + 1;
    u1.InitUpdateLoop();

    return v10;
end;

function u1.UpdateSparkles() -- Line: 67
    -- upvalues: u2 (ref), u3 (ref)
    local v11 = time();
    local v12 = {};

    for i, v in pairs(u2) do
        if v + 1 < v11 then
            i:Destroy();
            u3 = u3 - 1;
        else
            if v <= v11 then
                i.Rate = 0;
            end;

            v12[i] = v;
        end;
    end;

    u2 = v12;
end;

function u1.Update() -- Line: 89
    -- upvalues: u1 (copy)
    u1.UpdateSparkles();
end;

return u1;