-- Decompiled with Potassium's decompiler.

local Value = script.Parent:WaitForChild("CostAmount").Value;

return function() -- Line: 5, Name: getMsg
    -- upvalues: Value (copy)
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local v2 = v1.Eggs.MoonCharm or 0;

    if v2 < Value then
        return "You need " .. Value .. " Moon Charms to Generate a Moon Amulet (" .. v2 .. "/" .. Value .. ").", "Red", true, true;
    end;

    return "Spend " .. Value .. " Moon Charms to Generate a Moon Amulet", nil, false;
end;