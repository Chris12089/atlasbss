-- Decompiled with Potassium's decompiler.

local Morpher = require(game.ReplicatedStorage.Morpher);

return {
    ForceEffect = true,

    Base = function(p1) -- Line: 8, Name: Base
        return "None";
    end,

    Description = function(p2, p3) -- Line: 10, Name: Description
        if p2.Op ~= "Set" then
            error("invalid  operator for stat modifier of type morph: " .. p2.Op);
        end;

        return "Morph: " .. p2.Value;
    end,

    Effect = function(p4, p5, p6, p7, p8) -- Line: 25, Name: Effect
        -- upvalues: Morpher (copy)
        if p6 then
            local Character = p6.Character;

            if not Character then
                return;
            end;

            Morpher.Morph(Character, p8);
        end;
    end
};