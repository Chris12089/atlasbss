-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};

return {
    Base = function(p3) -- Line: 17, Name: Base
        return 1;
    end,

    Description = function(p4, p5) -- Line: 19, Name: Description
        -- upvalues: u2 (copy), u1 (copy)
        local Value = p4.Value;
        local v6 = "";

        if p4.Op == "Add" then
            v6 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(Value);
        elseif p4.Op == "Mul" then
            v6 = v6 .. "x" .. Value;
        end;

        local v7;

        if p5 and p5.Color then
            v7 = v6 .. " " .. p5.Color .. " Pollen";
        elseif p5 and p5.Zone then
            v7 = v6 .. " " .. p5.Zone .. " Pollen";
        elseif p5 and p5.Tag then
            local v8 = u2[p5.Tag];

            if v8 then
                v7 = v6 .. " " .. v8;
            else
                v7 = v6 .. " " .. (u1[p5.Tag] or p5.Tag) .. " Pollen";
            end;
        else
            v7 = v6 .. " Pollen";
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v7, p4);
    end,

    Effect = function(p9, p10, p11, p12, p13) -- Line: 88, Name: Effect
    end
};