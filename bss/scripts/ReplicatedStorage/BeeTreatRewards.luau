-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    Shocked = {
        Neonberry = { {
                Chance = 0.001,
                Reward = {
                    Category = "Sticker",
                    Type = "Shocked Hive Slot"
                }
            } }
    },
    Looker = {
        Neonberry = { {
                Chance = 0.001,
                Reward = {
                    Category = "Sticker",
                    Type = "Wobbly Looker Bee"
                }
            } }
    },
    Stubborn = {
        Neonberry = { {
                Chance = 0.001,
                Reward = {
                    Category = "Sticker",
                    Type = "Drooping Stubborn Bee"
                }
            } }
    },
    Bumble = {
        Neonberry = { {
                Chance = 0.001,
                Reward = {
                    Category = "Sticker",
                    Type = "Blob Bumble Bee"
                }
            } }
    },
    Rascal = {
        Neonberry = { {
                Chance = 0.001,
                Reward = {
                    Category = "Sticker",
                    Type = "Round Rascal Bee"
                }
            } }
    },
    Vector = {
        Neonberry = { {
                Chance = 0.0004,
                Reward = {
                    Category = "Sticker",
                    Type = "4-Pronged Vector Bee"
                }
            } }
    },
    Diamond = {
        Neonberry = { {
                Chance = 0.0004,
                Reward = {
                    Category = "Sticker",
                    Type = "Diamond Diamond Bee"
                }
            } }
    },
    Tabby = {
        MoonCharm = { {
                MinChance = 0.00001,
                MaxChance = 0.0001,
                MaxChanceLvl = 25,
                MaxTabbyLove = true,
                Reward = {
                    Category = "Sticker",
                    Type = "Tabby From Behind"
                }
            } }
    },
    Basic = {
        Neonberry = { {
                MinChance = 4e-6,
                MaxChance = 0.00004,
                MaxChanceLvl = 25,
                Reward = {
                    Category = "Sticker",
                    Type = "Round Basic Bee"
                }
            } }
    },
    Bear = {
        StarTreat = { {
                Gifted = true,
                Chance = 0.3333333333333333,
                Reward = {
                    Category = "Sticker",
                    Type = "Bear Bee Offer"
                }
            } }
    }
};

function v1.Roll(u3, u4, p5, u6, u7) -- Line: 97
    -- upvalues: u2 (copy)
    if not u4 then
        warn("trying to roll treat reward for nil beeFile");

        return;
    end;

    local v8 = u2[u4.Type];

    if not v8 then
        return;
    end;

    local v9 = v8[p5];

    if not v9 then
        return;
    end;

    local PlayerTools = require(game.ServerStorage.PlayerTools);

    local function tryReward(p10) -- Line: 112
        -- upvalues: u7 (copy), PlayerTools (copy), u3 (copy), u4 (copy), u6 (ref)
        if p10.Gifted then
            require(game.ReplicatedStorage.BeeStats);

            if not u7 then
                return;
            end;
        end;

        if p10.MaxTabbyLove and PlayerTools.CountBuffStacks(u3, "Tabby Love") < 1000 then
            return;
        end;

        local Chance = p10.Chance;

        if not Chance then
            local MinChance = p10.MinChance;
            local MaxChance = p10.MaxChance;
            local math_clamp_ret = math.clamp((u4.Lvl - 1) / (p10.MaxChanceLvl - 1), 0, 1);
            Chance = MinChance + (MaxChance - MinChance) * math_clamp_ret;
        end;

        u6 = u6 * game.ReplicatedStorage.StickerChanceMultiplier.Value;

        if u6 and u6 > 1 then
            Chance = 1 - math.pow(1 - Chance, u6);
        end;

        if math.random() < Chance then
            local v11 = {};

            for i, v in pairs(p10.Reward) do
                v11[i] = v;
            end;

            v11.Source = "Bee Treat Reward";
            v11.VisibleSource = u4.Type .. " Bee";
            PlayerTools.Alert(u3, "Oh! " .. u4.Type .. " Bee has something for you.", "RainbowWithSound");
            PlayerTools.GiveItem(u3, v11);
        end;
    end;

    for _, v in ipairs(v9) do
        tryReward(v);
    end;
end;

return v1;