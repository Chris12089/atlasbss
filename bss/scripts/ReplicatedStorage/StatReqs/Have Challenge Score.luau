-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        if p1.Description then
            return p1.Description;
        end;

        local Amount = p1.Amount;
        local Challenge = p1.Challenge;
        local v2 = require(game.ReplicatedStorage.ChallengeTools).ChallengeTagToDisplayName(Challenge);

        return "Get a Score of " .. require(game.ReplicatedStorage.NumberCommas)(Amount) .. " in the " .. v2 .. " Challenge.";
    end,

    Check = function(p3, p4) -- Line: 47, Name: Check
        local Challenge = p3.Challenge;
        local ChallengeTools = require(game.ReplicatedStorage.ChallengeTools);
        local v5 = ChallengeTools.ChallengeTagToDisplayName(Challenge);
        local Challenges = p4.Challenges;

        if not Challenges then
            return false;
        end;

        local v6 = Challenges[v5];

        if not v6 then
            return false;
        end;

        local v7 = ChallengeTools.ChallengeTagToAliases(v5);

        if v7 then
            for _, v in ipairs(v7) do
                local v8 = Challenges[v];

                if v8 and v6 < v8 then
                    v6 = v8;
                end;
            end;
        end;

        return p3.Amount <= v6;
    end
};