-- Decompiled with Potassium's decompiler.

local u1 = {
    mt = {}
};

function u1.new(p2) -- Line: 55
    -- upvalues: u1 (copy)
    local v3 = {};
    setmetatable(v3, u1.mt);
    u1.change(v3, p2);

    return v3;
end;

function u1.mt.sub(p4, p5) -- Line: 64
    -- upvalues: u1 (copy)
    local v6 = u1.new();
    local v7 = u1.new(p4);
    local v8 = u1.new(p5);
    u1.sub(v7, v8, v6);

    return v6;
end;

function u1.mt.add(p9, p10) -- Line: 73
    -- upvalues: u1 (copy)
    local v11 = u1.new();
    local v12 = u1.new(p9);
    local v13 = u1.new(p10);
    u1.add(v12, v13, v11);

    return v11;
end;

function u1.mt.mul(p14, p15) -- Line: 82
    -- upvalues: u1 (copy)
    local v16 = u1.new();
    local v17 = u1.new(p14);
    local v18 = u1.new(p15);
    u1.mul(v17, v18, v16);

    return v16;
end;

function u1.mt.div(p19, p20) -- Line: 91
    -- upvalues: u1 (copy)
    local v21 = u1.new();
    local v22 = u1.new();
    local v23 = u1.new(p19);
    local v24 = u1.new(p20);
    u1.div(v23, v24, v21, v22);

    return v21, v22;
end;

function u1.mt.tostring(p25) -- Line: 103
    local v26 = "";

    if p25 == nil then
        return "nil";
    end;

    if p25.len <= 0 then
        return "";
    end;

    for i = p25.len - 2, 0, -1 do
        for i2 = 0, 7 - string.len(p25[i]) - 1 do
            v26 = v26 .. "0";
            local _ = i2;
        end;

        v26 = v26 .. p25[i];
    end;

    local v27 = p25[p25.len - 1] .. v26;

    if p25.signal == "-" then
        v27 = p25.signal .. v27;
    end;

    return v27;
end;

function u1.mt.pow(p28, p29) -- Line: 128
    -- upvalues: u1 (copy)
    local v30 = u1.new(p28);
    local v31 = u1.new(p29);

    return u1.pow(v30, v31);
end;

function u1.mt.eq(p32, p33) -- Line: 135
    -- upvalues: u1 (copy)
    local v34 = u1.new(p32);
    local v35 = u1.new(p33);

    return u1.eq(v34, v35);
end;

function u1.mt.lt(p36, p37) -- Line: 142
    -- upvalues: u1 (copy)
    local v38 = u1.new(p36);
    local v39 = u1.new(p37);

    return u1.lt(v38, v39);
end;

function u1.mt.le(p40, p41) -- Line: 149
    -- upvalues: u1 (copy)
    local v42 = u1.new(p40);
    local v43 = u1.new(p41);

    return u1.le(v42, v43);
end;

function u1.mt.unm(p44) -- Line: 156
    -- upvalues: u1 (copy)
    local v45 = u1.new(p44);

    if v45.signal == "+" then
        v45.signal = "-";

        return v45;
    end;

    v45.signal = "+";

    return v45;
end;

u1.mt.__metatable = "hidden";
u1.mt.__tostring = u1.mt.tostring;
u1.mt.__add = u1.mt.add;
u1.mt.__sub = u1.mt.sub;
u1.mt.__mul = u1.mt.mul;
u1.mt.__div = u1.mt.div;
u1.mt.__pow = u1.mt.pow;
u1.mt.__unm = u1.mt.unm;
u1.mt.__eq = u1.mt.eq;
u1.mt.__le = u1.mt.le;
u1.mt.__lt = u1.mt.lt;
setmetatable(u1.mt, {
    __index = "inexistent field",
    __newindex = "not available",
    __metatable = "hidden"
});

