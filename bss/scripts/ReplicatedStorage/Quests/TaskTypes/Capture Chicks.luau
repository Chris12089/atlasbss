-- Decompiled with Potassium's decompiler.

local MonsterTypes = require(game.ReplicatedStorage.MonsterTypes);
local u1 = {};

return {
    Validate = function(p2) -- Line: 12, Name: Validate
        -- upvalues: MonsterTypes (copy)
        if not p2.MonsterType then
            return false, "No chick monster type";
        end;

        if not MonsterTypes.Get(p2.MonsterType) then
            return false, "Invalid chick monster type " .. p2.MonsterType;
        end;

        if p2.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p3) -- Line: 26, Name: UnitName
        return p3.MonsterType .. "s";
    end,

    Description = function(p4, p5) -- Line: 30, Name: Description
        -- upvalues: u1 (copy)
        local Amount = p4.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p5);
        end;

        local MonsterType = p4.MonsterType;

        if Amount > 1 then
            MonsterType = u1[MonsterType] or MonsterType .. "s";
        end;

        local v6 = "Capture " .. Amount .. " " .. MonsterType;

        if p4.Zone then
            v6 = v6 .. " from the " .. p4.Zone;
        end;

        return v6 .. ".";
    end,

    GetStat = function(p7, p8) -- Line: 66, Name: GetStat
        local v9 = "Caught" .. p7.MonsterType;

        if p7.Zone then
            v9 = v9 .. p7.Zone;
        end;

        return p8.Totals[v9] or 0;
    end,

    GetServerStat = function(p10) -- Line: 77, Name: GetServerStat
        return 0;
    end,

    GetGroupStat = function(p11, p12) -- Line: 84, Name: GetGroupStat
        return 0;
    end,

    Fulfill = function(p13, p14) -- Line: 90, Name: Fulfill
        local ChickUtils = require(game.ServerStorage.Utils.ChickUtils);
        local v15 = {
            Type = p13.MonsterType,
            Zone = p13.Zone
        };

        for i = 1, p13.Amount do
            ChickUtils.RegisterCapture(p14, v15);
            local _ = i;
        end;
    end
};