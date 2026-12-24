-- Decompiled with Potassium's decompiler.

local math_pow = math.pow;
local math_sin = math.sin;
local math_cos = math.cos;
local math_sqrt = math.sqrt;
local math_abs = math.abs;
local math_asin = math.asin;

local function inElastic(p1, p2, p3, p4, p5, p6) -- Line: 233
    -- upvalues: math_abs (copy), math_asin (copy), math_pow (copy), math_sin (copy)
    if p1 == 0 then
        return p2;
    end;

    local v7 = p1 / p4;

    if v7 == 1 then
        return p2 + p3;
    end;

    local v8 = p6 or p4 * 0.3;
    local v9;

    if p5 and p5 >= math_abs(p3) then
        v9 = v8 / 6.283185307179586 * math_asin(p3 / p5);
    else
        v9 = v8 / 4;
        p5 = p3;
    end;

    local v10 = v7 - 1;

    return -(p5 * math_pow(2, 10 * v10) * math_sin((v10 * p4 - v9) * 6.283185307179586 / v8)) + p2;
end;

local function outElastic(p11, p12, p13, p14, p15, p16) -- Line: 258
    -- upvalues: math_abs (copy), math_asin (copy), math_pow (copy), math_sin (copy)
    if p11 == 0 then
        return p12;
    end;

    local v17 = p11 / p14;

    if v17 == 1 then
        return p12 + p13;
    end;

    local v18 = p16 or p14 * 0.3;
    local v19;

    if p15 and p15 >= math_abs(p13) then
        v19 = v18 / 6.283185307179586 * math_asin(p13 / p15);
    else
        v19 = v18 / 4;
        p15 = p13;
    end;

    return p15 * math_pow(2, -10 * v17) * math_sin((v17 * p14 - v19) * 6.283185307179586 / v18) + p13 + p12;
end;

local function outBounce(p20, p21, p22, p23) -- Line: 351
    local v24 = p20 / p23;

    if v24 < 0.36363636363636365 then
        return p22 * (7.5625 * v24 * v24) + p21;
    end;

    if v24 < 0.7272727272727273 then
        local v25 = v24 - 0.5454545454545454;

        return p22 * (7.5625 * v25 * v25 + 0.75) + p21;
    end;

    if v24 < 0.9090909090909091 then
        local v26 = v24 - 0.8181818181818182;

        return p22 * (7.5625 * v26 * v26 + 0.9375) + p21;
    end;

    local v27 = v24 - 0.9545454545454546;

    return p22 * (7.5625 * v27 * v27 + 0.984375) + p21;
end;

