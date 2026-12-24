-- Decompiled with Potassium's decompiler.

local u1 = {
    RING_RADIUS_MAX = 32,
    RING_RADIUS_MIN = 24,
    PEAK_HEIGHT = 22,
    FLIGHT_TIME = 2,
    BALL_DIAMETER = 3.85,
    CATCH_LENIENCE = 4.6,
    SPIN_SPEED = 1,
    BOUNCE_ENABLED = true,
    PEAK_HEIGHT_MIN = 12,
    PEAK_HEIGHT_MAX = 32,
    FIELD_EDGE_PAD = 4,
    MIN_RISE = 6,
    SINK_DEPTH = 5,
    PLAYER_RADIUS = 2.5,
    CATCH_HEIGHT = 3,
    BOUNCE_SPRING = 1,
    REBOUND_MIN_RISE = 6,
    WALL_MIN_TURN_IN = 0.1,
    MAX_TURNS_A_STEP = 8
};

function u1.PeakFor(p2, p3, p4) -- Line: 215
    -- upvalues: u1 (copy)
    local v5 = p3 or u1.PEAK_HEIGHT;
    local v6 = p4 or u1.RING_RADIUS_MAX;

    if v6 <= 0 then
        return math.clamp(v5, u1.PEAK_HEIGHT_MIN, u1.PEAK_HEIGHT_MAX);
    end;

    return math.clamp(v5 * (p2 / v6), u1.PEAK_HEIGHT_MIN, u1.PEAK_HEIGHT_MAX);
end;

function u1.Make(p7, p8, p9, p10, p11, p12) -- Line: 232
    -- upvalues: u1 (copy)
    if not p11 then
        local v13 = p8.X - p7.X;
        local v14 = p8.Z - p7.Z;
        p11 = u1.PeakFor((math.sqrt(v13 * v13 + v14 * v14)));
    end;

    local v15 = p12 or u1.FLIGHT_TIME;
    local v16 = p10 or p9;
    local math_max_ret = math.max(p7.Y - p9, 0);
    local math_max_ret2 = math.max(p11, math_max_ret + u1.MIN_RISE);
    local v17 = math_max_ret2 - math_max_ret;
    local v18 = math.sqrt(v17) + math.sqrt(math_max_ret2);
    local v19 = v18 * 2 * v18 / (v15 * v15);
    local math_sqrt_ret = math.sqrt(2 * v19 * v17);
    local v20 = math_sqrt_ret / v19;

    return {
        StartX = p7.X,
        StartZ = p7.Z,
        GoalX = p8.X,
        GoalZ = p8.Z,
        FloorY = p9,
        TopY = v16,
        CatchY = v16 + u1.CATCH_HEIGHT,
        StartHeight = math_max_ret,
        PeakHeight = math_max_ret2,
        SpeedUp = math_sqrt_ret,
        Gravity = v19,
        TimeUp = v20,
        TimeFloor = v15,
        TimeEnd = v20 + math.sqrt(2 * (math_max_ret2 + u1.SINK_DEPTH) / v19)
    };
end;

function u1.PositionAt(p21, p22) -- Line: 285
    local math_clamp_ret = math.clamp(p22, 0, p21.TimeEnd);
    local v23 = math_clamp_ret / p21.TimeFloor;

    return Vector3.new(p21.StartX + (p21.GoalX - p21.StartX) * v23, p21.FloorY + p21.StartHeight + p21.SpeedUp * math_clamp_ret - 0.5 * p21.Gravity * math_clamp_ret * math_clamp_ret, p21.StartZ + (p21.GoalZ - p21.StartZ) * v23);
end;

function u1.VelocityAt(p24, p25) -- Line: 303
    local math_clamp_ret = math.clamp(p25, 0, p24.TimeEnd);

    return Vector3.new((p24.GoalX - p24.StartX) / p24.TimeFloor, p24.SpeedUp - p24.Gravity * math_clamp_ret, (p24.GoalZ - p24.StartZ) / p24.TimeFloor);
end;

