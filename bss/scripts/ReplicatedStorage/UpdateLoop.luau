-- Decompiled with Potassium's decompiler.

local v1 = {};
local u10 = {
    Register = function(p2, p3, p4, p5, p6) -- Line: 7
        if p6 == nil then
            p6 = p2.SafeCall;
        end;

        local v7 = p2.FpsGroups[p3];

        if v7 == nil then
            v7 = {
                NextTime = 0,
                TimeStep = 1 / p3,
                Calls = {},
                SafeCalls = {}
            };
            p2.FpsGroups[p3] = v7;
        end;

        local v8 = {
            Script = p4,
            Module = require(p4),
            FuncName = p5
        };
        local v9;

        if p6 then
            v9 = v7.SafeCalls;
        else
            v9 = v7.Calls;
        end;

        table.insert(v9, v8);
    end
};

local function updateUL(p11, p12) -- Line: 46
    local v13 = 1 / p12;

    while true do
        task.wait(v13);

        if not p11.Active then
            break;
        end;

        local os_clock_ret = os.clock();

        for _, v in pairs(p11.FpsGroups) do
            if v.NextTime <= os_clock_ret then
                local TimeStep = v.TimeStep;
                v.NextTime = os.clock() + TimeStep;

                for _, v2 in ipairs(v.Calls) do
                    v2.Module[v2.FuncName](v2.Module, TimeStep);
                end;

                for _, v2 in ipairs(v.SafeCalls) do
                    local success, result = pcall(v2.Module[v2.FuncName], v2.Module, TimeStep);

                    if not success then
                        warn("UpdateLoopError: " .. v2.Script.Name .. "::" .. v2.FuncName .. ": \"" .. tostring(result));
                    end;
                end;
            end;
        end;
    end;
end;

function u10.Run(u14, p15) -- Line: 78
    -- upvalues: updateUL (copy)
    local u16 = p15 or 60;
    u14.Active = true;
    task.spawn(function() -- Line: 81
        -- upvalues: updateUL (ref), u14 (copy), u16 (ref)
        task.wait();
        updateUL(u14, u16);
        local _ = u14.Critical;
    end);
end;

function v1.new(p17) -- Line: 107
    -- upvalues: u10 (copy)
    local v18 = {
        Active = false,
        SafeCall = true,
        FpsGroups = {},
        Critical = p17
    };

    for i, v in pairs(u10) do
        v18[i] = v;
    end;

    return v18;
end;

return v1;