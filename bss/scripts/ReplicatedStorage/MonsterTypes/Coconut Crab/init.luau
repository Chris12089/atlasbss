-- Decompiled with Potassium's decompiler.

return {
    BattlePoints = 400,
    Bond = 2500,
    Behavior = "CoconutCrabLoop",
    Timeout = 7200,
    ShowTimer = true,
    Boss = true,
    Solo = true,
    ImmuneDuringRBC = true,
    AggroDist = 100,
    UpdateGatesOnKill = true,
    LootDropType = "FieldScatter",
    Stats = {
        Health = 250000,
        WalkSpeed = 25,
        AttackPower = 180,
        AttackRadius = 25,
        Defense = 5,
        AttackDelay = 3.5,
        AimingPeriod = 2.8,
        LungePower = 40,
        LungeBackDelay = 0.6,
        LungeAttackDuration = 1.2,
        TargetingDistance = 16,
        RespawnCooldown = 129600
    },

    OnDeath = function(p1, p2, p3) -- Line: 54, Name: OnDeath
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Stats = PlayerTools.GetStats(p1);

        if not Stats then
            return;
        end;

        if not Stats.Challenges then
            Stats.Challenges = {};
        end;

        local ChallengeTools = require(game.ReplicatedStorage.ChallengeTools);
        local Score = ChallengeTools.GetScore(Stats, "CoconutCrab", nil, nil, true);
        local TimeString = require(game.ReplicatedStorage.TimeString);
        local v4 = "You defeated Coconut Crab in " .. TimeString(p2);
        local v5;

        if Score then
            if p2 < Score then
                v5 = v4 .. " (New record!)";
            else
                v5 = v4 .. " (Record: " .. TimeString(Score) .. ")";
            end;
        else
            v5 = v4 .. " (New record!)";
        end;

        ChallengeTools.RegisterScore(Stats, "CoconutCrab", p2, p1, true);
        local Events = require(game.ReplicatedStorage.Events);
        local v6 = require(game.ServerStorage.StatObfuscater)(Stats);
        Events.ServerCall("ServerSystemEvent", p1, "CacheReset", v6);
        PlayerTools.Alert(p1, v5);
    end
};