-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 5, Name: Base
        return 0;
    end,

    Description = function(p2, p3) -- Line: 7, Name: Description
        local v4 = "+Passive: " .. p3.Ability;

        if p3.RequiredAccessory then
            v4 = v4 .. " (Needs " .. p3.RequiredAccessory .. ")";
        end;

        return v4;
    end,

    Effect = function(p5, p6, p7, p8, p9) -- Line: 19, Name: Effect
        local PlayerAbilitiesManager = require(game.ServerStorage.PlayerAbilitiesManager);

        if p9 <= 0.00001 then
            PlayerAbilitiesManager.Remove(p7, p6.Ability);

            return;
        end;

        if (not p6.RequiredAccessory or require(game.ReplicatedStorage.StatReqs).Check(p8, {
            Type = "Have Items",
            Items = {
                {
                    Category = "Accessory",
                    Type = p6.RequiredAccessory
                }
            }
        })) and true or false then
            PlayerAbilitiesManager.Add(p7, p6.Ability);

            return;
        end;

        PlayerAbilitiesManager.Remove(p7, p6.Ability);
    end
};