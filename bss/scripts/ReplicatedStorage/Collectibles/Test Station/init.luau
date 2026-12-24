-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        return p1.Type == "Test Station";
    end,

    Sound = function(p2) -- Line: 14, Name: Sound
        return nil;
    end,

    Effect = function(p3, p4) -- Line: 26, Name: Effect
        local v5 = require(game.ServerStorage.FlowerTools):Fetch(p3.Pos, "Circle10", nil, nil, nil, 4);

        if not v5 or #v5 <= 0 then
            return;
        end;

        local v6 = v5[math.random(#v5)];
        require(game.ServerStorage.StationsManager).CreateFlowerSign(v6, "Honeycomb", 20, 1, nil, 8);
    end,

    Description = function(p7) -- Line: 66, Name: Description
        return "";
    end,

    Visuals = function(p8) -- Line: 72, Name: Visuals
    end
};