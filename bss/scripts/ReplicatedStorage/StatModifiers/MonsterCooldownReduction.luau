-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 3, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 5, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = v4 .. "-" .. math.floor(Value * 100) .. "%";
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4 .. " Monster Respawn Time", p2);
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 27, Name: Effect
        require(game.ServerStorage.MonsterManager):InitPlayerCooldowns(p7);
        require(game.ReplicatedStorage.Events).ServerCall("ServerMonsterEvent", p7, {
            Action = "RefreshCooldowns",
            MonsterTimes = p8.MonsterTimes,
            CooldownReduction = p9
        });
    end
};