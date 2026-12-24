-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 3, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 5, Name: Description
        if p3.Color == "Blue" then
            return "• Allows Blue Bombs to collect from White flowers.\nIf Red Bomb Sync is active, applies to Red flowers as well.";
        end;

        if p3.Color == "Red" then
            return "• Allows Red Bombs to collect from White flowers.\nIf Blue Bomb Sync is active, applies to Blue flowers as well.";
        end;
    end,

    Effect = function(p4, p5, p6, p7, p8) -- Line: 19, Name: Effect
    end
};