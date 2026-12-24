-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);

local function onTrail(p1, p2) -- Line: 26
    local LocalBees = require(game.ReplicatedStorage.LocalAnimation.LocalBees);
    local ByFEID = LocalBees.GetByFEID(p1);

    if not (ByFEID and ByFEID.Body) then
        return;
    end;

    ByFEID.DigitalMaxed = p2 == true;
    LocalBees.UpdateDigitalTrail(ByFEID);
end;

pcall(function() -- Line: 42
    -- upvalues: Events (copy), onTrail (copy)
    Events.ClientListen("DigitalBeeTrail", onTrail);
end);

return {};