-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local Menus = require(game.ReplicatedStorage.Menus);
local RarityColors = BeeTypes:GetRarityColors();
local u2 = "Basic";
local Color3_fromRGB_ret = Color3.fromRGB(255, 237, 77);
local BeeTypeStatsBox = require(game.ReplicatedStorage.Gui.BeeTypeStatsBox);
local u3 = BeeTypeStatsBox.MakeStatsBox();
local TextColor3 = u3.Speed.TextColor3;

function v1.Create() -- Line: 43
    -- upvalues: Menus (copy), Color3_fromRGB_ret (copy), BeeTypeStatsBox (copy), u2 (ref), u3 (copy)
    local v4 = Menus.Make("BeeTypeInfo", Color3_fromRGB_ret);
    v4.RowPadY = BeeTypeStatsBox.GetBarPad();
    v4.RowsUnsized = true;
    v4.ForceVerticalScrollBarVisible = true;
    v4.AddRow(function() -- Line: 50
        -- upvalues: u2 (ref), Color3_fromRGB_ret (ref)
        return {
            TitleBar = {
                Name = u2 .. " Bee",
                Color = Color3_fromRGB_ret
            }
        };
    end);
    v4.AddRow(function() -- Line: 62
        -- upvalues: u3 (ref)
        return u3:Clone();
    end);
    v4.AddRow(function() -- Line: 66
        -- upvalues: BeeTypeStatsBox (ref), u2 (ref), Color3_fromRGB_ret (ref)
        return BeeTypeStatsBox.MakeAbilitiesBox(u2, Color3_fromRGB_ret);
    end);

    return v4;
end;

local u5 = {
    Speed = "Movespeed",
    Attack = "AttackPower",
    Energy = "MaxEnergy"
};
local u6 = {
    Speed = 21,
    Attack = 8,
    Energy = 80
};
local u7 = BeeTypes:Get("Basic");
local u8 = {
    Common = 0.5,
    Rare = 0.35,
    Epic = 0.2,
    Legendary = 0.05,
    Mythic = 0.05,
    Event = 0.05
};

local function rangedGreen(p9, p10, p11) -- Line: 90
    local Color3_fromRGB_ret2 = Color3.fromRGB(55, 243, 64);

    if p10 <= p11 then
        return Color3_fromRGB_ret2, 1;
    end;

    local math_sqrt_ret = math.sqrt((p11 - p9) / (p10 - p9));

    return Color3.new(1, 1, 1):lerp(Color3_fromRGB_ret2, math_sqrt_ret), math_sqrt_ret;
end;

