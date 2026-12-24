-- Decompiled with Potassium's decompiler.

local LocalPlanters = require(game.ReplicatedStorage.LocalPlanters);

return {
    Search = function(p1) -- Line: 6, Name: Search
        -- upvalues: LocalPlanters (copy)
        local Character = p1.Character;

        if Character == nil then
            return nil;
        end;

        if Character.PrimaryPart == nil then
            return nil;
        end;

        return LocalPlanters.CheckForNearbyHarvestablePlanters(Character.PrimaryPart.Position);
    end,

    ButtonText = function(p2, p3) -- Line: 18, Name: ButtonText
        if require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning() then
            return "You Can\'t Collect Planters During Robo Bear Challenge Rounds", "Red", true;
        end;

        if p3.Collected then
            return nil;
        end;

        local v4 = "Harvest the " .. require(game.ReplicatedStorage.PlanterTypes).Get(p3.Type).DisplayName;

        if p3.GrowthPercent < 1 then
            v4 = v4 .. " (It\'s still growing)";
        end;

        return v4;
    end,

    ButtonEffect = function(p5, p6) -- Line: 51, Name: ButtonEffect
        -- upvalues: LocalPlanters (copy)
        LocalPlanters.PromptCollect(p6.ActorID);
    end
};