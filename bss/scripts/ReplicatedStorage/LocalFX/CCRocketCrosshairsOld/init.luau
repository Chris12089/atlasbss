-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.CCRocketUtil);
local u1 = {};

return function(p2) -- Line: 8, Name: run
    -- upvalues: u1 (copy)
    local Target = p2.Target;

    if not Target then
        return;
    end;

    local u3 = script.Crosshairs:Clone();
    local ResolvePosition = require(game.ReplicatedStorage.Utils.ResolvePosition);
    local v4 = ResolvePosition(Target);

    if not v4 then
        return;
    end;

    local u5 = 0;
    local Duration = p2.Duration;
    local u6 = Duration + 1;
    local StartPos = p2.StartPos;

    local function calcPos(p7) -- Line: 48
        return p7;
    end;

    u3.Position = v4;
    u3.Parent = game.Workspace.Particles;
    u3.Size = Vector3.new(0, 1, 0);
    local u8 = nil;
    local _ = tick() + p2.Duration;
    game:GetService("TweenService"):Create(u3, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.In), {
        Size = Vector3.new(20, 1, 20)
    }):Play();

    local function abort() -- Line: 77
        -- upvalues: u8 (ref), u3 (ref), u1 (ref), Target (copy)
        u8:Disconnect();
        u3:Destroy();
        u3 = nil;
        u1[Target] = nil;
    end;

    local u9 = false;

    local function onRenderStepped(p10) -- Line: 93
        -- upvalues: u5 (ref), u6 (ref), u8 (ref), u3 (ref), u1 (ref), Target (copy), ResolvePosition (copy), Duration (copy), u9 (ref), StartPos (copy)
        u5 = u5 + p10;

        if u6 < u5 then
            u8:Disconnect();
            u3:Destroy();
            u3 = nil;
            u1[Target] = nil;

            return;
        end;

        local v11 = ResolvePosition(Target);

        if not v11 then
            u8:Disconnect();
            u3:Destroy();
            u3 = nil;
            u1[Target] = nil;

            return;
        end;

        if u5 < Duration then
            u3.Position = v11;

            return;
        end;

        if not u9 then
            u9 = true;
            local CCRocketUtil = require(game.ReplicatedStorage.CCRocketUtil);
            u6 = u6 + (CCRocketUtil.GetLaunchTime((StartPos - v11).Magnitude) + CCRocketUtil.GetDelayTime());

            while u3 and u3.Parent do
                u3.Decal.Transparency = 0;
                task.wait(0.15);

                if not (u3 and u3.Parent) then
                    break;
                end;

                u3.Decal.Transparency = 0.5;
                task.wait(0.15);
            end;
        end;
    end;

    u8 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;