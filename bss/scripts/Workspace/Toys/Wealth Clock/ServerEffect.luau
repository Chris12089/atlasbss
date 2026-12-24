-- Decompiled with Potassium's decompiler.

local _ = script.Parent;

return function(p1) -- Line: 10
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p1);

    if not Stats then
        return;
    end;

    local StacksBySource = require(game.ServerStorage.StatModManager).GetStacksBySource(p1, "Wealth Clock");
    local Events = require(game.ReplicatedStorage.Events);
    local v2 = {};

    if StacksBySource < 5 then
        require(game.ReplicatedStorage.Buffs).Apply("Wealth Clock", p1);
        StacksBySource = StacksBySource + 1;
        table.insert(v2, "🕒 The Wealth Clock has powered up... 🕒");
        table.insert(v2, "It increases honey made from pollen by " .. 1 * StacksBySource .. "%.");

        if StacksBySource > 1 then
            table.insert(v2, "It printed " .. StacksBySource .. " Tickets!");
            local v3 = "Come back in 1 hour and it\'ll print " .. math.min(StacksBySource + 1, 5) .. "!";
            table.insert(v2, v3);
        elseif StacksBySource == 1 then
            table.insert(v2, "It printed a Ticket!");
            table.insert(v2, "Come back in 1 hour and it\'ll print 2!");
        else
            table.insert(v2, "Come back in 1 hour and it\'ll start printing Tickets!");
        end;
    else
        table.insert(v2, "🕒 The Wealth Clock is fully powered! 🕒");
        table.insert(v2, "It increases honey made from pollen by " .. 5 .. "%");
        table.insert(v2, "It prints " .. 5 .. " Tickets every hour!");
    end;

    table.insert(v2, "Remember, it resets when you leave the game.");

    for _, v in ipairs(v2) do
        Events.ServerCall("ReceiveAlert", p1, v, "Gold");
    end;

    script.Parent.Clock.Face.Face.Sound:Play();

    if StacksBySource > 0 then
        require(game.ReplicatedStorage.ItemPackages).Give({
            Category = "Eggs",
            Type = "Ticket",
            Logged = true,
            Alert = true,
            Source = "Wealth Clock",
            Amount = StacksBySource
        }, Stats, p1);
    end;

    require(game.ServerStorage.GameEffectsServer).Run({
        Type = "StickerTokenEvent",
        Sticker = "Hourglass",
        Chance = 0.004,
        Zone = "Clover Field",
        Dur = 20,
        Source = "Wealth Clock",
        Msg = "Oh! The Wealth Clock spawned something in the Clover Field.",
        Target = p1,
        Pos = script.Parent.Clock.Face.Face.Position
    });
end;