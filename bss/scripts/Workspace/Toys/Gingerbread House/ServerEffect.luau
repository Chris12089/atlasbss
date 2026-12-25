-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 3
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    local Stats = PlayerTools.GetStats(u1);

    if not Stats then
        return;
    end;

    local TotalPlaytime = PlayerTools.GetTotalPlaytime(u1, true);

    if not TotalPlaytime then
        return;
    end;

    local v2 = (TotalPlaytime - (Stats.SystemTimes.GingerbreadPlaytime or TotalPlaytime) + 10) / script.Parent.PlaytimeCooldown.Value + (Stats.Totals.GBCRem or 0);
    local math_floor_ret = math.floor(v2);
    local math_max_ret = math.max(math_floor_ret, 1);
    local math_clamp_ret = math.clamp(v2 - math_max_ret, 0, 1);
    Stats.Totals.GBCRem = math_clamp_ret;
    Stats.SystemTimes.GingerbreadPlaytime = TotalPlaytime;
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    task.spawn(function() -- Line: 39
        -- upvalues: PlayerTools (copy), u1 (copy), math_max_ret (ref), NumberCommas (copy), Stats (copy)
        task.wait();
        PlayerTools.Alert(u1, "You reach inside the Gingerbread House...");
        task.wait(1);

        if not PlayerTools.IsActive(u1) then
            return;
        end;

        local v3 = "You found ";
        local v4;

        if math_max_ret > 1 then
            v4 = v3 .. NumberCommas(math_max_ret) .. " Gingerbread Bears";
        else
            v4 = v3 .. "a Gingerbread Bear";
        end;

        PlayerTools.Alert(u1, v4 .. "!");

        if not PlayerTools.IsActive(u1) then
            return;
        end;

        require(game.ReplicatedStorage.ItemPackages).Give({
            Category = "Eggs",
            Type = "GingerbreadBear",
            Amount = math_max_ret
        }, Stats, u1);
        PlayerTools.Alert(u1, "(Gingerbread House stores 1 Bear every 2 playtime hours)");
    end);
end;