function u1.add(p46, p47, p48) -- Line: 209
    -- upvalues: u1 (copy)
    local v49 = 0;
    local v50 = "+";

    if p46 == nil or (p47 == nil or p48 == nil) then
        error("Function BigNum.add: parameter nil");
    else
        if p46.signal == "-" and p47.signal == "+" then
            p46.signal = "+";
            u1.sub(p47, p46, p48);

            if not rawequal(p46, p48) then
                p46.signal = "-";
            end;

            return 0;
        end;

        if p46.signal == "+" and p47.signal == "-" then
            p47.signal = "+";
            u1.sub(p46, p47, p48);

            if not rawequal(p47, p48) then
                p47.signal = "-";
            end;

            return 0;
        end;

        v50 = p46.signal == "-" and p47.signal == "-" and "-" or v50;
    end;

    local len = p48.len;
    local v51;

    if p46.len > p47.len then
        v51 = p46.len;
    else
        v51 = p47.len;
        local v52 = p46;
        p46 = p47;
        p47 = v52;
    end;

    for i = 0, v51 - 1 do
        if p47[i] == nil then
            p48[i] = p46[i] + v49;
        else
            p48[i] = p46[i] + p47[i] + v49;
        end;

        local v53;

        if p48[i] >= 10000000 then
            p48[i] = p48[i] - 10000000;
            v53 = i;
            v49 = 1;
        else
            v53 = i;
            v49 = 0;
        end;
    end;

    if v49 == 1 then
        p48[v51] = 1;
    end;

    p48.len = v51 + v49;
    p48.signal = v50;

    for i = p48.len, len do
        p48[i] = nil;
        local _ = i;
    end;

    return 0;
end;

function u1.sub(p54, p55, p56) -- Line: 291
    -- upvalues: u1 (copy)
    local v57 = 0;

    if p54 == nil or (p55 == nil or p56 == nil) then
        error("Function BigNum.sub: parameter nil");
    else
        if p54.signal == "-" and p55.signal == "+" then
            p54.signal = "+";
            u1.add(p54, p55, p56);
            p56.signal = "-";

            if not rawequal(p54, p56) then
                p54.signal = "-";
            end;

            return 0;
        end;

        if p54.signal == "-" and p55.signal == "-" then
            p54.signal = "+";
            p55.signal = "+";
            u1.sub(p55, p54, p56);

            if not rawequal(p54, p56) then
                p54.signal = "-";
            end;

            if not rawequal(p55, p56) then
                p55.signal = "-";
            end;

            return 0;
        end;

        if p54.signal == "+" and p55.signal == "-" then
            p55.signal = "+";
            u1.add(p54, p55, p56);

            if not rawequal(p55, p56) then
                p55.signal = "-";
            end;

            return 0;
        end;
    end;

    if u1.compareAbs(p54, p55) == 2 then
        u1.sub(p55, p54, p56);
        p56.signal = "-";

        return 0;
    end;

    local len = p54.len;
    local len2 = p56.len;
    p56.len = 0;

    for i = 0, len - 1 do
        if p55[i] == nil then
            p56[i] = p54[i] - v57;
        else
            p56[i] = p54[i] - p55[i] - v57;
        end;

        if p56[i] < 0 then
            p56[i] = 10000000 + p56[i];
            v57 = 1;
        else
            v57 = 0;
        end;

        local v58;

        if p56[i] == 0 then
            v58 = i;
        else
            p56.len = i + 1;
            v58 = i;
        end;
    end;

    p56.signal = "+";

    if p56.len == 0 then
        p56.len = 1;
        p56[0] = 0;
    end;

    if v57 == 1 then
        error("Error in function sub");
    end;

    for i = p56.len, max(len2, len - 1) do
        p56[i] = nil;
        local _ = i;
    end;

    return 0;
end;

