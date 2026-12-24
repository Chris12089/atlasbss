-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2, Name: partIntersectsPoint
    local v3 = p2.CFrame:pointToObjectSpace(p1);
    local math_abs_ret = math.abs(v3.X);
    local math_abs_ret2 = math.abs(v3.Y);
    local math_abs_ret3 = math.abs(v3.Z);
    local Vector3_new_ret = Vector3.new(math_abs_ret, math_abs_ret2, math_abs_ret3);
    local v4 = p2.Size / 2;
    local v5 = Vector3_new_ret.X <= v4.X;
    local v6 = Vector3_new_ret.Y <= v4.Y;
    local v7 = Vector3_new_ret.Z <= v4.Z;

    if v5 then
        if not v6 then
            v7 = v6;
        end;
    else
        v7 = v5;
    end;

    return v7;
end;