return {
    linear = function(p28, p29, p30, p31) -- Line: 34, Name: linear
        return p30 * p28 / p31 + p29;
    end,

    inQuad = function(p32, p33, p34, p35) -- Line: 38, Name: inQuad
        -- upvalues: math_pow (copy)
        return p34 * math_pow(p32 / p35, 2) + p33;
    end,

    outQuad = function(p36, p37, p38, p39) -- Line: 43, Name: outQuad
        local v40 = p36 / p39;

        return -p38 * v40 * (v40 - 2) + p37;
    end,

    inOutQuad = function(p41, p42, p43, p44) -- Line: 48, Name: inOutQuad
        -- upvalues: math_pow (copy)
        local v45 = p41 / p44 * 2;

        if v45 < 1 then
            return p43 / 2 * math_pow(v45, 2) + p42;
        end;

        return -p43 / 2 * ((v45 - 1) * (v45 - 3) - 1) + p42;
    end,

    outInQuad = function(p46, p47, p48, p49) -- Line: 57, Name: outInQuad
        -- upvalues: math_pow (copy)
        if p46 >= p49 / 2 then
            return p48 / 2 * math_pow((p46 * 2 - p49) / p49, 2) + (p47 + p48 / 2);
        end;

        local v50 = p46 * 2 / p49;

        return -(p48 / 2) * v50 * (v50 - 2) + p47;
    end,

    inCubic = function(p51, p52, p53, p54) -- Line: 65, Name: inCubic
        -- upvalues: math_pow (copy)
        return p53 * math_pow(p51 / p54, 3) + p52;
    end,

    outCubic = function(p55, p56, p57, p58) -- Line: 70, Name: outCubic
        -- upvalues: math_pow (copy)
        return p57 * (math_pow(p55 / p58 - 1, 3) + 1) + p56;
    end,

    inOutCubic = function(p59, p60, p61, p62) -- Line: 75, Name: inOutCubic
        local v63 = p59 / p62 * 2;

        if v63 < 1 then
            return p61 / 2 * v63 * v63 * v63 + p60;
        end;

        local v64 = v63 - 2;

        return p61 / 2 * (v64 * v64 * v64 + 2) + p60;
    end,

    outInCubic = function(p65, p66, p67, p68) -- Line: 85, Name: outInCubic
        -- upvalues: math_pow (copy)
        if p65 < p68 / 2 then
            return p67 / 2 * (math_pow(p65 * 2 / p68 - 1, 3) + 1) + p66;
        end;

        return p67 / 2 * math_pow((p65 * 2 - p68) / p68, 3) + (p66 + p67 / 2);
    end,

    inQuart = function(p69, p70, p71, p72) -- Line: 93, Name: inQuart
        -- upvalues: math_pow (copy)
        return p71 * math_pow(p69 / p72, 4) + p70;
    end,

    outQuart = function(p73, p74, p75, p76) -- Line: 98, Name: outQuart
        -- upvalues: math_pow (copy)
        return -p75 * (math_pow(p73 / p76 - 1, 4) - 1) + p74;
    end,

    inOutQuart = function(p77, p78, p79, p80) -- Line: 103, Name: inOutQuart
        -- upvalues: math_pow (copy)
        local v81 = p77 / p80 * 2;

        if v81 < 1 then
            return p79 / 2 * math_pow(v81, 4) + p78;
        end;

        return -p79 / 2 * (math_pow(v81 - 2, 4) - 2) + p78;
    end,

    outInQuart = function(p82, p83, p84, p85) -- Line: 113, Name: outInQuart
        -- upvalues: math_pow (copy)
        if p82 < p85 / 2 then
            return -(p84 / 2) * (math_pow(p82 * 2 / p85 - 1, 4) - 1) + p83;
        end;

        return p84 / 2 * math_pow((p82 * 2 - p85) / p85, 4) + (p83 + p84 / 2);
    end,

    inQuint = function(p86, p87, p88, p89) -- Line: 121, Name: inQuint
        -- upvalues: math_pow (copy)
        return p88 * math_pow(p86 / p89, 5) + p87;
    end,

    outQuint = function(p90, p91, p92, p93) -- Line: 126, Name: outQuint
        -- upvalues: math_pow (copy)
        return p92 * (math_pow(p90 / p93 - 1, 5) + 1) + p91;
    end,

    inOutQuint = function(p94, p95, p96, p97) -- Line: 131, Name: inOutQuint
        -- upvalues: math_pow (copy)
        local v98 = p94 / p97 * 2;

        if v98 < 1 then
            return p96 / 2 * math_pow(v98, 5) + p95;
        end;

        return p96 / 2 * (math_pow(v98 - 2, 5) + 2) + p95;
    end,

    outInQuint = function(p99, p100, p101, p102) -- Line: 141, Name: outInQuint
        -- upvalues: math_pow (copy)
        if p99 < p102 / 2 then
            return p101 / 2 * (math_pow(p99 * 2 / p102 - 1, 5) + 1) + p100;
        end;

        return p101 / 2 * math_pow((p99 * 2 - p102) / p102, 5) + (p100 + p101 / 2);
    end,

    inSine = function(p103, p104, p105, p106) -- Line: 149, Name: inSine
        -- upvalues: math_cos (copy)
        return -p105 * math_cos(p103 / p106 * 1.5707963267948966) + p105 + p104;
    end,

    outSine = function(p107, p108, p109, p110) -- Line: 153, Name: outSine
        -- upvalues: math_sin (copy)
        return p109 * math_sin(p107 / p110 * 1.5707963267948966) + p108;
    end,

    inOutSine = function(p111, p112, p113, p114) -- Line: 157, Name: inOutSine
        -- upvalues: math_cos (copy)
        return -p113 / 2 * (math_cos(3.141592653589793 * p111 / p114) - 1) + p112;
    end,

    outInSine = function(p115, p116, p117, p118) -- Line: 161, Name: outInSine
        -- upvalues: math_sin (copy), math_cos (copy)
        if p115 < p118 / 2 then
            return p117 / 2 * math_sin(p115 * 2 / p118 * 1.5707963267948966) + p116;
        end;

        local v119 = p117 / 2;

        return -v119 * math_cos((p115 * 2 - p118) / p118 * 1.5707963267948966) + v119 + (p116 + p117 / 2);
    end,

    inExpo = function(p120, p121, p122, p123) -- Line: 169, Name: inExpo
        -- upvalues: math_pow (copy)
        if p120 == 0 then
            return p121;
        end;

        return p122 * math_pow(2, 10 * (p120 / p123 - 1)) + p121 - p122 * 0.001;
    end,

    outExpo = function(p124, p125, p126, p127) -- Line: 177, Name: outExpo
        -- upvalues: math_pow (copy)
        if p124 == p127 then
            return p125 + p126;
        end;

        return p126 * 1.001 * (-math_pow(2, -10 * p124 / p127) + 1) + p125;
    end,

    inOutExpo = function(p128, p129, p130, p131) -- Line: 185, Name: inOutExpo
        -- upvalues: math_pow (copy)
        if p128 == 0 then
            return p129;
        end;

        if p128 == p131 then
            return p129 + p130;
        end;

        local v132 = p128 / p131 * 2;

        if v132 < 1 then
            return p130 / 2 * math_pow(2, 10 * (v132 - 1)) + p129 - p130 * 0.0005;
        end;

        return p130 / 2 * 1.0005 * (-math_pow(2, -10 * (v132 - 1)) + 2) + p129;
    end,

    outInExpo = function(p133, p134, p135, p136) -- Line: 197, Name: outInExpo
        -- upvalues: math_pow (copy)
        if p133 < p136 / 2 then
            local v137 = p133 * 2;
            local v138 = p135 / 2;

            if v137 == p136 then
                return p134 + v138;
            end;

            return v138 * 1.001 * (-math_pow(2, -10 * v137 / p136) + 1) + p134;
        end;

        local v139 = p133 * 2 - p136;
        local v140 = p134 + p135 / 2;
        local v141 = p135 / 2;

        if v139 == 0 then
            return v140;
        end;

        return v141 * math_pow(2, 10 * (v139 / p136 - 1)) + v140 - v141 * 0.001;
    end,

    inCirc = function(p142, p143, p144, p145) -- Line: 205, Name: inCirc
        -- upvalues: math_pow (copy), math_sqrt (copy)
        return -p144 * (math_sqrt(1 - math_pow(p142 / p145, 2)) - 1) + p143;
    end,

    outCirc = function(p146, p147, p148, p149) -- Line: 210, Name: outCirc
        -- upvalues: math_pow (copy), math_sqrt (copy)
        return p148 * math_sqrt(1 - math_pow(p146 / p149 - 1, 2)) + p147;
    end,

    inOutCirc = function(p150, p151, p152, p153) -- Line: 215, Name: inOutCirc
        -- upvalues: math_sqrt (copy)
        local v154 = p150 / p153 * 2;

        if v154 < 1 then
            return -p152 / 2 * (math_sqrt(1 - v154 * v154) - 1) + p151;
        end;

        local v155 = v154 - 2;

        return p152 / 2 * (math_sqrt(1 - v155 * v155) + 1) + p151;
    end,

    outInCirc = function(p156, p157, p158, p159) -- Line: 225, Name: outInCirc
        -- upvalues: math_pow (copy), math_sqrt (copy)
        if p156 < p159 / 2 then
            return p158 / 2 * math_sqrt(1 - math_pow(p156 * 2 / p159 - 1, 2)) + p157;
        end;

        return -(p158 / 2) * (math_sqrt(1 - math_pow((p156 * 2 - p159) / p159, 2)) - 1) + (p157 + p158 / 2);
    end,

    inElastic = inElastic,
    outElastic = outElastic,

    inOutElastic = function(p160, p161, p162, p163, p164, p165) -- Line: 281, Name: inOutElastic
        -- upvalues: math_abs (copy), math_asin (copy), math_pow (copy), math_sin (copy)
        if p160 == 0 then
            return p161;
        end;

        local v166 = p160 / p163 * 2;

        if v166 == 2 then
            return p161 + p162;
        end;

        local v167 = p165 or p163 * 0.44999999999999996;
        local v168 = p164 or 0;
        local v169;

        if v168 and v168 >= math_abs(p162) then
            v169 = v167 / 6.283185307179586 * math_asin(p162 / v168);
        else
            v169 = v167 / 4;
            v168 = p162;
        end;

        if v166 < 1 then
            local v170 = v166 - 1;

            return -0.5 * (v168 * math_pow(2, 10 * v170) * math_sin((v170 * p163 - v169) * 6.283185307179586 / v167)) + p161;
        end;

        local v171 = v166 - 1;

        return v168 * math_pow(2, -10 * v171) * math_sin((v171 * p163 - v169) * 6.283185307179586 / v167) * 0.5 + p162 + p161;
    end,

    outInElastic = function(p172, p173, p174, p175, p176, p177) -- Line: 311, Name: outInElastic
        -- upvalues: outElastic (copy), inElastic (copy)
        if p172 < p175 / 2 then
            return outElastic(p172 * 2, p173, p174 / 2, p175, p176, p177);
        end;

        return inElastic(p172 * 2 - p175, p173 + p174 / 2, p174 / 2, p175, p176, p177);
    end,

    inBack = function(p178, p179, p180, p181, p182) -- Line: 319, Name: inBack
        local v183 = p182 or 1.70158;
        local v184 = p178 / p181;

        return p180 * v184 * v184 * ((v183 + 1) * v184 - v183) + p179;
    end,

    outBack = function(p185, p186, p187, p188, p189) -- Line: 325, Name: outBack
        local v190 = p189 or 1.70158;
        local v191 = p185 / p188 - 1;

        return p187 * (v191 * v191 * ((v190 + 1) * v191 + v190) + 1) + p186;
    end,

    inOutBack = function(p192, p193, p194, p195, p196) -- Line: 331, Name: inOutBack
        local v197 = (p196 or 1.70158) * 1.525;
        local v198 = p192 / p195 * 2;

        if v198 < 1 then
            return p194 / 2 * (v198 * v198 * ((v197 + 1) * v198 - v197)) + p193;
        end;

        local v199 = v198 - 2;

        return p194 / 2 * (v199 * v199 * ((v197 + 1) * v199 + v197) + 2) + p193;
    end,

    outInBack = function(p200, p201, p202, p203, p204) -- Line: 343, Name: outInBack
        if p200 < p203 / 2 then
            local v205 = p204 or 1.70158;
            local v206 = p200 * 2 / p203 - 1;

            return p202 / 2 * (v206 * v206 * ((v205 + 1) * v206 + v205) + 1) + p201;
        end;

        local v207 = p204 or 1.70158;
        local v208 = (p200 * 2 - p203) / p203;

        return p202 / 2 * v208 * v208 * ((v207 + 1) * v208 - v207) + (p201 + p202 / 2);
    end,

    inBounce = function(p209, p210, p211, p212) -- Line: 367, Name: inBounce
        -- upvalues: outBounce (copy)
        return p211 - outBounce(p212 - p209, 0, p211, p212) + p210;
    end,

    outBounce = outBounce,

    inOutBounce = function(p213, p214, p215, p216) -- Line: 371, Name: inOutBounce
        -- upvalues: outBounce (copy)
        if p213 < p216 / 2 then
            return (p215 - outBounce(p216 - p213 * 2, 0, p215, p216) + 0) * 0.5 + p214;
        end;

        return outBounce(p213 * 2 - p216, 0, p215, p216) * 0.5 + p215 * 0.5 + p214;
    end,

    outInBounce = function(p217, p218, p219, p220) -- Line: 379, Name: outInBounce
        -- upvalues: outBounce (copy)
        if p217 < p220 / 2 then
            return outBounce(p217 * 2, p218, p219 / 2, p220);
        end;

        local v221 = p219 / 2;

        return v221 - outBounce(p220 - (p217 * 2 - p220), 0, v221, p220) + (p218 + p219 / 2);
    end
};