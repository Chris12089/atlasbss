-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);

return function(p1) -- Line: 6, Name: run
    local u2 = p1.Pos1 or (p1.StartPos or p1.Pos);
    local u3 = p1.Pos2 or (p1.GoalPos or p1.EndPos);
    local math_max_ret = math.max(0, p1.EndTime - workspace.ServerTime.Value);
    local u4 = 1 / math_max_ret;
    local u5 = script.CogSaw:Clone();
    local u6 = 0;
    local u7 = nil;
    CFrame.Angles(0, 0, -1.5707963267948966);

    local function updateCog(p8) -- Line: 27
        -- upvalues: u6 (ref), math_max_ret (copy), u7 (ref), u5 (copy), u4 (copy), u2 (copy), u3 (copy)
        u6 = u6 + p8;

        if math_max_ret <= u6 then
            if u7 then
                u5:Destroy();
                u7:Disconnect();
                u7 = nil;
            end;

            return;
        end;

        local v9 = u2:Lerp(u3, (math.clamp(u6 * u4, 0, 1)));
        u5.CFrame = CFrame.lookAt(v9, u3) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966) * CFrame.Angles(0, math.rad(u6 * 360), 0);
    end;

    updateCog(0);
    u5.Parent = workspace;
    u5.Sound:Play();
    u7 = game:GetService("RunService").RenderStepped:Connect(updateCog);
end;