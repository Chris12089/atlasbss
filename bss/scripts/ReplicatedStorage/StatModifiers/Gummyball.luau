-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 9, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 11, Name: Description
        return nil;
    end,

    Effect = function(p4, p5, p6, p7, p8) -- Line: 18, Name: Effect
        if p6 and p8 <= 0.001 then
            require(game.ServerStorage.AbilityUtils.Gummyballer).ResizePlayerTools(p6, 0);
        end;
    end
};