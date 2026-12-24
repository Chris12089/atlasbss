-- Decompiled with Potassium's decompiler.

local Value = script.Parent:WaitForChild("CostAmount").Value;
local v1 = Value .. " Ticket";

if Value > 1 then
    v1 = v1 .. "s";
end;

local v2 = v1 .. " to Use the " .. script.Parent.Name;
local u3 = "Spend " .. v2;
local u4 = "You need " .. v2;
local Capacity = require(game.ReplicatedStorage.EggTypes).Get("RoboPass").Capacity;

return function() -- Line: 16, Name: getMsg
    -- upvalues: Capacity (copy), Value (copy), u3 (copy), u4 (copy)
    local v5 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v5 then
        return "";
    end;

    if v5.Eggs.RoboPass and Capacity <= v5.Eggs.RoboPass then
        return "You Already Have " .. Capacity .. " or More Robo Passes", "Red", true, true;
    end;

    local Ticket = v5.Eggs.Ticket;

    if Value <= (Ticket == nil and 0 or Ticket) then
        return u3, nil, false;
    end;

    return u4, "Red", true;
end;