-- Decompiled with Potassium's decompiler.

local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local NPCs = require(game.ReplicatedStorage.NPCs);
local GateManager = require(game.ReplicatedStorage.GateManager);
local u1 = true;
ClientStatCache:OnRefresh(function() -- Line: 7
    -- upvalues: NPCs (copy), u1 (ref), GateManager (copy)
    NPCs.UpdateAlerts(u1);
    u1 = false;
    GateManager.UpdateGateColors();
end);
ClientStatCache:Update();