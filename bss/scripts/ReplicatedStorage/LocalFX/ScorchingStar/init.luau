-- Decompiled with Potassium's decompiler.

local u1 = {};
local Orbiter = require(game.ReplicatedStorage.Orbiter);
require(game.ReplicatedStorage.ParticleTools);
local Value = game.ReplicatedStorage.Config.ScorchingStarDur.Value;
local u2 = nil;
local Color3_fromRGB_ret = Color3.fromRGB(233, 31, 6);
local Color3_fromRGB_ret2 = Color3.fromRGB(84, 29, 27);

local function getStarModelFolder() -- Line: 24
    local ScorchingStars = workspace.Particles:FindFirstChild("ScorchingStars");

    if not ScorchingStars then
        ScorchingStars = Instance.new("Folder");
        ScorchingStars.Name = "ScorchingStars";
        ScorchingStars.Parent = workspace.Particles;
    end;

    return ScorchingStars;
end;

local function charToHead(p3) -- Line: 38
    if p3 and p3.Parent ~= nil then
        return p3:FindFirstChild("UpperTorso") or p3:FindFirstChild("Torso") or nil;
    end;

    return nil;
end;

function u1.HeadToStarCF(p4) -- Line: 45
    local CFrame2 = p4.CFrame;
    local Position = CFrame2.Position;
    local Vector3_new_ret = Vector3.new(Position.X, Position.Y + 5, Position.Z);
    local LookVector = CFrame2.LookVector;
    local Vector3_new_ret2 = Vector3.new(LookVector.X, 0, LookVector.Z);

    return CFrame.new(Vector3_new_ret, Vector3_new_ret + Vector3_new_ret2);
end;

function u1.MakeStar(p5) -- Line: 63
    -- upvalues: u2 (ref), u1 (copy), Orbiter (copy), Value (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    if not u2 then
        u2 = {};

        if not workspace.Particles:FindFirstChild("ScorchingStars") then
            local Folder = Instance.new("Folder");
            Folder.Name = "ScorchingStars";
            Folder.Parent = workspace.Particles;
        end;
    end;

    local Char = p5.Char;

    if not Char then
        return nil;
    end;

    if u2[Char] then
        return nil;
    end;

    local v6;

    if Char and Char.Parent ~= nil then
        v6 = Char:FindFirstChild("UpperTorso") or Char:FindFirstChild("Torso") or nil;
    else
        v6 = nil;
    end;

    if not v6 then
        return nil;
    end;

    local v7 = u1.HeadToStarCF(v6);

    if not v7 then
        return nil;
    end;

    local u8 = {
        Active = true,
        Age = 0,
        Volume = 1,
        LastUpdateAge = 0,
        Scale = 1,
        LastBubbles = 0,
        ShineAge = 0,
        StartTime = tick(),
        Head = v6,
        Char = Char
    };
    local v9 = script["Scorching Star"]:Clone();
    v9.CFrame = v7;
    v9.Size = Vector3.new(5.028, 4.815, 1.557);
    v9.BodyGyro.CFrame = v7;
    v9.Parent = workspace.Particles.ScorchingStars;
    v9.Song:Play();
    u8.MusicDampener = require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(v9, 250, 1.05);
    local v15 = Orbiter.new({
        Scale = 1,
        Root = v6,
        Dur = Value,
        Model = v9,

        OnUpdate = function(p10) -- Line: 124, Name: OnUpdate
            -- upvalues: Value (ref), u8 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
            local FillBar = p10.Model.GuiAttach.Gui.Frame.ProgressBar.FillBar;
            local v11 = 1 - math.clamp(p10.Age / Value, 0, 1);
            FillBar.Size = UDim2.new(v11, 0, 1, 0);
            local math_pow_ret = math.pow(v11, 0.3333333333333333);
            u8.Model.Song.Volume = math_pow_ret * u8.Volume;
            u8.MusicDampener.Power = 0.5 + 0.8 * math_pow_ret;
            local math_min_ret = math.min(u8.LastBubbles / 10000, 1);
            u8.ShineAge = u8.ShineAge + 0.05 + math_min_ret * 0.1;
            local v12 = (math.cos(u8.ShineAge) + 1) / 2;
            p10.Model.Color = Color3_fromRGB_ret:lerp(Color3_fromRGB_ret2, v12);
        end,

        OnExpire = function(p13) -- Line: 146, Name: OnExpire
            require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                Radius = 30,
                Dur = 1,
                Pos = p13.Model.Position,
                Color = Color3.fromRGB(233, 31, 6)
            });
        end,

        OnDestroy = function(p14) -- Line: 156, Name: OnDestroy
            -- upvalues: u2 (ref), Char (copy)
            u2[Char] = nil;
        end
    });
    u8.Model = v9;
    u8.Orbiter = v15;
    u2[Char] = u8;
end;

function u1.GrowStar(p16) -- Line: 172
    -- upvalues: u2 (ref)
    if not u2 then
        return nil;
    end;

    local Char = p16.Char;

    if not Char then
        return nil;
    end;

    local v17 = u2[Char];

    if not (v17 and v17.Active) then
        return nil;
    end;

    local v18 = p16.Bubbles or 0;

    if v18 == v17.LastBubbles then
        return nil;
    end;

    v17.LastBubbles = v18;
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    v17.Model.GuiAttach.Gui.Frame.TextLabel.Text = NumberCommas(v18);
    local math_clamp_ret = math.clamp(v18 / 10000, 0, 1);
    local math_pow_ret = math.pow(math_clamp_ret, 2);
    v17.Model.Song.EmitterSize = math_pow_ret * 20 + 30;
    v17.Volume = math_pow_ret * 0.9 + 1.3;
    local v19 = math_pow_ret * 2 + 1;
    v17.Orbiter.Scale = v19;
    v17.Scale = v19;
    v17.Model.FireParticles.Rate = math_pow_ret * 25 + 25;
    v17.Model.Size = (Vector3.new(5.028, 4.815, 1.557)):lerp(Vector3.new(30.168, 28.89, 9.342), math_pow_ret);
end;

function u1.DestroyStar(p20) -- Line: 222
    -- upvalues: u2 (ref)
    if not u2 then
        return nil;
    end;

    local Char = p20.Char;

    if not Char then
        return nil;
    end;

    local v21 = u2[Char];

    if not (v21 and v21.Active) then
        return nil;
    end;

    v21.Active = false;

    if v21.Orbiter and v21.Orbiter.Active then
        v21.Orbiter:Destroy();
    end;
end;

function u1.Run(p22) -- Line: 242
    -- upvalues: u1 (copy)
    local Action = p22.Action;

    if Action then
        if Action == "Make" then
            return u1.MakeStar(p22);
        end;

        if Action == "Grow" then
            return u1.GrowStar(p22);
        end;

        if Action == "Destroy" then
            return u1.DestroyStar(p22);
        end;

        return nil;
    end;
end;

return u1.Run;