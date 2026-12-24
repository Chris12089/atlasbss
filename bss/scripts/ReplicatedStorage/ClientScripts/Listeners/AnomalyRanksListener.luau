-- Decompiled with Potassium's decompiler.

local v1 = {};
local Events = require(game.ReplicatedStorage.Events);

local function onReward(p2, p3, p4) -- Line: 45
    if type(p2) ~= "string" then
        return;
    end;

    local string_sub_ret = string.sub(p2, 1, 60);
    local v5;

    if type(p3) == "string" then
        v5 = string.sub(p3, 1, 60);
    else
        v5 = nil;
    end;

    local v6 = {};

    if type(p4) == "table" then
        for i, v in ipairs(p4) do
            if i > 10 then
                break;
            end;

            if type(v) == "table" and type(v.Category) == "string" then
                local v7 = {
                    Category = v.Category
                };
                local v8;

                if type(v.Type) == "string" then
                    v8 = v.Type;
                else
                    v8 = nil;
                end;

                v7.Type = v8;
                v7.Amount = type(v.Amount) ~= "number" and 1 or v.Amount;
                table.insert(v6, v7);
            end;
        end;
    end;

    if #v6 == 0 then
        return;
    end;

    require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(v6, string_sub_ret, v5);
end;

local success, result = pcall(function() -- Line: 81
    -- upvalues: Events (copy), onReward (copy)
    Events.ClientListen("AnomalyRankRewardEvent", onReward);
end);

if not success then
    warn("AnomalyRanksListener: not listening for rank rewards (" .. tostring(result) .. ")");
end;

return v1;