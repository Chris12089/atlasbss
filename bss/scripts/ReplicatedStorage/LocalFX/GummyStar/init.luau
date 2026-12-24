-- Decompiled with Potassium's decompiler.

local u1 = {};
local Orbiter = require(game.ReplicatedStorage.Orbiter);
require(game.ReplicatedStorage.ParticleTools);
local Value = game.ReplicatedStorage.Config.GummyStarDur.Value;
local u2 = nil;
local u3 = 0;
local Color3_fromRGB_ret = Color3.fromRGB(242, 129, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(33, 255, 201);

local function getStarModelFolder() -- Line: 26
    local GummyStars = workspace.Particles:FindFirstChild("GummyStars");

    if not GummyStars then
        GummyStars = Instance.new("Folder");
        GummyStars.Name = "GummyStars";
        GummyStars.Parent = workspace.Particles;
    end;

    return GummyStars;
end;

local function charToHead(p4) -- Line: 41
    if p4 and p4.Parent ~= nil then
        return p4:FindFirstChild("UpperTorso") or p4:FindFirstChild("Torso") or nil;
    end;

    return nil;
end;

function u1.HeadToStarCF(p5) -- Line: 50
    local CFrame2 = p5.CFrame;
    local Position = CFrame2.Position;
    local Vector3_new_ret = Vector3.new(Position.X, Position.Y + 5, Position.Z);
    local LookVector = CFrame2.LookVector;
    local Vector3_new_ret2 = Vector3.new(LookVector.X, 0, LookVector.Z);

    return CFrame.new(Vector3_new_ret, Vector3_new_ret + Vector3_new_ret2);
end;

function u1.MakeStar(p6) -- Line: 68
    -- upvalues: u2 (ref), u1 (copy), u3 (ref), Orbiter (copy), Value (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    if not u2 then
        u2 = {};

        if not workspace.Particles:FindFirstChild("GummyStars") then
            local Folder = Instance.new("Folder");
            Folder.Name = "GummyStars";
            Folder.Parent = workspace.Particles;
        end;
    end;

    local Char = p6.Char;

    if not Char then
        return nil;
    end;

    if u2[Char] then
        return nil;
    end;

    local v7;

    if Char and Char.Parent ~= nil then
        v7 = Char:FindFirstChild("UpperTorso") or Char:FindFirstChild("Torso") or nil;
    else
        v7 = nil;
    end;

    if not v7 then
        return nil;
    end;

    local v8 = u1.HeadToStarCF(v7);

    if not v8 then
        return nil;
    end;

    local u9 = {
        Active = true,
        Volume = 1,
        Age = 0,
        LastUpdateAge = 0,
        Scale = 1,
        LastGoo = 0,
        StartTime = tick(),
        Head = v7,
        Char = Char
    };
    local v10 = script["Gummy Star"]:Clone();
    v10.CFrame = v8;
    v10.Size = Vector3.new(5.028, 4.815, 1.557);
    v10.BodyGyro.CFrame = v8;
    v10.Parent = workspace.Particles.GummyStars;
    u3 = u3 + 1;
    v10.Song:Play();
    u9.MusicDampener = require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(v10, 250, 1.05);
    local v16 = Orbiter.new({
        Scale = 1,
        Root = v7,
        Dur = Value,
        Model = v10,

        OnUpdate = function(p11) -- Line: 139, Name: OnUpdate
            -- upvalues: Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), Value (ref), u9 (ref)
            local math_cos_ret = math.cos(p11.Age * 3.141592653589793 * 1.5);
            local math_abs_ret = math.abs(math_cos_ret);
            local v12 = (math.pow(math_abs_ret, 0.4) * math.sign(math_cos_ret) + 1) / 2;
            p11.Model.Color = Color3_fromRGB_ret:lerp(Color3_fromRGB_ret2, v12);
            local FillBar = p11.Model.GuiAttach.Gui.Frame.ProgressBar.FillBar;
            local v13 = 1 - math.clamp(p11.Age / Value, 0, 1);
            FillBar.Size = UDim2.new(v13, 0, 1, 0);
            local math_sqrt_ret = math.sqrt(v13);
            u9.Model.Song.Volume = u9.Volume * 0.2 + u9.Volume * (0.8 * math_sqrt_ret);
            u9.MusicDampener.Power = 0.5 + 0.8 * math_sqrt_ret;
        end,

        OnExpire = function(p14) -- Line: 165, Name: OnExpire
            require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                Radius = 30,
                Dur = 1,
                Pos = p14.Model.Position,
                Color = Color3.fromRGB(242, 129, 255)
            });
            require(game.ReplicatedStorage.SoundTools).Play(script.EndSound:Clone(), p14.Model.Position);
        end,

        OnDestroy = function(p15) -- Line: 180, Name: OnDestroy
            -- upvalues: u2 (ref), Char (copy)
            u2[Char] = nil;
        end
    });
    u9.Model = v10;
    u9.Orbiter = v16;
    u2[Char] = u9;
end;

function u1.GrowStar(p17) -- Line: 196
    -- upvalues: u2 (ref)
    if not u2 then
        return nil;
    end;

    local Char = p17.Char;

    if not Char then
        return nil;
    end;

    local v18 = u2[Char];

    if not (v18 and v18.Active) then
        return nil;
    end;

    local v19 = p17.Goo or 0;

    if v19 == v18.LastGoo then
        return nil;
    end;

    v18.LastGoo = v19;
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    v18.Model.GuiAttach.Gui.Frame.TextLabel.Text = NumberCommas(v19);
    local math_clamp_ret = math.clamp(v19 / 250000000000, 0, 1);
    local math_pow_ret = math.pow(math_clamp_ret, 0.25);
    v18.Model.Song.EmitterSize = math_pow_ret * 20 + 30;
    v18.Volume = math_pow_ret * 0.9 + 0.5;
    local v20 = math_pow_ret * 2 + 1;
    v18.Orbiter.Scale = v20;
    v18.Scale = v20;
    v18.Model.Honey.Rate = math_pow_ret * 50 + 5;
    v18.Model.Sparkles.Rate = math_pow_ret * 16 + 15;
    v18.Model.Size = (Vector3.new(5.028, 4.815, 1.557)):lerp(Vector3.new(40.224, 38.52, 12.456), math_pow_ret);
end;

function u1.DestroyStar(p21) -- Line: 249
    -- upvalues: u2 (ref), u3 (ref)
    if not u2 then
        return nil;
    end;

    local Char = p21.Char;

    if not Char then
        return nil;
    end;

    local v22 = u2[Char];

    if not (v22 and v22.Active) then
        return nil;
    end;

    u3 = u3 - 1;
    v22.Active = false;

    if v22.Orbiter and v22.Orbiter.Active then
        v22.Orbiter:Destroy();
    end;
end;

function u1.Run(p23) -- Line: 278
    -- upvalues: u1 (copy)
    local Action = p23.Action;

    if Action then
        if Action == "Make" then
            return u1.MakeStar(p23);
        end;

        if Action == "Grow" then
            return u1.GrowStar(p23);
        end;

        if Action == "Destroy" then
            return u1.DestroyStar(p23);
        end;

        return nil;
    end;
end;

return u1.Run;