function u1.MakeFrom(p26, p27, p28, p29, p30) -- Line: 318
    -- upvalues: u1 (copy)
    local v31 = p30 or p29;
    local math_max_ret = math.max(p28, 0.01);
    local math_max_ret2 = math.max(p26.Y - p29, 0);
    local Y = p27.Y;

    local function timeDownTo(p32) -- Line: 333
        -- upvalues: Y (copy), math_max_ret (ref), math_max_ret2 (copy)
        return (Y + math.sqrt(Y * Y + 2 * math_max_ret * (math_max_ret2 - p32))) / math_max_ret;
    end;

    local v33 = (Y + math.sqrt(Y * Y + 2 * math_max_ret * (math_max_ret2 - 0))) / math_max_ret;
    local math_max_ret3 = math.max(v33, 0.01);
    local v34 = {
        StartX = p26.X,
        StartZ = p26.Z,
        GoalX = p26.X + p27.X * math_max_ret3,
        GoalZ = p26.Z + p27.Z * math_max_ret3,
        FloorY = p29,
        TopY = v31,
        CatchY = v31 + u1.CATCH_HEIGHT,
        StartHeight = math_max_ret2,
        PeakHeight = math_max_ret2 + (Y > 0 and (Y * Y / (2 * math_max_ret) or 0) or 0),
        SpeedUp = Y,
        Gravity = math_max_ret,
        TimeUp = math.max(Y / math_max_ret, 0),
        TimeFloor = math_max_ret3
    };
    local v35 = (Y + math.sqrt(Y * Y + 2 * math_max_ret * (math_max_ret2 - -u1.SINK_DEPTH))) / math_max_ret;
    v34.TimeEnd = math.max(v35, math_max_ret3);

    return v34;
end;

function u1.CatchSpotAt(p36, p37) -- Line: 360
    local v38 = math.clamp(p37, 0, p36.TimeEnd) / p36.TimeFloor;

    return Vector3.new(p36.StartX + (p36.GoalX - p36.StartX) * v38, p36.CatchY, p36.StartZ + (p36.GoalZ - p36.StartZ) * v38);
end;

function u1.CanCatchAt(p39, p40) -- Line: 377
    local v41;

    if p39.TimeUp <= p40 then
        v41 = p40 < p39.TimeFloor;
    else
        v41 = false;
    end;

    return v41;
end;

function u1.Reach(p42, p43) -- Line: 387
    -- upvalues: u1 (copy)
    return (p42 or u1.BALL_DIAMETER) * 0.5 + u1.PLAYER_RADIUS + (p43 or u1.CATCH_LENIENCE);
end;

function u1.Touches(p44, p45, p46) -- Line: 397
    local v47 = p45.X - p44.X;
    local v48 = p45.Y - p44.Y;
    local v49 = p45.Z - p44.Z;

    return v47 * v47 + v48 * v48 + v49 * v49 <= p46;
end;

function u1.LandAge(p50, p51) -- Line: 416
    local SpeedUp = p50.SpeedUp;
    local Gravity = p50.Gravity;
    local v52 = SpeedUp * SpeedUp + 2 * Gravity * (p50.StartHeight - (p50.TopY - p50.FloorY + p51));

    if v52 <= 0 then
        return math.clamp(p50.TimeUp, 0, p50.TimeFloor);
    end;

    local v53 = (SpeedUp + math.sqrt(v52)) / Gravity;

    return math.clamp(v53, 0, p50.TimeFloor);
end;

function u1.Rebound(p54, p55) -- Line: 436
    -- upvalues: u1 (copy)
    local v56 = u1.LandAge(p54, p55);
    local v57 = u1.PositionAt(p54, v56);
    local v58 = u1.VelocityAt(p54, v56);
    local math_abs_ret = math.abs(v58.Y);
    local math_sqrt_ret = math.sqrt(2 * p54.Gravity * u1.REBOUND_MIN_RISE);
    local math_max_ret = math.max(math_abs_ret, math_sqrt_ret);

    return v56, v57, Vector3.new(v58.X, math_max_ret, v58.Z);
