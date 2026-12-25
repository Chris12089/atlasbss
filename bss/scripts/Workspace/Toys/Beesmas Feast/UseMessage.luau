-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Dig in to the Beesmas Feast", nil, nil, false;
    end;

    return "An empty plate... Where\'s the Beesmas Feast, Polar Bear?", "Red", true, true;
end;