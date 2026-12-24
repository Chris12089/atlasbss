-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = true;
local Pow2Cache = require(game.ReplicatedStorage.Utils.Pow2Cache);

function u1.PackCached(p3, p4, p5, p6) -- Line: 15
    -- upvalues: Pow2Cache (copy)
    local v7 = Pow2Cache[p5];

    return p3 - (p3 % Pow2Cache[p5 + p6] - p3 % v7) + p4 * v7;
end;

function u1.UnpackCached(p8, p9, p10) -- Line: 39
    -- upvalues: Pow2Cache (copy)
    return math.floor(p8 / Pow2Cache[p9] % Pow2Cache[p10]);
end;

function u1.PackUncached(p11, p12, p13, p14) -- Line: 50
    local v15 = 2 ^ p13;

    return p11 - (p11 % 2 ^ (p13 + p14) - p11 % v15) + p12 * v15;
end;

function u1.UnpackUncached(p16, p17, p18) -- Line: 70
    return math.floor(p16 / 2 ^ p17 % 2 ^ p18);
end;

function u1._AssignFuncs() -- Line: 78
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        u1.Pack = u1.PackCached;
        u1.Unpack = u1.UnpackCached;

        return;
    end;

    u1.Pack = u1.PackUncached;
    u1.Unpack = u1.UnpackUncached;
end;

function u1._Test() -- Line: 91
    -- upvalues: u1 (copy)
    local function subtest(p19) -- Line: 96
        -- upvalues: u1 (ref)
        local v20 = {
            {
                Name = "vL",
                Index = 0,
                Size = 3,
                Value = 7
            },
            {
                Name = "vM",
                Index = 3,
                Size = 16,
                Value = 10000 + p19
            },
            {
                Name = "vH",
                Index = 19,
                Size = 20,
                Value = 800000 + p19
            },
            {
                Name = "vX",
                Index = 39,
                Size = 14,
                Value = 1 + p19
            }
        };
        local v21 = 0;

        for _, v in ipairs(v20) do
            v21 = u1.Pack(v21, v.Value, v.Index, v.Size);
        end;

        local v22 = 0;

        for _, v in ipairs(v20) do
            v22 = v22 + u1.Unpack(v21, v.Index, v.Size);
        end;

        return v22;
    end;

    local os_clock_ret = os.clock();
    local v23 = 0;

    for i = 1, 16000 do
        v23 = v23 + subtest(i);
        local _ = i;
    end;

    local v24 = os.clock() - os_clock_ret;
    local _ = v24 / 16000;

    return v24;
end;

function u1.Test() -- Line: 164
    -- upvalues: u2 (ref), u1 (copy)
    u2 = false;
    u1._AssignFuncs();
    local v25 = 0;

    for i = 1, 100 do
        v25 = v25 + u1._Test();
        local _ = i;
    end;

    u2 = true;
    u1._AssignFuncs();
    local v26 = 0;

    for i = 1, 100 do
        v26 = v26 + u1._Test();
        local _ = i;
    end;

    print("speedDif: ", v26 / v25);
end;

u1._AssignFuncs();

return u1;