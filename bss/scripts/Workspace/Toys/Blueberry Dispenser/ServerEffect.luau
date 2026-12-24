-- Decompiled with Potassium's decompiler.

local SoundPour = script.Parent.Watercooler.Honeyjar.Jar.SoundPour;
local SoundMoney = script.Parent.Watercooler.Honeyjar.Jar.SoundMoney;

return function(u1) -- Line: 8
    -- upvalues: SoundPour (copy), SoundMoney (copy)
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(u1);

    if not Stats then
        return false;
    end;

    SoundPour:Play();
    task.spawn(function() -- Line: 16
        -- upvalues: SoundMoney (ref), Stats (copy), u1 (copy)
        task.wait(0.5);
        SoundMoney:Play();
        local v2 = require(game.ReplicatedStorage.HoneycombFileTools).Count(Stats.Honeycomb, {
            Color = "Blue"
        });
        local v3 = math.pow(v2, 1.5) + 0.5;
        local v4 = math.floor(v3) * 200;
        local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

        for _, v in ipairs({
            {
                Category = "Buff",
                Type = "Haste",
                Amount = 5
            },
            {
                Category = "Buff",
                Type = "Blue Boost",
                Amount = 10
            },
            {
                Category = "Honey",
                Alert = true,
                Logged = true,
                Amount = v4 < 500 and 500 or v4
            },
            {
                Category = "Eggs",
                Type = "Blueberry",
                Alert = true,
                Amount = v2
            }
        }) do
            ItemPackages.Give(v, Stats, u1);
        end;
    end);
end;