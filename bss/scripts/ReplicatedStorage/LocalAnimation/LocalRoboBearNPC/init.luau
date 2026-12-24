-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local Color3_fromRGB_ret = Color3.fromRGB(87, 180, 25);
local Color3_fromRGB_ret2 = Color3.fromRGB(64, 89, 0);

function u1.Init() -- Line: 12
    -- upvalues: u2 (ref), Color3_fromRGB_ret2 (copy), u1 (copy)
    if u2 then
        return;
    end;

    local v3 = workspace:WaitForChild("NPCs"):WaitForChild("Robo Bear");
    v3:WaitForChild("Robo Bear"):Destroy();
    local v4 = script["Robo Bear"];
    require(game.ReplicatedStorage.CollisionTools):SetGroup(v4, "Players");
    v4.Parent = v3;
    u2 = v4;
    u2.Head.FaceGui.ImageLabel.Image = "rbxassetid://11908892923";
    u2.Head.AntennaBall.Color = Color3_fromRGB_ret2;
    require(game.ReplicatedStorage.Events).ClientListen("RoboBearAnimEvent", function(p5) -- Line: 47
        -- upvalues: u1 (ref)
        if p5 then
            u1.Animate();
        end;
    end);
    u1.SetSpinCogs(false);
    local v6 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v6 then
        return;
    end;

    if not require(game.ReplicatedStorage.StatTools).CheckReqs(v6, {
        Type = "Completed Quests",
        Name = "Robo1"
    }) then
        return;
    end;

    u1.Animate();
end;

function u1.SetSpinCogs(p7) -- Line: 82
    -- upvalues: u2 (ref)
    u2:FindFirstChild("CogShoulderLeft"):FindFirstChild("HingeConstraint").MotorMaxAcceleration = p7 and (1 / 0) or 0;
    u2:FindFirstChild("CogShoulderRight"):FindFirstChild("HingeConstraint").MotorMaxAcceleration = p7 and (1 / 0) or 0;
    u2:FindFirstChild("Head"):FindFirstChild("CogEarLeft"):FindFirstChild("HingeConstraint").MotorMaxAcceleration = p7 and (1 / 0) or 0;
    u2:FindFirstChild("Head"):FindFirstChild("CogEarRight"):FindFirstChild("HingeConstraint").MotorMaxAcceleration = p7 and (1 / 0) or 0;
    u2:FindFirstChild("CogShoulderLeft"):FindFirstChild("HingeConstraint").MotorMaxTorque = p7 and (1 / 0) or 0;
    u2:FindFirstChild("CogShoulderRight"):FindFirstChild("HingeConstraint").MotorMaxTorque = p7 and (1 / 0) or 0;
    u2:FindFirstChild("Head"):FindFirstChild("CogEarLeft"):FindFirstChild("HingeConstraint").MotorMaxTorque = p7 and (1 / 0) or 0;
    u2:FindFirstChild("Head"):FindFirstChild("CogEarRight"):FindFirstChild("HingeConstraint").MotorMaxTorque = p7 and (1 / 0) or 0;

    if not p7 then
        u2:FindFirstChild("CogShoulderLeft").AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        u2:FindFirstChild("CogShoulderRight").AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        u2:FindFirstChild("Head"):FindFirstChild("CogEarLeft").AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        u2:FindFirstChild("Head"):FindFirstChild("CogEarRight").AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    end;

    local v8 = not p7;
    u2:FindFirstChild("CogShoulderLeft").Anchored = v8;
    u2:FindFirstChild("CogShoulderRight").Anchored = v8;
    u2:FindFirstChild("Head"):FindFirstChild("CogEarLeft").Anchored = v8;
    u2:FindFirstChild("Head"):FindFirstChild("CogEarRight").Anchored = v8;
end;

function u1.Animate() -- Line: 111
    -- upvalues: u2 (ref), Color3_fromRGB_ret (copy), u1 (copy)
    u2.Head.AntennaBall.Color = Color3_fromRGB_ret;
    u1.SetSpinCogs(true);
    u2.Head.FaceGui.ImageLabel.Image = "rbxassetid://11908843437";
    u1.Init();
    local script_LocalRBAnimation = require(script.LocalRBAnimation);
    task.spawn(function() -- Line: 118
        -- upvalues: script_LocalRBAnimation (copy), u2 (ref)
        task.wait();
        script_LocalRBAnimation.Init(u2);
    end);
end;

return u1;