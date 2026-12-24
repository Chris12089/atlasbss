-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local v2 = "Have " .. p1.Amount .. " ";

        if p1.Color then
            v2 = v2 .. p1.Color .. " ";
        end;

        if p1.BeeType then
            v2 = v2 .. p1.BeeType .. " ";
        end;

        local v3 = v2 .. "Bee";

        if p1.Amount > 1 then
            v3 = v3 .. "s";
        end;

        return v3;
    end,

    Check = function(p4, p5) -- Line: 26, Name: Check
        return require(game.ReplicatedStorage.HoneycombFileTools).Count(p5.Honeycomb, p4) >= p4.Amount;
    end
};