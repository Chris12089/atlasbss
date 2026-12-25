-- Decompiled with Potassium's decompiler.

return function() -- Line: 11, Name: getMsg
    local Requirements = require(script.Parent.Requirements);

    if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(Requirements) then
        return "The Beesmas Lights are on! Now Falling Lights will spawn in the fields as you gather.", nil, true, true;
    end;

    return "This Beesmas Lights aren\'t powering on...", "Red", true, true;
end;