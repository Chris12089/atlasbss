-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local Buff = p1.Buff;
        local v2 = require(game.ReplicatedStorage.Buffs).Get(Buff);

        if not v2 then
            return "error: no buff of type " .. tostring(Buff);
        end;

        local Stacks = p1.Stacks;

        if Stacks and Stacks > 1 then
            return "Obtain " .. require(game.ReplicatedStorage.NumberCommas)(Stacks) .. " of " .. v2.Name;
        end;

        return "Obtain " .. v2.Name;
    end,

    Check = function(p3, u4) -- Line: 29, Name: Check
        local Buff = p3.Buff;
        local Stacks = p3.Stacks;
        local StacksBySource = require(game.ReplicatedStorage.StatModifiers).GetStacksBySource(function() -- Line: 34
            -- upvalues: u4 (copy)
            return u4;
        end, Buff);

        if StacksBySource and StacksBySource > 0 then
            return (not Stacks or StacksBySource >= Stacks) and true or false;
        end;

        return false;
    end
};