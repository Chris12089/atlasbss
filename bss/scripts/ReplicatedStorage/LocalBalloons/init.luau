-- Decompiled with Potassium's decompiler.

local u1 = {};
local Balloons = workspace:WaitForChild("Balloons");
local FieldBalloons = Balloons:WaitForChild("FieldBalloons");
Balloons:WaitForChild("HiveBalloons");
local Color3_fromRGB_ret = Color3.fromRGB(91, 91, 91);

function u1.InitFieldBalloons() -- Line: 17
    -- upvalues: FieldBalloons (copy), Color3_fromRGB_ret (copy), u1 (copy)
    FieldBalloons.ChildAdded:Connect(function(p2) -- Line: 21
        -- upvalues: Color3_fromRGB_ret (ref)
        local LocalPlayer = game:GetService("Players").LocalPlayer;
        local PlayerName = p2:WaitForChild("PlayerName");
        local BalloonBody = p2:WaitForChild("BalloonBody");

        if PlayerName.Value ~= LocalPlayer.Name then
            BalloonBody:WaitForChild("GuiAttach"):Destroy();
            BalloonBody.Transparency = 0.6;
            BalloonBody.Color = BalloonBody.Color:Lerp(Color3_fromRGB_ret, 0.5);
        end;
    end);
    require(game.ReplicatedStorage.Events).ClientListen("BalloonInflate", function(p3) -- Line: 67
        -- upvalues: u1 (ref)
        u1.AnimateInflation(p3);
    end);
end;

function u1.Init() -- Line: 78
    -- upvalues: u1 (copy)
    u1.InitFieldBalloons();
end;

local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);

function u1.AnimateInflation(p4) -- Line: 88
    -- upvalues: FieldBalloons (copy), Color3_fromRGB_ret2 (copy)
    local v5 = FieldBalloons:FindFirstChild("Balloon" .. p4);

    if not v5 then
        return;
    end;

    local BalloonBody = v5:FindFirstChild("BalloonBody");

    if not BalloonBody then
        return;
    end;

    local u6 = BalloonBody:Clone();

    if not u6:FindFirstChild("GuiAttach") then
        return;
    end;

    if not u6:FindFirstChild("CenterAttach") then
        return;
    end;

    if not u6:FindFirstChild("AlignOrientation") then
        return;
    end;

    u6.GuiAttach:Destroy();
    u6.CenterAttach:Destroy();
    u6.AlignOrientation:Destroy();
    u6.RopeAttach:Destroy();
    u6.Anchored = true;
    u6.CanCollide = false;
    u6.Parent = game.Workspace.Particles;
    local Mesh = u6.Mesh;
    local u7 = Mesh.Scale * 1.05;
    local u8 = Mesh.Scale * 3;
    local _ = 1 - u6.Transparency;
    require(game.ReplicatedStorage.NumberTween).new({
        Dur = 0.3,
        EasingStyle = Enum.EasingStyle.Linear,
        EasingDir = Enum.EasingDirection.Out,

        OnUpdate = function(p9) -- Line: 130, Name: OnUpdate
            -- upvalues: BalloonBody (copy), Mesh (copy), u8 (copy), u7 (copy), u6 (copy), Color3_fromRGB_ret2 (ref)
            if not BalloonBody.Parent then
                return;
            end;

            Mesh.Scale = u8:Lerp(u7, (math.pow(p9, 0.25)));
            local v10;

            if p9 < 0.75 then
                v10 = 1 - math.pow(p9 / 0.75, 0.5);
            else
                v10 = math.pow((p9 - 0.75) / 0.25, 0.5);
            end;

            local _ = 0.3 + 0.7 * v10;
            u6.CFrame = BalloonBody.CFrame;
            u6.Color = BalloonBody.Color:Lerp(Color3_fromRGB_ret2, 0.6 * (1 - p9));
        end,

        OnComplete = function() -- Line: 157, Name: OnComplete
            -- upvalues: u6 (copy)
            u6:Destroy();
        end
    }):Play();
end;

return u1;