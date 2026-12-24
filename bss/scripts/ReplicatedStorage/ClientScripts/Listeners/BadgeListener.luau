-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
require(game.ReplicatedStorage.Badges);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
require(game.ReplicatedStorage.AlertBoxes);
local u4 = {
    Complete = function(p1, p2) -- Line: 13
        -- upvalues: ClientStatCache (copy)
        local v3 = ClientStatCache:Get();
        local Badges = v3.Badges;

        if not Badges then
            Badges = {};
            v3.Badges = Badges;
            ClientStatCache:Set("Badges", Badges);
        end;

        Badges[p1] = p2;
        require(game.ReplicatedStorage.Gui.BadgeMenu).Update(true);
        local Name = require(game.ReplicatedStorage.Badges).GetName(p1, p2 + 1, true);
        require(game.ReplicatedStorage.AlertBoxes):Push("Obtained " .. Name .. "!");
        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
    end
};
Events.ClientListen("BadgeEvent", function(p5, p6) -- Line: 45
    -- upvalues: u4 (copy)
    u4.Complete(p5, p6);
end);

return {};