-- Decompiled with Potassium's decompiler.

local SoundPour = script.Parent.Watercooler.Faucet.Spout.SoundPour;
local SoundMoney = script.Parent.Watercooler.Faucet.Spout.SoundMoney;

return function(u1) -- Line: 5
    -- upvalues: SoundPour (copy), SoundMoney (copy)
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(u1);

    if not Stats then
        return false;
    end;

    SoundPour:Play();
    task.spawn(function() -- Line: 24
        -- upvalues: SoundMoney (ref), Stats (copy), u1 (copy)
        task.wait(0.5);
        SoundMoney:Play();
        local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

        for _, v in ipairs({ {
                Category = "Eggs",
                Type = "RoyalJelly",
                Amount = 1,
                Alert = true
            }, {
                Category = "Buff",
                Type = "Haste",
                Amount = 10
            } }) do
            ItemPackages.Give(v, Stats, u1);
        end;
    end);
end;