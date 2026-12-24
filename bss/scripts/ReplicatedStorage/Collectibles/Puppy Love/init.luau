-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local v2 = {
    Validate = function(p1) -- Line: 7, Name: Validate
        return p1.Type == "Puppy Love";
    end
};

local function trigger(p3, p4) -- Line: 22
end;

local TweenInfo_new_ret = TweenInfo.new(3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local TweenInfo_new_ret2 = TweenInfo.new(2.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false);

local function spawnStar(p5, p6) -- Line: 43
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy)
    local u7 = script.Star:Clone();
    local u8 = p5 + Vector3.new(0, 4, 0);
    local u9 = u8 + Vector3.new(0, 8, 0);
    u7.CFrame = CFrame.new(u8);
    u7.Parent = game.Workspace.Particles;
    u7.Size = Vector3.new(0.2, 0.2, 0.2);
    TweenService:Create(u7, TweenInfo_new_ret, {
        Size = Vector3.new(4, 4, 1.5)
    }):Play();
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 0;
    NumberValue.Parent = u7;
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 70
        -- upvalues: NumberValue (copy), u8 (copy), u9 (copy), u7 (copy)
        local Value = NumberValue.Value;
        local v10 = Value / 2.5;
        u7.CFrame = CFrame.new(u8:Lerp(u9, v10)) * CFrame.fromEulerAnglesXYZ(0, math.rad(180 * (Value * 5 % 1)), 0);
        u7.Transparency = v10 * v10;
    end);
    TweenService:Create(NumberValue, TweenInfo_new_ret2, {
        Value = 2.5
    }):Play();
    game:GetService("Debris"):AddItem(u7, 4);
end;

function v2.Effect(p11, p12) -- Line: 137
    -- upvalues: spawnStar (copy)
    spawnStar(p11.Pos, p12.Stats);
    local Sound = Instance.new("Sound");
    Sound.SoundId = "rbxassetid://2264533596";
    Sound.Volume = 0.5;
    require(game.ServerStorage.SoundTools).Play(Sound, p11.Pos, 3, true);
    local Bee = p11.Bee;

    if not Bee.File then
        return;
    end;

    local Lvl = Bee.File.Lvl;
    local v13 = 60 + 20 * Lvl;
    local v14 = require(game.ServerStorage.BeeManager):BeesByOwner(p12.Player);
    local v15 = 16;
    local v16 = v15 * v15;
    local BeeStatsManager = require(game.ServerStorage.BeeStatsManager);
    local v17 = {};

    for _, v in ipairs(v14) do
        local v18 = p11.Pos - v.Body.Position;

        if v18:Dot(v18) <= v16 then
            table.insert(v17, v);
        end;
    end;

    if #v17 > 0 then
        local v19 = require(game.ReplicatedStorage.Shuffle)(v17);

        for i = 1, math.min(#v19, 10) do
            BeeStatsManager.AddBond(p12.Player, v19[i].File, v13, false, true);
            local _ = i;
        end;
    end;

    require(game.ServerStorage.PlayerTools).ApplyBuff(p12.Player, "Puppy Love", 10 + (Lvl - 1));
end;

function v2.Description(p20) -- Line: 230
    return "";
end;

function v2.Visuals(p21) -- Line: 236
    local Puppy = game.ReplicatedStorage.BeeModels.Puppy;
    local FaceTexture = Puppy.FaceTexture;

    return Puppy.Color, FaceTexture.Texture, FaceTexture.Color3;
end;

return v2;