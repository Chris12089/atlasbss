-- Decompiled with Potassium's decompiler.

local v1 = {
    BACK = 1,
    FRONT = 0,
    INTERSECT = 2,
    ALIGN_ANY = 0,
    ALIGN_XY_AXIS = 1,
    ALIGN_YZ_AXIS = 2,
    ALIGN_XZ_AXIS = 3
};
local u12 = {
    Distance = function(p2, p3) -- Line: 37
        return p2.A * p3.X + p2.B * p3.Y + p2.C * p3.Z - p2.D;
    end,

    ClassifyPoint = function(p4, p5, p6) -- Line: 45
        local v7 = p6 or 0.001;
        local v8 = p4:Distance(p5);

        return v8 < -v7 and 1 or (v7 < v8 and 0 or 2);
    end,

    PointIsInFront = function(p9, p10, p11) -- Line: 65
        return p9:ClassifyPoint(p10) == 0;
    end
};

function v1.FromNormalAndPoint(p13, p14) -- Line: 74
    -- upvalues: u12 (copy)
    local v15 = {
        A = p13.X,
        B = p13.Y,
        C = p13.Z
    };
    v15.D = v15.A * p14.X + v15.B * p14.Y + v15.C * p14.Z;

    if v15.B == 0 and v15.C == 0 then
        v15.Alignment = 2;
    elseif v15.A == 0 and v15.B == 0 then
        v15.Alignment = 1;
    elseif v15.A == 0 and v15.C == 0 then
        v15.Alignment = 1;
    else
        v15.Alignment = 0;
    end;

    for i, v in pairs(u12) do
        v15[i] = v;
    end;

    return v15;
end;

function v1.FromPoints(p16, p17, p18) -- Line: 106
    local v19 = p17.X - p16.X;
    local v20 = p17.Y - p16.Y;
    local v21 = p17.Z - p16.Z;
    local v22 = p18.X - p16.X;
    local v23 = p18.Y - p16.Y;
    local v24 = p18.Z - p16.Z;
    local v25 = v20 * v24 - v21 * v23;
    local v26 = v21 * v22 - v19 * v24;
    local v27 = v19 * v23 - v20 * v22;

    return {
        A = v25,
        B = v26,
        C = v27,
        D = v25 * p16.X + v26 * p16.Y + v27 * p16.Z,
        Alignment = v25 == 0 and v26 == 0 and 1 or (v26 == 0 and v27 == 0 and 2 or (v25 == 0 and v27 == 0 and 3 or 0))
    };
end;

return v1;