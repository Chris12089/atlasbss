-- Decompiled with Potassium's decompiler.

local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
local Events = require(game.ReplicatedStorage.Events);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
require(game.ReplicatedStorage.AlertBoxes);
local ClientStatCache2 = require(game.ReplicatedStorage.ClientStatCache);
Events.ClientListen("ServerItemPackEvent", function(p1, p2) -- Line: 13
    -- upvalues: ItemPackages (copy), ClientStatCache2 (copy)
    if p2.C then
        p2.Category = p2.C;
    end;

    ItemPackages.Run(p1, p2, ClientStatCache2:Get());
end);
Events.ClientListen("ServerOfferReward", function(p3, p4, p5) -- Line: 38
    -- upvalues: ClientStatCache (copy)
    ClientStatCache:Set("Amulets", p4);
    require(game.ReplicatedStorage.Gui.RewardsPopUp).Show(p3, p5);
end);

return {};