-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local Capacity = require(game.ReplicatedStorage.EggTypes).Get("AntPass").Capacity;

    if v1.Eggs.RoboPass and Capacity <= v1.Eggs.RoboPass then
        return "You Already Have " .. Capacity .. " or More Robo Passes", "Red", true, true;
    end;

    return "Use the Free Robo Pass Dispenser";
end;