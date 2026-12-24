-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 14, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 16, Name: Description
        return nil;
    end,

    Effect = function(p4, p5, p6, p7, p8) -- Line: 22, Name: Effect
        if not p7.Transient then
            p7.Transient = {};
        end;

        if math.abs(p8 - (p7.Transient.FlameHeat or 0)) < 0.2 then
            return;
        end;

        p7.Transient.FlameHeat = p8;

        if p6 then
            local BeesOfType = require(game.ServerStorage.PlayerTools).GetBeesOfType(p6, "Spicy");

            if not BeesOfType or #BeesOfType <= 0 then
                return;
            end;

            require(game.ReplicatedStorage.Events).ServerCallToAll("BeeFlameHeatParticles", p6.UserId, 0.25 + 24.75 * p8 * p8 * p8);
        end;
    end
};