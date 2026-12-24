-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 3, Name: Base
        return 1;
    end,

    Description = function(p2, p3) -- Line: 5, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = v4 .. "+" .. Value;
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        end;

        if p3 and p3.Color then
            v4 = v4 .. " " .. p3.Color;
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgradeInt)(v4 .. " Pollen Capacity", p2);
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 31, Name: Effect
        local CoreStats = p7:WaitForChild("CoreStats", 1);

        if not CoreStats then
            return;
        end;

        local Capacity = CoreStats:FindFirstChild("Capacity");

        if not Capacity then
            Capacity = Instance.new("NumberValue");
            Capacity.Name = "Capacity";
            Capacity.value = p9;
            Capacity.Parent = CoreStats;
        end;

        Capacity.Value = p9;
    end
};