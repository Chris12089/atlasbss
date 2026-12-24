-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2) -- Line: 10
    -- upvalues: u1 (copy)
    local v3 = {};
    setmetatable(v3, u1);
    local v4 = {};

    for i, v in ipairs(p2) do
        local v5 = i;
        local v6 = {};

        for i2, v2 in ipairs(v) do
            v6[i2] = v2;
        end;

        if v5 > 1 then
            local v7 = 0;

            for i2 = 1, v5 - 1 do
                v7 = v7 + p2[i2][1];
                local _ = i2;
            end;

            v6[4] = v7;
        else
            v6[4] = 0;
        end;

        table.insert(v4, v6);
    end;

    v3.Steps = v4;

    return v3;
end;

function u1.Transform(p8, p9) -- Line: 51
    local v10 = 0;

    for _, v in ipairs(p8.Steps) do
        if v[1] > p9 then
            local v11 = p9 / (v[1] - v[4]);

            if v[3] ~= 1 then
                v11 = math.pow(v11, v[3]);
            end;

            return v10 + v[2] * v11;
        end;

        v10 = v10 + v[2];

        if p9 == v[1] then
            break;
        end;

        p9 = p9 - v[1];
    end;

    return v10;
end;

return u1;