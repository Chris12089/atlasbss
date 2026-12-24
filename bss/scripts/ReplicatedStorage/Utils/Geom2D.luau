-- Decompiled with Potassium's decompiler.

local u11 = {
    RotatePoint = function(p1, p2, p3, p4, p5) -- Line: 8, Name: RotatePoint
        local math_cos_ret = math.cos(p5);
        local math_sin_ret = math.sin(p5);
        local v6 = p3 - p1;
        local v7 = p4 - p2;

        return p1 + math_cos_ret * v6 - math_sin_ret * v7, p2 + math_sin_ret * v6 + math_cos_ret * v7;
    end,

    RotateVector = function(p8, p9, p10) -- Line: 26, Name: RotateVector
        local math_cos_ret = math.cos(p10);
        local math_sin_ret = math.sin(p10);

        return math_cos_ret * p8 - math_sin_ret * p9, math_sin_ret * p8 + math_cos_ret * p9;
    end
};

function u11.RotateVector2(p12, p13) -- Line: 36
    -- upvalues: u11 (copy)
    local v14, v15 = u11.RotateVector(p12.X, p12.Y, p13);

    return Vector2.new(v14, v15);
end;

function u11.RandomVector(p16, p17, p18) -- Line: 44
    -- upvalues: u11 (copy)
    local v19 = p16 or 360;

    if p17 then
        local _ = p17.X;
        local _ = p17.Y;
    end;

    local v20 = (p18 or math.random)() * (v19 or 360);
    local math_rad_ret = math.rad(-0.5 * v19 + v20);
    local v21, v22 = u11.RotatePoint(0, 0, 1, 0, math_rad_ret);

    return Vector2.new(v21, v22);
end;

function u11.LineSegmentIntersection(p23, p24, p25, p26) -- Line: 74
    local v27 = p24.Y - p23.Y;
    local v28 = p23.X - p24.X;
    local v29 = p26.Y - p25.Y;
    local v30 = p25.X - p26.X;
    local v31 = v27 * v30 - v29 * v28;

    if v31 == 0 then
        return nil;
    end;

    local v32 = v29 * p25.X + v30 * p25.Y;
    local v33 = v27 * p23.X + v28 * p23.Y;
    local v34 = 1 / v31;

    return Vector2.new((v30 * v33 - v28 * v32) * v34, (v27 * v32 - v29 * v33) * v34);
end;

function u11.LineSecRectIntersectionOld(p35, p36, p37, p38, p39, p40) -- Line: 104
    -- upvalues: u11 (copy)
    local v41 = nil;

    if p36.X < p37 then
        if p38 < p36.Y and p36.Y < p40 then
            return u11.LineSegmentIntersection(p35, p36, Vector2.new(p37, p38), Vector2.new(p37, p40));
        end;

        if p36.Y < p38 then
            local v42 = u11.LineSegmentIntersection(p35, p36, Vector2.new(p37, p38), Vector2.new(p39, p38));

            if v42 == nil then
                v42 = u11.LineSegmentIntersection(p35, p36, Vector2.new(p37, p38), Vector2.new(p37, p40));
            end;

            return v42;
        end;

        local v43 = u11.LineSegmentIntersection(p35, p36, Vector2.new(p37, p40), Vector2.new(p39, p40));

        if v43 == nil then
            v43 = u11.LineSegmentIntersection(p35, p36, Vector2.new(p37, p38), Vector2.new(p37, p40));
        end;

        return v43;
    end;

    if p39 >= p36.X then
        if p36.Y < p38 then
            return u11.LineSegmentIntersection(p35, p36, Vector2.new(p37, p38), Vector2.new(p39, p38));
        end;

        if p40 < p36.Y then
            return u11.LineSegmentIntersection(p35, p36, Vector2.new(p37, p40), Vector2.new(p39, p40));
        end;

        return v41;
    end;

    if p38 < p36.Y and p36.Y < p40 then
        return u11.LineSegmentIntersection(p35, p36, Vector2.new(p39, p38), Vector2.new(p39, p40));
    end;

    if p36.Y < p38 then
        local v44 = u11.LineSegmentIntersection(p35, p36, Vector2.new(p37, p38), Vector2.new(p39, p38));

        if v44 == nil then
            v44 = u11.LineSegmentIntersection(p35, p36, Vector2.new(p39, p38), Vector2.new(p39, p40));
        end;

        return v44;
    end;

    local v45 = u11.LineSegmentIntersection(p35, p36, Vector2.new(p37, p40), Vector2.new(p39, p40));

    if v45 == nil then
        v45 = u11.LineSegmentIntersection(p35, p36, Vector2.new(p39, p38), Vector2.new(p39, p40));
    end;

    return v45;
