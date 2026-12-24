-- Decompiled with Potassium's decompiler.

local u1 = {};
local Orbiter = require(game.ReplicatedStorage.Orbiter);
require(game.ReplicatedStorage.ParticleTools);
local Value = game.ReplicatedStorage.Config.PopStarDur.Value;
local u2 = nil;
local u3 = 0;
local Color3_fromRGB_ret = Color3.fromRGB(31, 201, 235);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);
local Value2 = game.ReplicatedStorage.Config.PopStarMaxStacks.Value;

local function getStarModelFolder() -- Line: 25
    local PopStars = workspace.Particles:FindFirstChild("PopStars");

    if not PopStars then
        PopStars = Instance.new("Folder");
        PopStars.Name = "PopStars";
        PopStars.Parent = workspace.Particles;
    end;

    return PopStars;
end;

function u1.CharToStar(p4) -- Line: 39
    -- upvalues: u2 (ref)
    if not u2 then
        return nil;
    end;

    if p4 and p4.Parent then
        return u2[p4];
    end;

    return nil;
end;

local function charToHead(p5) -- Line: 50
    if p5 and p5.Parent ~= nil then
        return p5:FindFirstChild("UpperTorso") or (p5:FindFirstChild("Torso") or p5:FindFirstChild("HumanoidRootPart")) or nil;
    end;

    return nil;
end;

function u1.HeadToStarCF(p6) -- Line: 57
    local CFrame2 = p6.CFrame;
    local Position = CFrame2.Position;
    local Vector3_new_ret = Vector3.new(Position.X, Position.Y + 5, Position.Z);
    local LookVector = CFrame2.LookVector;
    local Vector3_new_ret2 = Vector3.new(LookVector.X, 0, LookVector.Z);

    return CFrame.new(Vector3_new_ret, Vector3_new_ret + Vector3_new_ret2);
end;

function u1.MakeStar(p7) -- Line: 75
    -- upvalues: u2 (ref), u1 (copy), u3 (ref), Orbiter (copy), Value (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    if not u2 then
        u2 = {};

        if not workspace.Particles:FindFirstChild("PopStars") then
            local Folder = Instance.new("Folder");
            Folder.Name = "PopStars";
            Folder.Parent = workspace.Particles;
        end;
    end;

    local Char = p7.Char;

    if not Char then
        return nil;
    end;

    if u2[Char] then
        return nil;
    end;

    local v8;

    if Char and Char.Parent ~= nil then
        v8 = Char:FindFirstChild("UpperTorso") or (Char:FindFirstChild("Torso") or Char:FindFirstChild("HumanoidRootPart")) or nil;
    else
        v8 = nil;
    end;

    if not v8 then
        return nil;
    end;

    local v9 = u1.HeadToStarCF(v8);

    if not v9 then
        return nil;
    end;

    local u10 = {
        Active = true,
        Age = 0,
        Volume = 1,
        CollectColor = 0,
        LastUpdateAge = 0,
        Scale = 1,
        LastGoo = 0,
        StartTime = tick(),
        Head = v8,
        Char = Char
    };
    local v11 = script["Pop Star"]:Clone();
    v11.CFrame = v9;
    v11.Size = Vector3.new(5.028, 4.815, 1.557);
    v11.BodyGyro.CFrame = v9;
    v11.Parent = workspace.Particles.PopStars;
    v11.Song:Play();
    u3 = u3 + 1;
    u10.MusicDampener = require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(v11, 250, 1.05);
    local v16 = Orbiter.new({
        Scale = 1,
        Root = v8,
        Dur = Value,
        Model = v11,

        OnUpdate = function(p12) -- Line: 147, Name: OnUpdate
            -- upvalues: Value (ref), u10 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
            local FillBar = p12.Model.GuiAttach.Gui.Frame.ProgressBar.FillBar;
            local v13 = 1 - math.clamp(p12.Age / Value, 0, 1);
            FillBar.Size = UDim2.new(v13, 0, 1, 0);
            local math_sqrt_ret = math.sqrt(v13);
            u10.Model.Song.Volume = u10.Volume * 0.2 + u10.Volume * (0.8 * math_sqrt_ret);
            u10.MusicDampener.Power = 0.5 + 0.8 * math_sqrt_ret;

            if u10.CollectColor > 0 then
                p12.Model.Color = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, u10.CollectColor);
                u10.CollectColor = u10.CollectColor * u10.CollectColor * 0.995;

                if u10.CollectColor < 0.05 then
                    u10.CollectColor = 0;
                    p12.Model.Color = Color3_fromRGB_ret;
                end;
            end;
        end,

        OnExpire = function(p14) -- Line: 180, Name: OnExpire
            require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                Radius = 30,
                Dur = 1,
                Pos = p14.Model.Position,
                Color = Color3.fromRGB(49, 210, 255)
            });
            require(game.ReplicatedStorage.SoundTools).Play(script.EndSound:Clone(), p14.Model.Position);
        end,

        OnDestroy = function(p15) -- Line: 196, Name: OnDestroy
            -- upvalues: u2 (ref), Char (copy)
            u2[Char] = nil;
        end
    });
    u10.Model = v11;
    u10.Orbiter = v16;
    u2[Char] = u10;
end;

function u1.GrowStar(p17) -- Line: 212
    -- upvalues: u2 (ref), Value2 (copy)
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

    local v19 = p17.Bubbles or 0;

    if v19 == v18.LastBubbles then
        return nil;
    end;

    v18.LastBubbles = v19;
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    v18.Model.GuiAttach.Gui.Frame.TextLabel.Text = NumberCommas(v19);
    local math_clamp_ret = math.clamp(v19 / Value2, 0, 1);
    local math_pow_ret = math.pow(math_clamp_ret, 2);
    v18.Model.Song.EmitterSize = math_pow_ret * 20 + 30;
    v18.Volume = math_pow_ret * 0.75 + 1;
    local v20 = math_pow_ret * 2 + 1;
    v18.Orbiter.Scale = v20;
    v18.Scale = v20;
    v18.Model.Bubbles.Rate = math_pow_ret * 25 + 5;
    v18.Model.Sparkles.Rate = math_pow_ret * 16 + 15;
    v18.Model.Size = (Vector3.new(5.028, 4.815, 1.557)):lerp(Vector3.new(30.168, 28.89, 9.342), math_pow_ret);
end;

function u1.DestroyStar(p21) -- Line: 262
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

    v22.Active = false;
    u3 = u3 - 1;

    if v22.Orbiter and v22.Orbiter.Active then
        v22.Orbiter:Destroy();
    end;
end;

function u1.Run(p23) -- Line: 291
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

return u1;