-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local u8 = {
    Spawn = function(p3) -- Line: 15
        -- upvalues: u2 (copy)
        local ID = p3.ID;
        local Pos = p3.Pos;
        local v4 = {
            ID = ID,
            Pos = Pos,
            Player = p3.Player
        };
        local v5 = script.Coconut:Clone();
        v5.Position = Pos;
        v5.Parent = workspace;
        v4.Model = v5;
        u2[ID] = v4;
    end,

    Destroy = function(p6) -- Line: 36
        -- upvalues: u2 (copy)
        local ID = p6.ID;
        local v7 = u2[ID];

        if not v7 then
            return;
        end;

        v7.Model:Destroy();
        u2[ID] = nil;
    end
};

function v1.Run(p9) -- Line: 52
    -- upvalues: u8 (copy)
    local v10 = u8[p9.Action];

    if v10 then
        return v10(p9);
    end;
end;

return v1;