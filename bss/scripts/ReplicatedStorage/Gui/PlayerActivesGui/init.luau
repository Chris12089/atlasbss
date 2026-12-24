-- Decompiled with Potassium's decompiler.

local v1 = {};
require(game.ReplicatedStorage.PlayerActives);
require(script.PAGuiTiles);
local script_PAGuiGrid = require(script.PAGuiGrid);
local u2 = nil;

function v1.Init(p3) -- Line: 27
    -- upvalues: script_PAGuiGrid (copy), u2 (ref)
    local v4 = script_PAGuiGrid.new({
        Name = "PlayerActivesGui"
    });
    v4:ClientLoad();
    v4:AddToScreen(p3);
    u2 = v4;

    return v4;
end;

function v1.GetActive() -- Line: 55
    -- upvalues: u2 (ref)
    return u2;
end;

function v1.Update() -- Line: 59
end;

function v1.UpdateEggTypeCount(p5, p6) -- Line: 65
    -- upvalues: u2 (ref)
    if not u2 then
        return;
    end;

    local v7 = require(game.ReplicatedStorage.EggTypes).Get(p5);

    if not (v7 and v7.PlayerActive) then
        return;
    end;

    local PlayerActiveTile = u2:GetPlayerActiveTile(v7.PlayerActive);

    if not PlayerActiveTile then
        return;
    end;

    PlayerActiveTile:ResolveCount();
end;

return v1;