function v1.Update(p12) -- Line: 101
    -- upvalues: u2 (ref), BeeTypes (copy), u3 (copy), TextColor3 (copy), RarityColors (copy), u8 (copy), u5 (copy), u7 (copy), rangedGreen (copy), u6 (copy)
    u2 = p12;
    local v13 = BeeTypes:Get(p12);
    local Rarity = u3:FindFirstChild("Rarity");
    Rarity.TextXAlignment = "Center";

    if v13.Rarity == "Common" then
        Rarity.TextStrokeTransparency = 1;
        Rarity.TextColor3 = TextColor3;
    else
        Rarity.TextStrokeTransparency = 0;
        Rarity.TextColor3 = RarityColors[v13.Rarity];
        Rarity.TextStrokeColor3 = TextColor3;
    end;

    Rarity.Text = v13.Rarity;
    Rarity.BackgroundTransparency = u8[v13.Rarity];
    local Color = u3:FindFirstChild("Color");
    Color.TextXAlignment = "Center";
    local v14 = 0;
    local v15;

    if v13.ColorType == "Red" then
        v15 = Color3.fromRGB(252, 72, 47);
    elseif v13.ColorType == "Blue" then
        v15 = Color3.fromRGB(86, 165, 255);
    else
        v15 = Color3.new(1, 1, 1);
        v14 = 0.5;
    end;

    Color.BackgroundColor3 = v15;

    if v13.ColorType == "None" then
        Color.Text = "Colorless";
        Color.TextTransparency = 0.5;
        Color.TextStrokeTransparency = 1;
        Color.TextColor3 = TextColor3;
    else
        Color.Text = v13.ColorType;
        Color.TextTransparency = 0;
        Color.TextStrokeTransparency = 0;
        Rarity.TextStrokeColor3 = TextColor3;
        Color.TextColor3 = Color3.new(1, 1, 1):lerp(v15, 0.25);
    end;

    Color.BackgroundTransparency = v14;
    u3:FindFirstChild("BeeImageBG"):FindFirstChild("BeeImage").Image = v13.Thumbnail;
    local Color3_fromRGB_ret2 = Color3.fromRGB(234, 113, 93);

    for i, v in pairs(u5) do
        local v16 = u3:FindFirstChild(i);
        local v17 = v13[v];

        if i == "Attack" then
            v17 = v17 * v13.AttackMultiplier;
        end;

        local v18 = 0.5;
        local v19;

        if u7[v] < v17 then
            local v20;
            v19, v20 = rangedGreen(u7[v], u6[i], v17);
            v18 = v18 - v20 * 0.5;
        elseif v17 < u7[v] then
            v19 = Color3_fromRGB_ret2;
            v18 = 0;
        else
            v19 = Color3.new(1, 1, 1);
        end;

        if v17 > 10000 then
            v16.Text = " " .. i .. ": ∞";
        else
            v16.Text = " " .. i .. ": " .. require(game.ReplicatedStorage.Utils.FloatRound)(v17, 2);
        end;

        v16.TextScaled = string.len(v16.Text) > 11;
        v16.BackgroundColor3 = v19;
        v16.BackgroundTransparency = v18;
    end;

    local GatherAmount = v13.GatherAmount;
    local GatherTime = v13.GatherTime;
    local v21 = GatherAmount / GatherTime;
    local v22 = u7.GatherAmount / u7.GatherTime;
    local Gathering = u3:FindFirstChild("Gathering");
    Gathering.TextXAlignment = "Center";
    local v23, v24;

    if v22 < v21 then
        v23, v24 = rangedGreen(v22, 8, v21);
    elseif v21 < v22 then
        v23 = Color3_fromRGB_ret2;
        v24 = 1;
    else
        v23 = Color3.new(1, 1, 1);
        v24 = 0;
    end;

    Gathering.BackgroundColor3 = v23;
    Gathering.BackgroundTransparency = 0.5 - 0.5 * v24;
    Gathering.Text = " Collects " .. GatherAmount .. " Pollen in " .. GatherTime .. " seconds";
    local HoneyProductionAmount = v13.HoneyProductionAmount;
    local HoneyProductionTime = v13.HoneyProductionTime;
    local v25 = HoneyProductionAmount / HoneyProductionTime;
    local v26 = u7.HoneyProductionAmount / u7.HoneyProductionTime;
    local Honeymaking = u3:FindFirstChild("Honeymaking");
    Honeymaking.TextXAlignment = "Center";
    local v27;

    if v26 < v25 then
        Color3_fromRGB_ret2, v27 = rangedGreen(v26, 100, v25);
    elseif v25 < v26 then
        v27 = 1;
    else
        Color3_fromRGB_ret2 = Color3.new(1, 1, 1);
        v27 = 0;
    end;

    Honeymaking.BackgroundColor3 = Color3_fromRGB_ret2;
    Honeymaking.BackgroundTransparency = 0.5 - 0.5 * v27;
    Honeymaking.Text = " Makes " .. HoneyProductionAmount .. " Honey in " .. HoneyProductionTime .. " seconds";
    local GiftedHiveBonus = u3:FindFirstChild("GiftedHiveBonus");
    GiftedHiveBonus.TextXAlignment = "Center";
    GiftedHiveBonus.Text = "⭐ Gifted Hive Bonus: " .. v13.GiftedPerkDesc;
end;

return v1;