-- Decompiled with Potassium's decompiler.

local v1 = {};
local Texture = script:WaitForChild("Icon").Texture;
local Texture2 = script:WaitForChild("IconPlus").Texture;
script:WaitForChild("Orb");
local u2 = {
    Buzz = Color3.fromRGB(255, 255, 255),
    Red = Color3.fromRGB(240, 80, 80),
    Blue = Color3.fromRGB(80, 80, 240)
};

function v1.Validate(p3) -- Line: 28
    return p3.Bomb ~= nil;
end;

function v1.Sound(p4) -- Line: 34
    local Bomb = p4.Bomb;
    local Sound = Instance.new("Sound");
    Sound.SoundId = script.Sound.SoundId;
    Sound.Volume = 1;

    if Bomb.Plus then
        Sound.PlaybackSpeed = 1;

        return Sound;
    end;

    Sound.PlaybackSpeed = 1.5;

    return Sound;
end;

local u5 = {
    Buzz = "BPZ",
    Red = "BPR",
    Blue = "BPB"
};

function v1.Effect(p6, p7) -- Line: 59
    -- upvalues: u5 (copy), u2 (copy)
    local CollectorActions = require(game.ServerStorage.CollectorActions);
    local Bomb = p6.Bomb;
    local v8;

    if Bomb and Bomb.Powers then
        v8 = {};

        for i, v in pairs(Bomb.Powers) do
            v8[i] = v;
        end;
    else
        v8 = {
            Red = 1,
            White = 1,
            Blue = 1
        };
    end;

    local StatModManager = require(game.ServerStorage.StatModManager);
    local v9 = StatModManager.Get(p7.Player, "BombPower");

    if v9 then
        for i, v in pairs(v8) do
            v8[i] = math.floor(v * v9 + 0.5);
        end;
    end;

    if Bomb.Color ~= "Buzz" then
        local v10 = StatModManager.Get(p7.Player, "BombColorSync", {
            Color = Bomb.Color
        });

        if v10 and v10 > 0 then
            v8.White = v8[Bomb.Color];
            local v11 = Bomb.Color == "Red" and "Blue" or "Red";
            local v12 = StatModManager.Get(p7.Player, "BombColorSync", {
                Color = v11
            });

            if v12 and v12 > 0 then
                v8[v11] = v8[Bomb.Color];
            end;
        end;
    end;

    local v13 = not (Bomb and Bomb.Stamp) and "Square3" or Bomb.Stamp;
    local v14 = Bomb.Color .. " Bomb";

    if Bomb.Plus then
        v14 = v14 .. "+";
    end;

    local v15 = { "Bomb", Bomb.Color .. " Bomb" };

    if Bomb.Color ~= "Buzz" then
        table.insert(v15, Bomb.Color .. " Ability");
    end;

    local Bee = p6.Bee;
    local DupedAbility = p6.DupedAbility;
    local v16, v17;

    if Bee and Bee.File then
        DupedAbility = DupedAbility or Bee.Duped;
        v16 = Bee.File;
        local v18 = 1 + 0.1 * (Bee.File.Lvl - 1);
        local BeeStats = require(game.ReplicatedStorage.BeeStats);
        local v19 = BeeStats._ApplyBeequipMul(Bee.File, v18, "BP");

        if Bomb.Color then
            v19 = BeeStats._ApplyBeequipMul(Bee.File, v19, u5[Bomb.Color]);
        end;

        v17 = {
            Red = v19,
            White = v19,
            Blue = v19
        };
        table.insert(v15, "Bee Ability");
        local TypeDef = BeeStats.GetTypeDef(Bee);

        if TypeDef and TypeDef.Rarity == "Event" then
            table.insert(v15, "Event Bee Ability");
        end;

        if TypeDef then
            local Tags = require(game.ReplicatedStorage.BeeStats).GetTags(v16);

            for _, v in ipairs(Tags) do
                table.insert(v15, v);
            end;

            table.insert(v15, TypeDef.ColorTag .. " Bee Ability");
        end;
    else
        v17 = nil;
        v16 = nil;
    end;

    if DupedAbility then
        table.insert(v15, "Duped Ability");
    end;

    if p6.Lobbed then
        table.insert(v15, "Lob Ability");
    end;

    local v20;

    if type(p6.PollenScale) == "number" and p6.PollenScale >= 0 then
        v20 = {
            Red = p6.PollenScale,
            White = p6.PollenScale,
            Blue = p6.PollenScale
        };

        if v17 then
            for i, v in pairs(v17) do
                v20[i] = v * p6.PollenScale;
            end;
        end;
    else
        v20 = v17;
    end;

    local _, v21 = CollectorActions.StampCollect(p7.Player, p6.Pos - Vector3.new(0, 2, 0), v13, v8, Vector3.new(0, 8, 0), nil, v14, v20, nil, nil, nil, v15, nil, nil, nil, v16);

    if v21 and v21[1].Zone.PollenHaze then
        for _, v in ipairs(v21) do
            v:Pollinate(0.8, p7.Player);
        end;
    end;

    local v22, v23;

    if Bomb.Plus then
        v22 = 18;
        v23 = 0.9;
    else
        v22 = 13;
        v23 = 0.8;
    end;

    local v24 = u2[Bomb.Color] or Color3.fromRGB(0, 255, 0);
    require(game.ReplicatedStorage.LocalFX).ServerRun("OrbExplode", {
        Pos = p6.Pos,
        Color = v24,
        Radius = v22,
        Dur = v23
    });
    require(game.ReplicatedStorage.Buffs).Apply("Bomb Combo", p7.Player);
end;

function v1.Description(p25) -- Line: 307
    return "";
end;

function v1.Visuals(p26) -- Line: 313
    -- upvalues: Texture (copy), Texture2 (copy)
    local Bomb = p26.Bomb;
    local Value = script.BombColor.Value;
    local Color3_fromRGB_ret = Color3.fromRGB(250, 250, 250);
    local v27 = Texture;

    if Bomb then
        local Powers = Bomb.Powers;

        if Bomb.Plus then
            v27 = Texture2;
            Value = script.BombPlusColor.Value;
        end;

        if Powers then
            local White = Powers.White;
            local Red = Powers.Red;
            local Blue = Powers.Blue;

            if Blue < Red and White < Red then
                Color3_fromRGB_ret = Color3.fromRGB(248, 73, 40);
            elseif White < Blue then
                Color3_fromRGB_ret = Color3.fromRGB(70, 126, 251);
            end;
        end;
    end;

    return Value, v27, Color3_fromRGB_ret;
end;

return v1;