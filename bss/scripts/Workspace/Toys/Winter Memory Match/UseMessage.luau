-- Decompiled with Potassium's decompiler.

local Value = script.Parent:WaitForChild("CostAmount").Value;
require(game.ReplicatedStorage.NumberCommas);
local u1 = "Spend " .. "100 Snowflakes" .. " to Play " .. script.Parent.Name;

return function() -- Line: 11, Name: getMsg
    -- upvalues: Value (copy), u1 (copy)
    local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v2 then
        return "";
    end;

    if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs({ {
            Type = "Completed Quests",
            Quests = { "SpiritBearXmas26" }
        } }) then
        return "Looks like you need a membership of some sort to play Winter Memory Match...", "Red", true, true;
    end;

    if Value <= (v2.Eggs.Snowflake or 0) then
        return u1, nil, false;
    end;

    return "You need 100 Snowflakes to Play Winter Memory Match", "Red", true;
end;