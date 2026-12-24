-- Decompiled with Potassium's decompiler.

local MonsterTypes = require(game.ReplicatedStorage.MonsterTypes);
local u1 = {
    Werewolf = "Werewolves",
    Mantis = "Mantises"
};
local u2 = nil;
u2 = {
    Validate = function(p3) -- Line: 14, Name: Validate
        -- upvalues: MonsterTypes (copy)
        if not p3.MonsterType then
            return false, "No monster type";
        end;

        if not MonsterTypes.Get(p3.MonsterType) then
            return false, "Invalid monster type " .. p3.MonsterType;
        end;

        if p3.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p4) -- Line: 27, Name: UnitName
        return p4.MonsterType .. "s";
    end,

    Description = function(p5, p6) -- Line: 31, Name: Description
        -- upvalues: u1 (copy)
        local Amount = p5.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p6);
        end;

        local MonsterType = p5.MonsterType;
        local v7;

        if Amount > 1 then
            Amount = require(game.ReplicatedStorage.NumberCommas)(Amount);
            v7 = u1[MonsterType] or MonsterType .. "s";
        else
            v7 = MonsterType;
        end;

        local v8 = (not p5.ActionName and "Defeat " or p5.ActionName .. " ") .. Amount .. " " .. v7;

        if p5.Zone then
            v8 = v8 .. " in the " .. p5.Zone;
        end;

        if p5.AppendDescription then
            v8 = v8 .. " " .. p5.AppendDescription;
        end;

        return v8 .. ".";
    end,

    GetStat = function(p9, p10) -- Line: 85, Name: GetStat
        if not p9.MonsterTypes then
            local v11 = p10.Totals.Kills[p9.MonsterType];

            return v11 == nil and 0 or v11;
        end;

        local v12 = 0;

        for _, v in ipairs(p9.MonsterTypes) do
            v12 = v12 + (p10.Totals.Kills[v] or 0);
        end;

        return v12;
    end,

    GetServerStat = function(p13) -- Line: 106, Name: GetServerStat
        return require(game.ServerStorage.MonsterManager).GetServerMonsterKillCount(p13.MonsterType);
    end,

    GetGroupStat = function(p14, p15) -- Line: 115, Name: GetGroupStat
        -- upvalues: u2 (ref)
        return u2.GetServerStat(p14);
    end,

    Fulfill = function(p16, p17) -- Line: 123, Name: Fulfill
        local MonsterManager = require(game.ServerStorage.MonsterManager);
        local Amount = p16.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(require(game.ServerStorage.PlayerTools).GetStats(p17));
        end;

        MonsterManager.IncreaseKillCount(p17, p16.MonsterType, Amount);
    end
};

return u2;