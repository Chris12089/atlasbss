-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Check inside the Gingerbread House", nil, nil, false;
    end;

    return "This Gingerbread House is far from complete...", "Red", true, true;
end;