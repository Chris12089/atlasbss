-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Heat up the Samovar", nil, nil, false;
    end;

    return "This strange thing is looking a little rusty...", "Red", true, true;
end;