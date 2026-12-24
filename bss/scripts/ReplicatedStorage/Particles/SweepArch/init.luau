-- Decompiled with Potassium's decompiler.

return {
    Make = function(p1, p2, u3, u4, u5) -- Line: 6, Name: Make
        local u6 = script.Part:Clone();
        local u7 = p2 - u3;
        u6.Size = Vector3.new(u7, 0.5, 0.5);
        u6.Transparency = 0.9;
        local LookVector = p1.LookVector;
        local Unit = Vector3.new(LookVector.X, 0, LookVector.Z).Unit;
        local _ = Unit * p2;
        local u8 = CFrame.new(p1.Position, p1.Position + Unit):ToWorldSpace((CFrame.Angles(0, math.rad(u4 * 0.5), 0)));

        local function positionPart(p9) -- Line: 27
            -- upvalues: u5 (copy), u4 (copy), u8 (ref), u7 (copy), u6 (copy), u3 (copy)
            local v10 = p9 / u5;
            local v11 = u8:ToWorldSpace((CFrame.Angles(0, math.rad(v10 * u4), 0)));
            local v12 = 1 - v10;
            local v13 = u7 * v12;
            u6.Size = Vector3.new(v13 * 1.5, 1 - v10, 1 - v10);
            u6.CFrame = v11 + v11.RightVector * (u3 + v13 * 0.5);
            u6.Attach1.Trail.WidthScale = NumberSequence.new(0.5 + 3 * v12, 0.5 * v12);
        end;

        positionPart(0);
        u6.Parent = workspace.Particles;
        local u14 = nil;
        local u15 = 0;

        local function onRenderStepped(p16) -- Line: 52
            -- upvalues: u6 (copy), u14 (ref), u15 (ref), u5 (copy), positionPart (copy)
            if not u6.Parent then
                if u14 then
                    u14:Disconnect();
                    u14 = nil;
                end;

                return;
            end;

            u15 = u15 + p16;

            if u5 > u15 then
                positionPart(u15);

                return;
            end;

            u14:Disconnect();
            u14 = nil;
            u6.Size = Vector3.new(0, 0, 0);
            task.wait(1);
            u6:Destroy();
        end;

        u14 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);

        return u6, u14;
    end
};