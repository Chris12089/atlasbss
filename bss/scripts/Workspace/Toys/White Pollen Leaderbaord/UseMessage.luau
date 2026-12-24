-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local v2 = v1.Totals.Pollen.Colors.White or 0;

    return "You\'ve collected " .. require(game.ReplicatedStorage.NumberCommas)(v2) .. " White Pollen", nil, true;
end;