-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local Workspace = game:GetService("Workspace");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local PetalTypes = require(game.ReplicatedStorage.PetalTypes);
local Events = require(ReplicatedStorage:WaitForChild("Events"));
local u2 = {};
local u3 = 0;
local u4 = 0;

local function easeOutElastic(p5) -- Line: 39
    return p5 == 0 and 0 or (p5 == 1 and 1 or math.pow(2, -10 * p5) * math.sin((p5 * 10 - 0.75) * 2.0943951023931953) + 1);
end;

local function easeInBack(p6) -- Line: 44
    return 2.70158 * p6 * p6 * p6 - 1.70158 * p6 * p6;
end;

local function playCaughtAnimation(u7) -- Line: 51
    -- upvalues: Players (copy), Workspace (copy), u4 (ref), u3 (ref), RunService (copy)
    local Character = Players.LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if not Character then
        u7:Destroy();

        return;
    end;

    local Size = u7.Size;
    local u8 = Size * 2;
    local ServerTimeNow = Workspace:GetServerTimeNow();
    local Position = u7.Position;
    local v9 = Character.Position.Y + 3;

    if Position.Y < v9 then
        Position = Vector3.new(Position.X, v9, Position.Z);
    end;

    local Rotation = u7.Rotation;
    local ServerTimeNow2 = Workspace:GetServerTimeNow();

    if ServerTimeNow2 - u4 <= 1 then
        u3 = u3 + 1;
    else
        u3 = 0;
    end;

    u4 = ServerTimeNow2;
    local math_min_ret = math.min(u3 * 0.0125 + 0.8, 2);
    local v10 = script.CollectSound:Clone();
    v10.Parent = u7;
    v10.PlaybackSpeed = math_min_ret;
    v10:Play();
    local u11 = nil;
    u11 = RunService.RenderStepped:Connect(function() -- Line: 95
        -- upvalues: Workspace (ref), ServerTimeNow (copy), u7 (copy), Character (copy), u11 (ref), Size (copy), u8 (copy), Position (copy), Rotation (copy)
        local v12 = (Workspace:GetServerTimeNow() - ServerTimeNow) / 0.5;

        if v12 >= 1 or not (u7.Parent and Character.Parent) then
            if u11 then
                u11:Disconnect();
            end;

            u7:Destroy();

            return;
        end;

        if v12 < 0.4 then
            local v13 = v12 / 0.4;
            u7.Size = Size:Lerp(u8, v13 == 0 and 0 or (v13 == 1 and 1 or math.pow(2, -10 * v13) * math.sin((v13 * 10 - 0.75) * 2.0943951023931953) + 1));
            u7.CFrame = CFrame.new(Position) * CFrame.Angles(math.rad(Rotation.X), math.rad(Rotation.Y), (math.rad(Rotation.Z)));

            return;
        end;

        if v12 < 0.6 then
            u7.Size = u8;
            u7.CFrame = CFrame.new(Position) * CFrame.Angles(math.rad(Rotation.X), math.rad(Rotation.Y), (math.rad(Rotation.Z)));

            return;
        end;

        local v14 = (v12 - 0.6) / 0.4;
        u7.Size = u8:Lerp(Vector3.new(0, 0, 0), 2.70158 * v14 * v14 * v14 - 1.70158 * v14 * v14);
        local v15 = Position:Lerp(Character.Position, v14);
        u7.CFrame = CFrame.new(v15) * CFrame.Angles(math.rad(Rotation.X), math.rad(Rotation.Y), (math.rad(Rotation.Z)));
    end);
end;

Events.ClientListen("PetalCollected", function(p16) -- Line: 130
    -- upvalues: u2 (copy), playCaughtAnimation (copy)
    local v17 = u2[p16];

    if v17 then
        if v17.Connection then
            v17.Connection:Disconnect();
        end;

        if v17.Part then
            playCaughtAnimation(v17.Part);
        end;

        u2[p16] = nil;
    end;
end);

function v1.Run(p18) -- Line: 149
    -- upvalues: PetalTypes (copy), Workspace (copy), u2 (copy), RunService (copy)
    local StartPos = p18.StartPos;
    local GoalPos = p18.GoalPos;
    local u19 = p18.Duration or 2;
    local ID = p18.ID;
    local v20 = PetalTypes[p18.Color];
    local Color = v20.Color;
    local PetalPart = script:FindFirstChild("PetalPart");

    if not PetalPart then
        warn("PluckedPetal: Missing \'PetalPart\'");

        return;
    end;

    local u21 = PetalPart:Clone();
    u21.Color = Color;
    u21.CFrame = CFrame.new(StartPos);
    u21.Anchored = true;
    u21.CanCollide = false;

    if v20.Sparkles then
        script.Sparkles:Clone().Parent = u21;
    end;

    u21.Parent = Workspace:WaitForChild("Particles");
    u21.SpawnSound:Play();
    local u22 = GoalPos + Vector3.new(0, 25, 0);
    local u23 = GoalPos - Vector3.new(0, 2, 0);
    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), (u22 - StartPos).Unit);
    local u24 = 0;
    local u25 = nil;
    local u26 = math.random() * 3.141592653589793 * 2;
    u25 = RunService.RenderStepped:Connect(function(p27) -- Line: 193, Name: onRenderStepped
        -- upvalues: u24 (ref), u19 (copy), u25 (ref), u21 (copy), ID (copy), u2 (ref), StartPos (copy), u22 (copy), CFrame_lookAt_ret (copy), u23 (copy), u26 (copy)
        u24 = u24 + p27;
        local math_clamp_ret = math.clamp(u24 / u19, 0, 1);

        if math_clamp_ret < 1 then
            local v28, v29;

            if math_clamp_ret < 0.15 then
                local v30 = math_clamp_ret / 0.15;
                v28 = StartPos:Lerp(u22, 1 - (1 - v30) * (1 - v30));
                v29 = CFrame_lookAt_ret;
            else
                local v31 = (math_clamp_ret - 0.15) / 0.85;
                v28 = u22:Lerp(u23, v31);
                local v32 = math.sin(u24 * 5 + u26) * 0.5;
                v29 = CFrame_lookAt_ret:Lerp(CFrame.Angles(v32, u24 * 2, v32 * 0.5), (math.clamp(v31 * 3, 0, 1)));
            end;

            u21.CFrame = CFrame.new(v28) * v29;

            return;
        end;

        u25:Disconnect();
        u21:Destroy();

        if ID then
            u2[ID] = nil;
        end;
    end);

    if ID then
        u2[ID] = {
            Connection = u25,
            Part = u21
        };
    end;
end;

return v1.Run;