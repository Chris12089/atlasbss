-- Decompiled with Potassium's decompiler.

local v1 = {};
local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

function v1.Validate(p2) -- Line: 20
    return p2.Item ~= nil;
end;

function v1.Effect(p3, p4) -- Line: 27
    -- upvalues: ItemPackages (copy)
    local PlayerTools = require(game.ServerStorage.PlayerTools);

    if not ItemPackages.CanGive(p3.Item, PlayerTools.GetStats(p4.Player), p4.Player) then
        return "Can\'t give item";
    end;

    local v5 = {};

    for i, v in pairs(p3.Item) do
        v5[i] = v;
    end;

    if v5.Category == "Honey" then
        local v6 = require(game.ServerStorage.StatModManager).Multiply(p4.Player, v5.Amount, "HoneyFromTokens") + 0.5;
        v5.Amount = math.floor(v6);
    end;

    v5.Alert = true;
    local v7 = p3.LuckDependent and p3.Item.Amount and require(game.ServerStorage.StatModManager).Get(p4.Player, "Luck");

    if v7 then
        v5.Amount = math.floor(v5.Amount * v7 + 0.5);
    end;

    if p3.ItemMultiplyByBeeLevel and (p3.Bee and p3.Bee.File) then
        v5.Amount = v5.Amount * p3.Bee.File.Lvl * p3.Bee.File.Lvl;
    end;

    ItemPackages.Give(v5, p4.Stats, p4.Player);
end;

function v1.Description(p8) -- Line: 80
    return "";
end;

local Color3_fromRGB_ret = Color3.fromRGB(110, 244, 240);

function v1.Visuals(p9, p10) -- Line: 87
    -- upvalues: Color3_fromRGB_ret (copy), ItemPackages (copy)
    if p9.Item and p9.Item.Category == "Buff" then
        return require(game.ReplicatedStorage.Collectibles.Buffs).Visuals({
            Buff = p9.Item.Type
        }, p10);
    end;

    local v11;

    if p9.Item and p9.Item.Category == "Eggs" then
        local v12 = require(game.ReplicatedStorage.EggTypes).Get(p9.Item.Type);

        if v12 then
            if v12.TokenColor then
                v11 = v12.TokenColor;
            else
                v11 = Color3_fromRGB_ret;
            end;
        else
            v11 = Color3_fromRGB_ret;
        end;
    elseif p9.Item and p9.Item.Category == "Beequip" then
        v11 = Color3.fromRGB(84, 255, 175);
    elseif p9.Item and p9.Item.Category == "Sticker" then
        v11 = Color3.fromRGB(229, 255, 0);
    else
        v11 = Color3.fromRGB(223, 187, 27);
    end;

    return v11, ItemPackages.Icon(p9.Item), nil, p9.Glow or p9.Item.Glow, p9.Sparkles or p9.Item.Sparkles;
end;

function v1.Sound(p13, p14) -- Line: 137
    local Category = p13.Item.Category;

    if Category == "Honey" then
        return "rbxassetid://359623376";
    end;

    if Category == "Eggs" then
        local v15 = require(game.ReplicatedStorage.EggTypes).Get(p13.Item.Type);

        return v15 and (v15.CollectSound or "rbxassetid://851699118") or "rbxassetid://851699118";
    end;

    if Category == "Beequip" or Category == "Sticker" then
        return "rbxassetid://851699118";
    end;

    if Category ~= "Buff" then
        return nil;
    end;

    local v16 = {
        Buff = p13.Item.Type
    };

    return require(game.ReplicatedStorage.Collectibles.Buffs).Sound(v16, p14);
end;

return v1;