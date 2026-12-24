-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v1 then
        return "You\'ve made " .. require(game.ReplicatedStorage.NumberCommas)(v1.Totals.Honey) .. " Honey", nil, true;
    end;

    return "";
end;