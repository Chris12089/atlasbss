-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.BeeTypes);

return {
    Validate = function(p1) -- Line: 13, Name: Validate
        return p1.Type == "Fetch";
    end,

    Sound = function(p2) -- Line: 19, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 35, Name: Effect
        require(game.ServerStorage.FetchCollectibleEffect).Run(p3, p4);
    end,

    Description = function(p5) -- Line: 44, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 50, Name: Visuals
        local script_Icon = script.Icon;

        return Color3.fromRGB(250, 255, 250), script_Icon.Texture, script_Icon.Color3;
    end
};