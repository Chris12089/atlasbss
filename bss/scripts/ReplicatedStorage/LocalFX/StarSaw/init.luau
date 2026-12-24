-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local CFrame_Angles_ret = CFrame.Angles(0, 0, 0.20943951023931956);

function u1.DestroyStar(p3) -- Line: 24
    if not p3.Part then
        return;
    end;

    p3.Part:Destroy();
    p3.Part = nil;
end;

function u1.UpdateStar(p4, p5) -- Line: 32
    -- upvalues: u1 (copy), CFrame_Angles_ret (copy)
    local Root = p4.Root;

    if not (Root and Root.Parent) then
        u1.DestroyStar(p4);

        return false;
    end;

    local v6 = p4.Age + p5;

    if v6 >= 30 then
        u1.DestroyStar(p4);

        return false;
    end;

    p4.Age = v6;
    local v7, v8 = require(game.ReplicatedStorage.Utils.Geom2D).RotatePoint(0, 0, 24, 0, (v6 - 0.05) * 4);
    local v9 = Root.Position + Vector3.new(v7, 0, v8);
    p4.Part.Position = v9;
    p4.Part.CFrame = p4.Part.CFrame:ToWorldSpace(CFrame_Angles_ret);

    return true;
end;

function u1.Init() -- Line: 73
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        return;
    end;

    u2 = {};
    local u10 = nil;

    local function onRenderStepped(p11) -- Line: 80
        -- upvalues: u2 (ref), u1 (ref), u10 (ref)
        local v12 = {};
        local v13 = 0;

        for i, v in pairs(u2) do
            if u1.UpdateStar(v, p11) then
                v12[i] = v;
                v13 = v13 + 1;
            end;
        end;

        if v13 > 0 then
            u2 = v12;

            return;
        end;

        u10:Disconnect();
        u10 = nil;
        u2 = nil;
    end;

    u10 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;

function u1.Run(p14) -- Line: 109
    -- upvalues: u1 (copy), u2 (ref)
    u1.Init();
    local v15 = u2[p14.Root];
    local v16 = workspace.ServerTick.Value - p14.Start;

    if v15 then
        v15.Age = v16;
        v15.Start = p14.Start;

        return v15;
    end;

    local v17 = {
        Root = p14.Root,
        Start = p14.Start,
        Age = v16
    };
    local v18 = script.Star:Clone();
    v17.Part = v18;
    v18.Parent = workspace.Particles;
    v17.Part.Sound:Play();
    u2[p14.Root] = v17;

    return v17;
end;

return u1.Run;