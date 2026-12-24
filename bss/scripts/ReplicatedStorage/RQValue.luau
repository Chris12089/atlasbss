-- Decompiled with Potassium's decompiler.

local u1 = {};
local RandomBias = require(game.ReplicatedStorage.RandomBias);

function u1.Test() -- Line: 22
    -- upvalues: u1 (copy)
    local math_random = math.random;
    local v2 = {
        Stat = "AbilityPollen",
        Resolution = 0.01,
        Chance = 1,
        Value = { 1.01, 1.05 },
        Bias = { 5, 1 }
    };
    local v3 = 0;
    local v4 = {};

    for i = 1, 1000000 do
        local v5 = u1.Resolve(v2, 1, math_random) or 0;
        v3 = v3 + v5;
        v4[v5] = (v4[v5] or 0) + 1;
        local _ = i;
    end;

    local v6 = 0;

    for _, v in pairs(v4) do
        v6 = v6 + v;
    end;

    local DecimalShorten = require(game.ReplicatedStorage.Utils.DecimalShorten);

    for i, v in pairs(v4) do
        print(i .. ": " .. v .. " (" .. DecimalShorten(v / v6) * 100 .. "%)");
    end;

    print("quality: " .. 1 .. " biasLow " .. (not v2.Bias and 1 or v2.Bias[1]) .. " avg value: " .. v3 / 1000000);
end;

local function _resolveValueFromQ(p7, p8, p9, p10) -- Line: 83
    -- upvalues: u1 (copy), _resolveValueFromQ (copy), RandomBias (copy)
    if p10 then
        return u1.OldResolve(p7, p8, p9);
    end;

    local v11 = p9 or math.random;

    if type(p7) == "number" then
        return p7;
    end;

    local Chance = p7.Chance;

    if Chance then
        local v12 = _resolveValueFromQ(Chance, p8, v11);

        if not v12 then
            return nil;
        end;

        if v12 <= v11() then
            return nil;
        end;
    end;

    local v13 = p7.Value or p7;

    if type(v13) == "number" then
        return v13;
    end;

    local v14;

    if v13.Value then
        v14 = _resolveValueFromQ(v13, p8, v11, p10);
    else
        local v15 = v13[1];
        local v16 = v13[2];

        if not (v15 and v16) then
            warn("invalid value params");
            print(p7);
        end;

        local math_clamp_ret = math.clamp(p8, 0, 1);

        if p7.ScalingPower then
            math_clamp_ret = math.pow(math_clamp_ret, p7.ScalingPower);
        end;

        if p7.Linear or p7.ScalingPower and not p7.Bias then
            local v17 = not p7.Linear and 1 or (type(p7.Linear) == "boolean" and 1 or p7.Linear);
            v14 = v15 + (v16 - v15) * math.min(1, math_clamp_ret / v17);
        else
            local v18;

            if math_clamp_ret > 1 then
                v18 = v16;
            else
                local Bias = p7.Bias;

                if Bias then
                    local v19 = Bias[2];
                    local v20 = Bias[1];

                    if v19 ~= 1 then
                        v20 = v20 / v19;
                    end;

                    local math_pow_ret = math.pow(math_clamp_ret, 1 + (v20 - 1) * 0.5);
                    v18 = v15 * (1 - math_pow_ret) + v16 * math_pow_ret;
                else
                    v18 = v15 + (v16 - v15) * math_clamp_ret;
                end;
            end;

            v14 = RandomBias(v15, v16, v18, 1, v11);
        end;
    end;

    local Resolution = p7.Resolution;

    if Resolution then
        v14 = math.floor(v14 / Resolution + 0.5) * Resolution;
    end;

    return v14;
end;

local function _resolveValueFromQOld(p21, p22, p23) -- Line: 375
    -- upvalues: _resolveValueFromQOld (copy), RandomBias (copy)
    local v24 = p23 or math.random;

    if type(p21) == "number" then
        return p21;
    end;

    local Chance = p21.Chance;

    if Chance then
        local v25 = _resolveValueFromQOld(Chance, p22, v24);

        if not v25 then
            return nil;
        end;

        if v25 <= v24() then
            return nil;
        end;
    end;

    local v26 = p21.Value or p21;

    if type(v26) == "number" then
        return v26;
    end;

    local v27 = v26[1];
    local v28 = v26[2];
    local v29;

    if p21.Linear then
        local v30 = type(p21.Linear) == "boolean" and 1 or p21.Linear;
        v29 = v27 + (v28 - v27) * math.min(1, p22 / v30);
    else
        local v31 = p21.Bias or { 1, 1 };
        local v32 = v31[2] * p22 / math.max(1, v31[1] * (1 - p22));
        v29 = RandomBias(v27, v28, v27 + (v28 - v27) * v32, 1, v24);
    end;

    local Resolution = p21.Resolution;

    if Resolution then
        v29 = math.floor(v29 / Resolution + 0.5) * Resolution;
    end;

    return v29;
end;

u1.Resolve = _resolveValueFromQ;
u1.OldResolve = _resolveValueFromQOld;

function u1.AltResolve(p33, p34, p35) -- Line: 237
    -- upvalues: u1 (copy), _resolveValueFromQ (copy), RandomBias (copy)
    local v36 = p35 or math.random;

    if type(p33) == "number" then
        return p33;
    end;

    if p33.OldResolve then
        return u1.OldResolve(p33, p34, v36);
    end;

    local Chance = p33.Chance;

    if Chance then
        local v37 = _resolveValueFromQ(Chance, p34, v36);

        if not v37 then
            return nil;
        end;

        if v37 <= v36() then
            return nil;
        end;
    end;

    local v38 = p33.Value or p33;

    if type(v38) == "number" then
        return v38;
    end;

    local v39 = v38[1];
    local v40 = v38[2];
    local math_clamp_ret = math.clamp(p34, 0, 1);

    if p33.ScalingPower then
        math_clamp_ret = math.pow(math_clamp_ret, p33.ScalingPower);
    end;

    local v41;

    if p33.Linear or p33.ScalingPower and not p33.Bias then
        local v42 = not p33.Linear and 1 or (type(p33.Linear) == "boolean" and 1 or p33.Linear);
        v41 = v39 + (v40 - v39) * math.min(1, math_clamp_ret / v42);
    else
        local v43;

        if math_clamp_ret >= 1 then
            v43 = 0;
        else
            local Bias = p33.Bias;

            if Bias then
                local v44 = Bias[2];
                local v45 = Bias[1];

                if v44 ~= 1 then
                    v45 = v45 / v44;
                end;

                v43 = v45 * (1 - math_clamp_ret);
            else
                v43 = 1 - math_clamp_ret;
            end;
        end;

        v41 = RandomBias(v39, v40, v39, v43, v36);
    end;

    local Resolution = p33.Resolution;

    if Resolution then
        v41 = math.floor(v41 / Resolution + 0.5) * Resolution;
    end;

    return v41;
end;

return u1;