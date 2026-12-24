-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.BeeTypes);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(90, 90, 90);
local u2 = {
    Blue = Color3.fromRGB(0, 33, 251),
    Red = Color3.fromRGB(252, 0, 44),
    Colorless = Color3.fromRGB(245, 245, 245)
};
local u3 = {
    Blue = "Crimson",
    Red = "Cobalt"
};
local u4 = {
    Blue = "Red",
    Red = "Blue"
};

function v1.Validate(p5) -- Line: 43
    return p5.Type == "Pulse";
end;

function v1.Sound(p6) -- Line: 49
    return nil;
end;

function v1.Effect(p7, p8) -- Line: 66
    -- upvalues: u3 (copy), u4 (copy)
    local GameEffects = require(game.ReplicatedStorage.GameEffects);
    local v9;

    if p7.ColorType == "Colorless" then
        v9 = p7.BeeFile;
    else
        v9 = nil;
    end;

    GameEffects.Run({
        Type = "Pulse",
        Player = p8.Player,
        Color = p7.ColorType,
        Pos = p7.Pos,
        BeeFile = v9,
        Lobbed = p7.Lobbed
    });
    local v10 = u3[p7.ColorType];

    if v10 and require(game.ReplicatedStorage.StatReqs).Check(p8.Stats, {
        Type = "Have Bees",
        Amount = 1,
        BeeType = v10
    }) then
        GameEffects.Run({
            Type = "Pulse",
            Player = p8.Player,
            Color = u4[p7.ColorType],
            Pos = p7.Pos,
            DupedAbility = p7.DupedAbility,
            Lobbed = p7.Lobbed
        });
    end;
end;

function v1.Description(p11) -- Line: 115
    return "";
end;

function v1.Visuals(p12) -- Line: 121
    -- upvalues: u2 (copy), Color3_fromRGB_ret (copy)
    local script_Icon = script.Icon;
    local Color32 = script_Icon.Color3;

    if p12.ColorType == "Colorless" then
        Color32 = Color3_fromRGB_ret;
    end;

    return u2[p12.ColorType], script_Icon.Texture, Color32;
end;

return v1;