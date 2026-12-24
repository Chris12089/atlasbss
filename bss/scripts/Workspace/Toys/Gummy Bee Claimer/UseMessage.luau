-- Decompiled with Potassium's decompiler.

local Value = script.Parent:WaitForChild("CostAmount").Value;

return function() -- Line: 5, Name: getMsg
    -- upvalues: Value (copy)
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local v2 = v1.Eggs.Gumdrops or 0;

    if require(game.ReplicatedStorage.StatTools).HasEventBee(v1, "Gummy") then
        return "You Already Own a Gummy Bee", "Red", true, true;
    end;

    if v2 < Value then
        return "Combine " .. Value .. " Gumdrops into a Gummy Bee (" .. v2 .. "/" .. Value .. ")", "Red", true, true;
    end;

    return "Combine " .. Value .. " Gumdrops into a Gummy Bee", nil, false;
end;