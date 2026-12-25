-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Check inside the Stockings", nil, nil, false;
    end;

    return "This mantle looks so barren without Stockings on the hooks...", "Red", true, true;
end;