-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 17
    -- upvalues: u1 (copy)
    local v2 = setmetatable({}, u1);
    v2.Active = false;
    v2.DefaultSafeCall = true;
    v2.FpsGroups = {};
    v2.Connection = nil;

    return v2;
end;

function u1.Register(u3, u4, p5, p6, p7) -- Line: 28
    if p7 == nil then
        p7 = u3.DefaultSafeCall;
    end;

    local success, result = pcall(require, p5);

    if not success then
        warn("UpdateLoop: Failed to require module " .. p5.Name);

        return function() -- Line: 39
        end;
    end;

    if not u3.FpsGroups[u4] then
        u3.FpsGroups[u4] = {
            Accumulator = 0,
            Interval = 1 / u4,
            Listeners = {}
        };
    end;

    local u8 = tostring(p5) .. "::" .. p6 .. "::" .. tostring(os.clock());
    u3.FpsGroups[u4].Listeners[u8] = {
        Module = result,
        FuncName = p6,
        SafeCall = p7,
        ScriptName = p5.Name
    };

    return function() -- Line: 64
        -- upvalues: u3 (copy), u4 (copy), u8 (copy)
        if u3.FpsGroups[u4] and u3.FpsGroups[u4].Listeners[u8] then
            u3.FpsGroups[u4].Listeners[u8] = nil;
        end;
    end;
end;

function u1.Run(u9) -- Line: 71
    -- upvalues: RunService (copy)
    if u9.Active then
        return;
    end;

    u9.Active = true;
    u9.Connection = RunService.Heartbeat:Connect(function(p10) -- Line: 77
        -- upvalues: u9 (copy)
        u9:Step(p10);
    end);
end;

function u1.Step(p11, p12) -- Line: 82
    for _, v in pairs(p11.FpsGroups) do
        v.Accumulator = v.Accumulator + p12;

        if v.Accumulator >= v.Interval then
            v.Accumulator = v.Accumulator - v.Interval;
            local v13 = v;

            for _, v2 in pairs(v.Listeners) do
                local v14 = v2.Module[v2.FuncName];

                if v14 then
                    if v2.SafeCall then
                        local success, result = pcall(v14, v2.Module, v13.Interval);

                        if not success then
                            warn(string.format("UpdateLoop Error [%s]: %s", tostring(v2.ScriptName), (tostring(result))));
                        end;
                    else
                        task.spawn(v14, v2.Module, v13.Interval);
                    end;
                end;
            end;
        end;
    end;
end;

function u1.Stop(p15) -- Line: 114
    p15.Active = false;

    if p15.Connection then
        p15.Connection:Disconnect();
        p15.Connection = nil;
    end;
end;

function u1.Destroy(p16) -- Line: 122
    p16:Stop();
    p16.FpsGroups = {};
end;

return u1;