end;

local function wallShape(p59, p60) -- Line: 460
    local math_max_ret = math.max((p59.MaxX - p59.MinX) * 0.5 - p60, 0.01);
    local math_max_ret2 = math.max((p59.MaxZ - p59.MinZ) * 0.5 - p60, 0.01);

    return (p59.MinX + p59.MaxX) * 0.5, (p59.MinZ + p59.MaxZ) * 0.5, math_max_ret, math_max_ret2;
end;

local function acrossSpeed(p61) -- Line: 474
    return (p61.GoalX - p61.StartX) / p61.TimeFloor, (p61.GoalZ - p61.StartZ) / p61.TimeFloor;
end;

local function sideAge(p62, p63, p64, p65) -- Line: 480
    if p63 > 0 then
        return math.max((p65 - p62) / p63, 0);
    end;

    if p63 < 0 then
        return math.max((p64 - p62) / p63, 0);
    end;

    return nil;
end;

function u1.InsideWalls(p66, p67, p68) -- Line: 493
    local math_max_ret = math.max((p66.MaxX - p66.MinX) * 0.5 - 0, 0.01);
    local math_max_ret2 = math.max((p66.MaxZ - p66.MinZ) * 0.5 - 0, 0.01);
    local v69 = (p67 - (p66.MinX + p66.MaxX) * 0.5) / math_max_ret;
    local v70 = (p68 - (p66.MinZ + p66.MaxZ) * 0.5) / math_max_ret2;

    if p66.Round then
        return v69 * v69 + v70 * v70 <= 1;
    end;

    local v71;

    if math.abs(v69) <= 1 then
        v71 = math.abs(v70) <= 1;
    else
        v71 = false;
    end;

    return v71;
end;

function u1.WallAge(p72, p73, p74) -- Line: 508
    local math_max_ret = math.max((p73.MaxX - p73.MinX) * 0.5 - p74, 0.01);
    local math_max_ret2 = math.max((p73.MaxZ - p73.MinZ) * 0.5 - p74, 0.01);
    local v75 = (p73.MinX + p73.MaxX) * 0.5;
    local v76 = (p73.MinZ + p73.MaxZ) * 0.5;
    local v77 = (p72.GoalX - p72.StartX) / p72.TimeFloor;
    local v78 = (p72.GoalZ - p72.StartZ) / p72.TimeFloor;
    local v79;

    if p73.Round then
        local v80 = (p72.StartX - v75) / math_max_ret;
        local v81 = (p72.StartZ - v76) / math_max_ret2;
        local v82 = v77 / math_max_ret;
        local v83 = v78 / math_max_ret2;
        local v84 = v82 * v82 + v83 * v83;

        if v84 < 1e-12 then
            return nil;
        end;

        local v85 = 2 * (v80 * v82 + v81 * v83);
        local v86 = v80 * v80 + v81 * v81 - 1;

        if v86 <= 0 then
            v79 = (-v85 + math.sqrt(v85 * v85 - 4 * v84 * v86)) / (2 * v84);
        elseif v85 >= 0 then
            v79 = 0;
        else
            local v87 = v85 * v85 - 4 * v84 * v86;

            if v87 > 0 then
                v79 = (-v85 + math.sqrt(v87)) / (2 * v84);
            else
                v79 = -v85 / (2 * v84);
            end;
        end;
    else
        local StartX = p72.StartX;
        local v88 = v75 - math_max_ret;
        local v89 = v75 + math_max_ret;
        local v90;

        if v77 > 0 then
            v90 = math.max((v89 - StartX) / v77, 0);
        elseif v77 < 0 then
            v90 = math.max((v88 - StartX) / v77, 0);
        else
            v90 = nil;
        end;

        local StartZ = p72.StartZ;
        local v91 = v76 - math_max_ret2;
        local v92 = v76 + math_max_ret2;

        if v78 > 0 then
            v79 = math.max((v92 - StartZ) / v78, 0);
        elseif v78 < 0 then
            v79 = math.max((v91 - StartZ) / v78, 0);
        else
            v79 = nil;
        end;

        if not (v79 and (not v90 or v79 < v90)) then
            v79 = v90;
        end;
    end;

    if v79 and p72.TimeFloor > v79 then
        return math.max(v79, 0);
    end;

    return nil;
