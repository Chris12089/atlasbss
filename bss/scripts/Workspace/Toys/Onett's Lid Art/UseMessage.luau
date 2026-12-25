-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "Gander at Onett\'s Lid Art", nil, nil, false;
    end;

    return "This art is missing something. It\'s not very impactful...", "Red", true, true;
end;