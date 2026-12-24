-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 7, Name: Description
        return "n/a";
    end,

    ProgressDescription = function(p2, p3) -- Line: 14, Name: ProgressDescription
        return "n/a";
    end,

    Check = function(p4, p5) -- Line: 21, Name: Check
        local v6 = p4.Quest or p4.Name;
        local Quests = require(game.ReplicatedStorage.Quests);
        local v7 = Quests:Get(v6);

        if not v7 then
            return false;
        end;

        if Quests:FlaggedComplete(v7, p5) then
            return false;
        end;

        if Quests:CanComplete(v6, p5) then
            return false;
        end;

        for _, v in ipairs(p5.Quests.Active) do
            if v.Name == v6 then
                return true;
            end;
        end;

        return false;
    end
};