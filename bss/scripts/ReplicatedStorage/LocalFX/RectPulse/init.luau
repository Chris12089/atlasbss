-- Decompiled with Potassium's decompiler.

local v1 = {};
local NumberTween = require(game.ReplicatedStorage.NumberTween);

function v1.Run(p2) -- Line: 23
    -- upvalues: NumberTween (copy)
    local BoundsMin = p2.BoundsMin;
    local StartY = p2.StartY;
    local EndY = p2.EndY;
    local Color = p2.Color;
    local v3 = p2.Dur or 1;
    local v4 = p2.BoundsMax - BoundsMin;
    local Vector2_new_ret = Vector2.new(v4.X - 1, v4.Y - 1);
    local Vector3_new_ret = Vector3.new(BoundsMin.X + Vector2_new_ret.X * 0.5, EndY, BoundsMin.Y + Vector2_new_ret.Y * 0.5);
    local Vector3_new_ret2 = Vector3.new(Vector2_new_ret.X, 0.5, Vector2_new_ret.Y);
    Vector3.new(Vector2_new_ret.X, 8, Vector2_new_ret.Y);
    local u5 = BoundsMin.X + Vector2_new_ret.X * 0.5;
    local u6 = BoundsMin.Y + Vector2_new_ret.Y * 0.5;
    local u7 = EndY - StartY;
    local Vector3_new_ret3 = Vector3.new(BoundsMin.X + 0.5 + Vector2_new_ret.X * 0.5, StartY, BoundsMin.Y + 0.5 + Vector2_new_ret.Y * 0.5);
    local u8 = p2.TransStart or 1;
    local u9 = p2.TransEnd or 0.7;
    local u10 = script.Part:Clone();
    u10.Position = Vector3_new_ret3;
    u10.Size = Vector3_new_ret2;
    u10.Color = Color;
    u10.Transparency = u8;
    u10.Parent = workspace.Particles;
    local v18 = NumberTween.new({
        Dur = v3,
        EasingStyle = Enum.EasingStyle.Sine,
        EasingDir = Enum.EasingDirection.InOut,

        OnUpdate = function(p11) -- Line: 63, Name: OnUpdate
            -- upvalues: StartY (copy), u7 (copy), u10 (copy), u5 (copy), u6 (copy), u8 (copy), u9 (copy), Vector3_new_ret (copy), Vector2_new_ret (ref)
            u10.Position = Vector3.new(u5, StartY + u7 * p11, u6);
            local v12 = u8;
            local v13 = u9;
            local CurrentCamera = game.Workspace.CurrentCamera;
            u10.Material = Enum.Material.Neon;

            if CurrentCamera then
                local v14 = CurrentCamera.CFrame.Position - Vector3_new_ret;
                local v15 = v14:Dot(v14);

                if v15 > 160000 then
                    local math_sqrt_ret = math.sqrt(v15);

                    if math_sqrt_ret > 20000 then
                        u10.Material = Enum.Material.Glass;
                    end;

                    local math_min_ret = math.min(1, (math_sqrt_ret - 400) / 800);
                    v12 = 1 - math_min_ret * 0.5;
                    v13 = math_min_ret * 0.6 + 0.1;
                end;
            end;

            if p11 < 0.75 then
                local v16 = p11 / 0.75;
                u10.Size = Vector3.new(Vector2_new_ret.X, 0.5 + 7.5 * p11, Vector2_new_ret.Y);
                u10.Transparency = v12 + (v13 - v12) * v16 * v16;

                return;
            end;

            local v17 = (p11 - 0.75) / 0.25;
            u10.Size = Vector3.new(Vector2_new_ret.X, 8 - 7.5 * v17, Vector2_new_ret.Y);
            u10.Transparency = v13 + (v12 - v13) * v17 * v17;
        end,

        OnComplete = function() -- Line: 129, Name: OnComplete
            -- upvalues: u10 (copy)
            u10:Destroy();
        end
    });
    v18:Play();

    return v18, u10;
end;

return v1;