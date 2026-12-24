-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    if not game:GetService("Players").LocalPlayer then
        return "Error";
    end;

    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local MonsterTypes = require(game.ReplicatedStorage.MonsterTypes);
    local v1 = ClientStatCache:Get();

    if not v1 then
        return "";
    end;

    local v2 = MonsterTypes.CalculateBattlePoints(v1);

    if not v2 then
        return "";
    end;

    return "You have " .. require(game.ReplicatedStorage.NumberCommas)("" .. v2) .. " Battle Points", nil, true;
end;