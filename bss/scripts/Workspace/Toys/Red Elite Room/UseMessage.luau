-- Decompiled with Potassium's decompiler.

return function() -- Line: 6, Name: getMsg
    local v1 = "Complete " .. 100 .. " Riley Bee Quests to Enter (";
    local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v2 then
        return v1 .. require(game.ReplicatedStorage.Quests.TaskTypes["Complete Quests"]).GetStat({
            Pool = "Riley Bee"
        }, v2) .. "/" .. 100 .. ")", nil, true;
    end;

    return "";
end;