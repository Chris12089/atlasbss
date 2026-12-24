-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.CCRocketUtil);

return function(p1) -- Line: 7, Name: run
    local Target = p1.Target;

    if not Target then
        return;
    end;

    local u2 = script.Crosshairs:Clone();
    local ResolvePosition = require(game.ReplicatedStorage.Utils.ResolvePosition);
    local v3 = ResolvePosition(Target);

    if not v3 then
        return;
    end;

    local u4 = 0;
    local u5 = p1.Duration + 1;
    local StartPos = p1.StartPos;

    local function calcPos(p6) -- Line: 42
        -- upvalues: u4 (ref), StartPos (copy)
        local math_min_ret = math.min(1, u4 / 2);

        return Vector3.new(StartPos.X, p6.Y, StartPos.Z):Lerp(p6, math_min_ret * math_min_ret);
    end;

    local math_min_ret = math.min(1, u4 / 2);
    u2.Position = Vector3.new(StartPos.X, v3.Y, StartPos.Z):Lerp(v3, math_min_ret * math_min_ret);
    u2.Parent = game.Workspace.Particles;
    u2.Size = Vector3.new(0, 1, 0);
    local u7 = nil;
    local _ = tick() + p1.Duration;
    local TweenService = game:GetService("TweenService");
    TweenService:Create(u2, TweenInfo.new(0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        Size = Vector3.new(20, 1, 20)
    }):Play();

    local function abort() -- Line: 66
        -- upvalues: u7 (ref), u2 (ref), TweenService (copy)
        u7:Disconnect();
        local u8 = u2;
        task.spawn(function() -- Line: 73
            -- upvalues: TweenService (ref), u8 (copy)
            task.wait();
            TweenService:Create(u8, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                Size = Vector3.new(0, 1, 0)
            }):Play();
            task.wait(1.2);
            u8:Destroy();
        end);
        u2 = nil;
    end;

    local function onRenderStepped(p9) -- Line: 95
        -- upvalues: u4 (ref), u5 (copy), u7 (ref), u2 (ref), TweenService (copy), ResolvePosition (copy), Target (copy), StartPos (copy)
        u4 = u4 + p9;

        if u5 < u4 then
            u7:Disconnect();
            local u10 = u2;
            task.spawn(function() -- Line: 73
                -- upvalues: TweenService (ref), u10 (copy)
                task.wait();
                TweenService:Create(u10, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    Size = Vector3.new(0, 1, 0)
                }):Play();
                task.wait(1.2);
                u10:Destroy();
            end);
            u2 = nil;

            return;
        end;

        local v11 = ResolvePosition(Target);

        if v11 then
            local math_min_ret2 = math.min(1, u4 / 2);
            u2.Position = Vector3.new(StartPos.X, v11.Y, StartPos.Z):Lerp(v11, math_min_ret2 * math_min_ret2);

            return;
        end;

        u7:Disconnect();
        local u12 = u2;
        task.spawn(function() -- Line: 73
            -- upvalues: TweenService (ref), u12 (copy)
            task.wait();
            TweenService:Create(u12, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                Size = Vector3.new(0, 1, 0)
            }):Play();
            task.wait(1.2);
            u12:Destroy();
        end);
        u2 = nil;
    end;

    u7 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;