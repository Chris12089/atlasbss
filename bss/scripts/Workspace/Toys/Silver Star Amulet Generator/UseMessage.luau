-- Decompiled with Potassium's decompiler.

local Value = script.Parent:WaitForChild("GiftedReq").Value;
local Value2 = script.Parent:WaitForChild("CostAmount").Value;
local v1 = " to Generate a " .. script.Parent:WaitForChild("AmuletType").Value .. ".";
local v2 = (require(game.ReplicatedStorage.NumberCommas)(Value2) .. " Honey") .. v1;
local u3 = "Spend " .. v2;
local u4 = "Discover " .. Value .. " Gifted Bee Types" .. v1;
local u5 = "You need " .. v2;

return function() -- Line: 18, Name: getMsg
    -- upvalues: Value (copy), u4 (copy), Value2 (copy), u5 (copy), u3 (copy)
    local v6 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v6 then
        return "";
    end;

    local DiscoveredGiftedTypesCount = require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(v6);

    if DiscoveredGiftedTypesCount < Value then
        return u4 .. " (" .. DiscoveredGiftedTypesCount .. "/" .. Value .. ")", "Red", true, true;
    end;

    if v6.Honey < Value2 then
        return u5, "Red", true, true;
    end;

    return u3, nil, false;
end;