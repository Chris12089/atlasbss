-- Decompiled with Potassium's decompiler.

local u1 = {
    Aries = {
        Start = { 3, 21 },
        End = { 4, 19 }
    },
    Taurus = {
        Start = { 4, 20 },
        End = { 5, 20 }
    },
    Gemini = {
        Start = { 5, 21 },
        End = { 6, 20 }
    },
    Cancer = {
        Start = { 6, 21 },
        End = { 7, 22 }
    },
    Leo = {
        Start = { 7, 23 },
        End = { 8, 22 }
    },
    Virgo = {
        Start = { 8, 23 },
        End = { 9, 22 }
    },
    Libra = {
        Start = { 9, 23 },
        End = { 10, 22 }
    },
    Scorpio = {
        Start = { 10, 23 },
        End = { 11, 21 }
    },
    Sagittarius = {
        Start = { 11, 22 },
        End = { 12, 21 }
    },
    Capricorn = {
        Start = { 12, 22 },
        End = { 1, 19 }
    },
    Aquarius = {
        Start = { 1, 20 },
        End = { 2, 18 }
    },
    Pisces = {
        Start = { 2, 19 },
        End = { 3, 20 }
    }
};
local u2 = nil;
local u3 = nil;
local u4 = nil;

return function() -- Line: 73, Name: getStarSign
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), u1 (copy)
    local u5 = tonumber(os.date("%m"));
    local u6 = tonumber(os.date("%d"));

    if u2 == u5 and u3 == u6 then
        return u4;
    end;

    local function checkSign(p7, p8) -- Line: 80
        -- upvalues: u5 (copy), u6 (copy)
        if p7 == "Capricorn" then
            return false;
        end;

        if u5 < p8.Start[1] then
            return false;
        end;

        if u5 > p8.End[1] then
            return false;
        end;

        if u5 == p8.Start[1] then
            return u6 >= p8.Start[2];
        end;

        return u6 <= p8.End[2];
    end;

    local v9 = nil;

    for i, v in pairs(u1) do
        local v10;

        if i == "Capricorn" or (u5 < v.Start[1] or v.End[1] < u5) then
            v10 = false;
        elseif u5 == v.Start[1] then
            v10 = v.Start[2] <= u6;
        else
            v10 = u6 <= v.End[2];
        end;

        if v10 then
            v9 = i;
            break;
        end;
    end;

    local v11 = v9 or "Capricorn";
    u2 = u5;
    u3 = u6;
    u4 = v11;

    return v11;
end;