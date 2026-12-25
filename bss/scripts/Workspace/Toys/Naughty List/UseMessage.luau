-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Punish those on B.B.M.\'s Naughty List", nil, nil, false;
    end;

    return "There aren\'t any names on the Naughty List. That can\'t be right...", "Red", true, true;
end;