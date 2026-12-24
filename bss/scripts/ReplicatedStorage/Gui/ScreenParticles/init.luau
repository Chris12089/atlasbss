-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;

local function getCamera() -- Line: 12
    return workspace.Camera;
end;

function u1.Init() -- Line: 23
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), u5 (ref), u1 (copy)
    local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
    u2 = PlayerGui:WaitForChild("ScreenParticleGui");
    u3 = script.NectarIcon:Clone();
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(u3, PlayerGui);
    local TileSize, v6 = ScreenInfo.GetTileSize(u2);
    u4 = TileSize;
    u5 = v6;
    require(game.ReplicatedStorage.Events).ClientListen("ScreenGuiEvent", function(p7, p8) -- Line: 38
        -- upvalues: u1 (ref)
        if p7 == "N" then
            u1.DrawNectar(p8.T, p8.P, p8.V);
        end;
    end);
end;

function u1.DrawSingleNectar(u9, u10, u11, u12, p13, u14, u15) -- Line: 50
    -- upvalues: u3 (ref), u2 (ref)
    task.spawn(function() -- Line: 53
        -- upvalues: u14 (copy), u10 (copy), u11 (copy), u12 (copy), u3 (ref), u9 (copy), u2 (ref), u15 (copy)
        task.wait(u14);
        local workspace_Camera = workspace.Camera;
        local v16, v17 = workspace_Camera:WorldToScreenPoint(u10);

        if not v17 then
            return;
        end;

        local v18 = v16.X - u11 * 0.5 + u11 * math.random();
        local v19 = v16.Y - u12 * 0.5 + u12 * math.random();
        local Vector3_new_ret = Vector3.new(v18, v19, 0);
        local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
        local u20 = u3:Clone();
        u20.Size = UDim2_new_ret;
        u20.Image = u9.Icon;
        u20.ImageColor3 = u9.Color:Lerp(Color3.new(), math.random() * 0.25);
        u20.Position = UDim2.new(0, Vector3_new_ret.X, 0, Vector3_new_ret.Y);
        u20.Parent = u2;
        local UDim2_new_ret2 = UDim2.new(u3.Size.X.Scale * 1.1, u3.Size.X.Offset * 1.1, u3.Size.Y.Scale * 1.1, u3.Size.Y.Offset * 1.1);

        if u15 then
            u20:TweenSize(UDim2_new_ret2, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, false, function() -- Line: 92
                -- upvalues: workspace_Camera (copy), u15 (ref), u20 (copy), UDim2_new_ret (copy)
                local v21, v22 = workspace_Camera:WorldToScreenPoint(u15);
                local Position = u20.Position;

                if v22 then
                    Position = UDim2.new(0, v21.X, 0, v21.Y);
                end;

                u20.ImageTransparency = 0.3;
                u20:TweenSizeAndPosition(UDim2_new_ret, Position, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.35, true, function() -- Line: 108
                    -- upvalues: u20 (ref)
                    u20:Destroy();
                end);
            end);

            return;
        end;

        u20:TweenSize(UDim2_new_ret2, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, false, function() -- Line: 125
            -- upvalues: u20 (copy), UDim2_new_ret (copy)
            u20.ImageTransparency = 0.3;
            u20:TweenSizeAndPosition(UDim2_new_ret, UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.35, true, function() -- Line: 135
                -- upvalues: u20 (ref)
                u20:Destroy();
            end);
        end);
    end);
end;

local u23 = require(game.ReplicatedStorage.Utils.SteppedScaler).new({ { 30, 6, 1 }, { 600, 2, 1 }, { 3600, 4, 1 }, { 14400, 5, 0.8 }, { 86400, 5, 0.8 }, { 172800, 5, 0.7 } });

function u1.DrawNectar(p24, p25, p26, p27) -- Line: 179
    -- upvalues: u23 (copy), u5 (ref), u1 (copy)
    local Type = require(game.ReplicatedStorage.NectarTypes).GetType(p24);

    if not workspace.Camera then
        return;
    end;

    local v28 = u23:Transform(p26);
    local math_clamp_ret = math.clamp(v28, 1, 24);
    local v29, v30;

    if math_clamp_ret <= 1 then
        v29 = 0;
        v30 = 0;
    else
        local v31 = math.pow(math_clamp_ret * math_clamp_ret * 30, 0.6) + 100 + (math_clamp_ret - 1) * 6;
        local v32 = math.pow(math_clamp_ret * math_clamp_ret * 15, 0.6) + 50 + (math_clamp_ret - 1) * 3;
        v29 = v31 * u5;
        v30 = v32 * u5;
    end;

    local v33 = 0.12 - 0.04 * (math_clamp_ret / 24);

    for i = 1, math_clamp_ret do
        u1.DrawSingleNectar(Type, p25, v29, v30, p26, (i - 1) * v33, p27);
        local _ = i;
    end;
end;

return u1;