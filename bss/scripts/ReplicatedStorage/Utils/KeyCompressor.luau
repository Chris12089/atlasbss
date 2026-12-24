-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.New(p2, p3) -- Line: 15
    -- upvalues: u1 (copy)
    local v4 = {
        K2A = p2,
        FE = p3 or {}
    };
    setmetatable(v4, u1);
    local v5 = {};

    for i, v in pairs(p2) do
        v5[v] = i;
    end;

    v4.A2K = v5;

    return v4;
end;

function u1.Compress(p6, p7) -- Line: 41
    local K2A = p6.K2A;
    local FE = p6.FE;
    local v8 = {};

    for i, v in pairs(p7) do
        local v9 = K2A[i];

        if v9 then
            local v10 = FE[i];
            local v11;

            if v10 and v10.E then
                v11 = v10.E(v);
            else
                v11 = v;
            end;

            v8[v9] = v11;
        end;
    end;

    return v8;
end;

function u1.Uncompress(p12, p13) -- Line: 62
    local A2K = p12.A2K;
    local FE = p12.FE;
    local v14 = {};

    for i, v in pairs(p13) do
        v14[i] = v;
        local v15 = A2K[i];

        if v15 then
            local v16 = FE[v15];
            local v17;

            if v16 and v16.D then
                v17 = v16.D(v);
            else
                v17 = v;
            end;

            v14[A2K[i]] = v17;
        end;
    end;

    return v14;
end;

return u1;