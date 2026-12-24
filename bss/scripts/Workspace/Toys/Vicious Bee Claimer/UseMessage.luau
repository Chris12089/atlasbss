-- Decompiled with Potassium's decompiler.

local Value = script.Parent:WaitForChild("CostAmount").Value;

return function() -- Line: 5, Name: getMsg
    -- upvalues: Value (copy)
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local v2 = v1.Eggs.Stinger or 0;

    if require(game.ReplicatedStorage.StatTools).HasEventBee(v1, "Vicious") then
        return "You\'ve Already Claimed a Vicious Bee", "Red", true, true;
    end;

    if v2 < Value then
        return "Turn in " .. Value .. " Stingers to Claim a Vicious Bee (" .. v2 .. "/" .. Value .. ")", "Red", true, true;
    end;

    return "Turn in " .. Value .. " Stingers to Claim a Vicious Bee", nil, false;
end;