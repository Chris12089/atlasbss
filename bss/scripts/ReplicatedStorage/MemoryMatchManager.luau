-- Decompiled with Potassium's decompiler.

local u1 = {};
require(game.ReplicatedStorage.MemoryMatchGameTypes);
local Events = require(game.ReplicatedStorage.Events);
local u2 = false;
local u3 = nil;

function u1.SetActiveGame(p4) -- Line: 13
    -- upvalues: u1 (copy), u3 (ref)
    u1.InitListeners();
    u3 = p4;
end;

function u1.InitListeners() -- Line: 18
    -- upvalues: u2 (ref), u3 (ref), Events (copy)
    if u2 then
        return;
    end;

    u2 = true;
    local u6 = {
        RevealTile = function(p5) -- Line: 25
            -- upvalues: u3 (ref)
            if not u3 then
                return;
            end;

            u3:RegisterTileRevealed(p5.TileIndex, p5.TileType);
        end
    };
    Events.ClientListen("MemoryMatchEvent", function(p7) -- Line: 43
        -- upvalues: u6 (copy)
        u6[p7.Action](p7);
    end);
end;

return u1;