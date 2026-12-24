-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return nil;
    end,

    Check = function(u2, u3) -- Line: 11, Name: Check
        local success, result = pcall(function() -- Line: 17
            -- upvalues: u3 (copy), u2 (copy)
            return require(game.ReplicatedStorage.NPCWalk).HasMet(u3, u2.NPC);
        end);

        if success and type(result) == "boolean" then
            return result;
        end;

        return u3.NPCs[u2.NPC] ~= nil;
    end
};