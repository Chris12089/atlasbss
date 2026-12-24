-- Decompiled with Potassium's decompiler.

local v1 = {};
local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
local JellyBeanTypes = require(game.ReplicatedStorage.JellyBeanTypes);

function v1.Validate(p2) -- Line: 21
    return p2.Type == "Jelly Bean";
end;

function v1.Effect(p3, p4) -- Line: 27
    -- upvalues: ItemPackages (copy)
    local JellyBean = p3.JellyBean;

    local function getItem() -- Line: 46
        -- upvalues: JellyBean (copy)
        return {
            Category = "Buff",
            Amount = 1,
            Logged = false,
            Type = JellyBean.Color .. " Jelly Bean"
        };
    end;

    local PlayerStatManager = require(game.ServerStorage.PlayerStatManager);
    ItemPackages.Give({
        Category = "Buff",
        Amount = 1,
        Logged = false,
        Type = JellyBean.Color .. " Jelly Bean"
    }, p4.Stats, p4.Player);
    local v5 = JellyBean.SourcePlayer and (JellyBean.SourcePlayer ~= p4.Player and PlayerStatManager.GetStats(JellyBean.SourcePlayer));

    if v5 then
        ItemPackages.Give({
            Category = "Buff",
            Amount = 1,
            Logged = false,
            Type = JellyBean.Color .. " Jelly Bean"
        }, v5, JellyBean.SourcePlayer);
        ItemPackages.Give({
            Category = "Buff",
            Type = "Jelly Bean Sharing Bonus",
            Amount = 1,
            Mute = true
        }, v5, JellyBean.SourcePlayer);
        v5.Totals.SharedJellyBeans = (v5.Totals.SharedJellyBeans or 0) + 1;
        require(game.ServerStorage.PlayerTools).CacheResetStat(JellyBean.SourcePlayer, { "Totals", "SharedJellyBeans" }, {
            UpdateQuestMenu = true
        });
    end;
end;

function v1.Description(p6) -- Line: 95
    return "";
end;

function v1.Visuals(p7, p8) -- Line: 99
    -- upvalues: JellyBeanTypes (copy)
    local Color = JellyBeanTypes.GetType(p7.JellyBean.Color).Color;

    return Color:Lerp(Color3.fromRGB(255, 255, 255), 0.5), "rbxassetid://3080529618", Color;
end;

function v1.Sound(p9, p10) -- Line: 145
    -- upvalues: JellyBeanTypes (copy)
    return JellyBeanTypes.GetType(p9.JellyBean.Color).Sound, 1, 3;
end;

return v1;