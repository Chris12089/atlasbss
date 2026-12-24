-- Decompiled with Potassium's decompiler.

return {
    Animate = function(u1) -- Line: 4, Name: Animate
        local PrimaryPart = u1.PrimaryPart;

        if not PrimaryPart then
            warn("Model has no PrimaryPart set! Please set one in the model\'s properties.");

            return;
        end;

        local Position = PrimaryPart.Position;
        local u2 = tick();
        game:GetService("RunService").RenderStepped:Connect(function() -- Line: 24
            -- upvalues: u2 (copy), Position (copy), u1 (copy)
            local v3 = tick() - u2;
            local math_rad_ret = math.rad(30 * v3);
            local v4 = math.sin(v3 * 2) * 1.5;
            u1:SetPrimaryPartCFrame(CFrame.new(Position.X, Position.Y + v4, Position.Z) * CFrame.Angles(0, math_rad_ret, 0));
        end);
    end
};