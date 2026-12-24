-- Decompiled with Potassium's decompiler.

local Value = script.Parent:WaitForChild("CostAmount").Value;
local v1 = (require(game.ReplicatedStorage.NumberCommas)(Value) .. " Honey") .. " to Play " .. script.Parent.Name;
local u2 = "Spend " .. v1;
local u3 = "You need " .. v1;

return function() -- Line: 11, Name: getMsg
    -- upvalues: Value (copy), u2 (copy), u3 (copy)
    local v4 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v4 then
        return "";
    end;

    if Value <= v4.Honey then
        return u2, nil, false;
    end;

    return u3, "Red", true;
end;