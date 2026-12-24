-- Decompiled with Potassium's decompiler.

return {
    Init = function() -- Line: 3, Name: Init
        workspace:WaitForChild("Happenings"):WaitForChild("BrickBlooms").ChildAdded:Connect(function(u1) -- Line: 7
            local NumberTween = require(game.ReplicatedStorage.NumberTween);
            task.wait();

            if u1.Parent == nil then
                return;
            end;

            local CorePart = u1:WaitForChild("CorePart");
            local CFrame = CorePart.CFrame;
            local u2 = {};
            local u3 = {};

            for _, descendant in pairs(u1:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    u2[descendant] = descendant.Size;
                    u3[descendant] = descendant.Position;
                end;
            end;

            local u4 = CorePart.Size.Y * 0.5;
            NumberSequence.new(0);
            local v5 = script.SpawnSound:Clone();
            v5.PlaybackSpeed = v5.PlaybackSpeed * 0.95 + v5.PlaybackSpeed * 0.1 * math.random();
            v5.Parent = CorePart;
            v5:Play();
            NumberTween.new({
                Dur = 2,
                Start = 0.1,
                Goal = 1,
                EasingStyle = Enum.EasingStyle.Elastic,
                EasingDir = Enum.EasingDirection.Out,

                OnUpdate = function(p6) -- Line: 45, Name: OnUpdate
                    -- upvalues: u1 (copy), u4 (copy), u2 (copy), CorePart (copy), CFrame (copy), u3 (copy)
                    if u1.Parent == nil then
                        return;
                    end;

                    local v7 = -u4 + u4 * p6;

                    for _, descendant in pairs(u1:GetDescendants()) do
                        if u2[descendant] and descendant:IsA("BasePart") then
                            descendant.Size = u2[descendant] * p6;

                            if descendant ~= CorePart then
                                descendant.CFrame = CFrame + CFrame:inverse() * (u3[descendant] + Vector3.new(0, v7, 0)) * p6;
                            end;
                        end;
                    end;
                end
            }):Play();
        end);
    end
};