function u1.mul(p59, p60, p61) -- Line: 392
    -- upvalues: u1 (copy)
    j = 0;
    u1.new();
    local v62 = 0;
    local len = p61.len;

    if p59 == nil or (p60 == nil or p61 == nil) then
        error("Function BigNum.mul: parameter nil");
    elseif p59.signal ~= p60.signal then
        u1.mul(p59, -p60, p61);
        p61.signal = "-";

        return 0;
    end;

    p61.len = p59.len + p60.len;

    for i = 1, p61.len do
        p61[i - 1] = 0;
        local _ = i;
    end;

    for i = p61.len, len do
        p61[i] = nil;
        local _ = i;
    end;

    for i = 0, p59.len - 1 do
        local v63 = i;

        for i2 = 0, p60.len - 1 do
            local v64 = p59[v63] * p60[i2] + v62 + p61[v63 + i2];
            p61[v63 + i2] = math.mod(v64, 10000000);
            local _ = p61[v63 + i2];
            v62 = math.floor(v64 / 10000000);
            local _ = i2;
        end;

        if v62 ~= 0 then
            p61[v63 + p60.len] = v62;
        end;

        v62 = 0;
    end;

    for i = p61.len - 1, 1, -1 do
        if p61[i] ~= nil and p61[i] ~= 0 then
            break;
        end;

        p61[i] = nil;
        p61.len = p61.len - 1;
        local _ = i;
    end;

    return 0;
end;

function u1.div(p65, p66, p67, p68) -- Line: 465
    -- upvalues: u1 (copy)
    local v69 = u1.new();
    u1.new();
    local v70 = u1.new("1");
    local v71 = u1.new("0");

    if u1.compareAbs(p66, v71) == 0 then
        error("Function BigNum.div: Division by zero");
    end;

    if p65 == nil or (p66 == nil or (p67 == nil or p68 == nil)) then
        error("Function BigNum.div: parameter nil");
    else
        if p65.signal == "+" and p66.signal == "-" then
            p66.signal = "+";
            u1.div(p65, p66, p67, p68);
            p66.signal = "-";
            p67.signal = "-";

            return 0;
        end;

        if p65.signal == "-" and p66.signal == "+" then
            p65.signal = "+";
            u1.div(p65, p66, p67, p68);
            p65.signal = "-";

            if p68 < v71 then
                u1.add(p67, v70, p67);
                u1.sub(p66, p68, p68);
            end;

            p67.signal = "-";

            return 0;
        end;

        if p65.signal == "-" and p66.signal == "-" then
            p65.signal = "+";
            p66.signal = "+";
            u1.div(p65, p66, p67, p68);
            p65.signal = "-";

            if p68 < v71 then
                u1.add(p67, v70, p67);
                u1.sub(p66, p68, p68);
            end;

            p66.signal = "-";

            return 0;
        end;
    end;

    v69.len = p65.len - p66.len - 1;
    u1.change(p67, "0");
    u1.change(p68, "0");
    u1.copy(p65, p68);

    while u1.compareAbs(p68, p66) ~= 2 do
        if p68[p68.len - 1] >= p66[p66.len - 1] then
            u1.put(v69, math.floor(p68[p68.len - 1] / p66[p66.len - 1]), p68.len - p66.len);
            v69.len = p68.len - p66.len + 1;
        else
            u1.put(v69, math.floor((p68[p68.len - 1] * 10000000 + p68[p68.len - 2]) / p66[p66.len - 1]), p68.len - p66.len - 1);
            v69.len = p68.len - p66.len;
        end;

        if p68.signal == p66.signal then
            v69.signal = "+";
        else
            v69.signal = "-";
        end;

        u1.add(v69, p67, p67);
        v69 = v69 * p66;
        u1.sub(p68, v69, p68);
    end;

    if p68.signal == "-" then
        decr(p67);
        u1.add(p66, p68, p68);
    end;

    return 0;
end;

