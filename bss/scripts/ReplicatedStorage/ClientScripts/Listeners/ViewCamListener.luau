-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
pcall(function() -- Line: 11
    -- upvalues: Events (copy)
    Events.ClientListen("ViewCamEvent", function(u1) -- Line: 13
        local success, result = pcall(function() -- Line: 15
            -- upvalues: u1 (copy)
            require(game.ReplicatedStorage.Gui.ViewCam).Push(u1);
        end);

        if not success then
            warn("ViewCamListener: " .. tostring(result));
        end;
    end);
end);

return {};