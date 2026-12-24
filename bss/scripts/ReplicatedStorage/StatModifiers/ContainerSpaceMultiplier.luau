-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 7, Name: Base
        return 1;
    end,

    Description = function(p2, p3) -- Line: 9, Name: Description
        local Value = p2.Value;
        local v4 = "";

        if p2.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(Value);
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;
        end;

        if p3 then
            if p3.Zone then
                v4 = v4 .. " " .. p3.Zone;
            elseif p3.Color then
                v4 = v4 .. " " .. p3.Color .. " Field";
            end;
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4 .. " Capacity", p2);
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 43, Name: Effect
        if not p7 then
            print("no player sent to containerspacemultiplier");

            return;
        end;

        local CoreStats = p7:WaitForChild("CoreStats", 1);

        if not CoreStats then
            return;
        end;

        local Capacity = CoreStats:FindFirstChild("Capacity");

        if not Capacity then
            Capacity = Instance.new("NumberValue");
            Capacity.Name = "Capacity";
            Capacity.Parent = CoreStats;
        end;

        Capacity.Value = require(game.ServerStorage.PollenTools).GetCapacity(p7);
    end
};