end;

function segmentVsSegment(p46, p47, p48, p49, p50, p51, p52, p53)
    local v54 = p48 - p46;
    local v55 = p49 - p47;
    local v56 = p52 - p50;
    local v57 = p53 - p51;
    local v58 = p46 - p50;
    local v59 = p47 - p51;
    local v60 = v54 * v57 - v55 * v56;

    if v60 == 0 then
        return false;
    end;

    local v61 = (v56 * v59 - v57 * v58) / v60;

    if v61 < 0 or v61 > 1 then
        return false;
    end;

    local v62 = (v54 * v59 - v55 * v58) / v60;

    if v62 < 0 or v62 > 1 then
        return false;
    end;

    return true, p46 + v61 * v54, p47 + v61 * v55;
end;

function u11.LineSegmentsIntersect(p63, p64, p65, p66) -- Line: 198
    local X = p63.X;
    local Y = p63.Y;
    local X2 = p65.X;
    local Y2 = p65.Y;
    local v67 = p64.X - X;
    local v68 = p64.Y - Y;
    local v69 = p66.X - X2;
    local v70 = p66.Y - Y2;
    local v71 = X - X2;
    local v72 = Y - Y2;
    local v73 = v67 * v70 - v68 * v69;

    if v73 == 0 then
        return false;
    end;

    local v74 = (v69 * v72 - v70 * v71) / v73;

    if v74 < 0 or v74 > 1 then
        return false;
    end;

    local v75 = (v67 * v72 - v68 * v71) / v73;

    return v75 >= 0 and v75 <= 1;
end;

function u11.LineSecRectIntersection(p76, p77, p78, p79, p80, p81) -- Line: 232
    local v82 = {
        { Vector2.new(p78, p79), Vector2.new(p80, p79) },
        { Vector2.new(p78, p79), Vector2.new(p78, p81) },
        { Vector2.new(p78, p81), Vector2.new(p80, p81) },
        { Vector2.new(p80, p79), Vector2.new(p80, p81) }
    };
    local v83 = (1 / 0);
    local v84 = nil;
    local v85 = nil;

    for _, v in ipairs(v82) do
        local v86, v87, v88 = segmentVsSegment(p76.X, p76.Y, p77.X, p77.Y, v[1].X, v[1].Y, v[2].X, v[2].Y);

        if v86 then
            local Vector2_new_ret = Vector2.new(v87, v88);
            local v89 = Vector2_new_ret - p76;
            local v90 = v89:Dot(v89);

            if v90 < v83 then
                v85 = v89;
                v84 = Vector2_new_ret;
                v83 = v90;
            end;
        end;
    end;

    return v84, v85, v83;
end;

function u11.ClosestPointOnLineSegment(p91, p92, p93, p94, p95, p96) -- Line: 259
    local v97 = p95 - p93;
    local v98 = p96 - p94;
    local math_sqrt_ret = math.sqrt(v97 * v97 + v98 * v98);
    local v99 = v97 / math_sqrt_ret;
    local v100 = v98 / math_sqrt_ret;
    local math_max_ret = math.max(0, v99 * (p91 - p93) + v100 * (p92 - p94));
    local math_min_ret = math.min(math_sqrt_ret, math_max_ret);

    return p93 + math_min_ret * v99, p94 + math_min_ret * v100;
end;

return u11;