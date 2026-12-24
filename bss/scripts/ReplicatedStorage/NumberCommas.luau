-- Decompiled with Potassium's decompiler.

local function strCommas(p1) -- Line: 7
    return #p1 % 3 == 0 and p1:reverse():gsub("(%d%d%d)", "%1,"):reverse():sub(2) or p1:reverse():gsub("(%d%d%d)", "%1,"):reverse();
end;

return function(p2) -- Line: 13, Name: addComas
    -- upvalues: strCommas (copy)
    if type(p2) == "number" then
        if p2 > 99999999999999 then
            local v3 = require(game.ReplicatedStorage.Utils.BigNum).new(p2);
            p2 = tostring(v3);
        else
            p2 = "" .. math.floor(p2 + 0.5);
        end;
    end;

    if string.len(p2) > 1 and string.byte(p2) == 45 then
        return "-" .. strCommas((string.sub(p2, 2)));
    end;

    return strCommas(p2);
end;