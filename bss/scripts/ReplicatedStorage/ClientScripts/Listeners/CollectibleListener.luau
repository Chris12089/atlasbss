-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local QuestMenu = require(game.ReplicatedStorage.Gui.QuestMenu);
Events.ClientListen("ServerAbilityTokenEvent", function(p1) -- Line: 8
    -- upvalues: ClientStatCache (copy), QuestMenu (copy)
    if not p1 then
        return;
    end;

    local v2 = ClientStatCache:Get();
    local Collectibles = v2.Totals.Collectibles;

    if Collectibles == nil then
        Collectibles = {};
        v2.Totals.Collectibles = Collectibles;
    end;

    for i, v in pairs(p1) do
        Collectibles[i] = v;
    end;

    ClientStatCache:Set({ "Totals", "Collectibles" }, Collectibles);
    QuestMenu.Update();
end);

return {};