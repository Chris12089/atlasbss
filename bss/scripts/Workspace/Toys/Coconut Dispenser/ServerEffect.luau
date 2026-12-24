-- Decompiled with Potassium's decompiler.

local SoundPour = script.Parent.Watercooler.Honeyjar.Jar.SoundPour;
local SoundMoney = script.Parent.Watercooler.Honeyjar.Jar.SoundMoney;
local u1 = { 3, 5, 7, 10, 12, 15 };

return function(u2) -- Line: 16
    -- upvalues: SoundPour (copy), SoundMoney (copy), u1 (copy)
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(u2);

    if not Stats then
        return false;
    end;

    SoundPour:Play();
    local StatTools = require(game.ReplicatedStorage.StatTools);
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    task.spawn(function() -- Line: 28
        -- upvalues: SoundMoney (ref), StatTools (copy), Stats (copy), u1 (ref), u2 (copy), PlayerTools (copy)
        task.wait(0.5);
        SoundMoney:Play();
        local BadgeTier = StatTools.GetBadgeTier(Stats, "Coconut");
        local v3 = u1[math.min(1 + BadgeTier, #u1)];
        require(game.ReplicatedStorage.ItemPackages).Give({
            Category = "Eggs",
            Type = "Coconut",
            Source = "Coconut Dispenser",
            Amount = v3
        }, Stats, u2);
        require(game.ServerStorage.FlowerTools).BoostFieldForPlayer(u2, "Coconut Field", 1);

        if BadgeTier < 5 then
            PlayerTools.Alert(u2, "Earn Coconut Badges to receive more Coconuts!");
        end;
    end);
end;