end;

function u1.Reflect(p93, p94, p95, p96) -- Line: 567
    -- upvalues: u1 (copy)
    local math_max_ret = math.max((p95.MaxX - p95.MinX) * 0.5 - p96, 0.01);
    local math_max_ret2 = math.max((p95.MaxZ - p95.MinZ) * 0.5 - p96, 0.01);
    local v97 = (p95.MinX + p95.MaxX) * 0.5;
    local v98 = (p95.MinZ + p95.MaxZ) * 0.5;
    local v99 = (p93.GoalX - p93.StartX) / p93.TimeFloor;
    local v100 = (p93.GoalZ - p93.StartZ) / p93.TimeFloor;
    local v101 = u1.PositionAt(p93, p94);
    local Y = u1.VelocityAt(p93, p94).Y;

    if p95.Round then
        local v102 = (v101.X - v97) / (math_max_ret * math_max_ret);
        local v103 = (v101.Z - v98) / (math_max_ret2 * math_max_ret2);
        local math_sqrt_ret = math.sqrt(v102 * v102 + v103 * v103);

        if math_sqrt_ret < 1e-9 then
            return v101, Vector3.new(v99, Y, v100);
        end;

        local v104 = v102 / math_sqrt_ret;
        local v105 = v103 / math_sqrt_ret;
        local v106 = v99 * v104 + v100 * v105;

        if v106 > 0 then
            v99 = v99 - 2 * v106 * v104;
            v100 = v100 - 2 * v106 * v105;
            v106 = -v106;
        end;

        local math_sqrt_ret2 = math.sqrt(v99 * v99 + v100 * v100);
        local v107 = u1.WALL_MIN_TURN_IN * math_sqrt_ret2;

        if -v106 < v107 then
            local v108 = v99 - v106 * v104;
            local v109 = v100 - v106 * v105;
            local math_sqrt_ret3 = math.sqrt(v108 * v108 + v109 * v109);

            if math_sqrt_ret3 > 1e-9 then
                local v110 = math.sqrt(math_sqrt_ret2 * math_sqrt_ret2 - v107 * v107) / math_sqrt_ret3;
                v99 = v108 * v110 - v107 * v104;
                v100 = v109 * v110 - v107 * v105;
            end;
        end;
    else
        local StartX = p93.StartX;
        local v111 = v97 - math_max_ret;
        local v112 = v97 + math_max_ret;
        local v113;

        if v99 > 0 then
            v113 = math.max((v112 - StartX) / v99, 0);
        elseif v99 < 0 then
            v113 = math.max((v111 - StartX) / v99, 0);
        else
            v113 = nil;
        end;

        local StartZ = p93.StartZ;
        local v114 = v98 - math_max_ret2;
        local v115 = v98 + math_max_ret2;
        local v116;

        if v100 > 0 then
            v116 = math.max((v115 - StartZ) / v100, 0);
        elseif v100 < 0 then
            v116 = math.max((v114 - StartZ) / v100, 0);
        else
            v116 = nil;
        end;

        local v117 = p94 + 1e-6;

        if v113 and v113 <= v117 then
            v99 = -v99;
        end;

        if v116 and v116 <= v117 then
            v100 = -v100;
        end;
    end;

    return v101, Vector3.new(v99, Y, v100);
end;

function u1.NextTurn(p118, p119, p120, p121) -- Line: 631
    -- upvalues: u1 (copy)
    local v122;

    if p121 then
        v122 = u1.LandAge(p118, p119) or nil;
    else
        v122 = nil;
    end;

    local v123 = p120 and u1.WallAge(p118, p120, p119) or nil;

    if v123 and (not v122 or v123 < v122) then
        return "Wall", v123;
    end;

    if v122 then
        return "Land", v122;
    end;

    return nil;
end;

return u1;