function u1.pow(p72, p73) -- Line: 560
    -- upvalues: u1 (copy)
    local v74 = u1.new(p73);
    local v75 = u1.new(1);
    local v76 = u1.new(p72);
    local v77 = u1.new("0");

    if p73 < v77 then
        error("Function BigNum.exp: domain error");
    elseif p73 == v77 then
        return v75;
    end;

    while true do
        if math.mod(v74[0], 2) == 0 then
            v74 = v74 / 2;
        else
            v74 = v74 / 2;
            v75 = v76 * v75;

            if v74 == v77 then
                return v75;
            end;
        end;

        v76 = v76 * v76;
    end;
end;

u1.exp = u1.pow;

function u1.gcd(p78, p79) -- Line: 602
    -- upvalues: u1 (copy)
    local v80 = u1.new("0");

    if p78 == v80 or p79 == v80 then
        return u1.new("1");
    end;

    local v81 = u1.new(p78);
    local v82 = u1.new(p79);
    v81.signal = "+";
    v82.signal = "+";
    local v83 = u1.new();
    local v84 = u1.new();

    while v80 < v82 do
        u1.div(v81, v82, v83, v84);
        local v85 = v84;
        v84 = v81;
        v81 = v82;
        v82 = v85;
    end;

    return v81;
end;

u1.mmc = u1.gcd;

function u1.eq(p86, p87) -- Line: 645
    -- upvalues: u1 (copy)
    return u1.compare(p86, p87) == 0;
end;

function u1.lt(p88, p89) -- Line: 669
    -- upvalues: u1 (copy)
    return u1.compare(p88, p89) == 2;
end;

function u1.le(p90, p91) -- Line: 694
    -- upvalues: u1 (copy)
    local v92 = u1.compare(p90, p91);

    return v92 == 0 or v92 == 2;
end;

function u1.compareAbs(p93, p94) -- Line: 722
    if p93 == nil or p94 == nil then
        error("Function compare: parameter nil");
    else
        if p93.len > p94.len then
            return 1;
        end;

        if p93.len < p94.len then
            return 2;
        end;

        for i = p93.len - 1, 0, -1 do
            if p93[i] > p94[i] then
                return 1;
            end;

            if p93[i] < p94[i] then
                return 2;
            end;

            local _ = i;
        end;
    end;

    return 0;
end;

function u1.compare(p95, p96) -- Line: 761
    local v97 = 0;

    if p95 == nil or p96 == nil then
        error("Funtion BigNum.compare: parameter nil");
    else
        if p95.signal == "+" and p96.signal == "-" then
            return 1;
        end;

        if p95.signal == "-" and p96.signal == "+" then
            return 2;
        end;

        v97 = p95.signal == "-" and p96.signal == "-" and 1 or v97;
    end;

    if p95.len > p96.len then
        return v97 + 1;
    end;

    if p95.len < p96.len then
        return 2 - v97;
    end;

    for i = p95.len - 1, 0, -1 do
        if p95[i] > p96[i] then
            return v97 + 1;
        end;

        if p95[i] < p96[i] then
            return 2 - v97;
        end;

        local _ = i;
    end;

    return 0;
end;

function u1.copy(p98, p99) -- Line: 793
    if p98 == nil or p99 == nil then
        error("Function BigNum.copy: parameter nil");

        return;
    end;

    for i = 0, p98.len - 1 do
        p99[i] = p98[i];
        local _ = i;
    end;

    p99.len = p98.len;
end;

