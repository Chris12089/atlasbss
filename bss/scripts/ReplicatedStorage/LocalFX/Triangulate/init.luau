-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.ParticleTools);

return function(p1) -- Line: 5, Name: run
    local Part1 = p1.Part1;
    local FlyingEntityID = p1.FlyingEntityID;
    local Entity = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(FlyingEntityID);

    if Part1 == nil or Entity == nil then
        return;
    end;

    if not Part1:IsDescendantOf(workspace) then
        return;
    end;

    local RootPos = p1.RootPos;
    local v2 = p1.Dur or 2;
    local u3 = 1 / v2;
    local u4 = p1.Color or script.DefaultTriColor.Value;
    local Color3_fromRGB_ret = Color3.fromRGB(140, 140, 140);
    local TriangleMaker = require(game.ReplicatedStorage.Utils.TriangleMaker);
    local u5 = nil;
    local u6 = nil;

    local function destroyLastTriangle() -- Line: 49
        -- upvalues: u6 (ref)
        if not u6 then
            return;
        end;

        for _, v in ipairs(u6) do
            v:Destroy();
        end;

        u6 = nil;
    end;

    local u7 = 0;

    local function createTriangle() -- Line: 63
        -- upvalues: Part1 (copy), Entity (copy), u5 (ref), RootPos (copy), u7 (ref), u3 (copy), u4 (copy), Color3_fromRGB_ret (copy), TriangleMaker (copy), u6 (ref)
        if Part1.Parent == nil or not Entity.Alive then
            u5();

            return;
        end;

        local Vector3_new_ret = Vector3.new(Part1.Position.X, RootPos.Y, Part1.Position.Z);
        local Vector3_new_ret2 = Vector3.new(Entity.Pos.X, RootPos.Y, Entity.Pos.Z);
        local math_clamp_ret = math.clamp(u7 * u3, 0, 1);
        local v8 = u4:Lerp(Color3_fromRGB_ret, math_clamp_ret);
        local v9;

        if math_clamp_ret > 0.9 then
            local v10 = (math_clamp_ret - 0.9) / 0.09999999999999998;
            v9 = v10 * v10;
        else
            v9 = 0;
        end;

        local v11, v12 = TriangleMaker.FromPoints(RootPos, Vector3_new_ret, Vector3_new_ret2);
        v11.CanCollide = false;
        v11.Color = v8;
        v11.Transparency = v9;
        v11.Material = Enum.Material.Neon;
        v11.Parent = workspace.Particles;

        if v12 then
            v12.CanCollide = false;
            v12.Color = v8;
            v12.Transparency = v9;
            v12.Material = Enum.Material.Neon;
            v12.Parent = workspace.Particles;
        end;

        if u6 then
            for _, v in ipairs(u6) do
                v:Destroy();
            end;

            u6 = nil;
        end;

        if v11 then
            if v12 then
                u6 = { v11, v12 };

                return;
            end;

            u6 = { v11 };
        end;
    end;

    local function onRenderStepped(p13) -- Line: 118
        -- upvalues: u7 (ref), createTriangle (copy)
        u7 = u7 + p13;
        createTriangle();
    end;

    local u14 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
    local u15 = true;

    u5 = function() -- Line: 134
        -- upvalues: u15 (ref), u14 (copy), u6 (ref)
        if not u15 then
            return;
        end;

        u15 = false;
        u14:Disconnect();

        if not u6 then
            return;
        end;

        for _, v in ipairs(u6) do
            v:Destroy();
        end;

        u6 = nil;
    end;

    task.wait(v2);
    u5();
end;