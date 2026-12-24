-- Decompiled with Potassium's decompiler.

local Value = script.Parent:WaitForChild("CostAmount").Value;
local Value2 = script.Parent:WaitForChild("CostType").Value;
local v1 = Value .. " Ant Pass";

if Value > 1 then
    v1 = v1 .. "s";
end;

local v2 = v1 .. " to Play the " .. script.Parent.Name;
local u3 = "Spend " .. v2;
local u4 = "You need " .. v2;

return function() -- Line: 14, Name: getMsg
    -- upvalues: Value2 (copy), Value (copy), u3 (copy), u4 (copy)
    if require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning() then
        return "You Can\'t Use This During a Robo Bear Challenge Round", "Red", true, true;
    end;

    local v5 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v5 then
        return "";
    end;

    local v6 = v5.Eggs[Value2];

    if Value <= (v6 == nil and 0 or v6) then
        return u3, nil, false;
    end;

    return u4, "Red", true;
end;