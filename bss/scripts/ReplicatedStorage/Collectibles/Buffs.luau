-- Decompiled with Potassium's decompiler.

local v1 = {};
local Buffs = require(game.ReplicatedStorage.Buffs);

function v1.Validate(p2) -- Line: 8
    -- upvalues: Buffs (copy)
    local Buff = p2.Buff;

    if Buff then
        return Buffs.Exists(Buff);
    end;

    return false;
end;

function v1.Effect(p3, p4) -- Line: 18
    -- upvalues: Buffs (copy)
    Buffs.Apply(p3.Buff, p4.Player);
end;

function v1.Description(p5) -- Line: 28
    return "";
end;

function v1.Visuals(p6) -- Line: 33
    -- upvalues: Buffs (copy)
    local v7 = Buffs.Get(p6.Buff);

    if v7 == nil then
        return Color3.new(0, 0, 0), nil;
    end;

    return v7.Color, v7.Icon, v7.IconColor, v7.Glow;
end;

function v1.Sound(p8, p9) -- Line: 43
    -- upvalues: Buffs (copy)
    local v10 = Buffs.Get(p8.Buff);
    local v11 = v10.SoundId or "rbxassetid://1169806635";
    local v12 = v10.SoundVolume or 0.7;

    if v10.Stack ~= "Combo" or (v10.ConstantSoundSpeed or v10.MaxCombo == nil) then
        return v11, v10.SoundPlaybackSpeed, v12;
    end;

    local v13 = require(game.ReplicatedStorage.StatModifiers).Find(v10.Mods[1], p9.Stats, true);

    if v13 == nil or (v13.Combo == nil or v13.Combo == 1) then
        return v11, v10.SoundPlaybackSpeed, v12;
    end;

    local v14 = not v10.SoundPlaybackSpeed and 1 or v10.SoundPlaybackSpeed;

    return v11, v14 + v13.Combo / v10.MaxCombo * 0.5 * v14, v12;
end;

return v1;