function u1.change(p100, p101) -- Line: 824
    local v102 = 0;
    local v103 = 0;
    local v104 = 0;

    if p100 == nil then
        error("BigNum.change: parameter nil");
    elseif type(p100) == "table" then
        if p101 == nil then
            p100.len = 1;
            p100[0] = 0;
            p100.signal = "+";
        elseif type(p101) == "table" and p101.len ~= nil then
            for i = 0, p101.len do
                p100[i] = p101[i];
                local _ = i;
            end;

            if p101.signal == "-" or p101.signal == "+" then
                p100.signal = p101.signal;
            else
                p100.signal = "+";
            end;

            v104 = p100.len;
            p100.len = p101.len;
        elseif type(p101) == "string" or type(p101) == "number" then
            if string.sub(p101, 1, 1) == "+" or string.sub(p101, 1, 1) == "-" then
                p100.signal = string.sub(p101, 1, 1);
                p101 = string.sub(p101, 2);
            else
                p100.signal = "+";
            end;

            local string_gsub_ret = string.gsub(p101, " ", "");
            local string_find_ret = string.find(string_gsub_ret, "e");

            if string_find_ret == nil then
                local string_find_ret2 = string.find(string_gsub_ret, "%.");

                if string_find_ret2 ~= nil then
                    string_gsub_ret = string.sub(string_gsub_ret, 1, string_find_ret2 - 1);
                end;
            else
                local string_gsub_ret2 = string.gsub(string_gsub_ret, "%.", "");
                local string_sub_ret = string.sub(string_gsub_ret2, string_find_ret + 1);
                local v105 = tonumber(string_sub_ret);

                if v105 == nil or v105 <= 0 then
                    error("Function BigNum.change: string is not a valid number");
                else
                    v105 = tonumber(v105);
                end;

                string_gsub_ret = string.sub(string_gsub_ret2, 1, string_find_ret - 2);

                for i = string.len(string_gsub_ret), v105 do
                    string_gsub_ret = string_gsub_ret .. "0";
                    local _ = i;
                end;
            end;

            local string_len_ret = string.len(string_gsub_ret);
            v104 = p100.len;

            if string_len_ret > 7 then
                local v106 = string_len_ret - math.floor(string_len_ret / 7) * 7;

                for i = 1, string_len_ret - v106, 7 do
                    local string_sub_ret = string.sub(string_gsub_ret, -(i + 7 - 1), -i);
                    p100[v102] = tonumber(string_sub_ret);

                    if p100[v102] == nil then
                        error("Function BigNum.change: string is not a valid number");
                        p100.len = 0;

                        return 1;
                    end;

                    v102 = v102 + 1;
                    v103 = v103 + 1;
                    local _ = i;
                end;

                if v106 == 0 then
                    p100.len = v103;
                else
                    local string_sub_ret = string.sub(string_gsub_ret, 1, v106);
                    p100[v102] = tonumber(string_sub_ret);
                    p100.len = v103 + 1;
                end;

                for i = p100.len - 1, 1, -1 do
                    if p100[i] ~= 0 then
                        break;
                    end;

                    p100[i] = nil;
                    p100.len = p100.len - 1;
                    local _ = i;
                end;
            else
                p100[v102] = tonumber(string_gsub_ret);
                p100.len = 1;
            end;
        else
            error("Function BigNum.change: parameter error, type unexpected");
        end;
    else
        error("BigNum.change: parameter error, type unexpected");
    end;

    if v104 ~= nil then
        for i = p100.len, v104 do
            p100[i] = nil;
            local _ = i;
        end;
    end;

    return 0;
end;

function u1.put(p107, p108, p109) -- Line: 933
    if p107 == nil then
        error("Function BigNum.put: parameter nil");
    end;

    for i = 0, p109 - 1 do
        p107[i] = 0;
        local _ = i;
    end;

    p107[p109] = p108;

    for i = p109 + 1, p107.len do
        p107[i] = nil;
        local _ = i;
    end;

    p107.len = p109;

    return 0;
end;

function printraw(p110)
    local v111 = 0;

    if p110 == nil then
        error("Function printraw: parameter nil");
    end;

    while p110[v111] ~= nil do
        io.write("r" .. p110[v111]);
        v111 = v111 + 1;
    end;

    io.write(" len " .. p110.len);

    if v111 ~= p110.len then
        io.write(" ERRO!!!!!!!!");
    end;

    io.write("\n");

    return 0;
end;

function max(p112, p113)
    if p113 < p112 then
        return p112;
    end;

    return p113;
end;

function decr(p114)
    -- upvalues: u1 (copy)
    local v115 = u1.new("1");
    u1.sub(p114, v115, p114);

    return 0;
end;

return u1;