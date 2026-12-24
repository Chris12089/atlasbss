-- Decompiled with Potassium's decompiler.

return {
    Behavior = "ChickLoop",
    AttackAllPlayers = true,
    DefeatMessage = "🐣 Captured Chick! 🐣",
    DefeatMessageColor = "EggHunt",
    Timeout = 30,
    ShowTimer = true,
    TimeoutMsg = "🐣 The Chick got away! 🐣",
    BattlePoints = 0,
    Bond = 0,
    Stats = {
        WalkSpeed = 18,
        AttackPower = 0,
        AttackRadius = 4.5,
        AttackDelay = 4,
        AimingPeriod = 3,
        LungePower = 50,
        LungeBackDelay = 0.55,
        LungeAttackDuration = 1.1,
        TargetingDistance = 20,
        RespawnCooldown = 3,
        Health = ({
            ["1"] = 5,
            ["2"] = 10,
            ["3"] = 15,
            ["4"] = 20,
            ["5"] = 50
        })["" .. 1] or 7,
        LevelBonuses = {
            WalkSpeed = 1,

            Health = function(p1) -- Line: 3, Name: lvlToHp
                local v2 = ({
                    ["1"] = 5,
                    ["2"] = 10,
                    ["3"] = 15,
                    ["4"] = 20,
                    ["5"] = 50
                })["" .. p1];

                if v2 then
                    return v2;
                end;

                local v3 = math.pow(p1, 3) * 5;
                local v4 = math.floor(v3) / 5;

                return math.floor(v4) * 2 + 5;
            end
        }
    },

    OnTimeout = function(p5) -- Line: 79, Name: OnTimeout
        require(game.ServerStorage.Utils.ChickUtils).AnimateFlee(p5);
    end,

    OnDeath = function(p6, p7, p8) -- Line: 87, Name: OnDeath
        require(game.ServerStorage.Utils.ChickUtils).RegisterCapture(p6, p8);
    end
};