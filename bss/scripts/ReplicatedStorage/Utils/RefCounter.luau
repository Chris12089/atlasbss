-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2, p3, p4) -- Line: 5
    -- upvalues: u1 (copy)
    local v5 = {
        Count = 0,
        Trigger = p2 or 1,
        OnActions = {},
        OffActions = {}
    };
    setmetatable(v5, u1);

    if p3 then
        v5:AddOnAction(p3);
    end;

    if p4 then
        v5:AddOffAction(p4);
    end;

    return v5;
end;

function u1.AddOnAction(p6, p7, p8) -- Line: 27
    p6.OnActions[p7] = p8 or p7;
end;

function u1.AddOffAction(p9, p10, p11) -- Line: 35
    p9.OffActions[p10] = p11 or p10;
end;

function u1.RemoveOnAction(p12, p13) -- Line: 43
    p12.OnActions[p13] = nil;
end;

function u1.RemoveOffAction(p14, p15) -- Line: 47
    p14.OffActions[p15] = nil;
end;

function u1.Inc(p16, p17) -- Line: 51
    local Count = p16.Count;
    local v18 = p16.Trigger <= Count;
    local v19 = Count + (p17 or 1);
    local v20 = p16.Trigger <= v19;
    p16.Count = v19;

    if v18 ~= v20 then
        local v21;

        if v20 then
            v21 = p16.OnActions;
        else
            v21 = p16.OffActions;
        end;

        for _, v in pairs(v21) do
            v(v19);
        end;
    end;

    return v19;
end;

function u1.Dec(p22, p23) -- Line: 83
    return p22:Inc(-(p23 or 1));
end;

return u1;