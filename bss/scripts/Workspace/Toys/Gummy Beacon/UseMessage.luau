-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Activate the Gummy Beacon", nil, nil, false;
    end;

    return "This satellite dish isn\'t working, but it still emits bad vibes...", "Red", true, true;
end;