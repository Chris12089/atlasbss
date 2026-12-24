-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        return p1.Type == "Map Corruption";
    end,

    Sound = function(p2, p3) -- Line: 10, Name: Sound
        return nil;
    end,

    Effect = function(p4, p5) -- Line: 16, Name: Effect
        if not (p5 and (p4.Bee and p4.Bee.File)) then
            return;
        end;

        require(game.ServerStorage.DigitalBeeUtils).MapCorruptionAbilityEffect(p5.Player, p4.Bee);
    end,

    Description = function(p6) -- Line: 28, Name: Description
        return "";
    end,

    Visuals = function(p7) -- Line: 34, Name: Visuals
        return Color3.fromRGB(0, 0, 255), script.Icon.Texture, Color3.fromRGB(255, 0, 255), true;
    end
};