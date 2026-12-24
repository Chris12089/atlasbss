-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 7, Name: Validate
        return p1.Type == "BondToken";
    end,

    Sound = function(p2) -- Line: 13, Name: Sound
        return script.Sound:Clone();
    end,

    Effect = function(p3, p4) -- Line: 20, Name: Effect
        local BeeFile = p3.BeeFile;

        if not BeeFile then
            return nil;
        end;

        require(game.ServerStorage.BeeStatsManager).AddBond(p4.Player, BeeFile, 10);
    end,

    Description = function(p5) -- Line: 41, Name: Description
        return "";
    end,

    Visuals = function(p6) -- Line: 47, Name: Visuals
        local BeeFile = p6.BeeFile;

        if not BeeFile then
            return nil;
        end;

        local _ = BeeFile.Type;
        local v7 = require(game.ReplicatedStorage.BeeTypes):Get(BeeFile.Type);

        if v7 then
            return v7.BodyColor, v7.FaceOutline, v7.FaceColor;
        end;

        return nil;
    end
};