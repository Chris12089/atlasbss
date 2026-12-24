-- Decompiled with Potassium's decompiler.

local SoundPour = script.Parent.Watercooler.Honeyjar.Jar.SoundPour;
local SoundMoney = script.Parent.Watercooler.Honeyjar.Jar.SoundMoney;

return function(u1) -- Line: 7
    -- upvalues: SoundPour (copy), SoundMoney (copy)
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(u1);

    if not Stats then
        return false;
    end;

    SoundPour:Play();
    task.spawn(function() -- Line: 15
        -- upvalues: SoundMoney (ref), Stats (copy), u1 (copy)
        task.wait(0.5);
        SoundMoney:Play();
        local v2 = require(game.ReplicatedStorage.Badges).Count(Stats, nil, "Goo");
        local _ = v2 - 2;
        local _ = v2 - 2;
        local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

        for _, v in ipairs({
            {
                Category = "Buff",
                Type = "Unlimited Gumdrops",
                Amount = 3
            },
            {
                Category = "Eggs",
                Type = "Glue",
                Amount = v2
            }
        }) do
            ItemPackages.Give(v, Stats, u1);
        end;
    end);
end;