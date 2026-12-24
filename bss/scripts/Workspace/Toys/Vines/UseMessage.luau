-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    if require(game.ReplicatedStorage.StatReqs).Check(v1, {
        Type = "Equip Collector",
        Collectors = { "Clippers", "Scissors", "Scythe" }
    }) then
        return "Cut the Vines", nil, false, true;
    end;

    return "Your equipped tool can\'t cut Vines", "Red", true, true;
end;