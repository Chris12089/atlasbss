-- Decompiled with Potassium's decompiler.

local u1 = {};
local BeequipFile = require(script.Parent.BeequipFile);
u1.__index = u1;

function u1.new(p2) -- Line: 9
    -- upvalues: BeequipFile (copy), u1 (copy)
    local v3 = p2 or {};
    local File = v3.File;

    if not File then
        local Type = v3.Type;

        if not Type then
            warn("no beequip type " .. tostring(v3.Type));

            return nil;
        end;

        File = BeequipFile.New(Type, v3.Quality or 0, v3.Creator);
    end;

    local v4 = {
        Bee = nil,
        Type = File.Type,
        File = File
    };
    setmetatable(v4, u1);

    return v4;
end;

function u1.Equip(p5, p6) -- Line: 58
    return require(script.Parent).Equip(p6, p5);
end;

function u1.Unequip(p7) -- Line: 67
end;