-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Admire the Honeyday Candles", nil, nil, false;
    end;

    return "The Red Bees are having trouble lighting the candles...", "Red", true, true;
end;