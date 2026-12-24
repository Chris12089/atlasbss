-- Decompiled with Potassium's decompiler.

local CCRocketUtil = require(game.ReplicatedStorage.CCRocketUtil);

return function(p1) -- Line: 10, Name: run
    -- upvalues: CCRocketUtil (copy)
    local Position = p1.Start.Position;
    local Target = p1.Target;
    local Magnitude = (Target - Position).Magnitude;
    local LaunchTime = CCRocketUtil.GetLaunchTime(Magnitude);
    require(game.ReplicatedStorage.ParticleTools):MakeExplosion(Position);
    local v2 = script.SoundBoom:Clone();
    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    SoundTools.Play(v2, Position, 3);
    local DelayTime = CCRocketUtil.GetDelayTime();
    task.wait(DelayTime);
    local u3 = script.Rocket:Clone();
    u3.CFrame = p1.Start;
    u3.Parent = game.Workspace.Particles;
    local CFrame_Angles_ret = CFrame.Angles(-1.5707963267948966, 0, 0);

    local function convertCFToModel(p4) -- Line: 43
        -- upvalues: CFrame_Angles_ret (copy)
        return p4 * CFrame_Angles_ret;
    end;

    local u5 = 0;
    local u6 = 1 / LaunchTime;
    local u7 = 5 + Magnitude * 0.6;
    local u8 = nil;
    local u9 = nil;
    local u10 = Position;
    local u11 = nil;
    local v12 = Position:Lerp(Target, 0.5);
    Vector3.new(v12.X, Target.Y - 0.2, v12.Z);

    local function onRenderStepped(p13) -- Line: 67
        -- upvalues: u5 (ref), u6 (copy), u9 (ref), u3 (copy), SoundTools (copy), Target (copy), Position (copy), u8 (ref), u7 (copy), u10 (ref), u11 (ref), CFrame_Angles_ret (copy)
        u5 = u5 + p13;
        local v14 = u5 * u6;

        if v14 >= 0.99 then
            u9:Disconnect();
            u3:Destroy();
            local v15 = script.SoundExplosion:Clone();
            SoundTools.Play(v15, Target, 6);
            require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                Dur = 0.8,
                Pos = Target
            });

            return;
        end;

        local v16 = Position:Lerp(Target, v14);
        local v17;

        if v14 < 0.5 then
            v17 = v14 * 2;
        else
            v17 = 1 - (v14 - 0.5) * 2;
        end;

        local math_pow_ret = math.pow(v17, 0.125);
        local v18;

        if u8 then
            v18 = math_pow_ret + u8;
        else
            u8 = math_pow_ret;
            u8 = -math_pow_ret;
            v18 = 0;
        end;

        local v19 = math.clamp(v18 * 2, 0, 1) * u7;
        local Vector3_new_ret = Vector3.new(v16.X, v16.Y + v19, v16.Z);
        local Unit = (Vector3_new_ret - u10).Unit;

        if u11 then
            Unit = u11:Lerp(Unit, 0.2);
        end;

        u11 = Unit;
        u10 = Vector3_new_ret;
        u3.CFrame = CFrame.new(Vector3_new_ret, Vector3_new_ret + Unit) * CFrame_Angles_ret;
    end;

    u9 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;