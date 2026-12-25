-- Decompiled with Potassium's decompiler.

local u1 = {
    ENABLED = true,
    MAX_ANGLE = 1,
    DURATION = 0.5,
    SHAKES_PER_SECOND = 13,
    REACH_PER_RADIUS = 8,
    FULL_RADIUS = 20,
    SAVED_SETTINGS_ENABLED = true,
    SETTINGS = { {
            Name = "MaxAngle",
            Constant = "MAX_ANGLE",
            Least = 0,
            Most = 5
        }, {
            Name = "Duration",
            Constant = "DURATION",
            Least = 0.05,
            Most = 3
        }, {
            Name = "ShakesPerSecond",
            Constant = "SHAKES_PER_SECOND",
            Least = 1,
            Most = 60
        }, {
            Name = "ReachPerRadius",
            Constant = "REACH_PER_RADIUS",
            Least = 0,
            Most = 20
        } },
    SAVED_PREFIX = "Saved_"
};

local function usable(p2, p3) -- Line: 41
    local v4;

    if type(p3) == "number" and (p3 == p3 and p2.Least <= p3) then
        v4 = p3 <= p2.Most;
    else
        v4 = false;
    end;

    return v4;
end;

function u1.GetSettings(p5) -- Line: 47
    -- upvalues: u1 (copy)
    local v6 = {};

    for _, v in ipairs(u1.SETTINGS) do
        local v7;

        if type(p5) == "table" then
            v7 = p5[v.Name];
        else
            v7 = nil;
        end;

        local v8;

        if type(v7) == "number" and (v7 == v7 and v.Least <= v7) then
            v8 = v7 <= v.Most;
        else
            v8 = false;
        end;

        if not v8 and u1.SAVED_SETTINGS_ENABLED then
            v7 = script:GetAttribute(u1.SAVED_PREFIX .. v.Name);
        end;

        local v9;

        if type(v7) == "number" and (v7 == v7 and v.Least <= v7) then
            v9 = v7 <= v.Most;
        else
            v9 = false;
        end;

        if not v9 then
            v7 = u1[v.Constant];
        end;

        v6[v.Name] = v7;
    end;

    return v6;
end;

function u1.Shake(p10, p11, p12) -- Line: 86
    -- upvalues: u1 (copy)
    local Settings = u1.GetSettings(p12);

    return {
        Pos = p10,
        Strength = p11 / u1.FULL_RADIUS,
        Reach = p11 * Settings.ReachPerRadius,
        MaxAngle = Settings.MaxAngle,
        Dur = Settings.Duration,
        ShakesPerSecond = Settings.ShakesPerSecond
    };
end;

return u1;