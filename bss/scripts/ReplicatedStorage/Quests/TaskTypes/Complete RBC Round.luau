-- Decompiled with Potassium's decompiler.

local u1 = nil;
u1 = {
    Validate = function(p2) -- Line: 5, Name: Validate
        return true;
    end,

    UnitName = function(p3) -- Line: 11, Name: UnitName
        return "Rounds";
    end,

    Description = function(p4, p5) -- Line: 17, Name: Description
        return "Complete Round " .. p4.Round .. " in Robo Bear\'s Challenge.";
    end,

    GetStat = function(p6, p7) -- Line: 31, Name: GetStat
        return game.Workspace.Info.CogGame.CogsCollected.Value;
    end,

    GetServerStat = function(p8, p9) -- Line: 40, Name: GetServerStat
        return game.Workspace.Info.CogGame.CogsCollected.Value;
    end,

    GetGroupStat = function(p10, p11) -- Line: 59, Name: GetGroupStat
        -- upvalues: u1 (ref)
        return u1.GetServerStat(p10);
    end,

    Fulfill = function(p12, p13) -- Line: 65, Name: Fulfill
    end
};

return u1;