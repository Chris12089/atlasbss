-- Decompiled with Potassium's decompiler.

local Value = script.Parent.AmuletType.Value;
local u1 = {};

return function(u2) -- Line: 7
    -- upvalues: u1 (copy), Value (copy)
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(u2);

    if not Stats then
        return false;
    end;

    Stats.Transient.GenerateSupremeDualPassive = nil;
    local u3 = (u1[u2] or 0) + 1;
    u1[u2] = u3;

    local function resolve() -- Line: 34
        -- upvalues: Stats (copy), Value (ref), u2 (copy)
        local v4 = require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(Stats) / 50;
        local math_min_ret = math.min(v4, 1);
        local AmuletManager = require(game.ServerStorage.AmuletManager);
        local v5 = { (require(game.ReplicatedStorage.Amulets).Generate(Value, math_min_ret, true, Stats)) };
        AmuletManager.RewardWithOffer(u2, v5, "You created a...");
        Stats.Transient.GenerateSupremeDualPassive = nil;
        script.Parent.Star.Sound:Play();
    end;

    if Stats.Honey >= 490000000000 then
        local Events = require(game.ReplicatedStorage.Events);
        local u6 = false;
        local success, _ = pcall(function() -- Line: 67
            -- upvalues: u6 (ref), Events (copy), u2 (copy), u1 (ref), u3 (ref), Stats (copy)
            u6 = Events.ServerCall("YesNoPromptPopUp", u2, "Spend 500 billion honey to guarantee 2 passive abilities?");

            if u1[u2] ~= u3 then
                return;
            end;

            if u6 == true then
                require(game.ServerStorage.PlayerTools).TakeItem(u2, {
                    Category = "Honey",
                    Amount = 490000000000,
                    Alert = true,
                    Logged = true
                });
                Stats.Transient.GenerateSupremeDualPassive = true;
            end;
        end);

        while success == nil do
            task.wait();
        end;

        resolve();
    else
        resolve();
    end;
end;