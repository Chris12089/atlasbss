-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local v2 = "Badge";

        if p1.Tier then
            v2 = require(game.ReplicatedStorage.Badges).GetTierNames()[p1.Tier + 1] .. " " .. v2;
        end;

        local v3 = p1.Amount or 1;
        local v4;

        if p1.Set then
            v4 = "Earn " .. v3 .. " " .. p1.Set .. " " .. v2;
        else
            v4 = "Earn " .. v3 .. " " .. v2;
        end;

        if v3 > 1 then
            v4 = v4 .. "s";
        end;

        return v4;
    end,

    UnitName = function(p5) -- Line: 38, Name: UnitName
        local v6 = "Badge";

        if p5.Tier then
            v6 = require(game.ReplicatedStorage.Badges).GetTierNames()[p5.Tier + 1] .. " " .. v6;
        end;

        if p5.Set then
            v6 = p5.Set .. " " .. v6;
        end;

        return v6;
    end,

    Check = function(p7, p8) -- Line: 64, Name: Check
        return (p7.Amount or 1) <= require(game.ReplicatedStorage.Badges).Count(p8, p7.Tier, p7.Set);
    end,

    ProgressDescription = function(p9, p10) -- Line: 75, Name: ProgressDescription
        return "(" .. require(game.ReplicatedStorage.Badges).Count(p10, p9.Tier, p9.Set) .. "/" .. (p9.Amount or 1) .. ")";
    end
};