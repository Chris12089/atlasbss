-- Decompiled with Potassium's decompiler.

local _ = script.Parent;

return function(p1) -- Line: 11
    local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p1);

    if not Stats then
        return;
    end;

    local StacksBySource = require(game.ServerStorage.StatModManager).GetStacksBySource(p1, "Wealth Clock");
    local Events = require(game.ReplicatedStorage.Events);
    local v2 = {};
    local v3;

    if StacksBySource < 5 then
        require(game.ReplicatedStorage.Buffs).Apply("Wealth Clock", p1);
        v3 = StacksBySource + 1;
        table.insert(v2, "🕒 The Wealth Clock has powered up... 🕒");
        table.insert(v2, "It increases honey made from pollen by " .. 1 * v3 .. "%!");
    else
        table.insert(v2, "🕒 The Wealth Clock is fully powered! 🕒");
        table.insert(v2, "It increases honey made from pollen by " .. 5 .. "%!");
        v3 = StacksBySource;
    end;

    if v3 < 5 then
        local v4 = 5 - v3;
        table.insert(v2, v4 .. " more " .. (v4 == 1 and "time" or "times") .. ", and it will start printing tickets!");
    elseif v3 == 5 and StacksBySource < 5 then
        table.insert(v2, "It will now print a ticket every 30 minutes!");
    else
        table.insert(v2, "Every 30 minutes, it prints another ticket.");
    end;

    table.insert(v2, "Remember, it resets when you leave the game.");

    for _, v in ipairs(v2) do
        Events.ServerCall("ReceiveAlert", p1, v, "Gold");
    end;

    script.Parent.Clock.Face.Face.Sound:Play();

    if v3 >= 5 then
        require(game.ReplicatedStorage.ItemPackages).Give({
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1,
            Logged = true,
            Alert = true
        }, Stats, p1);
    end;
end;