-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Admire the Honey Wreath", nil, nil, false;
    end;

    return "This Wreath looks frankly uninspired...", "Red", true, true;
end;