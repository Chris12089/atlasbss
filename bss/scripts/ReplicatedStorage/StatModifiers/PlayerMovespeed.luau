-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 5, Name: Base
        return 20;
    end,

    Description = function(p2, p3) -- Line: 10, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            if Value < 0 then
                local math_abs_ret = math.abs(Value);
                v4 = v4 .. "-" .. tostring(math_abs_ret);
            else
                v4 = v4 .. "+" .. tostring(Value);
            end;
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        elseif p2.Op == "Set" then
            v4 = v4 .. Value;
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4 .. " Player Movespeed", p2);
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 38, Name: Effect
        if p7 == nil then
            return;
        end;

        local Character = p7.Character;

        if Character == nil then
            return nil;
        end;

        local v10 = Character:FindFirstChildOfClass("Humanoid");

        if v10 == nil then
            return nil;
        end;

        v10.WalkSpeed = p9;
        require(game.ServerStorage.CubManager).UpdatePlayerCubMovespeeds(p7, p9);
    end,

    ForceEffect = true
};