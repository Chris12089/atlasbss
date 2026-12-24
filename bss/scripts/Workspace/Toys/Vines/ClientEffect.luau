-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

return function() -- Line: 6
    -- upvalues: script_Parent (copy)
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();
    require(game.ReplicatedStorage.StatTools).SetFlag(v1, "CutVines");
    script.Parent.Platform.SoundCut:Play();
    local Vines = script_Parent.Vines;
    Vines.Inviswall:Destroy();
    task.spawn(function() -- Line: 20
        -- upvalues: Vines (copy)
        task.wait();
        local v2 = require(game.ReplicatedStorage.Shuffle)(Vines:GetChildren());

        for _, v in ipairs(v2) do
            local v3 = v:Clone();
            v3.Anchored = false;
            v3.Parent = workspace.Camera;
            v:Destroy();
            task.wait(0.2);
        end;
    end);
end;