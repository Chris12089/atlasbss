-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Last year\'s Snowbear is already complete! But it\'s starting to melt...", "Red", true, true;
    end;

    local v1 = require(game.ReplicatedStorage.ClientStatCache).Get();

    if v1 then
        return "Summon a Lvl " .. (v1.Totals.Kills.Snowbear or 0) + 1 .. " Snowbear", nil, nil, false;
    end;

    return "Error", nil, nil, false;
end;