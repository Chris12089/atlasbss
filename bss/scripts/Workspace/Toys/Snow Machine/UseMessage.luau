-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Activate the Snow Machine", nil, nil, false;
    end;

    return "The Snow Machine is missing some integral parts...", "Red", true, true;
end;