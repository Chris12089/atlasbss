-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "The Nymphs are pleased with their hats! Now Festive Nymphs may spawn during challenges you start.", nil, true, true;
    end;

    return "These Stick Nymphs aren\'t in a good mood. You sense a bit of jealousy...", "Red", true, true;
end;