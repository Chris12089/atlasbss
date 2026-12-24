-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.MonsterTypes);
local ChallengeTools = require(game.ReplicatedStorage.ChallengeTools);

return {
    Validate = function(p1) -- Line: 11, Name: Validate
        if not p1.Challenge then
            return false, "no challenge specified for score task";
        end;

        if p1.Amount then
            return true;
        end;

        return false, "no score specified for score task";
    end,

    UnitName = function(p2) -- Line: 21, Name: UnitName
        return p2.Challenge .. " Points";
    end,

    Description = function(p3) -- Line: 27, Name: Description
        -- upvalues: ChallengeTools (copy)
        if p3.Description then
            return p3.Description;
        end;

        local Amount = p3.Amount;
        local v4 = ChallengeTools.ChallengeTagToDisplayName(p3.Challenge);

        return "Get a Score of " .. require(game.ReplicatedStorage.NumberCommas)(Amount) .. " in the " .. v4 .. " Challenge.";
    end,

    GetStat = function(p5, p6, p7) -- Line: 48, Name: GetStat
        -- upvalues: ChallengeTools (copy)
        if p7 then
            return 0;
        end;

        local Challenges = p6.Challenges;

        if not Challenges then
            return 0;
        end;

        local Challenge = p5.Challenge;
        local v8 = Challenges[Challenge];

        if not v8 then
            return 0;
        end;

        local v9 = ChallengeTools.ChallengeTagToAliases(Challenge);

        if v9 then
            for _, v in ipairs(v9) do
                local v10 = Challenges[v];

                if v10 and v8 < v10 then
                    v8 = v10;
                end;
            end;
        end;

        return v8;
    end,

    Fulfill = function(p11, p12) -- Line: 75, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p12);

        if not Stats then
            return;
        end;

        local Challenges = Stats.Challenges;

        if not Challenges then
            Challenges = {};
            Stats.Challenges = Challenges;
        end;

        if not Challenges[p11.Challenge] then
            Challenges[p11.Challenge] = 0;
        end;

        Challenges[p11.Challenge] = math.max(p11.Amount, Challenges[p11.Challenge]);
    end
};