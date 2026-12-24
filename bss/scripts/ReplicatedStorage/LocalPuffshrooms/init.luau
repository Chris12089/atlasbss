-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    PuffballMushroomModelCommon = script.SpawnSound1,
    PuffballMushroomModelRare = script.SpawnSound2,
    PuffballMushroomModelEpic = script.SpawnSound3,
    PuffballMushroomModelLegendary = script.SpawnSound4,
    PuffballMushroomModelMythic = script.SpawnSound4
};

function v1.Init() -- Line: 17
    -- upvalues: u2 (copy)
    workspace:WaitForChild("Happenings"):WaitForChild("Puffshrooms").ChildAdded:Connect(function(u3) -- Line: 21
        -- upvalues: u2 (ref)
        local NumberTween = require(game.ReplicatedStorage.NumberTween);
        task.wait();

        if u3.Parent == nil then
            return;
        end;

        local u4 = u3:WaitForChild("Puffball Stem");
        local CFrame = u4.CFrame;
        local u5 = {};
        local u6 = {};

        for _, descendant in pairs(u3:GetDescendants()) do
            if descendant:IsA("BasePart") then
                u5[descendant] = descendant.Size;
                u6[descendant] = descendant.Position;
            end;
        end;

        local u7 = u4.Size.Y * 0.5;
        NumberSequence.new(0);
        local v8 = (u2[u3.Name] or script.SpawnSound1):Clone();
        v8.PlaybackSpeed = v8.PlaybackSpeed * 0.95 + v8.PlaybackSpeed * 0.1 * math.random();
        v8.Parent = u4;
        v8:Play();
        NumberTween.new({
            Dur = 1,
            Start = 0.1,
            Goal = 1,
            EasingStyle = Enum.EasingStyle.Elastic,
            EasingDir = Enum.EasingDirection.Out,

            OnUpdate = function(p9) -- Line: 59, Name: OnUpdate
                -- upvalues: u3 (copy), u7 (copy), u5 (copy), u4 (copy), CFrame (copy), u6 (copy)
                if u3.Parent == nil then
                    return;
                end;

                local v10 = -u7 + u7 * p9;

                for _, descendant in pairs(u3:GetDescendants()) do
                    if u5[descendant] and descendant:IsA("BasePart") then
                        descendant.Transparency = 0;
                        descendant.Size = u5[descendant] * p9;

                        if descendant ~= u4 then
                            descendant.CFrame = CFrame + CFrame:inverse() * (u6[descendant] + Vector3.new(0, v10, 0)) * p9;
                        end;
                    end;
                end;
            end
        }):Play();
    end);
end;

return v1;