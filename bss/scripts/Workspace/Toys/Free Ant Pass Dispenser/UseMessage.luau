-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local Value = script.Parent.CutoffCount.Value;

    if v1.Eggs.AntPass and Value <= v1.Eggs.AntPass then
        return "You Already Have " .. Value .. " or More Ant Passes", "Red", true, true;
    end;

    return "Use the Free Ant Pass Dispenser";
end;