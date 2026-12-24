-- Decompiled with Potassium's decompiler.

local function shallowCopyArray(p1) -- Line: 3
    local v2 = {};

    for i = 1, #p1 do
        v2[i] = p1[i];
        local _ = i;
    end;

    return v2;
end;

local u3 = {
    series = {}
};

function u3.series.sum(p4) -- Line: 23
    local v5 = 0;

    for i = 1, #p4 do
        v5 = v5 + p4[i];
        local _ = i;
    end;

    return v5;
end;

function u3.series.mean(p6) -- Line: 38
    -- upvalues: u3 (copy)
    return u3.series.sum(p6) / #p6;
end;

function u3.series.median(p7) -- Line: 49
    local v8 = #p7;
    local v9 = {};

    for i = 1, #p7 do
        v9[i] = p7[i];
        local _ = i;
    end;

    table.sort(v9);

    if v8 % 2 == 0 then
        return (v9[v8 / 2] + v9[v8 / 2 + 1]) / 2;
    end;

    return v9[math.ceil(v8 / 2)];
end;

function u3.series.mode(p10) -- Line: 71
    local v11 = {};

    for i = 1, #p10 do
        v11[i] = p10[i];
        local _ = i;
    end;

    table.sort(v11);
    local v12 = { v11[1] };
    local v13 = v11[1];
    local v14 = 1;
    local v15 = 1;

    for i = 2, #v11 do
        if v11[i] == v13 then
            v14 = v14 + 1;
        else
            v13 = v11[i];
            v14 = 1;
        end;

        local v16;

        if v14 == v15 then
            table.insert(v12, v13);
            v16 = i;
        elseif v15 < v14 then
            v15 = v14;
            v16 = i;
            v12 = { v13 };
        else
            v16 = i;
        end;
    end;

    if #v12 == 1 then
        return v12[1];
    end;

    return v12;
end;

function u3.series.variance(p17) -- Line: 109
    -- upvalues: u3 (copy)
    local v18 = u3.series.mean(p17);
    local v19 = 0;

    for i = 1, #p17 do
        local v20 = p17[i] - v18;
        v19 = v19 + v20 * v20;
        local _ = i;
    end;

    return v19 / #p17;
end;

function u3.series.standardDeviation(p21) -- Line: 126
    -- upvalues: u3 (copy)
    local v22 = u3.series.variance(p21);

    return math.sqrt(v22);
end;

function u3.series.getExtremes(p23) -- Line: 135
    assert(#p23 > 0, "Cannot find extremes on an empty list");
    local v24 = p23[1];
    local v25 = p23[1];

    for i = 2, #p23 do
        v24 = math.min(p23[i], v24);
        v25 = math.max(p23[i], v25);
        local _ = i;
    end;

    return v24, v25;
end;

function u3.series.generate(p26, p27, ...) -- Line: 156
    local v28 = {};

    for i = 1, p26 do
        v28[i] = p27(...);
        local _ = i;
    end;

    return v28;
end;

u3.distributions = {};

function u3.distributions.standardNormal() -- Line: 176
    local v29, v30;

    repeat
        v29 = math.random();
        v30 = math.random();
    until v29 > 0.0001;

    local v31 = math.log(v29) * -2;

    return math.sqrt(v31) * math.cos(6.283185307179586 * v30);
end;

function u3.distributions.normal(p32, p33) -- Line: 192
    -- upvalues: u3 (copy)
    return u3.distributions.standardNormal() * math.sqrt(p33) + p32;
end;

function u3.distributions.exponential(p34) -- Line: 201
    local v35 = 1 - math.random();

    return -math.log(v35) / p34;
end;

function u3.distributions.bernoulli(p36) -- Line: 212
    return p36 <= math.random() and 1 or 0;
end;

function u3.distributions.binomial(p37, p38) -- Line: 226
    -- upvalues: u3 (copy)
    local v39 = 0;

    for i = 1, p37 do
        v39 = v39 + u3.distributions.bernoulli(p38);
        local _ = i;
    end;

    return v39;
end;

function u3.distributions.standardDiscrete(p40, p41) -- Line: 242
    assert(#p40 == #p41, "Distribution and values array lengths do not match");
    local math_random_ret = math.random();
    local v42 = 0;

    for i = 1, #p40 do
        v42 = v42 + p40[i];

        if math_random_ret <= v42 then
            return p41[i];
        end;

        local _ = i;
    end;

    return p41[#p41];
end;

function u3.distributions.geometric(p43) -- Line: 265
    local v44 = math.log(math.random()) / math.log(1 - p43);

    return math.floor(v44);
end;

return u3;